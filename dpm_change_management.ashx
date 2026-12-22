<%@ WebHandler Language="C#" Class="DpmChangeManagementHandler" %>
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.IO;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.SessionState;

public class DpmChangeManagementHandler : IHttpHandler, IRequiresSessionState
{
    private const string ChangeTable = "[DB_A65362_qcdb].[dbo].[dpm_change_log_Register]";
    private const string ActionTable = "[DB_A65362_qcdb].[dbo].[Action_Plan_RDD_Resultats_des_audits]";
    private const string ChangeActionPredicate = "a.[Recorded_By] LIKE N'%chang%'";

    public bool IsReusable { get { return false; } }

    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "application/json";
        context.Response.ContentEncoding = System.Text.Encoding.UTF8;
        context.Response.TrySkipIisCustomErrors = true;
        try
        {
            string action = context.Request.QueryString["action"];
            if (!TIM_App.PageAccessService.TryAuthorizeHandler(context, "dpm_change_management", action))
                return;
            string selectedEntite = GetSelectedEntite(context);
            if (string.Equals(context.Request.HttpMethod, "GET", StringComparison.OrdinalIgnoreCase))
            {
                if (action == "list")
                {
                    WriteJson(context, 200, new { success = true, data = GetChanges(selectedEntite) });
                    return;
                }
                if (action == "action-list")
                {
                    int changeId = ParseId(context.Request.QueryString["changeId"], "change");
                    WriteJson(context, 200, new { success = true, data = GetActions(changeId, selectedEntite) });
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

            Dictionary<string, object> values = ReadBody(context);
            if (action == "insert")
            {
                int id = InsertChange(context, ReadChange(values), selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "update")
            {
                int id = ParseId(GetValue(values, "Id"), "change");
                UpdateChange(context, id, ReadChange(values), selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "delete")
            {
                int id = ParseId(GetValue(values, "Id"), "change");
                DeleteChange(id, selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "action-insert")
            {
                int changeId = ParseId(GetValue(values, "ChangeId"), "change");
                int id = InsertAction(context, changeId, ReadAction(values), selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "action-update")
            {
                int id = ParseId(GetValue(values, "Id"), "action");
                int changeId = ParseId(GetValue(values, "ChangeId"), "change");
                UpdateAction(context, id, changeId, ReadAction(values), selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "action-delete")
            {
                int id = ParseId(GetValue(values, "Id"), "action");
                int changeId = ParseId(GetValue(values, "ChangeId"), "change");
                DeleteAction(id, changeId, selectedEntite);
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
            System.Diagnostics.Trace.TraceError("Change management configuration error: {0}", ex);
            WriteJson(context, 503, new { success = false, error = ex.Message });
        }
        catch (Exception ex)
        {
            System.Diagnostics.Trace.TraceError("Change management request failed: {0}", ex);
            WriteJson(context, 500, new { success = false, error = "The change-management request could not be completed." });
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

    private static void AddSelectedEntite(SqlCommand command, string value)
    {
        command.Parameters.Add("@SelectedEntite", SqlDbType.NVarChar, 250).Value = value;
    }

    private static string ChangeScope(string alias)
    {
        return @"(
    @SelectedEntite = N'%%'
    OR " + alias + @".[Entite] LIKE @SelectedEntite
    OR EXISTS
    (
        SELECT 1 FROM [dbo].[Entite_List] AS ent
        WHERE ent.[Entite] = " + alias + @".[Entite]
          AND (ent.[Description_] LIKE @SelectedEntite
            OR ent.[Portfolio] LIKE @SelectedEntite
            OR ent.[Program] LIKE @SelectedEntite)
    )
    OR EXISTS
    (
        SELECT 1 FROM [DB_A65362_qcdb].[dbo].[projects_classification_register] AS pcl
        WHERE pcl.[Name] = " + alias + @".[Entite]
          AND pcl.[Classification] = @SelectedEntite
    )
)";
    }

    private static List<Dictionary<string, object>> GetChanges(string selectedEntite)
    {
        string sql = @"
SELECT c.[Id], c.[Entite], c.[Type_], c.[Description_], c.[Date_Identified], c.[Status_],
       c.[Priority_], c.[Assigned], c.[Expected_Resolution], c.[Action_], c.[Impact],
       c.[Date_Work_Begins], c.[Escalation_Required], c.[Date_Work_Resolved], c.[Signoff],
       c.[Comments], c.[Recorded_By], c.[Recorded_Date],
       ISNULL(ap.[ActionCount], 0) AS [ActionCount],
       ISNULL(ap.[CompletedActions], 0) AS [CompletedActions],
       ISNULL(ap.[OverdueActions], 0) AS [OverdueActions],
       ISNULL(ap.[TotalActionWeight], 0) AS [TotalActionWeight],
       ISNULL(ap.[WeightedProgress], 0) AS [WeightedProgress],
       ap.[LastActionUpdate]
FROM " + ChangeTable + @" AS c
OUTER APPLY
(
    SELECT COUNT(*) AS [ActionCount],
           SUM(CASE WHEN a.[Taux_d_avancement] >= 1 THEN 1 ELSE 0 END) AS [CompletedActions],
           SUM(CASE WHEN a.[echeance] < GETDATE() AND ISNULL(a.[Taux_d_avancement], 0) < 1 THEN 1 ELSE 0 END) AS [OverdueActions],
           SUM(ISNULL(a.[Action_Weight_], 0)) AS [TotalActionWeight],
           SUM(ISNULL(a.[Progress_Weight_Wise], ISNULL(a.[Action_Weight_], 0) * ISNULL(a.[Taux_d_avancement], 0))) AS [WeightedProgress],
           MAX(a.[Recorded_Date]) AS [LastActionUpdate]
    FROM " + ActionTable + @" AS a
    WHERE a.[Ecart_Id] = c.[Id]
      AND a.[Entite] = c.[Entite]
      AND " + ChangeActionPredicate + @"
) AS ap
WHERE " + ChangeScope("c") + @"
ORDER BY c.[Entite], c.[Date_Identified] DESC, c.[Id] DESC;";
        return ExecuteRows(sql, selectedEntite, null, null);
    }

    private static List<Dictionary<string, object>> GetActions(int changeId, string selectedEntite)
    {
        Dictionary<string, object> change = GetChange(changeId, selectedEntite);
        const string sql = @"
SELECT a.[Id], a.[Entite], a.[Ecart_Id], a.[Causes], a.[Actions], a.[echeance],
       a.[Taux_d_avancement], a.[Commentaires], a.[Recorded_By], a.[Recorded_Date],
       a.[Responsable], a.[Action_Weight_], a.[Completion_date], a.[Revue], a.[Fondee],
       a.[Criteres_Effectivite], a.[Criteres_Effecacite],
       ISNULL(a.[Progress_Weight_Wise], ISNULL(a.[Action_Weight_], 0) * ISNULL(a.[Taux_d_avancement], 0)) AS [Progress_Weight_Wise]
FROM " + ActionTable + @" AS a
WHERE a.[Ecart_Id] = @ChangeId
  AND a.[Entite] = @Entite
  AND " + ChangeActionPredicate + @"
ORDER BY a.[echeance], a.[Id];";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@ChangeId", SqlDbType.Int).Value = changeId;
            command.Parameters.Add("@Entite", SqlDbType.NVarChar, 250).Value = change["Entite"];
            connection.Open();
            return ReadRows(command);
        }
    }

    private static Dictionary<string, object> GetChange(int id, string selectedEntite)
    {
        string sql = @"SELECT c.[Id], c.[Entite] FROM " + ChangeTable +
            " AS c WHERE c.[Id] = @Id AND " + ChangeScope("c") + ";";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            AddSelectedEntite(command, selectedEntite);
            connection.Open();
            using (SqlDataReader reader = command.ExecuteReader())
            {
                if (!reader.Read())
                    throw new KeyNotFoundException("The selected change was not found in your project scope.");
                var row = new Dictionary<string, object>(StringComparer.OrdinalIgnoreCase);
                row["Id"] = reader.GetValue(0);
                row["Entite"] = reader.GetValue(1);
                return row;
            }
        }
    }

    private static int InsertChange(HttpContext context, ChangeRecord change, string selectedEntite)
    {
        EnsureProjectInScope(change.Entite, selectedEntite);
        const string sql = @"
INSERT INTO " + ChangeTable + @"
    ([Entite], [Type_], [Description_], [Date_Identified], [Status_], [Priority_],
     [Assigned], [Expected_Resolution], [Action_], [Impact], [Date_Work_Begins],
     [Escalation_Required], [Date_Work_Resolved], [Signoff], [Comments], [Recorded_By], [Recorded_Date])
VALUES
    (@Entite, @Type_, @Description_, @Date_Identified, @Status_, @Priority_,
     @Assigned, @Expected_Resolution, @Action_, @Impact, @Date_Work_Begins,
     @Escalation_Required, @Date_Work_Resolved, @Signoff, @Comments, @Recorded_By, @Recorded_Date);
SELECT CAST(SCOPE_IDENTITY() AS int);";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddChangeParameters(command, change);
            AddAuditParameters(command, context, "_CHANGE_LOG");
            connection.Open();
            return Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture);
        }
    }

    private static void UpdateChange(HttpContext context, int id, ChangeRecord change, string selectedEntite)
    {
        EnsureProjectInScope(change.Entite, selectedEntite);
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        {
            connection.Open();
            using (SqlTransaction transaction = connection.BeginTransaction(IsolationLevel.Serializable))
            {
                string lookupSql = "SELECT c.[Entite] FROM " + ChangeTable +
                    " AS c WHERE c.[Id] = @Id AND " + ChangeScope("c") + ";";
                string previousEntite;
                using (SqlCommand lookup = new SqlCommand(lookupSql, connection, transaction))
                {
                    lookup.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                    AddSelectedEntite(lookup, selectedEntite);
                    object value = lookup.ExecuteScalar();
                    if (value == null || value == DBNull.Value)
                        throw new KeyNotFoundException("The selected change was not found in your project scope.");
                    previousEntite = Convert.ToString(value, CultureInfo.InvariantCulture);
                }

                string updateSql = @"
UPDATE c
SET [Entite] = @Entite, [Type_] = @Type_, [Description_] = @Description_,
    [Date_Identified] = @Date_Identified, [Status_] = @Status_, [Priority_] = @Priority_,
    [Assigned] = @Assigned, [Expected_Resolution] = @Expected_Resolution, [Action_] = @Action_,
    [Impact] = @Impact, [Date_Work_Begins] = @Date_Work_Begins,
    [Escalation_Required] = @Escalation_Required, [Date_Work_Resolved] = @Date_Work_Resolved,
    [Signoff] = @Signoff, [Comments] = @Comments,
    [Recorded_By] = @Recorded_By, [Recorded_Date] = @Recorded_Date
FROM " + ChangeTable + @" AS c
WHERE c.[Id] = @Id AND " + ChangeScope("c") + ";";
                using (SqlCommand command = new SqlCommand(updateSql, connection, transaction))
                {
                    AddChangeParameters(command, change);
                    command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                    AddSelectedEntite(command, selectedEntite);
                    AddAuditParameters(command, context, "_CHANGE_LOG");
                    if (command.ExecuteNonQuery() != 1)
                        throw new KeyNotFoundException("The selected change was not found in your project scope.");
                }

                if (!string.Equals(previousEntite, change.Entite, StringComparison.OrdinalIgnoreCase))
                {
                    string updateActionsSql = @"UPDATE a SET [Entite] = @Entite
FROM " + ActionTable + @" AS a
WHERE a.[Ecart_Id] = @Id AND a.[Entite] = @PreviousEntite
  AND " + ChangeActionPredicate + ";";
                    using (SqlCommand updateActions = new SqlCommand(updateActionsSql, connection, transaction))
                    {
                        updateActions.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                        updateActions.Parameters.Add("@PreviousEntite", SqlDbType.NVarChar, 250).Value = previousEntite;
                        updateActions.Parameters.Add("@Entite", SqlDbType.NVarChar, 250).Value = change.Entite;
                        updateActions.ExecuteNonQuery();
                    }
                }
                transaction.Commit();
            }
        }
    }

    private static void DeleteChange(int id, string selectedEntite)
    {
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        {
            connection.Open();
            using (SqlTransaction transaction = connection.BeginTransaction(IsolationLevel.Serializable))
            {
                string entite;
                string lookupSql = "SELECT c.[Entite] FROM " + ChangeTable +
                    " AS c WHERE c.[Id] = @Id AND " + ChangeScope("c") + ";";
                using (SqlCommand lookup = new SqlCommand(lookupSql, connection, transaction))
                {
                    lookup.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                    AddSelectedEntite(lookup, selectedEntite);
                    object value = lookup.ExecuteScalar();
                    if (value == null || value == DBNull.Value)
                        throw new KeyNotFoundException("The selected change was not found in your project scope.");
                    entite = Convert.ToString(value, CultureInfo.InvariantCulture);
                }

                string deleteActionsSql = @"DELETE a FROM " + ActionTable + @" AS a
WHERE a.[Ecart_Id] = @Id AND a.[Entite] = @Entite
  AND " + ChangeActionPredicate + ";";
                using (SqlCommand deleteActions = new SqlCommand(deleteActionsSql, connection, transaction))
                {
                    deleteActions.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                    deleteActions.Parameters.Add("@Entite", SqlDbType.NVarChar, 250).Value = entite;
                    deleteActions.ExecuteNonQuery();
                }

                string deleteChangeSql = "DELETE c FROM " + ChangeTable +
                    " AS c WHERE c.[Id] = @Id AND " + ChangeScope("c") + ";";
                using (SqlCommand deleteChange = new SqlCommand(deleteChangeSql, connection, transaction))
                {
                    deleteChange.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                    AddSelectedEntite(deleteChange, selectedEntite);
                    if (deleteChange.ExecuteNonQuery() != 1)
                        throw new KeyNotFoundException("The selected change could not be deleted.");
                }
                transaction.Commit();
            }
        }
    }

    private static int InsertAction(HttpContext context, int changeId, ChangeAction action, string selectedEntite)
    {
        Dictionary<string, object> change = GetChange(changeId, selectedEntite);
        const string sql = @"
INSERT INTO " + ActionTable + @"
    ([Entite], [Ecart_Id], [Causes], [Actions], [echeance], [Taux_d_avancement],
     [Commentaires], [Recorded_By], [Recorded_Date], [Responsable], [Action_Weight_],
     [Completion_date], [Revue], [Fondee], [Criteres_Effectivite], [Criteres_Effecacite])
VALUES
    (@Entite, @ChangeId, @Causes, @Actions, @echeance, @Taux_d_avancement,
     @Commentaires, @Recorded_By, @Recorded_Date, @Responsable, @Action_Weight_,
     @Completion_date, @Revue, @Fondee, @Criteres_Effectivite, @Criteres_Effecacite);
SELECT CAST(SCOPE_IDENTITY() AS int);";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddActionParameters(command, action);
            command.Parameters.Add("@Entite", SqlDbType.NVarChar, 250).Value = change["Entite"];
            command.Parameters.Add("@ChangeId", SqlDbType.Int).Value = changeId;
            AddAuditParameters(command, context, "_CHANGE_LOG");
            connection.Open();
            return Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture);
        }
    }

    private static void UpdateAction(
        HttpContext context, int id, int changeId, ChangeAction action, string selectedEntite)
    {
        Dictionary<string, object> change = GetChange(changeId, selectedEntite);
        string sql = @"
UPDATE a
SET [Causes] = @Causes, [Actions] = @Actions, [echeance] = @echeance,
    [Taux_d_avancement] = @Taux_d_avancement, [Commentaires] = @Commentaires,
    [Recorded_By] = @Recorded_By, [Recorded_Date] = @Recorded_Date, [Responsable] = @Responsable,
    [Action_Weight_] = @Action_Weight_, [Completion_date] = @Completion_date, [Revue] = @Revue,
    [Fondee] = @Fondee, [Criteres_Effectivite] = @Criteres_Effectivite,
    [Criteres_Effecacite] = @Criteres_Effecacite
FROM " + ActionTable + @" AS a
WHERE a.[Id] = @Id AND a.[Ecart_Id] = @ChangeId AND a.[Entite] = @Entite
  AND " + ChangeActionPredicate + ";";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddActionParameters(command, action);
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            command.Parameters.Add("@ChangeId", SqlDbType.Int).Value = changeId;
            command.Parameters.Add("@Entite", SqlDbType.NVarChar, 250).Value = change["Entite"];
            AddAuditParameters(command, context, "_CHANGE_LOG");
            connection.Open();
            if (command.ExecuteNonQuery() != 1)
                throw new KeyNotFoundException("The selected change action was not found.");
        }
    }

