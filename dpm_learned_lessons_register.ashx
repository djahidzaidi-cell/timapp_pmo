<%@ WebHandler Language="C#" Class="DpmLearnedLessonsHandler" %>

using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Diagnostics;
using System.Globalization;
using System.IO;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.SessionState;

public class DpmLearnedLessonsHandler : IHttpHandler, IRequiresSessionState
{
    private const string SelectedEntitePredicate = @"
(
    @SelectedEntite = '%%'
    OR l.[Entite] LIKE @SelectedEntite
    OR EXISTS
    (
        SELECT 1
        FROM [dbo].[Entite_List] AS ent
        WHERE ent.[Entite] = l.[Entite]
          AND
          (
              ent.[Description_] LIKE @SelectedEntite
              OR ent.[Portfolio] LIKE @SelectedEntite
              OR ent.[Program] LIKE @SelectedEntite
          )
    )
    OR EXISTS
    (
        SELECT 1
        FROM [DB_A65362_qcdb].[dbo].[projects_classification_register] AS pcl
        WHERE pcl.[Name] = l.[Entite]
          AND pcl.[Classification] = @SelectedEntite
    )
)";
    private const string LessonActionPredicate = @"
(
    RIGHT(RTRIM(a.[Recorded_By]), 13) = N'_Lessons_mgmt'
    OR (a.[Recorded_By] LIKE N'%learned%' AND a.[Recorded_By] NOT LIKE N'%pmbok%')
)";
    private const string LessonActionTable =
        "[DB_A65362_qcdb].[dbo].[Action_Plan_RDD_Resultats_des_audits]";

