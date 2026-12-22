<%@ WebHandler Language="C#" Class="StakeholdersRegisterHandler" %>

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

public sealed class StakeholdersRegisterHandler : IHttpHandler, IRequiresSessionState
{
    private const int MaximumBodyLength = 65536;

    // Les actions d'une partie prenante sont repérées par ce marqueur dans Recorded_By
    // (même convention que la grille DevExpress d'origine : Recorded_By LIKE '%stake%').
    private const string ActionMarker = "%stake%";
    private const string ActionSuffix = "_STAKEHOLDER";

    // Colonnes éditables du registre (ordre = ordre SQL).
    private static readonly string[] StakeholderFields =
    {
        "Entite", "Stakeholder_Name", "Contact_", "Title", "Category_", "Role_", "Power_Influence_",
        "Interest_", "Needs_Wants", "Concerns", "Mode_of_Communication_", "Frequency_of_Communication", "Comments_and_Notes"
    };

    // Périmètre de visibilité : identique au SelectCommand d'origine (entité, description, portefeuille,
    // programme ou classification de projet correspondant à l'entité sélectionnée en session).
    // Une sous-requête d'Id évite les doublons créés par les jointures.
    private const string VisibleIdsSql = @"
SELECT p0.[Id]
FROM [dbo].[dpm_stakeholders_Register] p0
LEFT JOIN [dbo].[Entite_List] ent ON p0.[Entite] = ent.[Entite]
LEFT JOIN [dbo].[projects_classification_register] pcl ON p0.[Entite] = pcl.[Name]
WHERE p0.[Entite] LIKE @SelectedEntite
   OR Description_ LIKE @SelectedEntite
   OR Portfolio LIKE @SelectedEntite
   OR Program LIKE @SelectedEntite
   OR pcl.[Classification] LIKE @SelectedEntite";

    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "application/json";
        context.Response.ContentEncoding = Encoding.UTF8;
        context.Response.TrySkipIisCustomErrors = true;
        context.Response.SuppressFormsAuthenticationRedirect = true;
        context.Response.AppendHeader("X-Content-Type-Options", "nosniff");
        context.Response.Cache.SetCacheability(HttpCacheability.NoCache);
        context.Response.Cache.SetNoStore();