    private static void DeleteAction(int id, int changeId, string selectedEntite)
    {
        Dictionary<string, object> change = GetChange(changeId, selectedEntite);
        string sql = @"DELETE a FROM " + ActionTable + @" AS a
WHERE a.[Id] = @Id AND a.[Ecart_Id] = @ChangeId AND a.[Entite] = @Entite
  AND " + ChangeActionPredicate + ";";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            command.Parameters.Add("@ChangeId", SqlDbType.Int).Value = changeId;
            command.Parameters.Add("@Entite", SqlDbType.NVarChar, 250).Value = change["Entite"];
            connection.Open();
            if (command.ExecuteNonQuery() != 1)
                throw new KeyNotFoundException("The selected change action was not found.");
        }
    }

    private static void EnsureProjectInScope(string entite, string selectedEntite)
    {
        const string sql = @"
SELECT CASE WHEN @SelectedEntite = N'%%'
    OR @Entite LIKE @SelectedEntite
    OR EXISTS
    (
        SELECT 1 FROM [dbo].[Entite_List] AS ent
        WHERE ent.[Entite] = @Entite
          AND (ent.[Description_] LIKE @SelectedEntite
            OR ent.[Portfolio] LIKE @SelectedEntite
            OR ent.[Program] LIKE @SelectedEntite)
    )
    OR EXISTS
    (
        SELECT 1 FROM [DB_A65362_qcdb].[dbo].[projects_classification_register] AS pcl
        WHERE pcl.[Name] = @Entite AND pcl.[Classification] = @SelectedEntite
    )
THEN 1 ELSE 0 END;";
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddSelectedEntite(command, selectedEntite);
            command.Parameters.Add("@Entite", SqlDbType.NVarChar, 250).Value = entite;
            connection.Open();
            if (!Convert.ToBoolean(command.ExecuteScalar(), CultureInfo.InvariantCulture))
                throw new ArgumentException("The selected project is outside your project scope.");
        }
    }

    private static List<Dictionary<string, object>> ExecuteRows(
        string sql, string selectedEntite, string idParameter, int? id)
    {
        using (SqlConnection connection = new SqlConnection(ConnectionString))
        using (SqlCommand command = new SqlCommand(sql, connection))
        {
            AddSelectedEntite(command, selectedEntite);
            if (!string.IsNullOrEmpty(idParameter) && id.HasValue)
                command.Parameters.Add(idParameter, SqlDbType.Int).Value = id.Value;
            connection.Open();
            return ReadRows(command);
        }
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

    private static ChangeRecord ReadChange(Dictionary<string, object> values)
    {
        return new ChangeRecord
        {
            Entite = ReadText(values, "Entite", true),
            Type = ReadText(values, "Type_", true),
            Description = ReadText(values, "Description_", true),
            DateIdentified = ReadDate(values, "Date_Identified", true),
            Status = ReadText(values, "Status_", true),
            Priority = ReadText(values, "Priority_", false),
            Assigned = ReadText(values, "Assigned", false),
            ExpectedResolution = ReadText(values, "Expected_Resolution", false),
            Action = ReadText(values, "Action_", false),
            Impact = ReadText(values, "Impact", false),
            DateWorkBegins = ReadDate(values, "Date_Work_Begins", false),
            EscalationRequired = ReadText(values, "Escalation_Required", false),
            DateWorkResolved = ReadDate(values, "Date_Work_Resolved", false),
            Signoff = ReadText(values, "Signoff", false),
            Comments = ReadText(values, "Comments", false)
        };
    }

    private static ChangeAction ReadAction(Dictionary<string, object> values)
    {
        decimal progress = ReadDecimal(values, "Taux_d_avancement");
        decimal weight = ReadDecimal(values, "Action_Weight_");
        if (progress < 0m || progress > 1m)
            throw new ArgumentException("Action progress must be between 0 and 1.");
        if (weight < 0m || weight > 1m)
            throw new ArgumentException("Action weight must be between 0 and 1.");
        return new ChangeAction
        {
            Causes = ReadText(values, "Causes", false),
            Actions = ReadText(values, "Actions", true),
            DueDate = ReadDate(values, "echeance", false),
            Progress = progress,
            Comments = ReadText(values, "Commentaires", false),
            Responsable = ReadText(values, "Responsable", false),
            Weight = weight,
            CompletionDate = ReadDate(values, "Completion_date", false),
            Review = ReadText(values, "Revue", false),
            Founded = ReadText(values, "Fondee", false),
            EffectivenessCriteria = ReadText(values, "Criteres_Effectivite", false),
            EfficiencyCriteria = ReadText(values, "Criteres_Effecacite", false)
        };
    }

    private static void AddChangeParameters(SqlCommand command, ChangeRecord change)
    {
        AddText(command, "@Entite", change.Entite);
        AddText(command, "@Type_", change.Type);
        AddText(command, "@Description_", change.Description);
        AddNullableDate(command, "@Date_Identified", change.DateIdentified);
        AddText(command, "@Status_", change.Status);
        AddText(command, "@Priority_", change.Priority);
        AddText(command, "@Assigned", change.Assigned);
        AddText(command, "@Expected_Resolution", change.ExpectedResolution);
        AddText(command, "@Action_", change.Action);
        AddText(command, "@Impact", change.Impact);
        AddNullableDate(command, "@Date_Work_Begins", change.DateWorkBegins);
        AddText(command, "@Escalation_Required", change.EscalationRequired);
        AddNullableDate(command, "@Date_Work_Resolved", change.DateWorkResolved);
        AddText(command, "@Signoff", change.Signoff);
        AddText(command, "@Comments", change.Comments);
    }

    private static void AddActionParameters(SqlCommand command, ChangeAction action)
    {
        AddText(command, "@Causes", action.Causes);
        AddText(command, "@Actions", action.Actions);
        AddNullableDate(command, "@echeance", action.DueDate);
        AddDecimal(command, "@Taux_d_avancement", action.Progress);
        AddText(command, "@Commentaires", action.Comments);
        AddText(command, "@Responsable", action.Responsable);
        AddDecimal(command, "@Action_Weight_", action.Weight);
        AddNullableDate(command, "@Completion_date", action.CompletionDate);
        AddText(command, "@Revue", action.Review);
        AddText(command, "@Fondee", action.Founded);
        AddText(command, "@Criteres_Effectivite", action.EffectivenessCriteria);
        AddText(command, "@Criteres_Effecacite", action.EfficiencyCriteria);
    }

    private static void AddAuditParameters(SqlCommand command, HttpContext context, string suffix)
    {
        object username = context.Session["Username"] ?? context.Session["User"];
        string user = Convert.ToString(username, CultureInfo.InvariantCulture);
        if (string.IsNullOrWhiteSpace(user))
            throw new ConfigurationErrorsException("The current user is not available in session.");
        command.Parameters.Add("@Recorded_By", SqlDbType.NVarChar, 256).Value = user.Trim() + suffix;
        command.Parameters.Add("@Recorded_Date", SqlDbType.DateTime).Value = DateTime.Now;
    }

    private static void AddDecimal(SqlCommand command, string name, decimal value)
    {
        SqlParameter parameter = command.Parameters.Add(name, SqlDbType.Decimal);
        parameter.Precision = 18;
        parameter.Scale = 4;
        parameter.Value = value;
    }

    private static void AddNullableDate(SqlCommand command, string name, DateTime? value)
    {
        command.Parameters.Add(name, SqlDbType.DateTime).Value =
            value.HasValue ? (object)value.Value : DBNull.Value;
    }

    private static void AddText(SqlCommand command, string name, string value)
    {
        command.Parameters.Add(name, SqlDbType.NVarChar, -1).Value =
            value == null ? (object)DBNull.Value : value;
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

    private static object GetValue(Dictionary<string, object> values, string name)
    {
        object value;
        return values != null && values.TryGetValue(name, out value) ? value : null;
    }

    private static string ReadText(Dictionary<string, object> values, string name, bool required)
    {
        string value = Convert.ToString(GetValue(values, name), CultureInfo.InvariantCulture);
        if (required && string.IsNullOrWhiteSpace(value))
            throw new ArgumentException(name.Replace('_', ' ') + " is required.");
        return string.IsNullOrWhiteSpace(value) ? null : value.Trim();
    }

    private static decimal ReadDecimal(Dictionary<string, object> values, string name)
    {
        decimal value;
        if (!decimal.TryParse(Convert.ToString(GetValue(values, name), CultureInfo.InvariantCulture),
            NumberStyles.Number, CultureInfo.InvariantCulture, out value))
            throw new ArgumentException(name + " must be a valid number.");
        return value;
    }

    private static DateTime? ReadDate(Dictionary<string, object> values, string name, bool required)
    {
        string raw = Convert.ToString(GetValue(values, name), CultureInfo.InvariantCulture);
        if (string.IsNullOrWhiteSpace(raw))
        {
            if (required) throw new ArgumentException(name.Replace('_', ' ') + " is required.");
            return null;
        }
        DateTime value;
        if (!DateTime.TryParse(raw, CultureInfo.InvariantCulture, DateTimeStyles.None, out value))
            throw new ArgumentException(name + " must be a valid date.");
        return value;
    }

    private static int ParseId(object value, string description)
    {
        int id;
        if (!int.TryParse(Convert.ToString(value, CultureInfo.InvariantCulture), NumberStyles.Integer,
            CultureInfo.InvariantCulture, out id) || id <= 0)
            throw new ArgumentException("A valid " + description + " ID is required.");
        return id;
    }

    private static void WriteJson(HttpContext context, int statusCode, object value)
    {
        context.Response.StatusCode = statusCode;
        context.Response.ContentType = "application/json";
        context.Response.ContentEncoding = System.Text.Encoding.UTF8;
        context.Response.TrySkipIisCustomErrors = true;
        context.Response.Write(new JavaScriptSerializer().Serialize(value));
    }

    private sealed class ChangeRecord
    {
        public string Entite, Type, Description, Status, Priority, Assigned, ExpectedResolution;
        public string Action, Impact, EscalationRequired, Signoff, Comments;
        public DateTime? DateIdentified, DateWorkBegins, DateWorkResolved;
    }

    private sealed class ChangeAction
    {
        public string Causes, Actions, Comments, Responsable, Review, Founded;
        public string EffectivenessCriteria, EfficiencyCriteria;
        public DateTime? DueDate, CompletionDate;
        public decimal Progress, Weight;
    }
}