    public bool IsReusable { get { return false; } }

    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "application/json";
        context.Response.ContentEncoding = System.Text.Encoding.UTF8;
        context.Response.TrySkipIisCustomErrors = true;
        try
        {
            string action = context.Request.QueryString["action"];
            if (!TIM_App.PageAccessService.TryAuthorizeHandler(context, "dpm_learned_lessons_register", action))
                return;
            string method = context.Request.HttpMethod;
            string selectedEntite = GetSelectedEntite(context);
            if (string.Equals(method, "GET", StringComparison.OrdinalIgnoreCase) && action == "list")
            {
                WriteJson(context, 200, new { success = true, data = GetLessons(selectedEntite) });
                return;
            }
            if (string.Equals(method, "GET", StringComparison.OrdinalIgnoreCase) && action == "overview")
            {
                WriteJson(context, 200, new { success = true, data = GetProjectOverview(selectedEntite) });
                return;
            }
            if (string.Equals(method, "GET", StringComparison.OrdinalIgnoreCase) && action == "project-overviews")
            {
                WriteJson(context, 200, new { success = true, data = GetProjectOverviews(selectedEntite) });
                return;
            }
            if (string.Equals(method, "GET", StringComparison.OrdinalIgnoreCase) && action == "action-list")
            {
                int lessonId = ParseId(context.Request.QueryString["lessonId"]);
                WriteJson(context, 200, new { success = true, data = GetLessonActions(lessonId, selectedEntite) });
                return;
            }
            if (!string.Equals(method, "POST", StringComparison.OrdinalIgnoreCase))
            {
                context.Response.Headers.Add("Allow", "GET, POST");
                WriteJson(context, 405, new { success = false, error = "Method not allowed." });
                return;
            }

            Dictionary<string, object> values = ReadBody(context);
            if (action == "insert")
            {
                int id = InsertLesson(context, ReadLesson(values), selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "update")
            {
                int id = ParseId(GetValue(values, "Id"));
                UpdateLesson(context, id, ReadLesson(values), selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "delete")
            {
                int id = ParseId(GetValue(values, "Id"));
                DeleteLesson(id, selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "action-insert")
            {
                int lessonId = ParseId(GetValue(values, "LessonId"));
                int id = InsertLessonAction(context, lessonId, ReadLessonAction(values), selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "action-update")
            {
                int id = ParseId(GetValue(values, "Id"));
                int lessonId = ParseId(GetValue(values, "LessonId"));
                UpdateLessonAction(context, id, lessonId, ReadLessonAction(values), selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "action-delete")
            {
                int id = ParseId(GetValue(values, "Id"));
                int lessonId = ParseId(GetValue(values, "LessonId"));
                DeleteLessonAction(id, lessonId, selectedEntite);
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
            Trace.TraceError("Learned lessons configuration error: {0}", ex);
            WriteJson(context, 503, new { success = false, error = ex.Message });
        }
        catch (Exception ex)
        {
            Trace.TraceError("Learned lessons request failed: {0}", ex);
            WriteJson(context, 500, new { success = false, error = "The learned lessons request could not be completed." });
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
        return string.IsNullOrWhiteSpace(value) ? "%%" : value;
    }

    private static void AddSelectedEntite(SqlCommand command, string value)
    {
        command.Parameters.Add("@SelectedEntite", SqlDbType.NVarChar, 250).Value = value;
    }

    private static List<Dictionary<string, object>> GetLessons(string selectedEntite)
    {
        const string sql = @"
SELECT l.[Id], l.[Entite], l.[Observed_on], l.[Positive_Negative], l.[Phase],
       l.[Category], l.[Problem_Success_Summary], l.[Impact], l.[Recommendations],
       l.[Recorded_By], l.[Recorded_Date]
FROM [dbo].[dpm_learned_lessons_Register] AS l
WHERE " + SelectedEntitePredicate + @"
ORDER BY l.[Entite], l.[Observed_on] DESC, l.[Id] DESC;";
        var rows = new List<Dictionary<string, object>>();
        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            AddSelectedEntite(command, selectedEntite);
            connection.Open();
            using (SqlDataReader reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    var row = new Dictionary<string, object>(StringComparer.OrdinalIgnoreCase);
                    for (int i = 0; i < reader.FieldCount; i++)
                        row[reader.GetName(i)] = reader.IsDBNull(i) ? null : reader.GetValue(i);
                    rows.Add(row);
                }
            }
        }
        return rows;
    }

    private static Dictionary<string, object> GetProjectOverview(string selectedEntite)
    {
        string sql = @"
SELECT CASE
           WHEN COUNT(DISTINCT l.[Entite]) = 1 THEN MAX(l.[Entite])
           WHEN @SelectedEntite = '%%' THEN N'All projects'
           ELSE @SelectedEntite
       END AS [ProjectName],
       COUNT(DISTINCT l.[Id]) AS [LessonCount],
       COUNT(a.[Id]) AS [ActionCount],
       COUNT(DISTINCT NULLIF(LTRIM(RTRIM(a.[Responsable])), N'')) AS [TeamCount],
       SUM(CASE WHEN a.[Id] IS NOT NULL AND ISNULL(a.[Taux_d_avancement], 0) >= 1 THEN 1 ELSE 0 END) AS [DoneCount],
       SUM(CASE WHEN a.[Id] IS NOT NULL AND ISNULL(a.[Taux_d_avancement], 0) > 0
                     AND ISNULL(a.[Taux_d_avancement], 0) < 1 THEN 1 ELSE 0 END) AS [ActiveCount],
       SUM(CASE WHEN a.[Id] IS NOT NULL AND ISNULL(a.[Taux_d_avancement], 0) = 0 THEN 1 ELSE 0 END) AS [PendingCount],
       SUM(CASE WHEN a.[Id] IS NOT NULL AND a.[echeance] < CONVERT(date, GETDATE())
                     AND ISNULL(a.[Taux_d_avancement], 0) < 1 THEN 1 ELSE 0 END) AS [OverdueCount],
       CAST(CASE WHEN SUM(ISNULL(a.[Action_Weight_], 1)) = 0 THEN 0
            ELSE SUM(ISNULL(a.[Taux_d_avancement], 0) * ISNULL(a.[Action_Weight_], 1)) * 100.0
                 / SUM(ISNULL(a.[Action_Weight_], 1)) END AS decimal(9,2)) AS [WeightedProgress],
       MIN(CASE WHEN a.[echeance] >= CONVERT(date, GETDATE())
                     AND ISNULL(a.[Taux_d_avancement], 0) < 1 THEN a.[echeance] END) AS [NextDueDate]
FROM [dbo].[dpm_learned_lessons_Register] AS l
LEFT JOIN " + LessonActionTable + @" AS a
    ON a.[Ecart_Id] = l.[Id]
   AND a.[Entite] = l.[Entite]
   AND " + LessonActionPredicate + @"
WHERE " + SelectedEntitePredicate + ";";
        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            AddSelectedEntite(command, selectedEntite);
            connection.Open();
            using (SqlDataReader reader = command.ExecuteReader(CommandBehavior.SingleRow))
            {
                if (!reader.Read())
                    throw new InvalidOperationException("The project overview could not be calculated.");
                var result = new Dictionary<string, object>(StringComparer.OrdinalIgnoreCase);
                for (int i = 0; i < reader.FieldCount; i++)
                    result[reader.GetName(i)] = reader.IsDBNull(i) ? null : reader.GetValue(i);
                return result;
            }
        }
    }

    private static List<Dictionary<string, object>> GetProjectOverviews(string selectedEntite)
    {
        string sql = @"
SELECT l.[Entite] AS [ProjectName],
       COUNT(DISTINCT l.[Id]) AS [LessonCount],
       COUNT(a.[Id]) AS [ActionCount],
       COUNT(DISTINCT NULLIF(LTRIM(RTRIM(a.[Responsable])), N'')) AS [TeamCount],
       SUM(CASE WHEN a.[Id] IS NOT NULL AND ISNULL(a.[Taux_d_avancement], 0) >= 1 THEN 1 ELSE 0 END) AS [DoneCount],
       SUM(CASE WHEN a.[Id] IS NOT NULL AND ISNULL(a.[Taux_d_avancement], 0) > 0
                     AND ISNULL(a.[Taux_d_avancement], 0) < 1 THEN 1 ELSE 0 END) AS [ActiveCount],
       SUM(CASE WHEN a.[Id] IS NOT NULL AND ISNULL(a.[Taux_d_avancement], 0) = 0 THEN 1 ELSE 0 END) AS [PendingCount],
       SUM(CASE WHEN a.[Id] IS NOT NULL AND a.[echeance] < CONVERT(date, GETDATE())
                     AND ISNULL(a.[Taux_d_avancement], 0) < 1 THEN 1 ELSE 0 END) AS [OverdueCount],
       CAST(CASE WHEN SUM(ISNULL(a.[Action_Weight_], 1)) = 0 THEN 0
            ELSE SUM(ISNULL(a.[Taux_d_avancement], 0) * ISNULL(a.[Action_Weight_], 1)) * 100.0
                 / SUM(ISNULL(a.[Action_Weight_], 1)) END AS decimal(9,2)) AS [WeightedProgress],
       MIN(CASE WHEN a.[echeance] >= CONVERT(date, GETDATE())
                     AND ISNULL(a.[Taux_d_avancement], 0) < 1 THEN a.[echeance] END) AS [NextDueDate]
FROM [dbo].[dpm_learned_lessons_Register] AS l
LEFT JOIN " + LessonActionTable + @" AS a
    ON a.[Ecart_Id] = l.[Id]
   AND a.[Entite] = l.[Entite]
   AND " + LessonActionPredicate + @"
WHERE " + SelectedEntitePredicate + @"
GROUP BY l.[Entite]
ORDER BY l.[Entite];";
        var rows = new List<Dictionary<string, object>>();
        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            AddSelectedEntite(command, selectedEntite);
            connection.Open();
            using (SqlDataReader reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    var row = new Dictionary<string, object>(StringComparer.OrdinalIgnoreCase);
                    for (int i = 0; i < reader.FieldCount; i++)
                        row[reader.GetName(i)] = reader.IsDBNull(i) ? null : reader.GetValue(i);
                    rows.Add(row);
                }
            }
        }
        return rows;
    }

    private static Dictionary<string, object> GetLessonById(int lessonId, string selectedEntite)
    {
        using (var connection = new SqlConnection(ConnectionString))
        {
            connection.Open();
            return GetLessonById(lessonId, selectedEntite, connection, null);
        }
    }

    private static Dictionary<string, object> GetLessonById(
        int lessonId, string selectedEntite, SqlConnection connection, SqlTransaction transaction)
    {
        string tableHint = transaction == null ? string.Empty : " WITH (UPDLOCK, HOLDLOCK)";
        string sql = @"SELECT l.[Id], l.[Entite]
FROM [dbo].[dpm_learned_lessons_Register] AS l" + tableHint + @"
WHERE l.[Id] = @Id AND " + SelectedEntitePredicate + ";";
        using (var command = new SqlCommand(sql, connection, transaction))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = lessonId;
            AddSelectedEntite(command, selectedEntite);
            using (SqlDataReader reader = command.ExecuteReader(CommandBehavior.SingleRow))
            {
                if (!reader.Read())
                    throw new KeyNotFoundException("The selected lesson was not found in your project scope.");
                return new Dictionary<string, object>(StringComparer.OrdinalIgnoreCase)
                {
                    { "Id", reader.GetInt32(0) },
                    { "Entite", reader.IsDBNull(1) ? string.Empty : reader.GetString(1) }
                };
            }
        }
    }

