<%@ WebHandler Language="C#" Class="DpmSuiviPlanActionsHandler" %>

using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Diagnostics;
using System.Globalization;
using System.IO;
using System.Text;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.SessionState;

public sealed class DpmSuiviPlanActionsHandler : IHttpHandler, IRequiresSessionState
{
    private const int MaximumBodyLength = 65536;
    private const string DpmMarker = "DPM-SUIVI";

    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "application/json";
        context.Response.ContentEncoding = Encoding.UTF8;
        context.Response.TrySkipIisCustomErrors = true;
        // Un appel AJAX ne doit jamais être redirigé vers une page de connexion HTML.
        context.Response.SuppressFormsAuthenticationRedirect = true;
        context.Response.Headers.Add("X-Content-Type-Options", "nosniff");

        try
        {
            string username = RequireAuthenticatedUser(context);
            string action = context.Request.QueryString["action"] ?? string.Empty;
            string selectedEntite = GetSelectedEntite(context);

            if (string.Equals(context.Request.HttpMethod, "GET", StringComparison.OrdinalIgnoreCase))
            {
                if (action == "list")
                {
                    WriteJson(context, 200, new
                    {
                        success = true,
                        selectedEntite = selectedEntite,
                        data = GetRecords(selectedEntite)
                    });
                    return;
                }

                WriteJson(context, 400, new { success = false, error = "Action GET inconnue." });
                return;
            }

            if (!string.Equals(context.Request.HttpMethod, "POST", StringComparison.OrdinalIgnoreCase))
            {
                context.Response.Headers.Add("Allow", "GET, POST");
                WriteJson(context, 405, new { success = false, error = "Méthode HTTP non autorisée." });
                return;
            }

            if (string.IsNullOrWhiteSpace(context.Request.ContentType) ||
                !context.Request.ContentType.StartsWith("application/json", StringComparison.OrdinalIgnoreCase))
            {
                WriteJson(context, 415, new { success = false, error = "Le type de contenu doit être application/json." });
                return;
            }

            Dictionary<string, object> body = ReadJsonBody(context);
            if (action == "insert")
            {
                DpmActionRecord record = ReadRecord(body);
                EnsureEntityInScope(record.Entite, selectedEntite);
                int id = InsertRecord(record, username);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "update")
            {
                int id = ParseId(GetValue(body, "Id"));
                DpmActionRecord record = ReadRecord(body);
                EnsureRecordInScope(id, selectedEntite);
                EnsureEntityInScope(record.Entite, selectedEntite);
                UpdateRecord(id, record, selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "delete")
            {
                int id = ParseId(GetValue(body, "Id"));
                EnsureRecordInScope(id, selectedEntite);
                DeleteRecord(id, selectedEntite);
                WriteJson(context, 200, new { success = true });
                return;
            }

            WriteJson(context, 400, new { success = false, error = "Action POST inconnue." });
        }
        catch (ArgumentException error)
        {
            WriteJson(context, 400, new { success = false, error = error.Message });
        }
        catch (DpmAuthenticationException)
        {
            WriteJson(context, 401, new { success = false, error = "Votre session n’est pas reconnue par le service DPM. Reconnectez-vous puis actualisez la page." });
        }
        catch (DpmActionNotFoundException error)
        {
            WriteJson(context, 404, new { success = false, error = error.Message });
        }
        catch (Exception error)
        {
            Trace.TraceError("dpm_suivi_plan_actions.ashx failed: {0}", error);
            WriteJson(context, 500, new { success = false, error = "Une erreur serveur a empêché le traitement de la demande." });
        }
    }

    public bool IsReusable { get { return false; } }

    private static string RequireAuthenticatedUser(HttpContext context)
    {
        HttpSessionState session = context.Session;
        object authenticated = session == null ? null : session["UserAuthenticated"];
        object authorized = session == null ? null : session["IsAuthorized"];
        string username = session == null ? string.Empty :
            Convert.ToString(session["Username"], CultureInfo.InvariantCulture);

        if (authenticated == null || !Convert.ToBoolean(authenticated, CultureInfo.InvariantCulture) ||
            authorized == null || !Convert.ToBoolean(authorized, CultureInfo.InvariantCulture) ||
            string.IsNullOrWhiteSpace(username))
        {
            context.Response.SuppressFormsAuthenticationRedirect = true;
            throw new DpmAuthenticationException();
        }
        return username.Trim();
    }