        try
        {
            string username = RequireAuthorizedUser(context);
            string action = context.Request.QueryString["action"] ?? String.Empty;
            if (String.Equals(context.Request.HttpMethod, "GET", StringComparison.OrdinalIgnoreCase))
            {
                if (action == "list")
                {
                    WriteJson(context, 200, new { success = true, data = GetStakeholders(context.Session) });
                    return;
                }
                if (action == "entities")
                {
                    WriteJson(context, 200, new { success = true, data = GetEntities() });
                    return;
                }
                if (action == "action-plan-list")
                {
                    int processId = ParseId(context.Request.QueryString["processId"]);
                    WriteJson(context, 200, new { success = true, data = GetActionPlanRecords(processId, context.Session) });
                    return;
                }
                WriteJson(context, 400, new { success = false, error = "Action GET inconnue." });
                return;
            }

            if (!String.Equals(context.Request.HttpMethod, "POST", StringComparison.OrdinalIgnoreCase))
            {
                context.Response.AppendHeader("Allow", "GET, POST");
                WriteJson(context, 405, new { success = false, error = "Méthode HTTP non autorisée." });
                return;
            }
            if (String.IsNullOrWhiteSpace(context.Request.ContentType) ||
                !context.Request.ContentType.StartsWith("application/json", StringComparison.OrdinalIgnoreCase))
            {
                WriteJson(context, 415, new { success = false, error = "Le type de contenu doit être application/json." });
                return;
            }

            Dictionary<string, object> body = ReadJsonBody(context);

            if (action == "stakeholder-insert")
            {
                int id = InsertStakeholder(ReadStakeholder(body), username);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "stakeholder-update")
            {
                int id = ParseId(GetValue(body, "Id"));
                UpdateStakeholder(id, ReadStakeholder(body), context.Session, username);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "stakeholder-delete")
            {
                DeleteStakeholder(ParseId(GetValue(body, "Id")), context.Session);
                WriteJson(context, 200, new { success = true });
                return;
            }
            if (action == "action-plan-insert")
            {
                int processId = ParseId(GetValue(body, "Ecart_Id"));
                int id = InsertActionPlan(processId, ReadActionPlan(body), context.Session, username);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "action-plan-update")
            {
                int id = ParseId(GetValue(body, "Id"));
                int processId = ParseId(GetValue(body, "Ecart_Id"));
                UpdateActionPlan(id, processId, ReadActionPlan(body), context.Session, username);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "action-plan-delete")
            {
                int id = ParseId(GetValue(body, "Id"));
                int processId = ParseId(GetValue(body, "Ecart_Id"));
                DeleteActionPlan(id, processId, context.Session);
                WriteJson(context, 200, new { success = true });
                return;
            }
            WriteJson(context, 400, new { success = false, error = "Action POST inconnue." });
        }
        catch (StakeholdersUnauthorizedException)
        {
            WriteJson(context, 401, new { success = false, error = "Votre session n’est pas reconnue par le service. Reconnectez-vous puis actualisez la page." });
        }
        catch (ArgumentException error)
        {
            WriteJson(context, 400, new { success = false, error = error.Message });
        }
        catch (StakeholdersNotFoundException error)
        {
            WriteJson(context, 404, new { success = false, error = error.Message });
        }
        catch (Exception error)
        {
            Trace.TraceError("dpm_stakeholders_Register.ashx failed: {0}", error);
            WriteJson(context, 500, new { success = false, error = "Une erreur serveur a empêché le traitement de la demande." });
        }
    }

    public bool IsReusable { get { return false; } }

    // ===== Connexions =====
    // Registre et plans d'action : tim17 (comme main_ds / detailgv). Liste des entités : depdb (comme SqlDataSource2).
    private static string GetConnectionString(string name)
    {
        ConnectionStringSettings settings = ConfigurationManager.ConnectionStrings[name];
        if (settings == null || String.IsNullOrWhiteSpace(settings.ConnectionString))
            throw new ConfigurationErrorsException("La connexion " + name + " n'est pas configurée.");
        return settings.ConnectionString;
    }

    private static string DataConnectionString { get { return GetConnectionString("tim17"); } }
    private static string EntityConnectionString { get { return GetConnectionString("depdb"); } }

    // ===== Authentification (même mécanisme que planification_smi.ashx) =====
    private static readonly string[] DefaultSessionUserKeys =
        { "UserName", "Username", "User", "Login", "LoginName", "user_name", "utilisateur" };

    private static string RequireAuthorizedUser(HttpContext context)
    {
        context.Response.SuppressFormsAuthenticationRedirect = true;
        string username = ResolveUserName(context);
        if (String.IsNullOrWhiteSpace(username))
        {
            Trace.TraceWarning("dpm_stakeholders_Register.ashx: utilisateur non reconnu. IsAuthenticated={0}; clés de session={1}",
                context.User != null && context.User.Identity != null && context.User.Identity.IsAuthenticated,
                DescribeSessionKeys(context.Session));
            throw new StakeholdersUnauthorizedException();
        }
        return username.Trim();
    }

    private static string ResolveUserName(HttpContext context)
    {
        if (context.User != null && context.User.Identity != null && context.User.Identity.IsAuthenticated &&
            !String.IsNullOrWhiteSpace(context.User.Identity.Name))
            return context.User.Identity.Name;

        HttpSessionState session = context.Session;
        if (session == null) return null;

        List<string> keys = new List<string>();
        string configured = ConfigurationManager.AppSettings["SmiSessionUserKey"];
        if (!String.IsNullOrWhiteSpace(configured))
            keys.AddRange(configured.Split(new[] { ',' }, StringSplitOptions.RemoveEmptyEntries));
        keys.AddRange(DefaultSessionUserKeys);

        foreach (string key in keys)
        {
            string value = session[key.Trim()] as string;
            if (!String.IsNullOrWhiteSpace(value)) return value;
        }
        return null;
    }

    private static string DescribeSessionKeys(HttpSessionState session)
    {
        if (session == null) return "(pas de session)";
        List<string> names = new List<string>();
        foreach (string key in session.Keys) names.Add(key);
        return names.Count == 0 ? "(session vide)" : String.Join(", ", names.ToArray());
    }

    // ===== Lecture =====
    private static List<Dictionary<string, object>> GetStakeholders(HttpSessionState session)
    {
        const string sql = @"
SELECT p.*,
       ISNULL(a.[ActionPlanCount], 0) AS [ActionPlanCount],
       ISNULL(a.[CompletedActionCount], 0) AS [CompletedActionCount],
       ISNULL(a.[InProgressActionCount], 0) AS [InProgressActionCount],
       ISNULL(a.[NotStartedActionCount], 0) AS [NotStartedActionCount],
       ISNULL(a.[OverdueActionCount], 0) AS [OverdueActionCount],
       ISNULL(a.[WeightedProgress], 0) AS [WeightedProgress],
       ISNULL(a.[TotalWeight], 0) AS [TotalWeight]
FROM [dbo].[dpm_stakeholders_Register] AS p
OUTER APPLY (
    SELECT COUNT(1) AS [ActionPlanCount],
           SUM(CASE WHEN ISNULL(x.[Taux_d_avancement], 0) >= 1 THEN 1 ELSE 0 END) AS [CompletedActionCount],
           SUM(CASE WHEN ISNULL(x.[Taux_d_avancement], 0) > 0 AND x.[Taux_d_avancement] < 1 THEN 1 ELSE 0 END) AS [InProgressActionCount],
           SUM(CASE WHEN ISNULL(x.[Taux_d_avancement], 0) <= 0 THEN 1 ELSE 0 END) AS [NotStartedActionCount],
           SUM(CASE WHEN ISNULL(x.[Taux_d_avancement], 0) < 1 AND x.[echeance] < GETDATE() THEN 1 ELSE 0 END) AS [OverdueActionCount],
           SUM(ISNULL(x.[Taux_d_avancement], 0) * ISNULL(x.[Action_Weight_], 1)) AS [WeightedProgress],
           SUM(ISNULL(x.[Action_Weight_], 1)) AS [TotalWeight]
    FROM [dbo].[Action_Plan_RDD_Resultats_des_audits] AS x
    WHERE x.[Ecart_Id] = p.[Id]
      AND x.[Recorded_By] LIKE N'%stake%'
) AS a
WHERE p.[Id] IN (" + VisibleIdsSql + @")
ORDER BY p.[Entite], p.[Stakeholder_Name], p.[Id];";

        List<Dictionary<string, object>> records = new List<Dictionary<string, object>>();
        using (SqlConnection connection = new SqlConnection(DataConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddSelectedEntity(command, session);
            connection.Open();
            using (SqlDataReader reader = command.ExecuteReader())
            {
                while (reader.Read()) records.Add(ReadRow(reader));
            }
        }
        return records;
    }

    private static List<string> GetEntities()
    {
        const string sql = "SELECT [Entite] FROM [dbo].[Entite_List] ORDER BY [id] DESC;";
        List<string> entities = new List<string>();
        HashSet<string> seen = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        using (SqlConnection connection = new SqlConnection(EntityConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            connection.Open();
            using (SqlDataReader reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    if (reader.IsDBNull(0)) continue;
                    string name = Convert.ToString(reader.GetValue(0), CultureInfo.InvariantCulture).Trim();
                    if (name.Length > 0 && seen.Add(name)) entities.Add(name);
                }
            }
        }
        return entities;
    }

    private static List<Dictionary<string, object>> GetActionPlanRecords(int processId, HttpSessionState session)
    {
        const string sql = @"
SELECT [Id], [Entite], [Ecart_Id], [Causes], [Actions], [echeance], [Taux_d_avancement], [Commentaires],
       [Responsable], [Action_Weight_], [Completion_date], [Revue], [Fondee],
       [Criteres_Effectivite], [Criteres_Effecacite], [Recorded_By], [Recorded_Date]
FROM [dbo].[Action_Plan_RDD_Resultats_des_audits]
WHERE [Ecart_Id] = @Ecart_Id
  AND [Recorded_By] LIKE @RecordMarker
ORDER BY CASE WHEN [echeance] IS NULL THEN 1 ELSE 0 END, [echeance], [Id];";

        List<Dictionary<string, object>> records = new List<Dictionary<string, object>>();
        using (SqlConnection connection = new SqlConnection(DataConnectionString))
        {
            connection.Open();
            EnsureStakeholderAccessible(connection, processId, session);
            using (SqlCommand command = new SqlCommand(sql, connection))
            {
                command.Parameters.Add("@Ecart_Id", SqlDbType.Int).Value = processId;
                AddTextParameter(command, "@RecordMarker", ActionMarker);
                using (SqlDataReader reader = command.ExecuteReader())
                {
                    while (reader.Read()) records.Add(ReadRow(reader));
                }
            }
        }
        return records;
    }

    // ===== Parties prenantes : CRUD =====
    private static int InsertStakeholder(Dictionary<string, string> record, string username)
    {
        string columns = "[" + String.Join("], [", StakeholderFields) + "], [Recorded_By], [Recorded_Date]";
        string values = "@" + String.Join(", @", StakeholderFields) + ", @Recorded_By, GETDATE()";
        string sql = "INSERT INTO [dbo].[dpm_stakeholders_Register] (" + columns + ") VALUES (" + values + "); SELECT CAST(SCOPE_IDENTITY() AS int);";
        using (SqlConnection connection = new SqlConnection(DataConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            foreach (string field in StakeholderFields)
                AddTextParameter(command, "@" + field, record[field]);
            AddTextParameter(command, "@Recorded_By", username);
            connection.Open();
            return Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture);
        }
    }

    private static void UpdateStakeholder(int id, Dictionary<string, string> record, HttpSessionState session, string username)
    {
        List<string> assignments = new List<string>();
        foreach (string field in StakeholderFields)
            assignments.Add("[" + field + "] = @" + field);
        string sql = "UPDATE [dbo].[dpm_stakeholders_Register] SET " + String.Join(", ", assignments.ToArray()) +
                     ", [Recorded_By] = @Recorded_By, [Recorded_Date] = GETDATE() WHERE [Id] = @Id;";
        using (SqlConnection connection = new SqlConnection(DataConnectionString))
        {
            connection.Open();
            EnsureStakeholderAccessible(connection, id, session);
            using (SqlCommand command = new SqlCommand(sql, connection))
            {
                foreach (string field in StakeholderFields)
                    AddTextParameter(command, "@" + field, record[field]);
                AddTextParameter(command, "@Recorded_By", username);
                command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                if (command.ExecuteNonQuery() != 1)
                    throw new StakeholdersNotFoundException("La partie prenante demandée est introuvable.");
            }
        }
    }

    private static void DeleteStakeholder(int id, HttpSessionState session)
    {
        const string countSql = @"
SELECT COUNT(1) FROM [dbo].[Action_Plan_RDD_Resultats_des_audits]
WHERE [Ecart_Id] = @Id AND [Recorded_By] LIKE @RecordMarker;";
        const string deleteSql = "DELETE FROM [dbo].[dpm_stakeholders_Register] WHERE [Id] = @Id;";
        using (SqlConnection connection = new SqlConnection(DataConnectionString))
        {
            connection.Open();
            EnsureStakeholderAccessible(connection, id, session);
            using (SqlCommand count = new SqlCommand(countSql, connection))
            {
                count.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                AddTextParameter(count, "@RecordMarker", ActionMarker);
                if (Convert.ToInt32(count.ExecuteScalar(), CultureInfo.InvariantCulture) > 0)
                    throw new ArgumentException("Cette partie prenante possède encore des actions. Supprimez d’abord son plan d’action.");
            }
            using (SqlCommand command = new SqlCommand(deleteSql, connection))
            {
                command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                if (command.ExecuteNonQuery() != 1)
                    throw new StakeholdersNotFoundException("La partie prenante demandée est introuvable.");
            }
        }
    }

    private static Dictionary<string, string> ReadStakeholder(Dictionary<string, object> values)
    {
        Dictionary<string, string> record = new Dictionary<string, string>();
        foreach (string field in StakeholderFields)
            record[field] = GetString(values, field);
        if (String.IsNullOrWhiteSpace(record["Entite"]))
            throw new ArgumentException("L’entité est obligatoire.");
        if (String.IsNullOrWhiteSpace(record["Stakeholder_Name"]))
            throw new ArgumentException("Le nom de la partie prenante est obligatoire.");
        return record;
    }

    // ===== Plans d'action : CRUD =====
    private static int InsertActionPlan(int processId, ActionPlanRecord record, HttpSessionState session, string username)
    {
        const string sql = @"
INSERT INTO [dbo].[Action_Plan_RDD_Resultats_des_audits]
    ([Entite], [Ecart_Id], [Causes], [Actions], [echeance], [Taux_d_avancement], [Commentaires],
     [Recorded_By], [Recorded_Date], [Responsable], [Action_Weight_], [Completion_date], [Revue], [Fondee],
     [Criteres_Effectivite], [Criteres_Effecacite])
VALUES
    (@Entite, @Ecart_Id, @Causes, @Actions, @echeance, @Taux_d_avancement, @Commentaires,
     @Recorded_By, GETDATE(), @Responsable, @Action_Weight_, @Completion_date, @Revue, @Fondee,
     @Criteres_Effectivite, @Criteres_Effecacite);
SELECT CAST(SCOPE_IDENTITY() AS int);";
        using (SqlConnection connection = new SqlConnection(DataConnectionString))
        {
            connection.Open();
            record.Entite = EnsureStakeholderAccessible(connection, processId, session);
            using (SqlCommand command = new SqlCommand(sql, connection))
            {
                AddActionPlanParameters(command, record);
                command.Parameters.Add("@Ecart_Id", SqlDbType.Int).Value = processId;
                AddTextParameter(command, "@Recorded_By", username + ActionSuffix);
                return Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture);
            }
        }
    }

    private static void UpdateActionPlan(int id, int processId, ActionPlanRecord record, HttpSessionState session, string username)
    {
        const string sql = @"
UPDATE [dbo].[Action_Plan_RDD_Resultats_des_audits]
SET [Entite] = @Entite, [Causes] = @Causes, [Actions] = @Actions, [echeance] = @echeance,
    [Taux_d_avancement] = @Taux_d_avancement, [Commentaires] = @Commentaires,
    [Recorded_By] = @Recorded_By, [Recorded_Date] = GETDATE(), [Responsable] = @Responsable,
    [Action_Weight_] = @Action_Weight_, [Completion_date] = @Completion_date, [Revue] = @Revue,
    [Fondee] = @Fondee, [Criteres_Effectivite] = @Criteres_Effectivite, [Criteres_Effecacite] = @Criteres_Effecacite
WHERE [Id] = @Id AND [Ecart_Id] = @Ecart_Id AND [Recorded_By] LIKE @RecordMarker;";
        using (SqlConnection connection = new SqlConnection(DataConnectionString))
        {
            connection.Open();
            record.Entite = EnsureStakeholderAccessible(connection, processId, session);
            EnsureActionAccessible(connection, id, processId);
            using (SqlCommand command = new SqlCommand(sql, connection))
            {
                AddActionPlanParameters(command, record);
                command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                command.Parameters.Add("@Ecart_Id", SqlDbType.Int).Value = processId;
                AddTextParameter(command, "@RecordMarker", ActionMarker);
                AddTextParameter(command, "@Recorded_By", username + ActionSuffix);
                if (command.ExecuteNonQuery() != 1)
                    throw new StakeholdersNotFoundException("L’action demandée est introuvable.");
            }
        }
    }

    private static void DeleteActionPlan(int id, int processId, HttpSessionState session)
    {
        const string sql = @"
DELETE FROM [dbo].[Action_Plan_RDD_Resultats_des_audits]
WHERE [Id] = @Id AND [Ecart_Id] = @Ecart_Id AND [Recorded_By] LIKE @RecordMarker;";
        using (SqlConnection connection = new SqlConnection(DataConnectionString))
        {
            connection.Open();
            EnsureStakeholderAccessible(connection, processId, session);
            EnsureActionAccessible(connection, id, processId);
            using (SqlCommand command = new SqlCommand(sql, connection))
            {
                command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                command.Parameters.Add("@Ecart_Id", SqlDbType.Int).Value = processId;
                AddTextParameter(command, "@RecordMarker", ActionMarker);
                if (command.ExecuteNonQuery() != 1)
                    throw new StakeholdersNotFoundException("L’action demandée est introuvable.");
            }
        }
    }

    // Retourne l'entité de la partie prenante si elle est visible pour la session.
    private static string EnsureStakeholderAccessible(SqlConnection connection, int id, HttpSessionState session)
    {
        const string sql = @"
SELECT p.[Entite]
FROM [dbo].[dpm_stakeholders_Register] p
WHERE p.[Id] = @Id AND p.[Id] IN (" + VisibleIdsSql + ");";
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            AddSelectedEntity(command, session);
            object value = command.ExecuteScalar();
            if (value == null)
                throw new StakeholdersNotFoundException("La partie prenante demandée est introuvable ou n’est pas accessible.");
            return value == DBNull.Value ? String.Empty : Convert.ToString(value, CultureInfo.InvariantCulture);
        }
    }

    private static void EnsureActionAccessible(SqlConnection connection, int id, int processId)
    {
        const string sql = @"
SELECT COUNT(1)
FROM [dbo].[Action_Plan_RDD_Resultats_des_audits]
WHERE [Id] = @Id AND [Ecart_Id] = @Ecart_Id AND [Recorded_By] LIKE @RecordMarker;";
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            command.Parameters.Add("@Ecart_Id", SqlDbType.Int).Value = processId;
            AddTextParameter(command, "@RecordMarker", ActionMarker);
            if (Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture) != 1)
                throw new StakeholdersNotFoundException("L’action demandée est introuvable.");
        }
    }

    // ===== Utilitaires =====
    private static void AddSelectedEntity(SqlCommand command, HttpSessionState session)
    {
        string entity = session == null ? null : Convert.ToString(session["SelectedEntite"], CultureInfo.InvariantCulture);
        if (String.IsNullOrWhiteSpace(entity)) entity = "%%";
        AddTextParameter(command, "@SelectedEntite", entity);
    }

    private static void AddActionPlanParameters(SqlCommand command, ActionPlanRecord record)
    {
        AddTextParameter(command, "@Entite", record.Entite);
        AddTextParameter(command, "@Causes", record.Causes);
        AddTextParameter(command, "@Actions", record.Actions);
        AddNullableDateParameter(command, "@echeance", record.DueDate);
        AddDecimalParameter(command, "@Taux_d_avancement", record.Progress);
        AddTextParameter(command, "@Commentaires", record.Comments);
        AddTextParameter(command, "@Responsable", record.Responsable);
        AddDecimalParameter(command, "@Action_Weight_", record.Weight);
        AddNullableDateParameter(command, "@Completion_date", record.CompletionDate);
        AddTextParameter(command, "@Revue", record.Review);
        AddTextParameter(command, "@Fondee", record.Founded);
        AddTextParameter(command, "@Criteres_Effectivite", record.EffectivenessCriteria);
        AddTextParameter(command, "@Criteres_Effecacite", record.EfficiencyCriteria);
    }

    private static ActionPlanRecord ReadActionPlan(Dictionary<string, object> values)
    {
        ActionPlanRecord record = new ActionPlanRecord
        {
            Causes = GetString(values, "Causes"),
            Actions = GetString(values, "Actions"),
            Responsable = GetString(values, "Responsable"),
            Comments = GetString(values, "Commentaires"),
            Review = GetString(values, "Revue"),
            Founded = GetString(values, "Fondee"),
            EffectivenessCriteria = GetString(values, "Criteres_Effectivite"),
            EfficiencyCriteria = GetString(values, "Criteres_Effecacite"),
            DueDate = ParseOptionalDate(GetValue(values, "echeance"), "Échéance"),
            CompletionDate = ParseOptionalDate(GetValue(values, "Completion_date"), "Date d’achèvement"),
            Progress = ParseActionDecimal(GetValue(values, "Taux_d_avancement"), "Taux d’avancement"),
            Weight = ParseActionDecimal(GetValue(values, "Action_Weight_"), "Poids de l’action")
        };
        if (String.IsNullOrWhiteSpace(record.Actions))
            throw new ArgumentException("La description de l’action est obligatoire.");
        if (record.Progress < 0 || record.Progress > 1)
            throw new ArgumentException("Le taux d’avancement doit être compris entre 0 et 1.");
        if (record.Weight < 0 || record.Weight > 1)
            throw new ArgumentException("Le poids de l’action doit être compris entre 0 et 1.");
        return record;
    }

    private static Dictionary<string, object> ReadRow(SqlDataReader reader)
    {
        Dictionary<string, object> row = new Dictionary<string, object>();
        for (int i = 0; i < reader.FieldCount; i++)
        {
            object value = reader.IsDBNull(i) ? null : reader.GetValue(i);
            row[reader.GetName(i)] = value is DateTime
                ? (object)((DateTime)value).ToString("yyyy-MM-ddTHH:mm:ss", CultureInfo.InvariantCulture)
                : value;
        }
        return row;
    }

    private static void AddNullableDateParameter(SqlCommand command, string name, DateTime? value)
    {
        command.Parameters.Add(name, SqlDbType.DateTime).Value = value.HasValue ? (object)value.Value : DBNull.Value;
    }

    private static void AddDecimalParameter(SqlCommand command, string name, decimal value)
    {
        SqlParameter parameter = command.Parameters.Add(name, SqlDbType.Decimal);
        parameter.Precision = 18;
        parameter.Scale = 4;
        parameter.Value = value;
    }

    private static void AddTextParameter(SqlCommand command, string name, string value)
    {
        int size = Math.Max(1, value == null ? 0 : value.Length);
        if (size > 4000) size = -1;
        command.Parameters.Add(name, SqlDbType.NVarChar, size).Value = (object)value ?? DBNull.Value;
    }

    private static Dictionary<string, object> ReadJsonBody(HttpContext context)
    {
        if (context.Request.ContentLength > MaximumBodyLength)
            throw new ArgumentException("La demande dépasse la taille maximale autorisée.");
        string json;
        using (StreamReader reader = new StreamReader(context.Request.InputStream, Encoding.UTF8))
            json = reader.ReadToEnd();
        if (String.IsNullOrWhiteSpace(json) || json.Length > MaximumBodyLength)
            throw new ArgumentException("Le corps JSON est vide ou dépasse la taille maximale autorisée.");
        JavaScriptSerializer serializer = new JavaScriptSerializer { MaxJsonLength = MaximumBodyLength };
        Dictionary<string, object> values = serializer.Deserialize<Dictionary<string, object>>(json);
        if (values == null)
            throw new ArgumentException("Le corps JSON est invalide.");
        return values;
    }

    private static object GetValue(Dictionary<string, object> values, string name)
    {
        object value;
        return values != null && values.TryGetValue(name, out value) ? value : null;
    }

    private static string GetString(Dictionary<string, object> values, string name)
    {
        object value = GetValue(values, name);
        return value == null ? String.Empty : Convert.ToString(value, CultureInfo.InvariantCulture).Trim();
    }

    private static DateTime? ParseOptionalDate(object value, string label)
    {
        if (value == null || String.IsNullOrWhiteSpace(Convert.ToString(value, CultureInfo.InvariantCulture)))
            return null;
        DateTime date;
        string text = Convert.ToString(value, CultureInfo.InvariantCulture);
        if (!DateTime.TryParseExact(text, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out date))
            throw new ArgumentException(label + " doit être une date valide.");
        return date;
    }

    private static decimal ParseActionDecimal(object value, string label)
    {
        decimal number;
        if (value == null || !Decimal.TryParse(Convert.ToString(value, CultureInfo.InvariantCulture), NumberStyles.Number, CultureInfo.InvariantCulture, out number))
            throw new ArgumentException(label + " doit être un nombre valide.");
        return number;
    }

    private static int ParseId(object value)
    {
        int id;
        if (value == null || !Int32.TryParse(Convert.ToString(value, CultureInfo.InvariantCulture), NumberStyles.Integer, CultureInfo.InvariantCulture, out id) || id <= 0)
            throw new ArgumentException("L’identifiant est invalide.");
        return id;
    }

    private static void WriteJson(HttpContext context, int statusCode, object value)
    {
        context.Response.StatusCode = statusCode;
        JavaScriptSerializer serializer = new JavaScriptSerializer { MaxJsonLength = 4194304 };
        context.Response.Write(serializer.Serialize(value));
    }

    private sealed class ActionPlanRecord
    {
        public string Entite;
        public string Causes;
        public string Actions;
        public string Responsable;
        public string Comments;
        public string Review;
        public string Founded;
        public string EffectivenessCriteria;
        public string EfficiencyCriteria;
        public DateTime? DueDate;
        public DateTime? CompletionDate;
        public decimal Progress;
        public decimal Weight;
    }

    private sealed class StakeholdersNotFoundException : Exception
    {
        public StakeholdersNotFoundException(string message) : base(message) { }
    }

    private sealed class StakeholdersUnauthorizedException : Exception
    {
    }
}
