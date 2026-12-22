<%@ WebHandler Language="C#" Class="DpmDopProcurementRegisterHandler" %>
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.IO;
using System.Net;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.SessionState;


public class DpmDopProcurementRegisterHandler : IHttpHandler, IRequiresSessionState
{
    private const string TableName = "[dbo].[dpm_Dop_Procurement_Register]";
    private const string ActionPlanTable =
        "[DB_A65362_qcdb].[dbo].[Action_Plan_RDD_Resultats_des_audits]";
    private const string ActionPlanRecordedBySuffix = "_DPM_DOP_PROCUREMENT";
    private const string ActionPlanPredicate =
        "RIGHT(RTRIM(a.[Recorded_By]), LEN(N'_DPM_DOP_PROCUREMENT')) = N'_DPM_DOP_PROCUREMENT'";
    private const string AttachmentTable = "[dbo].[dpm_Dop_Procurement_Attachment]";
    private const int MaxAttachmentBytes = 10 * 1024 * 1024;
    private static readonly object FastForexCacheLock = new object();
    private static readonly HashSet<string> AllowedAttachmentExtensions =
        new HashSet<string>(new[]
        {
            ".pdf", ".doc", ".docx", ".xls", ".xlsx", ".xlsm", ".ppt", ".pptx",
            ".csv", ".txt", ".rtf", ".odt", ".ods", ".png", ".jpg", ".jpeg", ".tif", ".tiff"
        }, StringComparer.OrdinalIgnoreCase);