    private static string GetSelectedEntite(HttpContext context)
    {
        object value = context.Session == null ? null : context.Session["SelectedEntite"];
        string selectedEntite = value == null ? string.Empty : Convert.ToString(value, CultureInfo.InvariantCulture).Trim();
        return string.IsNullOrWhiteSpace(selectedEntite) ? "%%" : selectedEntite;
    }

    private static string ConnectionString
    {
        get
        {
            ConnectionStringSettings settings = ConfigurationManager.ConnectionStrings["tim17"];
            if (settings == null || string.IsNullOrWhiteSpace(settings.ConnectionString))
                throw new ConfigurationErrorsException("La connexion tim17 n’est pas configurée.");
            return settings.ConnectionString;
        }
    }

    private static List<Dictionary<string, object>> GetRecords(string selectedEntite)
    {
        const string sql = @"
SELECT a.[Id], a.[Entite], a.[Ecart_Id], a.[Causes], a.[Actions], a.[echeance],
       a.[Taux_d_avancement], a.[Commentaires], a.[Recorded_By], a.[Recorded_Date],
       a.[Responsable], a.[Action_Weight_], a.[Completion_date], a.[Revue], a.[Fondee],
       a.[Criteres_Effectivite], a.[Criteres_Effecacite],
       CASE
           WHEN a.[Recorded_By] LIKE N'%miles%' THEN N'MILESTONES'
           WHEN a.[Recorded_By] LIKE N'%risk%' THEN N'RISK'
           WHEN a.[Recorded_By] LIKE N'%issue%' THEN N'ISSUES'
           WHEN a.[Recorded_By] LIKE N'%dpm_kpi%' THEN N'EVM'
           WHEN a.[Recorded_By] LIKE N'%master_kpi%' THEN N'MASTER Objectifs'
           WHEN a.[Recorded_By] LIKE N'%learn%' THEN N'LEARNED LESSONS'
           WHEN a.[Recorded_By] LIKE N'%assump%' THEN N'ASSUMPTIONS'
           WHEN a.[Recorded_By] LIKE N'%stakeh%' THEN N'STAKEHOLDERS'
           WHEN a.[Recorded_By] LIKE N'%pmbok%' THEN N'STANDARDIZATION'
           WHEN a.[Recorded_By] = N'DPM admin_SMI_PLN' THEN N'PASMI'
           WHEN a.[Recorded_By] LIKE N'%change%' THEN N'CHANGE'
           WHEN a.[Recorded_By] LIKE N'%' + @DpmMarker + N'%' THEN N'DPM SUIVI'
           ELSE N'OTHER'
       END AS [Category],
       CASE WHEN ISNULL(a.[Taux_d_avancement], 0) >= 1 THEN 1 ELSE 0 END AS [Is_Completed],
       CASE WHEN ISNULL(a.[Taux_d_avancement], 0) > 0
                  AND a.[Taux_d_avancement] < 1
                  AND a.[echeance] < GETDATE() THEN 1 ELSE 0 END AS [Is_Overdue],
       CASE WHEN ISNULL(a.[Taux_d_avancement], 0) <= 0 THEN 1 ELSE 0 END AS [Not_Started],
       ISNULL(a.[Action_Weight_], 0) * ISNULL(a.[Taux_d_avancement], 0) AS [WP_Reached],
       ISNULL(a.[Action_Weight_], 0) AS [WP_Max],
       ISNULL(a.[Completion_date], a.[Recorded_Date]) AS [Date_Update],
       ISNULL(a.[Completion_date], a.[Recorded_Date]) AS [Last_Activity_Date]
FROM [dbo].[Action_Plan_RDD_Resultats_des_audits] AS a
WHERE
    (
        a.[Entite] LIKE @SelectedEntite
        OR EXISTS (
            SELECT 1
            FROM [dbo].[Entite_List] AS ent
            WHERE ent.[Entite] = a.[Entite]
              AND (ent.[Description_] LIKE @SelectedEntite
                   OR ent.[Portfolio] LIKE @SelectedEntite
                   OR ent.[Program] LIKE @SelectedEntite)
        )
        OR EXISTS (
            SELECT 1
            FROM [dbo].[projects_classification_register] AS pcl
            WHERE pcl.[Name] = a.[Entite]
              AND pcl.[Classification] LIKE @SelectedEntite
        )
    )
    AND a.[Responsable] IS NOT NULL AND a.[Responsable] <> N''
    AND a.[Action_Weight_] IS NOT NULL
    AND YEAR(a.[echeance]) > 2025
    AND (a.[Fondee] <> N'Non' OR a.[Fondee] IS NULL)
    AND a.[Actions] <> N'NA'
    AND a.[Actions] <> N'Correction: ou Action Corrective:'
    AND (
        a.[Recorded_By] LIKE N'%miles%'
        OR a.[Recorded_By] LIKE N'%risk%'
        OR a.[Recorded_By] LIKE N'%issue%'
        OR a.[Recorded_By] LIKE N'%dpm_kpi%'
        OR a.[Recorded_By] LIKE N'%master_kpi%'
        OR a.[Recorded_By] LIKE N'%learn%'
        OR a.[Recorded_By] LIKE N'%assump%'
        OR a.[Recorded_By] LIKE N'%stakeh%'
        OR a.[Recorded_By] LIKE N'%pmbok%'
        OR a.[Recorded_By] LIKE N'%change%'
        OR a.[Recorded_By] LIKE N'%_SMI_PLN%'
        OR a.[Recorded_By] LIKE N'%' + @DpmMarker + N'%'
    )
ORDER BY a.[Entite], [Category], a.[echeance], a.[Id];";

        List<Dictionary<string, object>> records = new List<Dictionary<string, object>>();
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddTextParameter(command, "@SelectedEntite", selectedEntite, 255);
            AddTextParameter(command, "@DpmMarker", DpmMarker, 64);
            connection.Open();
            using (SqlDataReader reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    Dictionary<string, object> record = new Dictionary<string, object>();
                    for (int i = 0; i < reader.FieldCount; i++)
                        record[reader.GetName(i)] = reader.IsDBNull(i) ? null : reader.GetValue(i);
                    records.Add(record);
                }
            }
        }
        return records;
    }

    private static int InsertRecord(DpmActionRecord record, string username)
    {
        const string sql = @"
INSERT INTO [dbo].[Action_Plan_RDD_Resultats_des_audits]
    ([Entite], [Ecart_Id], [Causes], [Actions], [echeance], [Taux_d_avancement],
     [Commentaires], [Recorded_By], [Recorded_Date], [Responsable], [Action_Weight_],
     [Completion_date], [Revue], [Fondee], [Criteres_Effectivite], [Criteres_Effecacite])
VALUES
    (@Entite, @Ecart_Id, @Causes, @Actions, @echeance, @Taux_d_avancement,
     @Commentaires, @Recorded_By, GETDATE(), @Responsable, @Action_Weight_,
     @Completion_date, @Revue, @Fondee, @Criteres_Effectivite, @Criteres_Effecacite);
SELECT CAST(SCOPE_IDENTITY() AS int);";

        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddRecordParameters(command, record);
            AddTextParameter(command, "@Recorded_By", DpmMarker + "_" + username, 255);
            connection.Open();
            return Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture);
        }
    }

    private static void UpdateRecord(int id, DpmActionRecord record, string selectedEntite)
    {
        const string sql = @"
UPDATE a
SET [Entite] = @Entite, [Ecart_Id] = @Ecart_Id, [Causes] = @Causes, [Actions] = @Actions,
    [echeance] = @echeance, [Taux_d_avancement] = @Taux_d_avancement, [Commentaires] = @Commentaires,
    [Recorded_Date] = GETDATE(), [Responsable] = @Responsable, [Action_Weight_] = @Action_Weight_,
    [Completion_date] = @Completion_date, [Revue] = @Revue, [Fondee] = @Fondee,
    [Criteres_Effectivite] = @Criteres_Effectivite, [Criteres_Effecacite] = @Criteres_Effecacite
FROM [dbo].[Action_Plan_RDD_Resultats_des_audits] AS a
WHERE a.[Id] = @Id
  AND (
      a.[Entite] LIKE @SelectedEntite
      OR EXISTS (
          SELECT 1 FROM [dbo].[Entite_List] AS ent
          WHERE ent.[Entite] = a.[Entite]
            AND (ent.[Description_] LIKE @SelectedEntite
                 OR ent.[Portfolio] LIKE @SelectedEntite
                 OR ent.[Program] LIKE @SelectedEntite)
      )
      OR EXISTS (
          SELECT 1 FROM [dbo].[projects_classification_register] AS pcl
          WHERE pcl.[Name] = a.[Entite]
            AND pcl.[Classification] LIKE @SelectedEntite
      )
  );";

        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddRecordParameters(command, record);
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            AddTextParameter(command, "@SelectedEntite", selectedEntite, 255);
            connection.Open();
            if (command.ExecuteNonQuery() != 1)
                throw new DpmActionNotFoundException("L’action demandée est introuvable dans le périmètre courant.");
        }
    }

    private static void DeleteRecord(int id, string selectedEntite)
    {
        const string sql = @"
DELETE a
FROM [dbo].[Action_Plan_RDD_Resultats_des_audits] AS a
WHERE a.[Id] = @Id
  AND (
      a.[Entite] LIKE @SelectedEntite
      OR EXISTS (
          SELECT 1 FROM [dbo].[Entite_List] AS ent
          WHERE ent.[Entite] = a.[Entite]
            AND (ent.[Description_] LIKE @SelectedEntite
                 OR ent.[Portfolio] LIKE @SelectedEntite
                 OR ent.[Program] LIKE @SelectedEntite)
      )
      OR EXISTS (
          SELECT 1 FROM [dbo].[projects_classification_register] AS pcl
          WHERE pcl.[Name] = a.[Entite]
            AND pcl.[Classification] LIKE @SelectedEntite
      )
  );";

        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            AddTextParameter(command, "@SelectedEntite", selectedEntite, 255);
            connection.Open();
            if (command.ExecuteNonQuery() != 1)
                throw new DpmActionNotFoundException("L’action demandée est introuvable dans le périmètre courant.");
        }
    }

    private static void EnsureRecordInScope(int id, string selectedEntite)
    {
        const string sql = @"
SELECT COUNT(1)
FROM [dbo].[Action_Plan_RDD_Resultats_des_audits] AS a
WHERE a.[Id] = @Id
  AND (
      a.[Entite] LIKE @SelectedEntite
      OR EXISTS (
          SELECT 1 FROM [dbo].[Entite_List] AS ent
          WHERE ent.[Entite] = a.[Entite]
            AND (ent.[Description_] LIKE @SelectedEntite
                 OR ent.[Portfolio] LIKE @SelectedEntite
                 OR ent.[Program] LIKE @SelectedEntite)
      )
      OR EXISTS (
          SELECT 1 FROM [dbo].[projects_classification_register] AS pcl
          WHERE pcl.[Name] = a.[Entite]
            AND pcl.[Classification] LIKE @SelectedEntite
      )
  );";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            AddTextParameter(command, "@SelectedEntite", selectedEntite, 255);
            connection.Open();
            if (Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture) == 0)
                throw new DpmActionNotFoundException("L’action demandée est introuvable dans le périmètre courant.");
        }
    }

    private static void EnsureEntityInScope(string entity, string selectedEntite)
    {
        const string sql = @"
SELECT CASE WHEN @Entite LIKE @SelectedEntite
    OR EXISTS (
        SELECT 1 FROM [dbo].[Entite_List] AS ent
        WHERE ent.[Entite] = @Entite
          AND (ent.[Description_] LIKE @SelectedEntite
               OR ent.[Portfolio] LIKE @SelectedEntite
               OR ent.[Program] LIKE @SelectedEntite)
    )
    OR EXISTS (
        SELECT 1 FROM [dbo].[projects_classification_register] AS pcl
        WHERE pcl.[Name] = @Entite
          AND pcl.[Classification] LIKE @SelectedEntite
    )
THEN 1 ELSE 0 END;";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddTextParameter(command, "@Entite", entity, 255);
            AddTextParameter(command, "@SelectedEntite", selectedEntite, 255);
            connection.Open();
            if (Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture) != 1)
                throw new ArgumentException("L’entité choisie n’appartient pas au périmètre courant.");
        }
    }

    private static void AddRecordParameters(SqlCommand command, DpmActionRecord record)
    {
        AddTextParameter(command, "@Entite", record.Entite, 255);
        command.Parameters.Add("@Ecart_Id", SqlDbType.Int).Value = record.EcartId;
        AddTextParameter(command, "@Causes", record.Causes, 4000);
        AddTextParameter(command, "@Actions", record.Actions, 4000);
        command.Parameters.Add("@echeance", SqlDbType.Date).Value = record.DueDate.Date;
        command.Parameters.Add("@Taux_d_avancement", SqlDbType.Decimal).Value = record.Progress;
        command.Parameters["@Taux_d_avancement"].Precision = 18;
        command.Parameters["@Taux_d_avancement"].Scale = 6;
        AddTextParameter(command, "@Commentaires", record.Comments, 4000);
        AddTextParameter(command, "@Responsable", record.Owner, 255);
        command.Parameters.Add("@Action_Weight_", SqlDbType.Decimal).Value = record.Weight;
        command.Parameters["@Action_Weight_"].Precision = 18;
        command.Parameters["@Action_Weight_"].Scale = 6;
        command.Parameters.Add("@Completion_date", SqlDbType.Date).Value =
            record.CompletionDate.HasValue ? (object)record.CompletionDate.Value.Date : DBNull.Value;
        AddTextParameter(command, "@Revue", record.Review, 4000);
        AddTextParameter(command, "@Fondee", record.Founded, 255);
        AddTextParameter(command, "@Criteres_Effectivite", record.EffectivenessCriteria, 4000);
        AddTextParameter(command, "@Criteres_Effecacite", record.EfficiencyCriteria, 4000);
    }

    private static void AddTextParameter(SqlCommand command, string name, string value, int size)
    {
        command.Parameters.Add(name, SqlDbType.NVarChar, size).Value =
            string.IsNullOrEmpty(value) ? (object)DBNull.Value : value;
    }

    private static Dictionary<string, object> ReadJsonBody(HttpContext context)
    {
        if (context.Request.InputStream.Length > MaximumBodyLength)
            throw new ArgumentException("Le corps de la requête est trop volumineux.");

        context.Request.InputStream.Position = 0;
        string body;
        using (StreamReader reader = new StreamReader(context.Request.InputStream, Encoding.UTF8))
            body = reader.ReadToEnd();
        if (string.IsNullOrWhiteSpace(body))
            throw new ArgumentException("Le corps JSON est obligatoire.");

        JavaScriptSerializer serializer = new JavaScriptSerializer();
        object parsed;
        try
        {
            parsed = serializer.DeserializeObject(body);
        }
        catch (InvalidOperationException)
        {
            throw new ArgumentException("Le corps JSON est invalide.");
        }
        Dictionary<string, object> values = parsed as Dictionary<string, object>;
        if (values == null)
            throw new ArgumentException("Le corps JSON doit être un objet.");
        return values;
    }

    private static DpmActionRecord ReadRecord(Dictionary<string, object> values)
    {
        DpmActionRecord record = new DpmActionRecord
        {
            Entite = GetString(values, "Entite"),
            Causes = GetString(values, "Causes"),
            Actions = GetString(values, "Actions"),
            Owner = GetString(values, "Responsable"),
            Comments = GetString(values, "Commentaires"),
            Review = GetString(values, "Revue"),
            Founded = GetString(values, "Fondee"),
            EffectivenessCriteria = GetString(values, "Criteres_Effectivite"),
            EfficiencyCriteria = GetString(values, "Criteres_Effecacite"),
            EcartId = ParseId(GetValue(values, "Ecart_Id")),
            DueDate = ParseRequiredDate(GetValue(values, "echeance"), "Échéance"),
            CompletionDate = ParseOptionalDate(GetValue(values, "Completion_date"), "Date d’achèvement"),
            Progress = ParseDecimal(GetValue(values, "Taux_d_avancement"), "Taux d’avancement"),
            Weight = ParseDecimal(GetValue(values, "Action_Weight_"), "Poids de l’action")
        };

        if (string.IsNullOrWhiteSpace(record.Entite))
            throw new ArgumentException("L’entité est obligatoire.");
        if (string.IsNullOrWhiteSpace(record.Actions))
            throw new ArgumentException("La description de l’action est obligatoire.");
        if (string.IsNullOrWhiteSpace(record.Owner))
            throw new ArgumentException("Le responsable est obligatoire.");
        if (string.Equals(record.Actions, "NA", StringComparison.OrdinalIgnoreCase) ||
            string.Equals(record.Actions, "Correction: ou Action Corrective:", StringComparison.OrdinalIgnoreCase))
            throw new ArgumentException("Cette valeur d’action est réservée aux libellés historiques et ne peut pas être enregistrée.");
        EnsureMaxLength(record.Entite, 255, "L’entité");
        EnsureMaxLength(record.Causes, 4000, "Les causes");
        EnsureMaxLength(record.Actions, 4000, "L’action");
        EnsureMaxLength(record.Owner, 255, "Le responsable");
        EnsureMaxLength(record.Comments, 4000, "Les commentaires");
        EnsureMaxLength(record.Review, 4000, "La revue");
        EnsureMaxLength(record.Founded, 255, "Le champ Fondée");
        EnsureMaxLength(record.EffectivenessCriteria, 4000, "Les critères d’effectivité");
        EnsureMaxLength(record.EfficiencyCriteria, 4000, "Les critères d’efficacité");
        if (record.DueDate.Year <= 2025)
            throw new ArgumentException("L’échéance doit être postérieure à 2025, conformément au filtre du registre existant.");
        if (record.Progress < 0 || record.Progress > 1)
            throw new ArgumentException("Le taux d’avancement doit être compris entre 0 et 1.");
        if (record.Weight < 0 || record.Weight > 1)
            throw new ArgumentException("Le poids de l’action doit être compris entre 0 et 1.");
        if (decimal.Round(record.Progress, 6) != record.Progress ||
            decimal.Round(record.Weight, 6) != record.Weight)
            throw new ArgumentException("Le taux d’avancement et le poids sont limités à six décimales.");
        if (string.Equals(record.Founded, "Non", StringComparison.OrdinalIgnoreCase))
            throw new ArgumentException("Une action non fondée ne peut pas être ajoutée au registre courant.");
        return record;
    }

    private static void EnsureMaxLength(string value, int maximumLength, string label)
    {
        if (value != null && value.Length > maximumLength)
            throw new ArgumentException(label + " dépasse la longueur maximale de " + maximumLength + " caractères.");
    }

    private static object GetValue(Dictionary<string, object> values, string name)
    {
        object value;
        return values.TryGetValue(name, out value) ? value : null;
    }

    private static string GetString(Dictionary<string, object> values, string name)
    {
        object value = GetValue(values, name);
        return value == null ? string.Empty : Convert.ToString(value, CultureInfo.InvariantCulture).Trim();
    }

    private static int ParseId(object value)
    {
        int id;
        if (value == null || !int.TryParse(Convert.ToString(value, CultureInfo.InvariantCulture),
            NumberStyles.Integer, CultureInfo.InvariantCulture, out id) || id <= 0)
            throw new ArgumentException("L’identifiant de référence est invalide.");
        return id;
    }

    private static decimal ParseDecimal(object value, string label)
    {
        decimal result;
        if (value == null || !decimal.TryParse(Convert.ToString(value, CultureInfo.InvariantCulture),
            NumberStyles.AllowLeadingWhite | NumberStyles.AllowTrailingWhite |
            NumberStyles.AllowLeadingSign | NumberStyles.AllowDecimalPoint,
            CultureInfo.InvariantCulture, out result))
            throw new ArgumentException(label + " doit être un nombre valide.");
        return result;
    }

    private static DateTime ParseRequiredDate(object value, string label)
    {
        DateTime date;
        if (value == null || !DateTime.TryParseExact(Convert.ToString(value, CultureInfo.InvariantCulture),
            "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out date))
            throw new ArgumentException(label + " est obligatoire et doit être au format AAAA-MM-JJ.");
        return date;
    }

    private static DateTime? ParseOptionalDate(object value, string label)
    {
        if (value == null || string.IsNullOrWhiteSpace(Convert.ToString(value, CultureInfo.InvariantCulture)))
            return null;
        DateTime date;
        if (!DateTime.TryParseExact(Convert.ToString(value, CultureInfo.InvariantCulture),
            "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out date))
            throw new ArgumentException(label + " doit être au format AAAA-MM-JJ.");
        return date;
    }

    private static void WriteJson(HttpContext context, int statusCode, object value)
    {
        context.Response.StatusCode = statusCode;
        context.Response.Write(new JavaScriptSerializer { MaxJsonLength = int.MaxValue }.Serialize(value));
    }

    private sealed class DpmActionRecord
    {
        public string Entite;
        public int EcartId;
        public string Causes;
        public string Actions;
        public DateTime DueDate;
        public decimal Progress;
        public string Comments;
        public string Owner;
        public decimal Weight;
        public DateTime? CompletionDate;
        public string Review;
        public string Founded;
        public string EffectivenessCriteria;
        public string EfficiencyCriteria;
    }

    private sealed class DpmActionNotFoundException : Exception
    {
        public DpmActionNotFoundException(string message) : base(message) { }
    }

    private sealed class DpmAuthenticationException : Exception
    {
    }
}