    private static List<Dictionary<string, object>> GetLessonActions(int lessonId, string selectedEntite)
    {
        Dictionary<string, object> lesson = GetLessonById(lessonId, selectedEntite);
        const string sql = @"
SELECT a.[Id], a.[Entite], a.[Ecart_Id], a.[Causes], a.[Actions], a.[echeance],
       a.[Taux_d_avancement], a.[Commentaires], a.[Recorded_By], a.[Recorded_Date],
       a.[Responsable], a.[Action_Weight_], a.[Completion_date], a.[Revue], a.[Fondee],
       a.[Criteres_Effectivite], a.[Criteres_Effecacite], a.[Progress_Weight_Wise]
FROM " + LessonActionTable + @" AS a
WHERE a.[Ecart_Id] = @LessonId
  AND a.[Entite] = @Entite
  AND " + LessonActionPredicate + @"
ORDER BY a.[echeance], a.[Id];";
        var rows = new List<Dictionary<string, object>>();
        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@LessonId", SqlDbType.Int).Value = lessonId;
            command.Parameters.Add("@Entite", SqlDbType.NVarChar, 250).Value = lesson["Entite"];
            connection.Open();
            using (SqlDataReader reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    var row = new Dictionary<string, object>(StringComparer.OrdinalIgnoreCase);
                    for (int i = 0; i < reader.FieldCount; i++)
                        row[reader.GetName(i)] = reader.IsDBNull(i) ? null : reader.GetValue(i);
                    rows.Add(row);
                }
            }
        }
        return rows;
    }

    private static LessonRecord ReadLesson(Dictionary<string, object> values)
    {
        string entite = GetString(values, "Entite", true);
        string polarity = GetString(values, "Positive_Negative", true);
        string summary = GetString(values, "Problem_Success_Summary", true);
        if (!string.Equals(polarity, "Positive", StringComparison.OrdinalIgnoreCase) &&
            !string.Equals(polarity, "Negative", StringComparison.OrdinalIgnoreCase))
            throw new ArgumentException("Type must be Positive or Negative.");

        DateTime observedOn;
        if (!DateTime.TryParse(GetString(values, "Observed_on", true), CultureInfo.InvariantCulture,
            DateTimeStyles.None, out observedOn))
            throw new ArgumentException("Observed on must be a valid date.");

        return new LessonRecord
        {
            Entite = entite,
            ObservedOn = observedOn,
            Polarity = string.Equals(polarity, "Positive", StringComparison.OrdinalIgnoreCase) ? "Positive" : "Negative",
            Phase = GetString(values, "Phase", false),
            Category = GetString(values, "Category", false),
            Summary = summary,
            Impact = GetString(values, "Impact", false),
            Recommendations = GetString(values, "Recommendations", false)
        };
    }

    private static int InsertLesson(HttpContext context, LessonRecord lesson, string selectedEntite)
    {
        EnsureProjectInScope(lesson.Entite, selectedEntite);
        const string sql = @"
INSERT INTO [dbo].[dpm_learned_lessons_Register]
    ([Entite], [Observed_on], [Positive_Negative], [Phase], [Category],
     [Problem_Success_Summary], [Impact], [Recommendations], [Recorded_By], [Recorded_Date])
VALUES
    (@Entite, @Observed_on, @Positive_Negative, @Phase, @Category,
     @Problem_Success_Summary, @Impact, @Recommendations, @Recorded_By, @Recorded_Date);
SELECT CAST(SCOPE_IDENTITY() AS int);";
        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            AddLessonParameters(command, lesson);
            AddAuditParameters(command, context, "_Lessons_mgmt");
            connection.Open();
            return Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture);
        }
    }

    private static void UpdateLesson(HttpContext context, int id, LessonRecord lesson, string selectedEntite)
    {
        EnsureProjectInScope(lesson.Entite, selectedEntite);
        using (var connection = new SqlConnection(ConnectionString))
        {
            connection.Open();
            using (SqlTransaction transaction = connection.BeginTransaction())
            {
                try
                {
                    Dictionary<string, object> current = GetLessonById(id, selectedEntite, connection, transaction);
                    string sql = @"
UPDATE l
SET [Entite] = @Entite,
    [Observed_on] = @Observed_on,
    [Positive_Negative] = @Positive_Negative,
    [Phase] = @Phase,
    [Category] = @Category,
    [Problem_Success_Summary] = @Problem_Success_Summary,
    [Impact] = @Impact,
    [Recommendations] = @Recommendations,
    [Recorded_By] = @Recorded_By,
    [Recorded_Date] = @Recorded_Date
FROM [dbo].[dpm_learned_lessons_Register] AS l
WHERE l.[Id] = @Id AND " + SelectedEntitePredicate + ";";
                    using (var command = new SqlCommand(sql, connection, transaction))
                    {
                        AddLessonParameters(command, lesson);
                        AddAuditParameters(command, context, "_Lessons_mgmt");
                        command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                        AddSelectedEntite(command, selectedEntite);
                        if (command.ExecuteNonQuery() != 1)
                            throw new KeyNotFoundException("The selected lesson was not found in your project scope.");
                    }

                    string previousEntite = Convert.ToString(current["Entite"], CultureInfo.InvariantCulture);
                    if (!string.Equals(previousEntite, lesson.Entite, StringComparison.Ordinal))
                    {
                        string actionSql = @"UPDATE a SET a.[Entite] = @NewEntite
FROM " + LessonActionTable + @" AS a
WHERE a.[Ecart_Id] = @LessonId AND a.[Entite] = @OldEntite
  AND " + LessonActionPredicate + ";";
                        using (var command = new SqlCommand(actionSql, connection, transaction))
                        {
                            command.Parameters.Add("@NewEntite", SqlDbType.NVarChar, 250).Value = lesson.Entite;
                            command.Parameters.Add("@OldEntite", SqlDbType.NVarChar, 250).Value = previousEntite;
                            command.Parameters.Add("@LessonId", SqlDbType.Int).Value = id;
                            command.ExecuteNonQuery();
                        }
                    }
                    transaction.Commit();
                }
                catch
                {
                    transaction.Rollback();
                    throw;
                }
            }
        }
    }

    private static void DeleteLesson(int id, string selectedEntite)
    {
        using (var connection = new SqlConnection(ConnectionString))
        {
            connection.Open();
            using (SqlTransaction transaction = connection.BeginTransaction())
            {
                try
                {
                    Dictionary<string, object> lesson = GetLessonById(id, selectedEntite, connection, transaction);
                    using (var command = new SqlCommand(
                        @"DELETE a FROM " + LessonActionTable + @" AS a
WHERE a.[Ecart_Id] = @LessonId AND a.[Entite] = @Entite AND " +
                        LessonActionPredicate + ";", connection, transaction))
                    {
                        command.Parameters.Add("@LessonId", SqlDbType.Int).Value = id;
                        command.Parameters.Add("@Entite", SqlDbType.NVarChar, 250).Value = lesson["Entite"];
                        command.ExecuteNonQuery();
                    }
                    string sql = @"DELETE l FROM [dbo].[dpm_learned_lessons_Register] AS l
WHERE l.[Id] = @Id AND " + SelectedEntitePredicate + ";";
                    using (var command = new SqlCommand(sql, connection, transaction))
                    {
                        command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                        AddSelectedEntite(command, selectedEntite);
                        if (command.ExecuteNonQuery() != 1)
                            throw new KeyNotFoundException("The selected lesson was not found in your project scope.");
                    }
                    transaction.Commit();
                }
                catch
                {
                    transaction.Rollback();
                    throw;
                }
            }
        }
    }

    private static int InsertLessonAction(
        HttpContext context, int lessonId, LessonActionRecord action, string selectedEntite)
    {
        Dictionary<string, object> lesson = GetLessonById(lessonId, selectedEntite);
        const string sql = @"
INSERT INTO " + LessonActionTable + @"
    ([Entite], [Ecart_Id], [Causes], [Actions], [echeance], [Taux_d_avancement],
     [Commentaires], [Recorded_By], [Recorded_Date], [Responsable], [Action_Weight_],
     [Completion_date], [Revue], [Fondee], [Criteres_Effectivite], [Criteres_Effecacite])
VALUES
    (@Entite, @LessonId, @Causes, @Actions, @echeance, @Taux_d_avancement,
     @Commentaires, @Recorded_By, @Recorded_Date, @Responsable, @Action_Weight_,
     @Completion_date, @Revue, @Fondee, @Criteres_Effectivite, @Criteres_Effecacite);
SELECT CAST(SCOPE_IDENTITY() AS int);";
        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            AddLessonActionParameters(command, action);
            command.Parameters.Add("@Entite", SqlDbType.NVarChar, 250).Value = lesson["Entite"];
            command.Parameters.Add("@LessonId", SqlDbType.Int).Value = lessonId;
            AddAuditParameters(command, context, "_Lessons_mgmt");
            connection.Open();
            return Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture);
        }
    }

    private static void UpdateLessonAction(
        HttpContext context, int id, int lessonId, LessonActionRecord action, string selectedEntite)
    {
        Dictionary<string, object> lesson = GetLessonById(lessonId, selectedEntite);
        string sql = @"
UPDATE a
SET [Causes] = @Causes,
    [Actions] = @Actions,
    [echeance] = @echeance,
    [Taux_d_avancement] = @Taux_d_avancement,
    [Commentaires] = @Commentaires,
    [Recorded_By] = @Recorded_By,
    [Recorded_Date] = @Recorded_Date,
    [Responsable] = @Responsable,
    [Action_Weight_] = @Action_Weight_,
    [Completion_date] = @Completion_date,
    [Revue] = @Revue,
    [Fondee] = @Fondee,
    [Criteres_Effectivite] = @Criteres_Effectivite,
    [Criteres_Effecacite] = @Criteres_Effecacite
FROM " + LessonActionTable + @" AS a
WHERE a.[Id] = @Id AND a.[Ecart_Id] = @LessonId AND a.[Entite] = @Entite
  AND " + LessonActionPredicate + ";";
        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            AddLessonActionParameters(command, action);
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            command.Parameters.Add("@LessonId", SqlDbType.Int).Value = lessonId;
            command.Parameters.Add("@Entite", SqlDbType.NVarChar, 250).Value = lesson["Entite"];
            AddAuditParameters(command, context, "_Lessons_mgmt");
            connection.Open();
            if (command.ExecuteNonQuery() != 1)
                throw new KeyNotFoundException("The selected lesson action was not found.");
        }
    }

    private static void DeleteLessonAction(int id, int lessonId, string selectedEntite)
    {
        Dictionary<string, object> lesson = GetLessonById(lessonId, selectedEntite);
        string sql = @"DELETE a FROM " + LessonActionTable + @" AS a
WHERE a.[Id] = @Id AND a.[Ecart_Id] = @LessonId AND a.[Entite] = @Entite
  AND " + LessonActionPredicate + ";";
        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            command.Parameters.Add("@LessonId", SqlDbType.Int).Value = lessonId;
            command.Parameters.Add("@Entite", SqlDbType.NVarChar, 250).Value = lesson["Entite"];
            connection.Open();
            if (command.ExecuteNonQuery() != 1)
                throw new KeyNotFoundException("The selected lesson action was not found.");
        }
    }

    private static void EnsureProjectInScope(string entite, string selectedEntite)
    {
        const string sql = @"
SELECT CASE WHEN @SelectedEntite = '%%'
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
        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            AddSelectedEntite(command, selectedEntite);
            command.Parameters.Add("@Entite", SqlDbType.NVarChar, 250).Value = entite;
            connection.Open();
            if (!Convert.ToBoolean(command.ExecuteScalar(), CultureInfo.InvariantCulture))
                throw new ArgumentException("The selected project is outside your project scope.");
        }
    }

    private static void AddLessonParameters(SqlCommand command, LessonRecord lesson)
    {
        AddText(command, "@Entite", lesson.Entite);
        command.Parameters.Add("@Observed_on", SqlDbType.DateTime).Value = lesson.ObservedOn;
        AddText(command, "@Positive_Negative", lesson.Polarity);
        AddText(command, "@Phase", lesson.Phase);
        AddText(command, "@Category", lesson.Category);
        AddText(command, "@Problem_Success_Summary", lesson.Summary);
        AddText(command, "@Impact", lesson.Impact);
        AddText(command, "@Recommendations", lesson.Recommendations);
    }

    private static void AddAuditParameters(SqlCommand command, HttpContext context, string suffix)
    {
        object username = context.Session["Username"];
        if (username == null || string.IsNullOrWhiteSpace(Convert.ToString(username, CultureInfo.InvariantCulture)))
            username = context.Session["User"];
        string recordedBy = Convert.ToString(username, CultureInfo.InvariantCulture);
        if (string.IsNullOrWhiteSpace(recordedBy))
            throw new ConfigurationErrorsException("The current user is not available in session.");
        command.Parameters.Add("@Recorded_By", SqlDbType.NVarChar, 256).Value = recordedBy.Trim() + suffix;
        command.Parameters.Add("@Recorded_Date", SqlDbType.DateTime).Value = DateTime.Now;
    }

    private static LessonActionRecord ReadLessonAction(Dictionary<string, object> values)
    {
        decimal progress = GetDecimal(values, "Taux_d_avancement");
        decimal weight = GetDecimal(values, "Action_Weight_");
        if (progress < 0m || progress > 1m)
            throw new ArgumentException("Action progress must be between 0 and 1.");
        if (weight < 0m || weight > 1m)
            throw new ArgumentException("Action weight must be between 0 and 1.");
        return new LessonActionRecord
        {
            Causes = GetString(values, "Causes", false),
            Actions = GetString(values, "Actions", true),
            DueDate = GetNullableDate(values, "echeance"),
            Progress = progress,
            Comments = GetString(values, "Commentaires", false),
            Responsable = GetString(values, "Responsable", false),
            Weight = weight,
            CompletionDate = GetNullableDate(values, "Completion_date"),
            Review = GetString(values, "Revue", false),
            Founded = GetString(values, "Fondee", false),
            EffectivenessCriteria = GetString(values, "Criteres_Effectivite", false),
            EfficiencyCriteria = GetString(values, "Criteres_Effecacite", false)
        };
    }

    private static void AddLessonActionParameters(SqlCommand command, LessonActionRecord action)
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

    private static void AddDecimal(SqlCommand command, string name, decimal value)
    {
        SqlParameter parameter = command.Parameters.Add(name, SqlDbType.Decimal);
        parameter.Precision = 18;
        parameter.Scale = 4;
        parameter.Value = value;
    }

    private static decimal GetDecimal(Dictionary<string, object> values, string name)
    {
        object value = GetValue(values, name);
        decimal parsed;
        if (value == null || !decimal.TryParse(Convert.ToString(value, CultureInfo.InvariantCulture),
            NumberStyles.Number, CultureInfo.InvariantCulture, out parsed))
            throw new ArgumentException(name + " must be a valid number.");
        return parsed;
    }

    private static DateTime? GetNullableDate(Dictionary<string, object> values, string name)
    {
        object value = GetValue(values, name);
        if (value == null || string.IsNullOrWhiteSpace(Convert.ToString(value, CultureInfo.InvariantCulture)))
            return null;
        DateTime parsed;
        if (!DateTime.TryParse(Convert.ToString(value, CultureInfo.InvariantCulture),
            CultureInfo.InvariantCulture, DateTimeStyles.None, out parsed))
            throw new ArgumentException(name + " must be a valid date.");
        return parsed;
    }

    private static void AddNullableDate(SqlCommand command, string name, DateTime? value)
    {
        command.Parameters.Add(name, SqlDbType.DateTime).Value = value.HasValue
            ? (object)value.Value
            : DBNull.Value;
    }

    private static void AddText(SqlCommand command, string name, string value)
    {
        command.Parameters.Add(name, SqlDbType.NVarChar, -1).Value =
            value == null ? (object)DBNull.Value : value;
    }

    private static Dictionary<string, object> ReadBody(HttpContext context)
    {
        string json;
        using (var reader = new StreamReader(context.Request.InputStream))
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

    private static string GetString(Dictionary<string, object> values, string name, bool required)
    {
        string value = Convert.ToString(GetValue(values, name), CultureInfo.InvariantCulture);
        if (required && string.IsNullOrWhiteSpace(value))
            throw new ArgumentException(name.Replace('_', ' ') + " is required.");
        return string.IsNullOrWhiteSpace(value) ? null : value.Trim();
    }

    private static int ParseId(object value)
    {
        int id;
        if (!int.TryParse(Convert.ToString(value, CultureInfo.InvariantCulture), NumberStyles.Integer,
            CultureInfo.InvariantCulture, out id) || id <= 0)
            throw new ArgumentException("A valid lesson ID is required.");
        return id;
    }

    private sealed class LessonActionRecord
    {
        public string Causes;
        public string Actions;
        public DateTime? DueDate;
        public decimal Progress;
        public string Comments;
        public string Responsable;
        public decimal Weight;
        public DateTime? CompletionDate;
        public string Review;
        public string Founded;
        public string EffectivenessCriteria;
        public string EfficiencyCriteria;
    }

    private static void WriteJson(HttpContext context, int statusCode, object value)
    {
        context.Response.StatusCode = statusCode;
        context.Response.Write(new JavaScriptSerializer().Serialize(value));
    }

    private sealed class LessonRecord
    {
        public string Entite;
        public DateTime ObservedOn;
        public string Polarity;
        public string Phase;
        public string Category;
        public string Summary;
        public string Impact;
        public string Recommendations;
    }
}
