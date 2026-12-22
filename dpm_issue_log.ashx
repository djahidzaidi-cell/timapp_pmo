<%@ WebHandler Language="C#" Class="DpmIssueLogHandler" %>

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

public sealed class DpmIssueLogHandler : IHttpHandler, IRequiresSessionState
{
    private const int MaximumBodyLength = 65536;
    private const string IssueTable = "[DB_A65362_qcdb].[dbo].[issue_log]";
    private const string ActionTable = "[dbo].[Action_Plan_RDD_Resultats_des_audits]";

    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "application/json";
        context.Response.ContentEncoding = Encoding.UTF8;
        context.Response.TrySkipIisCustomErrors = true;
        context.Response.SuppressFormsAuthenticationRedirect = true;
        context.Response.Headers.Add("X-Content-Type-Options", "nosniff");
        context.Response.Cache.SetCacheability(HttpCacheability.NoCache);
        context.Response.Cache.SetNoStore();

        try
        {
            string username = RequireAuthenticatedUser(context);
            string selectedEntite = GetSelectedEntite(context);
            string action = context.Request.QueryString["action"] ?? string.Empty;

            if (string.Equals(context.Request.HttpMethod, "GET", StringComparison.OrdinalIgnoreCase))
            {
                if (action == "list")
                {
                    WriteJson(context, 200, new
                    {
                        success = true,
                        selectedEntite = selectedEntite,
                        entities = GetEntities(selectedEntite),
                        data = GetIssues(selectedEntite)
                    });
                    return;
                }

                if (action == "actions")
                {
                    int issueId = ParseId(context.Request.QueryString["id"], "Le problème");
                    EnsureIssueInScope(issueId, selectedEntite);
                    WriteJson(context, 200, new
                    {
                        success = true,
                        issueId = issueId,
                        data = GetActions(issueId, selectedEntite)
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
                IssueLogRecord record = ReadIssueRecord(body);
                EnsureEntityInScope(record.Entity, selectedEntite);
                int id = InsertIssue(record);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "update")
            {
                int id = ParseId(GetValue(body, "Id"), "Le problème");
                IssueLogRecord record = ReadIssueRecord(body);
                EnsureIssueInScope(id, selectedEntite);
                EnsureEntityInScope(record.Entity, selectedEntite);
                UpdateIssue(id, record, selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "delete")
            {
                int id = ParseId(GetValue(body, "Id"), "Le problème");
                DeleteIssue(id, selectedEntite);
                WriteJson(context, 200, new { success = true });
                return;
            }
            if (action == "action_insert")
            {
                int issueId = ParseId(GetValue(body, "Ecart_Id"), "Le problème");
                DpmIssueActionRecord record = ReadActionRecord(body, issueId);
                int id = InsertAction(record, username, selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "action_update")
            {
                int issueId = ParseId(GetValue(body, "Ecart_Id"), "Le problème");
                int id = ParseId(GetValue(body, "Id"), "L’action");
                EnsureIssueInScope(issueId, selectedEntite);
                EnsureManagedActionInScope(id, issueId, selectedEntite);
                string entity = GetIssueEntity(issueId, selectedEntite);
                DpmIssueActionRecord record = ReadActionRecord(body, issueId);
                UpdateAction(id, record, entity, selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "action_delete")
            {
                int issueId = ParseId(GetValue(body, "Ecart_Id"), "Le problème");
                int id = ParseId(GetValue(body, "Id"), "L’action");
                EnsureIssueInScope(issueId, selectedEntite);
                EnsureManagedActionInScope(id, issueId, selectedEntite);
                DeleteAction(id, issueId, selectedEntite);
                WriteJson(context, 200, new { success = true });
                return;
            }

            WriteJson(context, 400, new { success = false, error = "Action POST inconnue." });
        }
        catch (ArgumentException error)
        {
            WriteJson(context, 400, new { success = false, error = error.Message });
        }
        catch (DpmIssueAuthenticationException)
        {
            WriteJson(context, 401, new { success = false, error = "Votre session n’est pas reconnue par le service DPM. Reconnectez-vous puis actualisez la page." });
        }
        catch (DpmIssueNotFoundException error)
        {
            WriteJson(context, 404, new { success = false, error = error.Message });
        }
        catch (DpmIssueConflictException error)
        {
            WriteJson(context, 409, new { success = false, error = error.Message });
        }
        catch (Exception error)
        {
            Trace.TraceError("dpm_issue_log.ashx failed: {0}", error);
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
            throw new DpmIssueAuthenticationException();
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

    private static List<Dictionary<string, object>> GetIssues(string selectedEntite)
    {
        string sql = @"
WITH action_totals AS (
    SELECT a.[Ecart_Id],
           COUNT(1) AS [Total_Actions],
           SUM(CASE WHEN ISNULL(a.[Taux_d_avancement], 0) >= 1 THEN 1 ELSE 0 END) AS [Completed_Actions],
           SUM(CASE WHEN ISNULL(a.[Taux_d_avancement], 0) < 1
                         AND a.[echeance] < GETDATE() THEN 1 ELSE 0 END) AS [Overdue_Actions],
           SUM(CASE WHEN ISNULL(a.[Taux_d_avancement], 0) <= 0 THEN 1 ELSE 0 END) AS [NotStarted_Actions],
           SUM(ISNULL(a.[Action_Weight_], 0)) AS [Total_Weight],
           SUM(ISNULL(a.[Action_Weight_], 0) * ISNULL(a.[Taux_d_avancement], 0)) AS [Weighted_Completed_Weight],
           COUNT(DISTINCT NULLIF(a.[Responsable], N'')) AS [Responsible_Count],
           MAX(a.[echeance]) AS [Action_TargetDate],
           MAX(a.[Recorded_Date]) AS [Date_Update]
    FROM " + ActionTable + @" AS a
    WHERE a.[Recorded_By] LIKE N'%issu%'
      AND a.[Recorded_By] NOT LIKE N'%pmbok%'
    GROUP BY a.[Ecart_Id]
)
SELECT i.[Id], i.[Entite], i.[Issue_type], i.[Who_raised_the_issue_], i.[when_],
       i.[Description_], i.[Priority_], i.[Who_is_assigned_to_the_issue],
       i.[Target_resolution_date], i.[Status_], i.[Final_solution],
       ISNULL(t.[Total_Actions], 0) AS [Total_Actions],
       ISNULL(t.[Completed_Actions], 0) AS [Completed_Actions],
       ISNULL(t.[Overdue_Actions], 0) AS [Overdue_Actions],
       ISNULL(t.[NotStarted_Actions], 0) AS [NotStarted_Actions],
       ISNULL(t.[Total_Weight], 0) AS [Total_Weight],
       ISNULL(t.[Weighted_Completed_Weight], 0) AS [Weighted_Completed_Weight],
       CASE WHEN ISNULL(t.[Total_Weight], 0) > 0
            THEN t.[Weighted_Completed_Weight] / NULLIF(t.[Total_Weight], 0)
            ELSE NULL END AS [Weighted_Progress],
       ISNULL(t.[Responsible_Count], 0) AS [Responsible_Count],
       t.[Action_TargetDate], t.[Date_Update]
FROM " + IssueTable + @" AS i
LEFT JOIN action_totals AS t ON t.[Ecart_Id] = i.[Id]
WHERE " + BuildEntityScope("i") + @"
ORDER BY i.[Entite], i.[Target_resolution_date], i.[Id];";

        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddTextParameter(command, "@SelectedEntite", selectedEntite, 255);
            connection.Open();
            return ReadRows(command);
        }
    }

    private static List<string> GetEntities(string selectedEntite)
    {
        string sql = @"
SELECT DISTINCT scoped.[EntityName]
FROM (
    SELECT ent.[Entite] AS [EntityName]
    FROM [dbo].[Entite_List] AS ent
    WHERE ent.[Entite] LIKE @SelectedEntite
       OR ent.[Description_] LIKE @SelectedEntite
       OR ent.[Portfolio] LIKE @SelectedEntite
       OR ent.[Program] LIKE @SelectedEntite
    UNION ALL
    SELECT pcl.[Name]
    FROM [dbo].[projects_classification_register] AS pcl
    WHERE pcl.[Name] LIKE @SelectedEntite
       OR pcl.[Classification] LIKE @SelectedEntite
    UNION ALL
    SELECT i.[Entite]
    FROM " + IssueTable + @" AS i
    WHERE " + BuildEntityScope("i") + @"
) AS scoped
WHERE scoped.[EntityName] IS NOT NULL AND scoped.[EntityName] <> N''
ORDER BY scoped.[EntityName];";

        List<string> entities = new List<string>();
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddTextParameter(command, "@SelectedEntite", selectedEntite, 255);
            connection.Open();
            using (SqlDataReader reader = command.ExecuteReader())
                while (reader.Read())
                    entities.Add(reader.GetString(0));
        }
        return entities;
    }

    private static List<Dictionary<string, object>> GetActions(int issueId, string selectedEntite)
    {
        string sql = @"
SELECT a.[Id], a.[Entite], a.[Ecart_Id], a.[Causes], a.[Actions], a.[echeance],
       a.[Taux_d_avancement], a.[Commentaires], a.[Recorded_By], a.[Recorded_Date],
       a.[Responsable], a.[Action_Weight_], a.[Completion_date], a.[Revue], a.[Fondee],
       a.[Criteres_Effectivite], a.[Criteres_Effecacite],
       CASE WHEN CHARINDEX(N'DPM_ISSUE_REGISTER_', a.[Recorded_By]) > 0 THEN CAST(1 AS bit) ELSE CAST(0 AS bit) END AS [CanEdit]
FROM " + ActionTable + @" AS a
WHERE a.[Ecart_Id] = @IssueId
  AND a.[Recorded_By] LIKE N'%issu%'
  AND a.[Recorded_By] NOT LIKE N'%pmbok%'
  AND " + BuildEntityScope("a") + @"
ORDER BY a.[echeance], a.[Id];";

        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@IssueId", SqlDbType.Int).Value = issueId;
            AddTextParameter(command, "@SelectedEntite", selectedEntite, 255);
            connection.Open();
            return ReadRows(command);
        }
    }

    private static int InsertIssue(IssueLogRecord record)
    {
        const string sql = @"
INSERT INTO " + IssueTable + @"
    ([Issue_type], [Who_raised_the_issue_], [when_], [Description_], [Priority_],
     [Who_is_assigned_to_the_issue], [Target_resolution_date], [Status_], [Final_solution], [Entite])
VALUES
    (@Issue_type, @Who_raised_the_issue_, @when_, @Description_, @Priority_,
     @Who_is_assigned_to_the_issue, @Target_resolution_date, @Status_, @Final_solution, @Entite);
SELECT CAST(SCOPE_IDENTITY() AS int);";

        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddIssueParameters(command, record);
            connection.Open();
            return Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture);
        }
    }

    private static void UpdateIssue(int id, IssueLogRecord record, string selectedEntite)
    {
        string sql = @"
UPDATE i
SET [Issue_type] = @Issue_type, [Who_raised_the_issue_] = @Who_raised_the_issue_,
    [when_] = @when_, [Description_] = @Description_, [Priority_] = @Priority_,
    [Who_is_assigned_to_the_issue] = @Who_is_assigned_to_the_issue,
    [Target_resolution_date] = @Target_resolution_date, [Status_] = @Status_,
    [Final_solution] = @Final_solution, [Entite] = @Entite
FROM " + IssueTable + @" AS i
WHERE i.[Id] = @Id AND " + BuildEntityScope("i") + @";
IF @@ROWCOUNT = 0
    SELECT 0;
ELSE
BEGIN
    UPDATE a
    SET a.[Entite] = @Entite
    FROM " + ActionTable + @" AS a
    WHERE a.[Ecart_Id] = @Id
      AND CHARINDEX(N'DPM_ISSUE_REGISTER_', a.[Recorded_By]) > 0;
    SELECT 1;
END;";

        using (SqlConnection connection = new SqlConnection(ConnectionString))
        {
            connection.Open();
            using (SqlTransaction transaction = connection.BeginTransaction())
            using (SqlCommand command = new SqlCommand(sql, connection, transaction))
            {
                AddIssueParameters(command, record);
                command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                AddTextParameter(command, "@SelectedEntite", selectedEntite, 255);
                int updated = Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture);
                if (updated != 1)
                {
                    transaction.Rollback();
                    throw new DpmIssueNotFoundException("Le problème demandé est introuvable dans le périmètre courant.");
                }
                transaction.Commit();
            }
        }
    }

    private static void DeleteIssue(int id, string selectedEntite)
    {
        string sql = @"
SET XACT_ABORT ON;
BEGIN TRANSACTION;
DECLARE @Result int;
IF NOT EXISTS (
    SELECT 1 FROM " + IssueTable + @" AS i WITH (UPDLOCK, HOLDLOCK)
    WHERE i.[Id] = @Id AND " + BuildEntityScope("i") + @"
)
    SET @Result = -1;
ELSE IF EXISTS (
    SELECT 1 FROM " + ActionTable + @" AS a WITH (UPDLOCK, HOLDLOCK)
    WHERE a.[Ecart_Id] = @Id
      AND a.[Recorded_By] LIKE N'%issu%'
      AND a.[Recorded_By] NOT LIKE N'%pmbok%'
)
    SET @Result = 0;
ELSE
BEGIN
    DELETE FROM " + IssueTable + @" WHERE [Id] = @Id;
    SET @Result = 1;
END;
COMMIT TRANSACTION;
SELECT @Result;";

        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            AddTextParameter(command, "@SelectedEntite", selectedEntite, 255);
            connection.Open();
            int result = Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture);
            if (result < 0)
                throw new DpmIssueNotFoundException("Le problème demandé est introuvable dans le périmètre courant.");
            if (result == 0)
                throw new DpmIssueConflictException("Ce problème possède encore des actions partagées. Supprimez d’abord ses actions avant de supprimer le problème.");
        }
    }

    private static int InsertAction(DpmIssueActionRecord record, string username, string selectedEntite)
    {
        string issueScopeSql = "SELECT i.[Entite] FROM " + IssueTable +
            " AS i WITH (UPDLOCK, HOLDLOCK) WHERE i.[Id] = @Id AND " + BuildEntityScope("i") + ";";
        const string sql = @"
INSERT INTO " + ActionTable + @"
    ([Entite], [Ecart_Id], [Causes], [Actions], [echeance], [Taux_d_avancement],
     [Commentaires], [Recorded_By], [Recorded_Date], [Responsable], [Action_Weight_],
     [Completion_date], [Revue], [Fondee], [Criteres_Effectivite], [Criteres_Effecacite])
VALUES
    (@Entite, @Ecart_Id, @Causes, @Actions, @echeance, @Taux_d_avancement,
     @Commentaires, @Recorded_By, GETDATE(), @Responsable, @Action_Weight_,
     @Completion_date, @Revue, @Fondee, @Criteres_Effectivite, @Criteres_Effecacite);
SELECT CAST(SCOPE_IDENTITY() AS int);";

        using (SqlConnection connection = new SqlConnection(ConnectionString))
        {
            connection.Open();
            using (SqlTransaction transaction = connection.BeginTransaction())
            {
                string entity;
                using (SqlCommand issueCommand = new SqlCommand(issueScopeSql, connection, transaction))
                {
                    issueCommand.Parameters.Add("@Id", SqlDbType.Int).Value = record.IssueId;
                    AddTextParameter(issueCommand, "@SelectedEntite", selectedEntite, 255);
                    object value = issueCommand.ExecuteScalar();
                    if (value == null || value == DBNull.Value)
                    {
                        transaction.Rollback();
                        throw new DpmIssueNotFoundException("Le problème demandé est introuvable dans le périmètre courant.");
                    }
                    entity = Convert.ToString(value, CultureInfo.InvariantCulture);
                }

                int id;
                using (SqlCommand command = new SqlCommand(sql, connection, transaction))
                {
                    AddActionParameters(command, record, entity);
                    AddTextParameter(command, "@Recorded_By", username + "_DPM_ISSUE_REGISTER_" + record.IssueId.ToString(CultureInfo.InvariantCulture), 255);
                    id = Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture);
                }
                transaction.Commit();
                return id;
            }
        }
    }

    private static void UpdateAction(int id, DpmIssueActionRecord record, string entity, string selectedEntite)
    {
        string sql = @"
UPDATE a
SET [Entite] = @Entite, [Causes] = @Causes, [Actions] = @Actions, [echeance] = @echeance,
    [Taux_d_avancement] = @Taux_d_avancement, [Commentaires] = @Commentaires,
    [Recorded_Date] = GETDATE(), [Responsable] = @Responsable, [Action_Weight_] = @Action_Weight_,
    [Completion_date] = @Completion_date, [Revue] = @Revue, [Fondee] = @Fondee,
    [Criteres_Effectivite] = @Criteres_Effectivite, [Criteres_Effecacite] = @Criteres_Effecacite
FROM " + ActionTable + @" AS a
WHERE a.[Id] = @Id AND a.[Ecart_Id] = @Ecart_Id
  AND CHARINDEX(N'DPM_ISSUE_REGISTER_', a.[Recorded_By]) > 0
  AND " + BuildEntityScope("a") + ";";

        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddActionParameters(command, record, entity);
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            AddTextParameter(command, "@SelectedEntite", selectedEntite, 255);
            connection.Open();
            if (command.ExecuteNonQuery() != 1)
                throw new DpmIssueNotFoundException("L’action demandée est introuvable dans le périmètre courant.");
        }
    }

    private static void DeleteAction(int id, int issueId, string selectedEntite)
    {
        string sql = @"
DELETE a
FROM " + ActionTable + @" AS a
WHERE a.[Id] = @Id AND a.[Ecart_Id] = @IssueId
  AND CHARINDEX(N'DPM_ISSUE_REGISTER_', a.[Recorded_By]) > 0
  AND " + BuildEntityScope("a") + ";";

        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            command.Parameters.Add("@IssueId", SqlDbType.Int).Value = issueId;
            AddTextParameter(command, "@SelectedEntite", selectedEntite, 255);
            connection.Open();
            if (command.ExecuteNonQuery() != 1)
                throw new DpmIssueNotFoundException("L’action demandée est introuvable dans le périmètre courant.");
        }
    }

    private static void EnsureManagedActionInScope(int id, int issueId, string selectedEntite)
    {
        string sql = @"
SELECT COUNT(1)
FROM " + ActionTable + @" AS a
WHERE a.[Id] = @Id AND a.[Ecart_Id] = @IssueId
  AND CHARINDEX(N'DPM_ISSUE_REGISTER_', a.[Recorded_By]) > 0
  AND " + BuildEntityScope("a") + ";";

        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            command.Parameters.Add("@IssueId", SqlDbType.Int).Value = issueId;
            AddTextParameter(command, "@SelectedEntite", selectedEntite, 255);
            connection.Open();
            if (Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture) != 1)
                throw new DpmIssueNotFoundException("L’action demandée est introuvable dans le périmètre courant.");
        }
    }

    private static void EnsureIssueInScope(int id, string selectedEntite)
    {
        string sql = "SELECT COUNT(1) FROM " + IssueTable + " AS i WHERE i.[Id] = @Id AND " + BuildEntityScope("i") + ";";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            AddTextParameter(command, "@SelectedEntite", selectedEntite, 255);
            connection.Open();
            if (Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture) != 1)
                throw new DpmIssueNotFoundException("Le problème demandé est introuvable dans le périmètre courant.");
        }
    }

    private static string GetIssueEntity(int id, string selectedEntite)
    {
        string sql = "SELECT i.[Entite] FROM " + IssueTable + " AS i WHERE i.[Id] = @Id AND " + BuildEntityScope("i") + ";";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            AddTextParameter(command, "@SelectedEntite", selectedEntite, 255);
            connection.Open();
            object value = command.ExecuteScalar();
            if (value == null || value == DBNull.Value)
                throw new DpmIssueNotFoundException("Le problème demandé est introuvable dans le périmètre courant.");
            return Convert.ToString(value, CultureInfo.InvariantCulture);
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

    private static string BuildEntityScope(string alias)
    {
        return @"(
    " + alias + @".[Entite] LIKE @SelectedEntite
    OR EXISTS (
        SELECT 1 FROM [dbo].[Entite_List] AS ent
        WHERE ent.[Entite] = " + alias + @".[Entite]
          AND (ent.[Description_] LIKE @SelectedEntite
               OR ent.[Portfolio] LIKE @SelectedEntite
               OR ent.[Program] LIKE @SelectedEntite)
    )
    OR EXISTS (
        SELECT 1 FROM [dbo].[projects_classification_register] AS pcl
        WHERE pcl.[Name] = " + alias + @".[Entite]
          AND pcl.[Classification] LIKE @SelectedEntite
    )
)";
    }

    private static void AddIssueParameters(SqlCommand command, IssueLogRecord record)
    {
        AddTextParameter(command, "@Issue_type", record.IssueType, 255);
        AddTextParameter(command, "@Who_raised_the_issue_", record.RaisedBy, 255);
        AddDateParameter(command, "@when_", record.RaisedDate);
        AddTextParameter(command, "@Description_", record.Description, 4000);
        AddTextParameter(command, "@Priority_", record.Priority, 100);
        AddTextParameter(command, "@Who_is_assigned_to_the_issue", record.Assignee, 255);
        AddDateParameter(command, "@Target_resolution_date", record.TargetDate);
        AddTextParameter(command, "@Status_", record.Status, 100);
        AddTextParameter(command, "@Final_solution", record.FinalSolution, 4000);
        AddTextParameter(command, "@Entite", record.Entity, 255);
    }

    private static void AddActionParameters(SqlCommand command, DpmIssueActionRecord record, string entity)
    {
        AddTextParameter(command, "@Entite", entity, 255);
        command.Parameters.Add("@Ecart_Id", SqlDbType.Int).Value = record.IssueId;
        AddTextParameter(command, "@Causes", record.Causes, 4000);
        AddTextParameter(command, "@Actions", record.Action, 4000);
        command.Parameters.Add("@echeance", SqlDbType.Date).Value = record.DueDate.Date;
        AddDecimalParameter(command, "@Taux_d_avancement", record.Progress);
        AddTextParameter(command, "@Commentaires", record.Comments, 4000);
        AddTextParameter(command, "@Responsable", record.Owner, 255);
        AddDecimalParameter(command, "@Action_Weight_", record.Weight);
        AddDateParameter(command, "@Completion_date", record.CompletionDate);
        AddTextParameter(command, "@Revue", record.Review, 4000);
        AddTextParameter(command, "@Fondee", record.Founded, 255);
        AddTextParameter(command, "@Criteres_Effectivite", record.EffectivenessCriteria, 4000);
        AddTextParameter(command, "@Criteres_Effecacite", record.EfficiencyCriteria, 4000);
    }

    private static void AddDecimalParameter(SqlCommand command, string name, decimal value)
    {
        SqlParameter parameter = command.Parameters.Add(name, SqlDbType.Decimal);
        parameter.Precision = 18;
        parameter.Scale = 6;
        parameter.Value = value;
    }

    private static void AddDateParameter(SqlCommand command, string name, DateTime? value)
    {
        command.Parameters.Add(name, SqlDbType.Date).Value =
            value.HasValue ? (object)value.Value.Date : DBNull.Value;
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

        object parsed;
        try
        {
            parsed = new JavaScriptSerializer().DeserializeObject(body);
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

    private static IssueLogRecord ReadIssueRecord(Dictionary<string, object> values)
    {
        IssueLogRecord record = new IssueLogRecord
        {
            Entity = GetString(values, "Entite"),
            IssueType = GetString(values, "Issue_type"),
            RaisedBy = GetString(values, "Who_raised_the_issue_"),
            RaisedDate = ParseOptionalDate(GetValue(values, "when_"), "La date de signalement"),
            Description = GetString(values, "Description_"),
            Priority = GetString(values, "Priority_"),
            Assignee = GetString(values, "Who_is_assigned_to_the_issue"),
            TargetDate = ParseOptionalDate(GetValue(values, "Target_resolution_date"), "L’échéance"),
            Status = GetString(values, "Status_"),
            FinalSolution = GetString(values, "Final_solution")
        };

        if (string.IsNullOrWhiteSpace(record.Entity))
            throw new ArgumentException("L’entité est obligatoire.");
        EnsureMaxLength(record.Entity, 255, "L’entité");
        EnsureMaxLength(record.IssueType, 255, "Le type de problème");
        EnsureMaxLength(record.RaisedBy, 255, "Le déclarant");
        EnsureMaxLength(record.Description, 4000, "La description");
        EnsureMaxLength(record.Priority, 100, "La priorité");
        EnsureMaxLength(record.Assignee, 255, "Le responsable");
        EnsureMaxLength(record.Status, 100, "Le statut");
        EnsureMaxLength(record.FinalSolution, 4000, "La solution finale");
        return record;
    }

    private static DpmIssueActionRecord ReadActionRecord(Dictionary<string, object> values, int issueId)
    {
        DpmIssueActionRecord record = new DpmIssueActionRecord
        {
            IssueId = issueId,
            Action = GetString(values, "Actions"),
            Causes = GetString(values, "Causes"),
            Owner = GetString(values, "Responsable"),
            Comments = GetString(values, "Commentaires"),
            Review = GetString(values, "Revue"),
            Founded = GetString(values, "Fondee"),
            EffectivenessCriteria = GetString(values, "Criteres_Effectivite"),
            EfficiencyCriteria = GetString(values, "Criteres_Effecacite"),
            DueDate = ParseRequiredDate(GetValue(values, "echeance"), "L’échéance"),
            CompletionDate = ParseOptionalDate(GetValue(values, "Completion_date"), "La date d’achèvement"),
            Progress = ParseDecimal(GetValue(values, "Taux_d_avancement"), "Le taux d’avancement"),
            Weight = ParseDecimal(GetValue(values, "Action_Weight_"), "Le poids de l’action")
        };

        if (string.IsNullOrWhiteSpace(record.Action))
            throw new ArgumentException("La description de l’action est obligatoire.");
        if (string.IsNullOrWhiteSpace(record.Owner))
            throw new ArgumentException("Le responsable de l’action est obligatoire.");
        EnsureMaxLength(record.Action, 4000, "L’action");
        EnsureMaxLength(record.Causes, 4000, "Les causes");
        EnsureMaxLength(record.Owner, 255, "Le responsable");
        EnsureMaxLength(record.Comments, 4000, "Les commentaires");
        EnsureMaxLength(record.Review, 4000, "La revue");
        EnsureMaxLength(record.Founded, 255, "Le champ Fondée");
        EnsureMaxLength(record.EffectivenessCriteria, 4000, "Les critères d’effectivité");
        EnsureMaxLength(record.EfficiencyCriteria, 4000, "Les critères d’efficacité");
        if (record.DueDate.Year <= 2025)
            throw new ArgumentException("L’échéance doit être postérieure à 2025 pour apparaître dans le plan d’action partagé.");
        if (record.Progress < 0 || record.Progress > 1)
            throw new ArgumentException("Le taux d’avancement doit être compris entre 0 et 1.");
        if (record.Weight < 0 || record.Weight > 1)
            throw new ArgumentException("Le poids de l’action doit être compris entre 0 et 1.");
        if (decimal.Round(record.Progress, 6) != record.Progress || decimal.Round(record.Weight, 6) != record.Weight)
            throw new ArgumentException("Le taux d’avancement et le poids sont limités à six décimales.");
        if (string.Equals(record.Founded, "Non", StringComparison.OrdinalIgnoreCase))
            throw new ArgumentException("Une action non fondée ne peut pas être ajoutée au plan partagé.");
        return record;
    }

    private static List<Dictionary<string, object>> ReadRows(SqlCommand command)
    {
        List<Dictionary<string, object>> rows = new List<Dictionary<string, object>>();
        using (SqlDataReader reader = command.ExecuteReader())
        {
            while (reader.Read())
            {
                Dictionary<string, object> row = new Dictionary<string, object>();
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

    private static object GetValue(Dictionary<string, object> values, string name)
    {
        object value;
        return values.TryGetValue(name, out value) ? value : null;
    }

    private static string GetString(Dictionary<string, object> values, string name)
    {
        object value = GetValue(values, name);
        return value == null ? null : Convert.ToString(value, CultureInfo.InvariantCulture);
    }

    private static int ParseId(object value, string label)
    {
        int id;
        string text = value == null ? string.Empty : Convert.ToString(value, CultureInfo.InvariantCulture);
        if (!int.TryParse(text, NumberStyles.Integer, CultureInfo.InvariantCulture, out id) || id <= 0)
            throw new ArgumentException(label + " n’est pas valide.");
        return id;
    }

    private static decimal ParseDecimal(object value, string label)
    {
        decimal result;
        string text = value == null ? string.Empty : Convert.ToString(value, CultureInfo.InvariantCulture);
        if (!decimal.TryParse(text, NumberStyles.Number, CultureInfo.InvariantCulture, out result))
            throw new ArgumentException(label + " doit être un nombre valide.");
        return result;
    }

    private static DateTime ParseRequiredDate(object value, string label)
    {
        DateTime? date = ParseOptionalDate(value, label);
        if (!date.HasValue)
            throw new ArgumentException(label + " est obligatoire.");
        return date.Value;
    }

    private static DateTime? ParseOptionalDate(object value, string label)
    {
        if (value == null || string.IsNullOrWhiteSpace(Convert.ToString(value, CultureInfo.InvariantCulture)))
            return null;
        DateTime date;
        string text = Convert.ToString(value, CultureInfo.InvariantCulture);
        if (!DateTime.TryParse(text, CultureInfo.InvariantCulture, DateTimeStyles.None, out date))
            throw new ArgumentException(label + " n’est pas une date valide.");
        return date.Date;
    }

    private static void EnsureMaxLength(string value, int maximumLength, string label)
    {
        if (value != null && value.Length > maximumLength)
            throw new ArgumentException(label + " dépasse la longueur maximale de " + maximumLength + " caractères.");
    }

    private static void WriteJson(HttpContext context, int statusCode, object value)
    {
        context.Response.StatusCode = statusCode;
        JavaScriptSerializer serializer = new JavaScriptSerializer();
        serializer.MaxJsonLength = 8 * 1024 * 1024;
        context.Response.Write(serializer.Serialize(value));
    }

    private sealed class IssueLogRecord
    {
        public string Entity;
        public string IssueType;
        public string RaisedBy;
        public DateTime? RaisedDate;
        public string Description;
        public string Priority;
        public string Assignee;
        public DateTime? TargetDate;
        public string Status;
        public string FinalSolution;
    }

    private sealed class DpmIssueActionRecord
    {
        public int IssueId;
        public string Causes;
        public string Action;
        public string Owner;
        public string Comments;
        public string Review;
        public string Founded;
        public string EffectivenessCriteria;
        public string EfficiencyCriteria;
        public DateTime DueDate;
        public DateTime? CompletionDate;
        public decimal Progress;
        public decimal Weight;
    }

    private sealed class DpmIssueAuthenticationException : Exception { }

    private sealed class DpmIssueNotFoundException : Exception
    {
        public DpmIssueNotFoundException(string message) : base(message) { }
    }

    private sealed class DpmIssueConflictException : Exception
    {
        public DpmIssueConflictException(string message) : base(message) { }
    }
}