    public bool IsReusable { get { return false; } }

    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "application/json";
        context.Response.ContentEncoding = System.Text.Encoding.UTF8;
        context.Response.TrySkipIisCustomErrors = true;
        try
        {
            string action = context.Request.QueryString["action"];
            if (!TIM_App.PageAccessService.TryAuthorizeHandler(context, "dpm_dop_procurement_register", action))
                return;
            string selectedEntite = GetSelectedEntite(context);
            if (string.Equals(context.Request.HttpMethod, "GET", StringComparison.OrdinalIgnoreCase))
            {
                if (action == "projects")
                {
                    WriteJson(context, 200, new { success = true, data = GetProjects(selectedEntite) });
                    return;
                }
                if (action == "list")
                {
                    WriteJson(context, 200, new { success = true, data = GetRecords(selectedEntite) });
                    return;
                }
                if (action == "rates")
                {
                    if (!IsRatesUserAuthorized(context))
                    {
                        WriteJson(context, 401, new { success = false, error = "Sign in to view live exchange rates." });
                        return;
                    }
                    bool forceRefresh = context.Request.QueryString["refresh"] == "1";
                    Dictionary<string, object> rates = GetFastForexRates(
                        context.Request.QueryString["to"], forceRefresh);
                    WriteJson(context, 200, new { success = true, data = rates });
                    return;
                }
                if (action == "detail-list")
                {
                    int recordId = ParseId(context.Request.QueryString["recordId"]);
                    WriteJson(context, 200, new { success = true, data = GetActionPlans(recordId, selectedEntite) });
                    return;
                }
                if (action == "attachment-list")
                {
                    int recordId = ParseId(context.Request.QueryString["procurementId"]);
                    int? actionId = ParseOptionalId(context.Request.QueryString["actionPlanId"]);
                    WriteJson(context, 200, new
                    {
                        success = true,
                        data = GetAttachments(recordId, actionId, selectedEntite)
                    });
                    return;
                }
                if (action == "attachment-download")
                {
                    int attachmentId = ParseId(context.Request.QueryString["attachmentId"]);
                    DownloadAttachment(context, attachmentId, selectedEntite);
                    return;
                }
                WriteJson(context, 400, new { success = false, error = "Unknown action." });
                return;
            }

            if (!string.Equals(context.Request.HttpMethod, "POST", StringComparison.OrdinalIgnoreCase))
            {
                context.Response.Headers.Add("Allow", "GET, POST");
                WriteJson(context, 405, new { success = false, error = "Method not allowed." });
                return;
            }

            if (action == "attachment-upload")
            {
                UploadAttachment(context, selectedEntite);
                return;
            }

            Dictionary<string, object> values = ReadBody(context);
            if (action == "attachment-delete")
            {
                int attachmentId = ParseId(GetValue(values, "AttachmentId"));
                int recordId = ParseId(GetValue(values, "ProcurementId"));
                int? actionId = ParseOptionalId(GetValue(values, "ActionPlanId"));
                DeleteAttachment(attachmentId, recordId, actionId, selectedEntite);
                WriteJson(context, 200, new { success = true, id = attachmentId });
                return;
            }
            if (action == "insert")
            {
                int id = InsertRecord(context, ReadRecord(values), selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "update")
            {
                int id = ParseId(GetValue(values, "Id"));
                UpdateRecord(context, id, ReadRecord(values), selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "delete")
            {
                int id = ParseId(GetValue(values, "Id"));
                DeleteRecord(id, selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "detail-insert")
            {
                int recordId = ParseId(GetValue(values, "ProcurementId"));
                int id = InsertActionPlan(context, recordId, ReadActionPlan(values), selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "detail-update")
            {
                int id = ParseId(GetValue(values, "Id"));
                int recordId = ParseId(GetValue(values, "ProcurementId"));
                UpdateActionPlan(context, id, recordId, ReadActionPlan(values), selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "detail-delete")
            {
                int id = ParseId(GetValue(values, "Id"));
                int recordId = ParseId(GetValue(values, "ProcurementId"));
                DeleteActionPlan(id, recordId, selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            WriteJson(context, 400, new { success = false, error = "Unknown action." });
        }
        catch (ArgumentException ex)
        {
            WriteJson(context, 400, new { success = false, error = ex.Message });
        }
        catch (KeyNotFoundException ex)
        {
            WriteJson(context, 404, new { success = false, error = ex.Message });
        }
        catch (ConfigurationErrorsException ex)
        {
            System.Diagnostics.Trace.TraceError("DOP procurement configuration error: {0}", ex);
            WriteJson(context, 503, new { success = false, error = ex.Message });
        }
        catch (FastForexException ex)
        {
            System.Diagnostics.Trace.TraceWarning("FastForex request failed with HTTP {0}.", ex.StatusCode);
            WriteJson(context, ex.StatusCode == 429 ? 503 : 502,
                new { success = false, error = ex.Message });
        }
        catch (Exception ex)
        {
            System.Diagnostics.Trace.TraceError("DOP procurement request failed: {0}", ex);
            WriteJson(context, 500, new { success = false, error = "The procurement record request could not be completed." });
        }
    }

    private static string ConnectionString
    {
        get
        {
            ConnectionStringSettings settings = ConfigurationManager.ConnectionStrings["tim17"];
            if (settings == null || string.IsNullOrWhiteSpace(settings.ConnectionString))
                throw new ConfigurationErrorsException("The tim17 connection string is not configured.");
            return settings.ConnectionString;
        }
    }

    private static string GetSelectedEntite(HttpContext context)
    {
        string value = Convert.ToString(context.Session["SelectedEntite"], CultureInfo.InvariantCulture);
        return string.IsNullOrWhiteSpace(value) ? "%%" : value.Trim();
    }

    private static string ProjectScope(string alias)
    {
        return @"(
    @SelectedEntite = N'%%'
    OR " + alias + @".[Project] LIKE @SelectedEntite
    OR EXISTS
    (
        SELECT 1 FROM [dbo].[Entite_List] AS ent
        WHERE ent.[Entite] = " + alias + @".[Project]
          AND (ent.[Description_] LIKE @SelectedEntite
            OR ent.[Portfolio] LIKE @SelectedEntite
            OR ent.[Program] LIKE @SelectedEntite)
    )
    OR EXISTS
    (
        SELECT 1 FROM [DB_A65362_qcdb].[dbo].[projects_classification_register] AS pcl
        WHERE pcl.[Name] = " + alias + @".[Project]
          AND pcl.[Classification] = @SelectedEntite
    )
)";
    }

    private static void AddScopeParameter(SqlCommand command, string selectedEntite)
    {
        command.Parameters.Add("@SelectedEntite", SqlDbType.NVarChar, 250).Value = selectedEntite;
    }

    private static bool IsRatesUserAuthorized(HttpContext context)
    {
        if (context.User != null && context.User.Identity != null &&
            context.User.Identity.IsAuthenticated &&
            !string.IsNullOrWhiteSpace(context.User.Identity.Name))
            return true;

        if (context.Session == null) return false;
        string[] sessionKeys = { "UserName", "Username", "User", "Login", "LoginName", "user_name", "utilisateur" };
        foreach (string key in sessionKeys)
        {
            if (!string.IsNullOrWhiteSpace(Convert.ToString(context.Session[key], CultureInfo.InvariantCulture)))
                return true;
        }
        return false;
    }

    private static Dictionary<string, object> GetFastForexRates(string requestedCurrencies, bool forceRefresh)
    {
       string apiKey = ConfigurationManager.AppSettings["FASTFOREX_API_KEY"];
        if (string.IsNullOrWhiteSpace(apiKey))
            throw new ConfigurationErrorsException(
                "Live rates are not configured. Set the FASTFOREX_API_KEY environment variable for the web application.");

        string[] currencies = (requestedCurrencies ?? string.Empty)
            .Split(new[] { ',' }, StringSplitOptions.RemoveEmptyEntries);
        HashSet<string> normalized = new HashSet<string>(StringComparer.Ordinal);
        foreach (string currency in currencies)
        {
            string code = currency.Trim().ToUpperInvariant();
            if (code.Length != 3 || !IsAsciiLetter(code[0]) || !IsAsciiLetter(code[1]) || !IsAsciiLetter(code[2]))
                throw new ArgumentException("Exchange-rate currencies must be three-letter currency codes.");
            if (code != "DZD") normalized.Add(code);
        }
        if (normalized.Count == 0)
            return new Dictionary<string, object>
            {
                { "baseCurrency", "DZD" },
                { "updated", null },
                { "rates", new List<Dictionary<string, object>>() }
            };

        List<string> sortedCurrencies = new List<string>(normalized);
        sortedCurrencies.Sort(StringComparer.Ordinal);
        string currencyList = string.Join(",", sortedCurrencies.ToArray());
        string cacheKey = "FastForex_DZD_" + currencyList;
        object cached = HttpRuntime.Cache.Get(cacheKey);
        if (cached != null && !forceRefresh) return (Dictionary<string, object>)cached;

        lock (FastForexCacheLock)
        {
            cached = HttpRuntime.Cache.Get(cacheKey);
            if (cached != null && !forceRefresh) return (Dictionary<string, object>)cached;
            if (cached != null && forceRefresh)
            {
                DateTime? lastForcedRefresh = HttpRuntime.Cache.Get("FastForex_LastForcedRefresh") as DateTime?;
                if (lastForcedRefresh.HasValue &&
                    DateTime.UtcNow.Subtract(lastForcedRefresh.Value).TotalSeconds < 30)
                    return (Dictionary<string, object>)cached;
            }

            Dictionary<string, object> result = RequestFastForexRates(apiKey, currencyList);
            HttpRuntime.Cache.Insert(cacheKey, result, null,
                DateTime.UtcNow.AddMinutes(5), System.Web.Caching.Cache.NoSlidingExpiration);
            if (forceRefresh)
                HttpRuntime.Cache.Insert("FastForex_LastForcedRefresh", DateTime.UtcNow, null,
                    DateTime.UtcNow.AddMinutes(1), System.Web.Caching.Cache.NoSlidingExpiration);
            return result;
        }
    }

    private static Dictionary<string, object> RequestFastForexRates(string apiKey, string currencies)
    {
        ServicePointManager.SecurityProtocol |= SecurityProtocolType.Tls12;
        string url = "https://api.fastforex.io/fetch-multi?from=DZD&to=" +
            HttpUtility.UrlEncode(currencies);
        HttpWebRequest request = (HttpWebRequest)WebRequest.Create(url);
        request.Method = "GET";
        request.Accept = "application/json";
        request.Headers["X-API-KEY"] = apiKey;
        request.Timeout = 10000;
        request.ReadWriteTimeout = 10000;

        Dictionary<string, object> payload;
        try
        {
            using (HttpWebResponse response = (HttpWebResponse)request.GetResponse())
            using (Stream stream = response.GetResponseStream())
            using (StreamReader reader = new StreamReader(stream))
            {
                JavaScriptSerializer serializer = new JavaScriptSerializer { MaxJsonLength = 65536 };
                payload = serializer.Deserialize<Dictionary<string, object>>(reader.ReadToEnd());
            }
        }
        catch (WebException ex)
        {
            HttpWebResponse response = ex.Response as HttpWebResponse;
            int statusCode = response == null ? 0 : (int)response.StatusCode;
            if (response != null) response.Close();
            string message = statusCode == 401 || statusCode == 403
                ? "FastForex rejected the configured API key or plan."
                : statusCode == 429
                    ? "FastForex rate limit reached. Try again later."
                    : "FastForex is temporarily unavailable.";
            throw new FastForexException(statusCode, message, ex);
        }

        if (payload == null || !String.Equals(Convert.ToString(GetValue(payload, "base"), CultureInfo.InvariantCulture),
            "DZD", StringComparison.OrdinalIgnoreCase))
            throw new FastForexException(502, "FastForex returned an invalid exchange-rate response.", null);

        object rawRates = GetValue(payload, "results");
        Dictionary<string, object> rateValues = rawRates as Dictionary<string, object>;
        if (rateValues == null)
            throw new FastForexException(502, "FastForex returned an invalid exchange-rate response.", null);

        List<Dictionary<string, object>> rates = new List<Dictionary<string, object>>();
        foreach (string pair in currencies.Split(','))
        {
            object rawRate;
            double rate;
            if (!rateValues.TryGetValue(pair, out rawRate) ||
                !Double.TryParse(Convert.ToString(rawRate, CultureInfo.InvariantCulture),
                    NumberStyles.Float, CultureInfo.InvariantCulture, out rate) ||
                rate <= 0 || Double.IsNaN(rate) || Double.IsInfinity(rate))
                continue;

            rates.Add(new Dictionary<string, object>
            {
                { "currency", pair },
                { "dzdPerUnit", 1d / rate }
            });
        }

        return new Dictionary<string, object>
        {
            { "baseCurrency", "DZD" },
            { "updated", GetValue(payload, "updated") },
            { "rates", rates }
        };
    }

    private static bool IsAsciiLetter(char value)
    {
        return (value >= 'A' && value <= 'Z') || (value >= 'a' && value <= 'z');
    }

    private sealed class FastForexException : Exception
    {
        public FastForexException(int statusCode, string message, Exception innerException)
            : base(message, innerException)
        {
            StatusCode = statusCode;
        }

        public int StatusCode { get; private set; }
    }

    private static List<Dictionary<string, object>> GetProjects(string selectedEntite)
    {
        string sql = @"
SELECT choices.[Project]
FROM
(
    SELECT r.[Project]
    FROM " + TableName + @" AS r
    WHERE " + ProjectScope("r") + @"
    UNION
    SELECT ent.[Entite] AS [Project]
    FROM [dbo].[Entite_List] AS ent
    WHERE @SelectedEntite = N'%%'
       OR ent.[Entite] LIKE @SelectedEntite
       OR ent.[Description_] LIKE @SelectedEntite
       OR ent.[Portfolio] LIKE @SelectedEntite
       OR ent.[Program] LIKE @SelectedEntite
    UNION
    SELECT pcl.[Name] AS [Project]
    FROM [DB_A65362_qcdb].[dbo].[projects_classification_register] AS pcl
    WHERE @SelectedEntite = N'%%'
       OR pcl.[Name] LIKE @SelectedEntite
       OR pcl.[Classification] = @SelectedEntite
) AS choices
WHERE choices.[Project] IS NOT NULL
  AND LTRIM(RTRIM(choices.[Project])) <> N''
ORDER BY choices.[Project];";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddScopeParameter(command, selectedEntite);
            connection.Open();
            return ReadRows(command);
        }
    }

    private static List<Dictionary<string, object>> GetRecords(string selectedEntite)
    {
        string sql = @"SELECT r.[Id], r.[RegisterType], r.[Reference], r.[OrderDate], r.[Project],
       r.[Object], r.[AwardMethod], r.[ContractDuration], r.[ExecutionDeadline], r.[Manager],
       r.[Amount], r.[AmountBeforeDiscount], r.[Discount], r.[AmountAfterDiscount], r.[Currency],
       r.[Supplier], r.[Signatory], r.[SignatureDate], r.[UniqueOffer], r.[Comments],
       COALESCE(ap.[ActionCount], 0) AS [ActionCount],
       COALESCE(ap.[CompletedActionCount], 0) AS [CompletedActionCount],
       COALESCE(ap.[OverdueActionCount], 0) AS [OverdueActionCount],
       COALESCE(ap.[ActionWeightTotal], 0) AS [ActionWeightTotal],
       COALESCE(ap.[ActionWeightedProgressTotal], 0) AS [ActionWeightedProgressTotal],
       COALESCE(ap.[WeightedProgress], 0) AS [WeightedProgress],
       COALESCE(att.[AttachmentCount], 0) AS [AttachmentCount],
       r.[ImportSheet], r.[ImportRow], r.[CreatedDate], r.[ModifiedDate]
FROM " + TableName + @" AS r
OUTER APPLY
(
    SELECT COUNT(*) AS [ActionCount],
           SUM(CASE WHEN a.[Taux_d_avancement] >= 1 THEN 1 ELSE 0 END) AS [CompletedActionCount],
           SUM(CASE WHEN a.[echeance] < CONVERT(date, GETDATE()) AND a.[Taux_d_avancement] < 1 THEN 1 ELSE 0 END) AS [OverdueActionCount],
           SUM(a.[Action_Weight_]) AS [ActionWeightTotal],
           SUM(ISNULL(a.[Progress_Weight_Wise], a.[Action_Weight_] * a.[Taux_d_avancement])) AS [ActionWeightedProgressTotal],
           CASE WHEN SUM(a.[Action_Weight_]) > 0
                THEN SUM(ISNULL(a.[Progress_Weight_Wise], a.[Action_Weight_] * a.[Taux_d_avancement])) / SUM(a.[Action_Weight_])
                ELSE 0 END AS [WeightedProgress]
    FROM " + ActionPlanTable + @" AS a
    WHERE a.[Ecart_Id] = r.[Id]
      AND a.[Entite] = r.[Project]
      AND " + ActionPlanPredicate + @"
) AS ap
OUTER APPLY
(
    SELECT COUNT(*) AS [AttachmentCount]
    FROM " + AttachmentTable + @" AS f
    WHERE f.[ProcurementId] = r.[Id]
      AND f.[ActionPlanId] IS NULL
) AS att
WHERE " + ProjectScope("r") + @"
ORDER BY r.[Project], r.[RegisterType], COALESCE(r.[OrderDate], r.[SignatureDate]) DESC, r.[Id] DESC;";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddScopeParameter(command, selectedEntite);
            connection.Open();
            return ReadRows(command);
        }
    }

    private static int InsertRecord(HttpContext context, ProcurementRecord record, string selectedEntite)
    {
        EnsureProjectInScope(record.Project, selectedEntite);
         string sql = @"
INSERT INTO " + TableName + @"
    ([RegisterType], [Reference], [OrderDate], [Project], [Object], [AwardMethod],
     [ContractDuration], [ExecutionDeadline], [Manager], [Amount], [AmountBeforeDiscount],
     [Discount], [AmountAfterDiscount], [Currency], [Supplier], [Signatory],
     [SignatureDate], [UniqueOffer], [Comments], [CreatedBy], [CreatedDate], [ModifiedBy], [ModifiedDate])
VALUES
    (@RegisterType, @Reference, @OrderDate, @Project, @Object, @AwardMethod,
     @ContractDuration, @ExecutionDeadline, @Manager, @Amount, @AmountBeforeDiscount,
     @Discount, @AmountAfterDiscount, @Currency, @Supplier, @Signatory,
     @SignatureDate, @UniqueOffer, @Comments, @User, GETDATE(), @User, GETDATE());
SELECT CAST(SCOPE_IDENTITY() AS int);";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddRecordParameters(command, record);
            AddUserParameter(command, context);
            connection.Open();
            return Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture);
        }
    }

    private static void UpdateRecord(
        HttpContext context, int id, ProcurementRecord record, string selectedEntite)
    {
        EnsureProjectInScope(record.Project, selectedEntite);
        string sql = @"
UPDATE r
SET [Reference] = @Reference,
    [OrderDate] = @OrderDate,
    [Project] = @Project,
    [Object] = @Object,
    [AwardMethod] = @AwardMethod,
    [ContractDuration] = @ContractDuration,
    [ExecutionDeadline] = @ExecutionDeadline,
    [Manager] = @Manager,
    [Amount] = @Amount,
    [AmountBeforeDiscount] = @AmountBeforeDiscount,
    [Discount] = @Discount,
    [AmountAfterDiscount] = @AmountAfterDiscount,
    [Currency] = @Currency,
    [Supplier] = @Supplier,
    [Signatory] = @Signatory,
    [SignatureDate] = @SignatureDate,
    [UniqueOffer] = @UniqueOffer,
    [Comments] = @Comments,
    [ModifiedBy] = @User,
    [ModifiedDate] = GETDATE()
FROM " + TableName + @" AS r
WHERE r.[Id] = @Id
  AND r.[RegisterType] = @RegisterType
  AND " + ProjectScope("r") + ";";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            connection.Open();
            using (SqlTransaction transaction = connection.BeginTransaction())
            {
                command.Transaction = transaction;
                string oldProject = GetRecordProject(connection, transaction, id, selectedEntite);
                AddRecordParameters(command, record);
                command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                AddScopeParameter(command, selectedEntite);
                AddUserParameter(command, context);
                if (command.ExecuteNonQuery() != 1)
                    throw new KeyNotFoundException("The selected procurement record was not found in your project scope.");

                if (!string.Equals(oldProject, record.Project, StringComparison.Ordinal))
                {
                    using (SqlCommand actionCommand = new SqlCommand(@"
UPDATE a
SET a.[Entite] = @NewProject
FROM " + ActionPlanTable + @" AS a
WHERE a.[Ecart_Id] = @RecordId
  AND a.[Entite] = @OldProject
  AND " + ActionPlanPredicate + ";", connection, transaction))
                    {
                        actionCommand.Parameters.Add("@NewProject", SqlDbType.NVarChar, 250).Value = record.Project;
                        actionCommand.Parameters.Add("@RecordId", SqlDbType.Int).Value = id;
                        actionCommand.Parameters.Add("@OldProject", SqlDbType.NVarChar, 250).Value = oldProject;
                        actionCommand.ExecuteNonQuery();
                    }
                }
                transaction.Commit();
            }
        }
    }

    private static void DeleteRecord(int id, string selectedEntite)
    {
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        {
            connection.Open();
            using (SqlTransaction transaction = connection.BeginTransaction())
            {
                string project = GetRecordProject(connection, transaction, id, selectedEntite);
                using (SqlCommand actionCommand = new SqlCommand(@"
DELETE a
FROM " + ActionPlanTable + @" AS a
WHERE a.[Ecart_Id] = @RecordId
  AND a.[Entite] = @Project
  AND " + ActionPlanPredicate + ";", connection, transaction))
                {
                    actionCommand.Parameters.Add("@RecordId", SqlDbType.Int).Value = id;
                    actionCommand.Parameters.Add("@Project", SqlDbType.NVarChar, 250).Value = project;
                    actionCommand.ExecuteNonQuery();
                }
                using (SqlCommand command = new SqlCommand(@"DELETE r FROM " + TableName + @" AS r
WHERE r.[Id] = @Id AND " + ProjectScope("r") + ";", connection, transaction))
                {
                    command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                    AddScopeParameter(command, selectedEntite);
                    if (command.ExecuteNonQuery() != 1)
                        throw new KeyNotFoundException("The selected procurement record was not found in your project scope.");
                }
                transaction.Commit();
            }
        }
    }

    private static List<Dictionary<string, object>> GetActionPlans(int recordId, string selectedEntite)
    {
        string project = EnsureRecordInScope(recordId, selectedEntite);
        string sql = @"
SELECT a.[Id], a.[Entite], a.[Ecart_Id], a.[Causes], a.[Actions], a.[echeance],
       a.[Taux_d_avancement], a.[Commentaires], a.[Recorded_By], a.[Recorded_Date],
       a.[Responsable], a.[Action_Weight_], a.[Completion_date], a.[Revue], a.[Fondee],
       a.[Criteres_Effectivite], a.[Criteres_Effecacite],
       ISNULL(a.[Progress_Weight_Wise], a.[Action_Weight_] * a.[Taux_d_avancement]) AS [Progress_Weight_Wise],
       (SELECT COUNT(*) FROM " + AttachmentTable + @" AS f
        WHERE f.[ProcurementId] = a.[Ecart_Id] AND f.[ActionPlanId] = a.[Id]) AS [AttachmentCount]
FROM " + ActionPlanTable + @" AS a
WHERE a.[Ecart_Id] = @RecordId
  AND a.[Entite] = @Project
  AND " + ActionPlanPredicate + @"
ORDER BY CASE WHEN a.[echeance] IS NULL THEN 1 ELSE 0 END, a.[echeance], a.[Id];";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@RecordId", SqlDbType.Int).Value = recordId;
            command.Parameters.Add("@Project", SqlDbType.NVarChar, 250).Value = project;
            connection.Open();
            return ReadRows(command);
        }
    }

    private static List<Dictionary<string, object>> GetAttachments(
        int recordId, int? actionId, string selectedEntite)
    {
        string project = EnsureRecordInScope(recordId, selectedEntite);
        if (actionId.HasValue)
            EnsureActionPlanInScope(actionId.Value, recordId, project);

        string sql = @"
SELECT f.[AttachmentId], f.[FileName], f.[FileSize], f.[UploadedBy],
       CONVERT(varchar(19), f.[UploadedDate], 120) AS [UploadedDate]
FROM " + AttachmentTable + @" AS f
WHERE f.[ProcurementId] = @RecordId
  AND ((@ActionPlanId IS NULL AND f.[ActionPlanId] IS NULL)
       OR f.[ActionPlanId] = @ActionPlanId)
ORDER BY f.[UploadedDate] DESC, f.[AttachmentId] DESC;";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@RecordId", SqlDbType.Int).Value = recordId;
            command.Parameters.Add("@ActionPlanId", SqlDbType.Int).Value =
                actionId.HasValue ? (object)actionId.Value : DBNull.Value;
            connection.Open();
            return ReadRows(command);
        }
    }

    private static void EnsureActionPlanInScope(int actionId, int recordId, string project)
    {
        string sql = @"SELECT COUNT(*)
FROM " + ActionPlanTable + @" AS a
WHERE a.[Id] = @ActionPlanId
  AND a.[Ecart_Id] = @RecordId
  AND a.[Entite] = @Project
  AND " + ActionPlanPredicate + ";";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@ActionPlanId", SqlDbType.Int).Value = actionId;
            command.Parameters.Add("@RecordId", SqlDbType.Int).Value = recordId;
            command.Parameters.Add("@Project", SqlDbType.NVarChar, 250).Value = project;
            connection.Open();
            if (Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture) != 1)
                throw new KeyNotFoundException("The selected action plan was not found.");
        }
    }

    private static void UploadAttachment(HttpContext context, string selectedEntite)
    {
        if (context.Request.ContentType == null ||
            !context.Request.ContentType.StartsWith("multipart/form-data", StringComparison.OrdinalIgnoreCase))
            throw new ArgumentException("A multipart file upload is required.");

        int recordId = ParseId(context.Request.Form["procurementId"]);
        int? actionId = ParseOptionalId(context.Request.Form["actionPlanId"]);
        string project = EnsureRecordInScope(recordId, selectedEntite);
        if (actionId.HasValue)
            EnsureActionPlanInScope(actionId.Value, recordId, project);

        HttpPostedFile upload = context.Request.Files["file"];
        if (upload == null || upload.ContentLength <= 0)
            throw new ArgumentException("Choose a non-empty file to upload.");
        if (upload.ContentLength > MaxAttachmentBytes)
            throw new ArgumentException("The file must not exceed 10 MB.");

        string fileName = Path.GetFileName(upload.FileName);
        if (string.IsNullOrWhiteSpace(fileName) || fileName.Length > 255)
            throw new ArgumentException("The file name must contain 1 to 255 characters.");
        foreach (char character in fileName)
        {
            if (char.IsControl(character))
                throw new ArgumentException("The file name contains unsupported characters.");
        }
        if (!AllowedAttachmentExtensions.Contains(Path.GetExtension(fileName)))
            throw new ArgumentException("This file type is not allowed.");

        byte[] fileData;
        using (MemoryStream buffer = new MemoryStream(upload.ContentLength))
        {
            upload.InputStream.CopyTo(buffer);
            if (buffer.Length != upload.ContentLength)
                throw new ArgumentException("The uploaded file could not be read completely.");
            fileData = buffer.ToArray();
        }

         string sql = @"
INSERT INTO " + AttachmentTable + @"
    ([ProcurementId], [ActionPlanId], [FileName], [FileSize], [FileData], [UploadedBy], [UploadedDate])
VALUES
    (@RecordId, @ActionPlanId, @FileName, @FileSize, @FileData, @User, GETDATE());
SELECT CAST(SCOPE_IDENTITY() AS bigint);";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@RecordId", SqlDbType.Int).Value = recordId;
            command.Parameters.Add("@ActionPlanId", SqlDbType.Int).Value =
                actionId.HasValue ? (object)actionId.Value : DBNull.Value;
            command.Parameters.Add("@FileName", SqlDbType.NVarChar, 255).Value = fileName;
            command.Parameters.Add("@FileSize", SqlDbType.Int).Value = fileData.Length;
            command.Parameters.Add("@FileData", SqlDbType.VarBinary, -1).Value = fileData;
            AddUserParameter(command, context);
            connection.Open();
            int attachmentId = Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture);
            WriteJson(context, 200, new { success = true, id = attachmentId });
        }
    }

    private static void DownloadAttachment(HttpContext context, int attachmentId, string selectedEntite)
    {
         string sql = @"
SELECT f.[FileName], f.[FileData]
FROM " + AttachmentTable + @" AS f
INNER JOIN " + TableName + @" AS r ON r.[Id] = f.[ProcurementId]
WHERE f.[AttachmentId] = @AttachmentId
  AND " + ProjectScope("r") + @"
  AND
  (
      f.[ActionPlanId] IS NULL
      OR EXISTS
      (
          SELECT 1 FROM " + ActionPlanTable + @" AS a
          WHERE a.[Id] = f.[ActionPlanId]
            AND a.[Ecart_Id] = f.[ProcurementId]
            AND a.[Entite] = r.[Project]
            AND " + ActionPlanPredicate + @"
      )
  );";
        string fileName;
        byte[] fileData;
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@AttachmentId", SqlDbType.Int).Value = attachmentId;
            AddScopeParameter(command, selectedEntite);
            connection.Open();
            using (SqlDataReader reader = command.ExecuteReader(CommandBehavior.SequentialAccess))
            {
                if (!reader.Read())
                    throw new KeyNotFoundException("The selected attachment was not found in your project scope.");
                fileName = reader.GetString(0);
                using (MemoryStream buffer = new MemoryStream())
                {
                    byte[] chunk = new byte[81920];
                    long bytesRead;
                    long offset = 0;
                    while ((bytesRead = reader.GetBytes(1, offset, chunk, 0, chunk.Length)) > 0)
                    {
                        buffer.Write(chunk, 0, (int)bytesRead);
                        offset += bytesRead;
                    }
                    fileData = buffer.ToArray();
                }
            }
        }

        string fallbackName = BuildAsciiFileName(fileName);
        context.Response.Clear();
        context.Response.StatusCode = 200;
        context.Response.ContentType = "application/octet-stream";
        context.Response.AddHeader("X-Content-Type-Options", "nosniff");
        context.Response.Cache.SetCacheability(HttpCacheability.Private);
        context.Response.Cache.SetNoStore();
        context.Response.AddHeader("Content-Length", fileData.Length.ToString(CultureInfo.InvariantCulture));
        context.Response.AddHeader("Content-Disposition",
            "attachment; filename=\"" + fallbackName + "\"; filename*=UTF-8''" + Uri.EscapeDataString(fileName));
        context.Response.BinaryWrite(fileData);
        context.ApplicationInstance.CompleteRequest();
    }

    private static void DeleteAttachment(
        int attachmentId, int recordId, int? actionId, string selectedEntite)
    {
        string project = EnsureRecordInScope(recordId, selectedEntite);
        if (actionId.HasValue)
            EnsureActionPlanInScope(actionId.Value, recordId, project);

        string sql = @"
DELETE f
FROM " + AttachmentTable + @" AS f
INNER JOIN " + TableName + @" AS r ON r.[Id] = f.[ProcurementId]
WHERE f.[AttachmentId] = @AttachmentId
  AND f.[ProcurementId] = @RecordId
  AND ((@ActionPlanId IS NULL AND f.[ActionPlanId] IS NULL)
       OR f.[ActionPlanId] = @ActionPlanId)
  AND " + ProjectScope("r") + ";";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@AttachmentId", SqlDbType.Int).Value = attachmentId;
            command.Parameters.Add("@RecordId", SqlDbType.Int).Value = recordId;
            command.Parameters.Add("@ActionPlanId", SqlDbType.Int).Value =
                actionId.HasValue ? (object)actionId.Value : DBNull.Value;
            AddScopeParameter(command, selectedEntite);
            connection.Open();
            if (command.ExecuteNonQuery() != 1)
                throw new KeyNotFoundException("The selected attachment was not found in your project scope.");
        }
    }

    private static string BuildAsciiFileName(string fileName)
    {
        System.Text.StringBuilder result = new System.Text.StringBuilder(fileName.Length);
        foreach (char character in fileName)
        {
            result.Append(character >= 32 && character <= 126 && character != '"' && character != '\\'
                ? character : '_');
        }
        return result.ToString();
    }

    private static int InsertActionPlan(
        HttpContext context, int recordId, ProcurementActionPlan action, string selectedEntite)
    {
        string project = EnsureRecordInScope(recordId, selectedEntite);
        string sql = @"
INSERT INTO " + ActionPlanTable + @"
    ([Entite], [Ecart_Id], [Causes], [Actions], [echeance], [Taux_d_avancement],
     [Commentaires], [Recorded_By], [Recorded_Date], [Responsable], [Action_Weight_],
     [Completion_date], [Revue], [Fondee], [Criteres_Effectivite], [Criteres_Effecacite])
VALUES
    (@Project, @RecordId, @Causes, @Actions, @DueDate, @Progress,
     @Comments, @RecordedBy, GETDATE(), @Owner, @Weight,
     @CompletionDate, @Review, @Founded, @EffectivenessCriteria, @EfficiencyCriteria);
SELECT CAST(SCOPE_IDENTITY() AS int);";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddProcurementActionPlanParameters(command, action);
            command.Parameters.Add("@RecordId", SqlDbType.Int).Value = recordId;
            command.Parameters.Add("@Project", SqlDbType.NVarChar, 250).Value = project;
            AddActionPlanAuditParameters(command, context);
            connection.Open();
            return Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture);
        }
    }

    private static void UpdateActionPlan(
        HttpContext context, int id, int recordId, ProcurementActionPlan action, string selectedEntite)
    {
        string project = EnsureRecordInScope(recordId, selectedEntite);
        string sql = @"
UPDATE a
SET a.[Causes] = @Causes,
    a.[Actions] = @Actions,
    a.[echeance] = @DueDate,
    a.[Taux_d_avancement] = @Progress,
    a.[Commentaires] = @Comments,
    a.[Recorded_By] = @RecordedBy,
    a.[Recorded_Date] = GETDATE(),
    a.[Responsable] = @Owner,
    a.[Action_Weight_] = @Weight,
    a.[Completion_date] = @CompletionDate,
    a.[Revue] = @Review,
    a.[Fondee] = @Founded,
    a.[Criteres_Effectivite] = @EffectivenessCriteria,
    a.[Criteres_Effecacite] = @EfficiencyCriteria
FROM " + ActionPlanTable + @" AS a
WHERE a.[Id] = @Id
  AND a.[Ecart_Id] = @RecordId
  AND a.[Entite] = @Project
  AND " + ActionPlanPredicate + ";";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            command.Parameters.Add("@RecordId", SqlDbType.Int).Value = recordId;
            command.Parameters.Add("@Project", SqlDbType.NVarChar, 250).Value = project;
            AddProcurementActionPlanParameters(command, action);
            AddActionPlanAuditParameters(command, context);
            connection.Open();
            if (command.ExecuteNonQuery() != 1)
                throw new KeyNotFoundException("The selected action plan was not found.");
        }
    }

    private static void DeleteActionPlan(int id, int recordId, string selectedEntite)
    {
        string project = EnsureRecordInScope(recordId, selectedEntite);
        string sql = @"
DELETE a
FROM " + ActionPlanTable + @" AS a
WHERE a.[Id] = @Id
  AND a.[Ecart_Id] = @RecordId
  AND a.[Entite] = @Project
  AND " + ActionPlanPredicate + ";";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        {
            connection.Open();
            using (SqlTransaction transaction = connection.BeginTransaction())
            {
                using (SqlCommand command = new SqlCommand(sql, connection, transaction))
                {
                    command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                    command.Parameters.Add("@RecordId", SqlDbType.Int).Value = recordId;
                    command.Parameters.Add("@Project", SqlDbType.NVarChar, 250).Value = project;
                    if (command.ExecuteNonQuery() != 1)
                        throw new KeyNotFoundException("The selected action plan was not found.");
                }
                using (SqlCommand attachmentCommand = new SqlCommand(@"
DELETE FROM " + AttachmentTable + @"
WHERE [ProcurementId] = @RecordId AND [ActionPlanId] = @ActionPlanId;", connection, transaction))
                {
                    attachmentCommand.Parameters.Add("@RecordId", SqlDbType.Int).Value = recordId;
                    attachmentCommand.Parameters.Add("@ActionPlanId", SqlDbType.Int).Value = id;
                    attachmentCommand.ExecuteNonQuery();
                }
                transaction.Commit();
            }
        }
    }

    private static string EnsureRecordInScope(int recordId, string selectedEntite)
    {
        string sql = @"SELECT r.[Project] FROM " + TableName + @" AS r
WHERE r.[Id] = @Id AND " + ProjectScope("r") + ";";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = recordId;
            AddScopeParameter(command, selectedEntite);
            connection.Open();
            object value = command.ExecuteScalar();
            if (value == null || value == DBNull.Value)
                throw new KeyNotFoundException("The selected procurement record was not found in your project scope.");
            return Convert.ToString(value, CultureInfo.InvariantCulture);
        }
    }

    private static string GetRecordProject(
        SqlConnection connection, SqlTransaction transaction, int recordId, string selectedEntite)
    {
        string sql = @"SELECT r.[Project] FROM " + TableName + @" AS r WITH (UPDLOCK, HOLDLOCK)
WHERE r.[Id] = @Id AND " + ProjectScope("r") + ";";
        using (SqlCommand command = new SqlCommand(sql, connection, transaction))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = recordId;
            AddScopeParameter(command, selectedEntite);
            object value = command.ExecuteScalar();
            if (value == null || value == DBNull.Value)
                throw new KeyNotFoundException("The selected procurement record was not found in your project scope.");
            return Convert.ToString(value, CultureInfo.InvariantCulture);
        }
    }

    private static void AddProcurementActionPlanParameters(SqlCommand command, ProcurementActionPlan action)
    {
        AddText(command, "@Causes", action.Causes, -1);
        AddText(command, "@Actions", action.Actions, -1);
        AddDate(command, "@DueDate", action.DueDate);
        AddDecimal(command, "@Progress", action.Progress);
        AddText(command, "@Comments", action.Comments, -1);
        AddText(command, "@Owner", action.Owner, 256);
        AddDecimal(command, "@Weight", action.Weight);
        AddDate(command, "@CompletionDate", action.CompletionDate);
        AddText(command, "@Review", action.Review, -1);
        AddText(command, "@Founded", action.Founded, 1000);
        AddText(command, "@EffectivenessCriteria", action.EffectivenessCriteria, -1);
        AddText(command, "@EfficiencyCriteria", action.EfficiencyCriteria, -1);
    }

    private static void AddActionPlanAuditParameters(SqlCommand command, HttpContext context)
    {
        object value = context.Session["Username"] ?? context.Session["User"];
        string user = Convert.ToString(value, CultureInfo.InvariantCulture);
        if (string.IsNullOrWhiteSpace(user))
            throw new ConfigurationErrorsException("The current user is not available in session.");
        string recordedBy = user.Trim() + ActionPlanRecordedBySuffix;
        if (recordedBy.Length > 256)
            throw new ArgumentException("The current user name is too long to record an action plan.");
        command.Parameters.Add("@RecordedBy", SqlDbType.NVarChar, 256).Value = recordedBy;
    }

    private static ProcurementActionPlan ReadActionPlan(Dictionary<string, object> values)
    {
        return new ProcurementActionPlan
        {
            Causes = ReadText(values, "Causes", false, 0),
            Actions = ReadText(values, "Actions", true, 0),
            Owner = ReadText(values, "Responsable", false, 256),
            DueDate = ReadDate(values, "echeance"),
            Progress = ReadFraction(values, "Taux_d_avancement", 0m),
            Weight = ReadFraction(values, "Action_Weight_", 1m),
            CompletionDate = ReadDate(values, "Completion_date"),
            Comments = ReadText(values, "Commentaires", false, 0),
            Review = ReadText(values, "Revue", false, 0),
            Founded = ReadText(values, "Fondee", false, 1000),
            EffectivenessCriteria = ReadText(values, "Criteres_Effectivite", false, 0),
            EfficiencyCriteria = ReadText(values, "Criteres_Effecacite", false, 0)
        };
    }

    private static decimal ReadFraction(Dictionary<string, object> values, string name, decimal defaultValue)
    {
        object rawValue = GetValue(values, name);
        if (rawValue == null || string.IsNullOrWhiteSpace(Convert.ToString(rawValue, CultureInfo.InvariantCulture)))
            return defaultValue;
        decimal value;
        if (!decimal.TryParse(Convert.ToString(rawValue, CultureInfo.InvariantCulture), NumberStyles.Number,
            CultureInfo.InvariantCulture, out value) || value < 0m || value > 1m ||
            decimal.Round(value, 4) != value)
            throw new ArgumentException(name + " must be between 0 and 1 with at most four decimal places.");
        return value;
    }

    private static void EnsureProjectInScope(string project, string selectedEntite)
    {
        const string sql = @"
SELECT CASE WHEN @SelectedEntite = N'%%'
    OR @Project LIKE @SelectedEntite
    OR EXISTS
    (
        SELECT 1 FROM [dbo].[Entite_List] AS ent
        WHERE ent.[Entite] = @Project
          AND (ent.[Description_] LIKE @SelectedEntite
            OR ent.[Portfolio] LIKE @SelectedEntite
            OR ent.[Program] LIKE @SelectedEntite)
    )
    OR EXISTS
    (
        SELECT 1 FROM [DB_A65362_qcdb].[dbo].[projects_classification_register] AS pcl
        WHERE pcl.[Name] = @Project AND pcl.[Classification] = @SelectedEntite
    )
THEN 1 ELSE 0 END;";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddScopeParameter(command, selectedEntite);
            command.Parameters.Add("@Project", SqlDbType.NVarChar, 250).Value = project;
            connection.Open();
            if (!Convert.ToBoolean(command.ExecuteScalar(), CultureInfo.InvariantCulture))
                throw new ArgumentException("The selected project is outside your project scope.");
        }
    }

    private static void AddRecordParameters(SqlCommand command, ProcurementRecord record)
    {
        command.Parameters.Add("@RegisterType", SqlDbType.Char, 2).Value = record.RegisterType;
        AddText(command, "@Reference", record.Reference, 500);
        AddDate(command, "@OrderDate", record.OrderDate);
        AddText(command, "@Project", record.Project, 250);
        AddText(command, "@Object", record.Object, -1);
        AddText(command, "@AwardMethod", record.AwardMethod, 1000);
        AddText(command, "@ContractDuration", record.ContractDuration, 250);
        AddText(command, "@ExecutionDeadline", record.ExecutionDeadline, 1000);
        AddText(command, "@Manager", record.Manager, 256);
        AddText(command, "@Amount", record.Amount, 250);
        AddText(command, "@AmountBeforeDiscount", record.AmountBeforeDiscount, 250);
        AddText(command, "@Discount", record.Discount, 1000);
        AddText(command, "@AmountAfterDiscount", record.AmountAfterDiscount, 250);
        AddText(command, "@Currency", record.Currency, 100);
        AddText(command, "@Supplier", record.Supplier, 500);
        AddText(command, "@Signatory", record.Signatory, 250);
        AddDate(command, "@SignatureDate", record.SignatureDate);
        AddText(command, "@UniqueOffer", record.UniqueOffer, 100);
        AddText(command, "@Comments", record.Comments, -1);
    }

    private static void AddUserParameter(SqlCommand command, HttpContext context)
    {
        object value = context.Session["Username"] ?? context.Session["User"];
        string user = Convert.ToString(value, CultureInfo.InvariantCulture);
        if (string.IsNullOrWhiteSpace(user))
            throw new ConfigurationErrorsException("The current user is not available in session.");
        command.Parameters.Add("@User", SqlDbType.NVarChar, 256).Value = user.Trim();
    }

    private static void AddText(SqlCommand command, string name, string value, int size)
    {
        command.Parameters.Add(name, SqlDbType.NVarChar, size).Value =
            value == null ? (object)DBNull.Value : value;
    }

    private static void AddDate(SqlCommand command, string name, DateTime? value)
    {
        command.Parameters.Add(name, SqlDbType.Date).Value =
            value.HasValue ? (object)value.Value.Date : DBNull.Value;
    }

    private static void AddDecimal(SqlCommand command, string name, decimal? value)
    {
        SqlParameter parameter = command.Parameters.Add(name, SqlDbType.Decimal);
        parameter.Precision = 18;
        parameter.Scale = 4;
        parameter.Value = value.HasValue ? (object)value.Value : DBNull.Value;
    }

    private static List<Dictionary<string, object>> ReadRows(SqlCommand command)
    {
        var rows = new List<Dictionary<string, object>>();
        using (SqlDataReader reader = command.ExecuteReader())
        {
            while (reader.Read())
            {
                var row = new Dictionary<string, object>(StringComparer.OrdinalIgnoreCase);
                for (int i = 0; i < reader.FieldCount; i++)
                {
                    object value = reader.IsDBNull(i) ? null : reader.GetValue(i);
                    if (value is DateTime)
                        value = ((DateTime)value).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
                    row[reader.GetName(i)] = value;
                }
                rows.Add(row);
            }
        }
        return rows;
    }

    private static ProcurementRecord ReadRecord(Dictionary<string, object> values)
    {
        string type = ReadText(values, "RegisterType", true);
        if (type != "PO" && type != "CT")
            throw new ArgumentException("RegisterType must be PO or CT.");
        return new ProcurementRecord
        {
            RegisterType = type,
            Reference = ReadText(values, "Reference", false),
            OrderDate = ReadDate(values, "OrderDate"),
            Project = ReadText(values, "Project", true),
            Object = ReadText(values, "Object", false),
            AwardMethod = ReadText(values, "AwardMethod", false),
            ContractDuration = ReadText(values, "ContractDuration", false),
            ExecutionDeadline = ReadText(values, "ExecutionDeadline", false),
            Manager = ReadText(values, "Manager", false),
            Amount = ReadText(values, "Amount", false),
            AmountBeforeDiscount = ReadText(values, "AmountBeforeDiscount", false),
            Discount = ReadText(values, "Discount", false),
            AmountAfterDiscount = ReadText(values, "AmountAfterDiscount", false),
            Currency = ReadText(values, "Currency", false),
            Supplier = ReadText(values, "Supplier", false),
            Signatory = ReadText(values, "Signatory", false),
            SignatureDate = ReadDate(values, "SignatureDate"),
            UniqueOffer = ReadText(values, "UniqueOffer", false),
            Comments = ReadText(values, "Comments", false)
        };
    }

    private static string ReadText(Dictionary<string, object> values, string name, bool required)
    {
        string value = Convert.ToString(GetValue(values, name), CultureInfo.InvariantCulture);
        if (required && string.IsNullOrWhiteSpace(value))
            throw new ArgumentException(name + " is required.");
        return string.IsNullOrWhiteSpace(value) ? null : value.Trim();
    }

    private static string ReadText(Dictionary<string, object> values, string name, bool required, int maximumLength)
    {
        string value = ReadText(values, name, required);
        if (value != null && maximumLength > 0 && value.Length > maximumLength)
            throw new ArgumentException(name + " must not exceed " + maximumLength + " characters.");
        return value;
    }

    private static DateTime? ReadDate(Dictionary<string, object> values, string name)
    {
        string raw = Convert.ToString(GetValue(values, name), CultureInfo.InvariantCulture);
        if (string.IsNullOrWhiteSpace(raw)) return null;
        DateTime value;
        if (!DateTime.TryParseExact(raw, "yyyy-MM-dd", CultureInfo.InvariantCulture,
            DateTimeStyles.None, out value))
            throw new ArgumentException(name + " must be a valid date.");
        return value;
    }

    private static int ParseId(object value)
    {
        int id;
        if (!int.TryParse(Convert.ToString(value, CultureInfo.InvariantCulture), NumberStyles.Integer,
            CultureInfo.InvariantCulture, out id) || id <= 0)
            throw new ArgumentException("A valid record ID is required.");
        return id;
    }

    private static int? ParseOptionalId(object value)
    {
        return value == null || string.IsNullOrWhiteSpace(Convert.ToString(value, CultureInfo.InvariantCulture))
            ? (int?)null
            : ParseId(value);
    }

    private static object GetValue(Dictionary<string, object> values, string name)
    {
        object value;
        return values != null && values.TryGetValue(name, out value) ? value : null;
    }

    private static Dictionary<string, object> ReadBody(HttpContext context)
    {
        string json;
        using (StreamReader reader = new StreamReader(context.Request.InputStream))
            json = reader.ReadToEnd();
        if (string.IsNullOrWhiteSpace(json))
            throw new ArgumentException("A JSON request body is required.");
        Dictionary<string, object> values =
            new JavaScriptSerializer().Deserialize<Dictionary<string, object>>(json);
        if (values == null)
            throw new ArgumentException("The request body must be a JSON object.");
        return values;
    }

    private static void WriteJson(HttpContext context, int statusCode, object value)
    {
        context.Response.StatusCode = statusCode;
        context.Response.ContentType = "application/json";
        context.Response.ContentEncoding = System.Text.Encoding.UTF8;
        context.Response.TrySkipIisCustomErrors = true;
        context.Response.Write(new JavaScriptSerializer().Serialize(value));
    }

    private sealed class ProcurementRecord
    {
        public string RegisterType, Reference, Project, Object, AwardMethod, ContractDuration;
        public string ExecutionDeadline, Manager, Amount, AmountBeforeDiscount, Discount, AmountAfterDiscount;
        public string Currency, Supplier, Signatory, UniqueOffer, Comments;
        public DateTime? OrderDate, SignatureDate;
    }

    private sealed class ProcurementActionPlan
    {
        public string Causes, Actions, Owner, Comments, Review, Founded;
        public string EffectivenessCriteria, EfficiencyCriteria;
        public DateTime? DueDate, CompletionDate;
        public decimal Progress, Weight;
    }
}
