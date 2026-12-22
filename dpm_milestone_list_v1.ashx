<%@ WebHandler Language="C#" Class="DpmMilestoneListV1Handler" %>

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

public class DpmMilestoneListV1Handler : IHttpHandler, IRequiresSessionState
{
    private const string MilestoneSelectColumns = @"
m.[Id], m.[Entite], m.[Date_], m.[Milestone_No], m.[Milestone],
m.[Mandatory_Optional], m.[Completion_Date], m.[Verification], m.[Comments],
m.[Recorded_By], m.[Recorded_Date],
CASE WHEN m.[Completion_Date] IS NOT NULL THEN N'Completed' ELSE N'Pending' END AS [Milestone_Status],
CASE WHEN m.[Completion_Date] IS NOT NULL THEN DATEDIFF(DAY, m.[Date_], m.[Completion_Date]) ELSE NULL END AS [Delay_Days],
CASE WHEN m.[Completion_Date] IS NULL THEN N'Pending'
     WHEN DATEDIFF(DAY, m.[Date_], m.[Completion_Date]) > 0 THEN N'Delayed'
     WHEN DATEDIFF(DAY, m.[Date_], m.[Completion_Date]) < 0 THEN N'Early'
     ELSE N'On time' END AS [Delay_Status],
ISNULL(actionStats.[Total_Actions], 0) AS [Total_Actions],
ISNULL(actionStats.[Completed_Actions], 0) AS [Completed_Actions],
ISNULL(actionStats.[Progress_Weight_Contribution], 0) AS [Progress_Weight_Contribution],
ISNULL(actionStats.[Total_Action_Weight], 0) AS [Total_Action_Weight],
ISNULL(actionStats.[Avg_Action_Progress_Pct], 0) AS [Avg_Action_Progress_Pct]";

    private const string MilestoneActionStatsApply = @"
OUTER APPLY
(
    SELECT
        COUNT(*) AS [Total_Actions],
        SUM(CASE WHEN ISNULL(a.[Taux_d_avancement], 0) = 1 THEN 1 ELSE 0 END) AS [Completed_Actions],
        SUM(ISNULL(a.[Progress_Weight_Wise], 0)) AS [Progress_Weight_Contribution],
        SUM(ISNULL(a.[Action_Weight_], 0)) AS [Total_Action_Weight],
        CASE WHEN SUM(ISNULL(a.[Action_Weight_], 0)) = 0 THEN 0
             ELSE CAST(SUM(ISNULL(a.[Progress_Weight_Wise], 0)) AS decimal(18,4)) /
                  NULLIF(CAST(SUM(ISNULL(a.[Action_Weight_], 0)) AS decimal(18,4)), 0)
        END AS [Avg_Action_Progress_Pct]
    FROM [dbo].[Action_Plan_RDD_Resultats_des_audits] AS a
    WHERE a.[Ecart_Id] = m.[Id]
      AND a.[Recorded_By] LIKE N'%milestone%'
      AND a.[Recorded_By] NOT LIKE N'%pmbok%'
) AS actionStats";

    // Keep the milestone page's entity matching and the risk module's classification filter.
    private const string SelectedMilestonePredicate = @"
(
    @SelectedEntite = '%%'
    OR m.[Entite] LIKE @SelectedEntite
    OR SUBSTRING(m.[Entite], 8, 6) = SUBSTRING(@SelectedEntite, 8, 6)
    OR EXISTS
    (
        SELECT 1 FROM [dbo].[Entite_List] AS ent
        WHERE ent.[Entite] = m.[Entite]
          AND (ent.[Description_] LIKE @SelectedEntite
            OR ent.[Portfolio] LIKE @SelectedEntite
            OR ent.[Program] LIKE @SelectedEntite)
    )
    OR EXISTS
    (
        SELECT 1 FROM [DB_A65362_qcdb].[dbo].[projects_classification_register] AS pcl
        WHERE pcl.[Name] = m.[Entite]
          AND pcl.[Classification] = @SelectedEntite
    )
)";

    private const string ProjectScopePredicate = @"
(
    @SelectedEntite = '%%'
    OR e.[Entite] LIKE @SelectedEntite
    OR SUBSTRING(e.[Entite], 8, 6) = SUBSTRING(@SelectedEntite, 8, 6)
    OR e.[Description_] LIKE @SelectedEntite
    OR e.[Portfolio] LIKE @SelectedEntite
    OR e.[Program] LIKE @SelectedEntite
    OR EXISTS
    (
        SELECT 1 FROM [DB_A65362_qcdb].[dbo].[projects_classification_register] AS pcl
        WHERE pcl.[Name] = e.[Entite]
          AND pcl.[Classification] = @SelectedEntite
    )
)";

    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "application/json";
        context.Response.ContentEncoding = System.Text.Encoding.UTF8;
        context.Response.TrySkipIisCustomErrors = true;
        context.Response.Headers.Add("X-Content-Type-Options", "nosniff");

        try
        {
            string action = context.Request.QueryString["action"];
            if (!TIM_App.PageAccessService.TryAuthorizeHandler(context, "dpm_milestone_list_v1", action))
                return;
            string selectedEntite = GetSelectedEntite(context);

            if (string.Equals(context.Request.HttpMethod, "GET", StringComparison.OrdinalIgnoreCase))
            {
                if (action == "list")
                {
                    WriteJson(context, 200, new { success = true, data = GetMilestones(selectedEntite) });
                    return;
                }
                if (action == "get")
                {
                    int id = ParseId(context.Request.QueryString["id"]);
                    WriteJson(context, 200, new { success = true, data = GetMilestoneById(id, selectedEntite) });
                    return;
                }
                if (action == "projects")
                {
                    WriteJson(context, 200, new { success = true, data = GetProjects(selectedEntite) });
                    return;
                }
                if (action == "action-plan")
                {
                    int id = ParseId(context.Request.QueryString["id"]);
                    WriteJson(context, 200, new { success = true, data = GetActionPlan(id, selectedEntite) });
                    return;
                }
                if (action == "summary")
                {
                    WriteJson(context, 200, new { success = true, data = GetMilestoneSummary(selectedEntite) });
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

            Dictionary<string, object> body = ReadJsonBody(context);
            if (action == "insert")
            {
                MilestoneRecord milestone = ReadMilestone(body);
                EnsureProjectInScope(milestone.Entite, selectedEntite);
                int id = InsertMilestone(context, milestone);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "update")
            {
                int id = ParseId(GetValue(body, "Id"));
                MilestoneRecord milestone = ReadMilestone(body);
                EnsureProjectInScope(milestone.Entite, selectedEntite);
                UpdateMilestone(context, id, milestone, selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "delete")
            {
                int id = ParseId(GetValue(body, "Id"));
                DeleteMilestone(id, selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "action-insert")
            {
                int milestoneId = ParseId(GetValue(body, "MilestoneId"));
                ActionPlanRecord actionPlan = ReadActionPlan(body);
                int id = InsertActionPlan(context, milestoneId, actionPlan, selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "action-update")
            {
                int id = ParseId(GetValue(body, "Id"));
                int milestoneId = ParseId(GetValue(body, "MilestoneId"));
                ActionPlanRecord actionPlan = ReadActionPlan(body);
                UpdateActionPlan(context, id, milestoneId, actionPlan, selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }
            if (action == "action-delete")
            {
                int id = ParseId(GetValue(body, "Id"));
                int milestoneId = ParseId(GetValue(body, "MilestoneId"));
                DeleteActionPlan(id, milestoneId, selectedEntite);
                WriteJson(context, 200, new { success = true, id = id });
                return;
            }

            WriteJson(context, 400, new { success = false, error = "Unknown action." });
        }
        catch (ConfigurationErrorsException ex)
        {
            Trace.TraceError("Milestone list configuration error: {0}", ex);
            WriteJson(context, 503, new { success = false, error = ex.Message });
        }
        catch (MilestoneActionConflictException)
        {
            WriteJson(context, 409, new
            {
                success = false,
                error = "This milestone has action-plan entries. Resolve or remove them before deleting the milestone."
            });
        }
        catch (KeyNotFoundException ex)
        {
            WriteJson(context, 404, new { success = false, error = ex.Message });
        }
        catch (ArgumentException ex)
        {
            WriteJson(context, 400, new { success = false, error = ex.Message });
        }
        catch (FormatException ex)
        {
            WriteJson(context, 400, new { success = false, error = ex.Message });
        }
        catch (SqlException ex)
        {
            Trace.TraceError("Milestone list SQL request failed: {0}", ex);
            if (ex.Number == 547)
            {
                WriteJson(context, 409, new
                {
                    success = false,
                    error = "This record is linked to another record and cannot be deleted."
                });
                return;
            }
            if (ex.Number == 2628 || ex.Number == 8152)
            {
                WriteJson(context, 400, new
                {
                    success = false,
                    error = "A field exceeds the length allowed by the database."
                });
                return;
            }
            WriteJson(context, 500, new { success = false, error = "The milestone request could not be completed." });
        }
        catch (Exception ex)
        {
            Trace.TraceError("Milestone list request failed: {0}", ex);
            WriteJson(context, 500, new { success = false, error = "The milestone request could not be completed." });
        }
    }

    private static string ConnectionString
    {
        get
        {
            ConnectionStringSettings settings = ConfigurationManager.ConnectionStrings["tim17"];
            if (settings == null || string.IsNullOrWhiteSpace(settings.ConnectionString))
            {
                throw new ConfigurationErrorsException("The tim17 connection string is not configured.");
            }
            return settings.ConnectionString;
        }
    }

    private static string GetSelectedEntite(HttpContext context)
    {
        string selectedEntite = context.Session == null
            ? string.Empty
            : Convert.ToString(context.Session["SelectedEntite"], CultureInfo.InvariantCulture);
        return string.IsNullOrWhiteSpace(selectedEntite) ? "%%" : selectedEntite;
    }

    private static void AddSelectedEntiteParameter(SqlCommand command, string selectedEntite)
    {
        command.Parameters.Add("@SelectedEntite", SqlDbType.NVarChar, 250).Value = selectedEntite;
    }

    private static List<Dictionary<string, object>> GetMilestones(string selectedEntite)
    {
        const string sql = @"
SELECT " + MilestoneSelectColumns + @"
FROM [dbo].[dpm_milestone_list] AS m
INNER JOIN [dbo].[Entite_List] AS e ON e.[Entite] = m.[Entite]
" + MilestoneActionStatsApply + @"
WHERE " + SelectedMilestonePredicate + @"
ORDER BY m.[Entite], m.[Date_], m.[Milestone_No], m.[Id];";

        var rows = new List<Dictionary<string, object>>();
        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            AddSelectedEntiteParameter(command, selectedEntite);
            connection.Open();
            using (SqlDataReader reader = command.ExecuteReader())
            {
                while (reader.Read()) rows.Add(ReadMilestoneRow(reader));
            }
        }
        return rows;
    }

    // ---------------------------------------------------------------------------------------------
    // Milestone summary + efficiency index (everything is calculated here; the browser only renders).
    //
    // Delay = Completion_Date - Date_ in days: > 0 delayed, < 0 early, 0 on the planned day.
    // Milestones without a Completion_Date are pending and never counted as delayed or early.
    //
    // Efficiency index (0-100) = 40% delay performance + 30% action-plan performance
    //                          + 20% risk analysis      + 10% risk action plan.
    //   delay        per measurable milestone 100 when on time / early, falling linearly to 0 at
    //                DelayToleranceDays late. Completed: Completion_Date - Date_. Open and past its planned
    //                date: today - Date_. Open and not yet due: not measured. Rubric = average.
    //   action       weighted progress of the milestone's own action plan (sum progress x weight / sum weight).
    //   risk         equal blend of coverage (milestones with a linked risk), documentation (mitigation AND
    //                response filled) and low threat exposure (P x |I| / 25 for negative-impact risks).
    //   riskAction   weighted progress of the actions attached to the linked risks.
    // A rubric without data (or whose source query fails) is "No data": its weight is not re-spread,
    // and the reason is returned so the page can show it.
    // ---------------------------------------------------------------------------------------------
    private const double DelayToleranceDays = 30.0;
    private const double IndexGoodThreshold = 85.0;
    private const double IndexWarnThreshold = 70.0;

    private sealed class RubricDefinition
    {
        public readonly string Key;
        public readonly string Label;
        public readonly double Weight;
        public RubricDefinition(string key, string label, double weight)
        {
            Key = key;
            Label = label;
            Weight = weight;
        }
    }

    private static readonly RubricDefinition[] EfficiencyRubrics = new RubricDefinition[]
    {
        new RubricDefinition("delay", "Delay performance", 0.40),
        new RubricDefinition("action", "Action-plan performance", 0.30),
        new RubricDefinition("risk", "Risk analysis", 0.20),
        new RubricDefinition("riskAction", "Risk action plan", 0.10)
    };

    private sealed class MilestoneFacts
    {
        public int Id;
        public string Entite;
        public string MandatoryOptional;
        public DateTime? Planned;
        public DateTime? Completion;
        public double ActPww, ActWt;
        public int RiskCnt, RiskDoc;
        public double RiskExp;
        public double RActPww, RActWt;
    }

    private sealed class SourceErrors
    {
        public string Action;
        public string Risk;
        public string RiskAction;
    }

    private sealed class ScopeStats
    {
        public int Total, Completed, Pending, Delayed, DelayDays, Early, EarlyDays, DelayScored, RiskCnt, RiskDoc, RiskMilestones;
        public double DelayScoreSum, ActPww, ActWt, RiskExp, RActPww, RActWt;
        public HashSet<string> Projects = new HashSet<string>(StringComparer.OrdinalIgnoreCase);

        public void Add(MilestoneFacts f, DateTime today)
        {
            Total++;
            if (!string.IsNullOrWhiteSpace(f.Entite)) Projects.Add(f.Entite.Trim());

            int? effectiveDelay = null;
            if (f.Completion.HasValue)
            {
                Completed++;
                if (f.Planned.HasValue)
                {
                    int delta = (int)(f.Completion.Value.Date - f.Planned.Value.Date).TotalDays;
                    if (delta > 0) { Delayed++; DelayDays += delta; }
                    else if (delta < 0) { Early++; EarlyDays += -delta; }
                    effectiveDelay = delta;
                }
            }
            else
            {
                Pending++;
                if (f.Planned.HasValue)
                {
                    int overdue = (int)(today - f.Planned.Value.Date).TotalDays;
                    if (overdue > 0) effectiveDelay = overdue;
                }
            }
            if (effectiveDelay.HasValue)
            {
                double days = effectiveDelay.Value;
                DelayScoreSum += days <= 0 ? 1.0 : (days >= DelayToleranceDays ? 0.0 : 1.0 - days / DelayToleranceDays);
                DelayScored++;
            }

            ActPww += f.ActPww;
            ActWt += f.ActWt;
            RiskCnt += f.RiskCnt;
            RiskDoc += f.RiskDoc;
            RiskExp += f.RiskExp;
            if (f.RiskCnt > 0) RiskMilestones++;
            RActPww += f.RActPww;
            RActWt += f.RActWt;
        }
    }

    private static double ClampPercent(double value)
    {
        return Math.Max(0.0, Math.Min(100.0, value));
    }

    private static Dictionary<string, object> BuildEfficiency(ScopeStats s, SourceErrors errors)
    {
        double?[] scores = new double?[EfficiencyRubrics.Length];
        string[] reasons = new string[EfficiencyRubrics.Length];

        if (s.DelayScored > 0) scores[0] = ClampPercent(s.DelayScoreSum / s.DelayScored * 100.0);
        else reasons[0] = "No completed or overdue milestone to measure.";

        if (errors.Action != null) reasons[1] = "Source unavailable: " + errors.Action;
        else if (s.ActWt > 0) scores[1] = ClampPercent(s.ActPww / s.ActWt * 100.0);
        else reasons[1] = "No weighted action-plan entries on the milestones.";

        if (errors.Risk != null) reasons[2] = "Source unavailable: " + errors.Risk;
        else if (s.RiskCnt > 0)
        {
            double coverage = s.Total > 0 ? Math.Min(1.0, (double)s.RiskMilestones / s.Total) : 0.0;
            double documentation = Math.Min(1.0, (double)s.RiskDoc / s.RiskCnt);
            double lowExposure = 1.0 - Math.Min(1.0, s.RiskExp / s.RiskCnt);
            scores[2] = ClampPercent((coverage + documentation + lowExposure) / 3.0 * 100.0);
        }
        else reasons[2] = "No risk is linked to the milestones.";

        if (errors.RiskAction != null) reasons[3] = "Source unavailable: " + errors.RiskAction;
        else if (s.RActWt > 0) scores[3] = ClampPercent(s.RActPww / s.RActWt * 100.0);
        else reasons[3] = "No weighted actions on the linked risks.";

        double weighted = 0.0;
        var rubricRows = new List<Dictionary<string, object>>();
        var missing = new List<string>();
        for (int i = 0; i < EfficiencyRubrics.Length; i++)
        {
            RubricDefinition rubric = EfficiencyRubrics[i];
            if (scores[i].HasValue)
            {
                weighted += scores[i].Value * rubric.Weight;
            }
            else
            {
                missing.Add(rubric.Label);
            }
            rubricRows.Add(new Dictionary<string, object>
            {
                { "key", rubric.Key },
                { "label", rubric.Label },
                { "weight", rubric.Weight },
                { "score", scores[i].HasValue ? (object)Math.Round(scores[i].Value, 1) : null },
                { "reason", reasons[i] }
            });
        }

        object index = null;
        string band = "none";
        string bandLabel = "No data";
        if (missing.Count < EfficiencyRubrics.Length)
        {
            double value = weighted;
            index = Math.Round(value, 1);
            if (value >= IndexGoodThreshold) { band = "good"; bandLabel = "On track"; }
            else if (value >= IndexWarnThreshold) { band = "warn"; bandLabel = "Watch"; }
            else { band = "bad"; bandLabel = "Critical"; }
        }

        return new Dictionary<string, object>
        {
            { "index", index },
            { "band", band },
            { "bandLabel", bandLabel },
            { "rubrics", rubricRows },
            { "missing", missing }
        };
    }

    private static Dictionary<string, object> ScopeToDictionary(ScopeStats s, SourceErrors errors)
    {
        return new Dictionary<string, object>
        {
            { "total", s.Total },
            { "completed", s.Completed },
            { "pending", s.Pending },
            { "delayed", s.Delayed },
            { "delayDays", s.DelayDays },
            { "early", s.Early },
            { "earlyDays", s.EarlyDays },
            { "projects", s.Projects.Count },
            { "efficiency", BuildEfficiency(s, errors) }
        };
    }

    private static double ReadDouble(SqlDataReader reader, int ordinal)
    {
        return reader.IsDBNull(ordinal) ? 0.0 : Convert.ToDouble(reader.GetValue(ordinal), CultureInfo.InvariantCulture);
    }

    private static int ReadInt(SqlDataReader reader, int ordinal)
    {
        return reader.IsDBNull(ordinal) ? 0 : Convert.ToInt32(reader.GetValue(ordinal), CultureInfo.InvariantCulture);
    }

    private static DateTime? ReadDate(SqlDataReader reader, int ordinal)
    {
        return reader.IsDBNull(ordinal) ? (DateTime?)null : Convert.ToDateTime(reader.GetValue(ordinal), CultureInfo.InvariantCulture);
    }

    // Runs one optional data source. A failure disables only the rubric that needs it.
    private static string TryLoadSource(string name, Action load)
    {
        try
        {
            load();
            return null;
        }
        catch (SqlException ex)
        {
            Trace.TraceError("Milestone summary source '{0}' failed: {1}", name, ex);
            string message = ex.Message ?? string.Empty;
            if (message.Length > 160) message = message.Substring(0, 160) + "...";
            return name + " (SQL error " + ex.Number.ToString(CultureInfo.InvariantCulture) + ": " + message + ")";
        }
    }

    private const string MilestoneResponseIncluded =
        "(r.[Response_Summary] IS NULL OR LTRIM(RTRIM(r.[Response_Summary])) <> N'Dépassé')";

    private static void LoadMilestoneFacts(SqlConnection connection, string selectedEntite, Dictionary<int, MilestoneFacts> facts)
    {
        const string sql = @"
SELECT m.[Id], m.[Entite], m.[Mandatory_Optional], m.[Date_], m.[Completion_Date]
FROM [dbo].[dpm_milestone_list] AS m
INNER JOIN [dbo].[Entite_List] AS e ON e.[Entite] = m.[Entite]
WHERE " + SelectedMilestonePredicate + ";";
        using (var command = new SqlCommand(sql, connection))
        {
            AddSelectedEntiteParameter(command, selectedEntite);
            using (SqlDataReader reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    int id = reader.GetInt32(0);
                    if (facts.ContainsKey(id)) continue;
                    facts[id] = new MilestoneFacts
                    {
                        Id = id,
                        Entite = reader.IsDBNull(1) ? string.Empty : Convert.ToString(reader.GetValue(1), CultureInfo.InvariantCulture),
                        MandatoryOptional = reader.IsDBNull(2) ? string.Empty : Convert.ToString(reader.GetValue(2), CultureInfo.InvariantCulture),
                        Planned = ReadDate(reader, 3),
                        Completion = ReadDate(reader, 4)
                    };
                }
            }
        }
    }

    private static void LoadMilestoneActionStats(SqlConnection connection, Dictionary<int, MilestoneFacts> facts)
    {
        const string sql = @"
SELECT a.[Ecart_Id], SUM(ISNULL(a.[Progress_Weight_Wise], 0)), SUM(ISNULL(a.[Action_Weight_], 0))
FROM [dbo].[Action_Plan_RDD_Resultats_des_audits] AS a
WHERE a.[Recorded_By] LIKE N'%milestone%' AND a.[Recorded_By] NOT LIKE N'%pmbok%'
GROUP BY a.[Ecart_Id];";
        using (var command = new SqlCommand(sql, connection))
        using (SqlDataReader reader = command.ExecuteReader())
        {
            while (reader.Read())
            {
                MilestoneFacts fact;
                if (reader.IsDBNull(0) || !facts.TryGetValue(ReadInt(reader, 0), out fact)) continue;
                fact.ActPww = ReadDouble(reader, 1);
                fact.ActWt = ReadDouble(reader, 2);
            }
        }
    }

    private static void LoadMilestoneRiskStats(SqlConnection connection, Dictionary<int, MilestoneFacts> facts)
    {
        // Impact < 0 = threat; exposure = probability x |impact| / 25 (0..1). Positive impact = opportunity.
        const string sql = @"
SELECT l.[Milestone_Id], COUNT(*),
       SUM(CASE WHEN NULLIF(LTRIM(RTRIM(r.[Mitigation_Summary])), N'') IS NOT NULL
                 AND NULLIF(LTRIM(RTRIM(r.[Response_Summary])), N'') IS NOT NULL THEN 1 ELSE 0 END),
       SUM(CASE WHEN r.[Impact] < 0 THEN (CAST(r.[Probability] AS float) * (-CAST(r.[Impact] AS float))) / 25.0 ELSE 0 END)
FROM [dbo].[dpm_Risk_Milestone_Link] AS l
INNER JOIN [dbo].[dpm_Risk_Register] AS r ON r.[Id] = l.[Risk_Id]
WHERE " + MilestoneResponseIncluded + @"
GROUP BY l.[Milestone_Id];";
        using (var command = new SqlCommand(sql, connection))
        using (SqlDataReader reader = command.ExecuteReader())
        {
            while (reader.Read())
            {
                MilestoneFacts fact;
                if (reader.IsDBNull(0) || !facts.TryGetValue(ReadInt(reader, 0), out fact)) continue;
                fact.RiskCnt = ReadInt(reader, 1);
                fact.RiskDoc = ReadInt(reader, 2);
                fact.RiskExp = ReadDouble(reader, 3);
            }
        }
    }

    private static void LoadMilestoneRiskActionStats(SqlConnection connection, Dictionary<int, MilestoneFacts> facts)
    {
        const string sql = @"
SELECT l.[Milestone_Id], SUM(ISNULL(a.[Progress_Weight_Wise], 0)), SUM(ISNULL(a.[Action_Weight_], 0))
FROM [dbo].[dpm_Risk_Milestone_Link] AS l
INNER JOIN [dbo].[dpm_Risk_Register] AS r ON r.[Id] = l.[Risk_Id]
INNER JOIN [DB_A65362_qcdb].[dbo].[Action_Plan_RDD_Resultats_des_audits] AS a ON a.[Ecart_Id] = r.[Id]
WHERE " + MilestoneResponseIncluded + @"
  AND (a.[Recorded_By] LIKE '%DPM_RISK_REGISTER%' OR RIGHT(RTRIM(a.[Recorded_By]), 10) = '_Risk_mgmt')
GROUP BY l.[Milestone_Id];";
        using (var command = new SqlCommand(sql, connection))
        using (SqlDataReader reader = command.ExecuteReader())
        {
            while (reader.Read())
            {
                MilestoneFacts fact;
                if (reader.IsDBNull(0) || !facts.TryGetValue(ReadInt(reader, 0), out fact)) continue;
                fact.RActPww = ReadDouble(reader, 1);
                fact.RActWt = ReadDouble(reader, 2);
            }
        }
    }

    private static void AddGroupMember(Dictionary<string, ScopeStats> groups, Dictionary<string, string> names,
        string rawName, MilestoneFacts fact, DateTime today)
    {
        string name = string.IsNullOrWhiteSpace(rawName) ? "Unspecified" : rawName.Trim();
        ScopeStats stats;
        if (!groups.TryGetValue(name, out stats))
        {
            stats = new ScopeStats();
            groups[name] = stats;
            names[name] = name;
        }
        stats.Add(fact, today);
    }

    private static List<Dictionary<string, object>> GroupsToList(Dictionary<string, ScopeStats> groups, SourceErrors errors)
    {
        var rows = new List<Dictionary<string, object>>();
        foreach (KeyValuePair<string, ScopeStats> pair in groups)
        {
            Dictionary<string, object> row = ScopeToDictionary(pair.Value, errors);
            row["name"] = pair.Key;
            rows.Add(row);
        }
        return rows;
    }

    private static Dictionary<string, object> GetMilestoneSummary(string selectedEntite)
    {
        var facts = new Dictionary<int, MilestoneFacts>();
        var errors = new SourceErrors();
        using (var connection = new SqlConnection(ConnectionString))
        {
            connection.Open();
            LoadMilestoneFacts(connection, selectedEntite, facts);
            errors.Action = TryLoadSource("Milestone action plan", delegate { LoadMilestoneActionStats(connection, facts); });
            errors.Risk = TryLoadSource("Linked risks", delegate { LoadMilestoneRiskStats(connection, facts); });
            errors.RiskAction = TryLoadSource("Risk action plan", delegate { LoadMilestoneRiskActionStats(connection, facts); });
        }

        DateTime today = DateTime.Today;
        var total = new ScopeStats();
        // Group keys mirror the list page's "group by" options (case-insensitive names).
        var byEntite = new Dictionary<string, ScopeStats>(StringComparer.OrdinalIgnoreCase);
        var byStatus = new Dictionary<string, ScopeStats>(StringComparer.OrdinalIgnoreCase);
        var byMandatory = new Dictionary<string, ScopeStats>(StringComparer.OrdinalIgnoreCase);
        var names = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
        foreach (MilestoneFacts fact in facts.Values)
        {
            total.Add(fact, today);
            AddGroupMember(byEntite, names, fact.Entite, fact, today);
            AddGroupMember(byStatus, names, fact.Completion.HasValue ? "Completed" : "Pending", fact, today);
            AddGroupMember(byMandatory, names, fact.MandatoryOptional, fact, today);
        }

        Dictionary<string, object> summary = ScopeToDictionary(total, errors);
        summary["groups"] = new Dictionary<string, object>
        {
            { "Entite", GroupsToList(byEntite, errors) },
            { "Milestone_Status", GroupsToList(byStatus, errors) },
            { "Mandatory_Optional", GroupsToList(byMandatory, errors) }
        };
        return summary;
    }

    private static Dictionary<string, object> GetMilestoneById(int id, string selectedEntite)
    {
        string sql = @"
SELECT " + MilestoneSelectColumns + @"
FROM [dbo].[dpm_milestone_list] AS m
INNER JOIN [dbo].[Entite_List] AS e ON e.[Entite] = m.[Entite]
" + MilestoneActionStatsApply + @"
WHERE m.[Id] = @Id AND " + SelectedMilestonePredicate + ";";

        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            AddSelectedEntiteParameter(command, selectedEntite);
            connection.Open();
            using (SqlDataReader reader = command.ExecuteReader())
            {
                if (!reader.Read()) throw new KeyNotFoundException("The selected milestone was not found.");
                return ReadMilestoneRow(reader);
            }
        }
    }

    private static List<string> GetProjects(string selectedEntite)
    {
        const string sql = @"
SELECT DISTINCT e.[Entite]
FROM [dbo].[Entite_List] AS e
WHERE " + ProjectScopePredicate + @"
ORDER BY e.[Entite];";

        var projects = new List<string>();
        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            AddSelectedEntiteParameter(command, selectedEntite);
            connection.Open();
            using (SqlDataReader reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    if (!reader.IsDBNull(0))
                        projects.Add(Convert.ToString(reader.GetValue(0), CultureInfo.InvariantCulture));
                }
            }
        }
        return projects;
    }

    private static List<Dictionary<string, object>> GetActionPlan(int id, string selectedEntite)
    {
        // Enforce the same project scope as the parent milestone before returning detail rows.
        GetMilestoneById(id, selectedEntite);
        const string sql = @"
SELECT a.[Id], a.[Causes], a.[Actions], a.[echeance], a.[Taux_d_avancement],
       a.[Commentaires], a.[Responsable], a.[Action_Weight_], a.[Fondee], a.[Revue], a.[Criteres_Effectivite], a.[Criteres_Effecacite]
FROM [dbo].[Action_Plan_RDD_Resultats_des_audits] AS a
INNER JOIN [dbo].[dpm_milestone_list] AS m ON m.[Id] = a.[Ecart_Id]
INNER JOIN [dbo].[Entite_List] AS e ON e.[Entite] = m.[Entite]
WHERE m.[Id] = @Id
  AND " + SelectedMilestonePredicate + @"
  AND a.[Recorded_By] LIKE N'%milestone%'
  AND a.[Recorded_By] NOT LIKE N'%pmbok%'
ORDER BY a.[Id] DESC;";

        var rows = new List<Dictionary<string, object>>();
        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            AddSelectedEntiteParameter(command, selectedEntite);
            connection.Open();
            using (SqlDataReader reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    rows.Add(new Dictionary<string, object>(StringComparer.OrdinalIgnoreCase)
                    {
                        { "Id", Convert.ToInt32(reader["Id"], CultureInfo.InvariantCulture) },
                        { "Causes", ReadNullableString(reader, "Causes") },
                        { "Actions", ReadNullableString(reader, "Actions") },
                        { "echeance", ReadNullableDate(reader, "echeance") },
                        { "Taux_d_avancement", Convert.ToDecimal(reader["Taux_d_avancement"] == DBNull.Value ? 0 : reader["Taux_d_avancement"], CultureInfo.InvariantCulture) },
                        { "Commentaires", ReadNullableString(reader, "Commentaires") },
                        { "Responsable", ReadNullableString(reader, "Responsable") },
                        { "Action_Weight_", Convert.ToDecimal(reader["Action_Weight_"] == DBNull.Value ? 0 : reader["Action_Weight_"], CultureInfo.InvariantCulture) },
                        { "Fondee", ReadNullableString(reader, "Fondee") },
                        { "Revue", ReadNullableString(reader, "Revue") },
                        { "Criteres_Effectivite", ReadNullableString(reader, "Criteres_Effectivite") },
                        { "Criteres_Effecacite", ReadNullableString(reader, "Criteres_Effecacite") }
                    });
                }
            }
        }
        return rows;
    }

    private static Dictionary<string, object> ReadMilestoneRow(SqlDataReader reader)
    {
        return new Dictionary<string, object>(StringComparer.OrdinalIgnoreCase)
        {
            { "Id", reader.GetInt32(reader.GetOrdinal("Id")) },
            { "Entite", ReadNullableString(reader, "Entite") },
            { "Date_", ReadNullableDate(reader, "Date_") },
            { "Milestone_No", ReadNullableString(reader, "Milestone_No") },
            { "Milestone", ReadNullableString(reader, "Milestone") },
            { "Mandatory_Optional", ReadNullableString(reader, "Mandatory_Optional") },
            { "Completion_Date", ReadNullableDate(reader, "Completion_Date") },
            { "Verification", ReadNullableString(reader, "Verification") },
            { "Comments", ReadNullableString(reader, "Comments") },
            { "Recorded_By", ReadNullableString(reader, "Recorded_By") },
            { "Recorded_Date", ReadNullableDateTime(reader, "Recorded_Date") },
            { "Milestone_Status", Convert.ToString(reader["Milestone_Status"], CultureInfo.InvariantCulture) },
            { "Delay_Days", reader.IsDBNull(reader.GetOrdinal("Delay_Days")) ? null : (object)Convert.ToInt32(reader["Delay_Days"], CultureInfo.InvariantCulture) },
            { "Delay_Status", Convert.ToString(reader["Delay_Status"], CultureInfo.InvariantCulture) },
            { "Total_Actions", Convert.ToInt32(reader["Total_Actions"], CultureInfo.InvariantCulture) },
            { "Completed_Actions", Convert.ToInt32(reader["Completed_Actions"], CultureInfo.InvariantCulture) },
            { "Progress_Weight_Contribution", Convert.ToDecimal(reader["Progress_Weight_Contribution"], CultureInfo.InvariantCulture) },
            { "Total_Action_Weight", Convert.ToDecimal(reader["Total_Action_Weight"], CultureInfo.InvariantCulture) },
            { "Avg_Action_Progress_Pct", Convert.ToDecimal(reader["Avg_Action_Progress_Pct"], CultureInfo.InvariantCulture) }
        };
    }

    private static string ReadNullableString(SqlDataReader reader, string field)
    {
        int ordinal = reader.GetOrdinal(field);
        return reader.IsDBNull(ordinal) ? string.Empty :
            Convert.ToString(reader.GetValue(ordinal), CultureInfo.InvariantCulture);
    }

    private static string ReadNullableDate(SqlDataReader reader, string field)
    {
        int ordinal = reader.GetOrdinal(field);
        return reader.IsDBNull(ordinal) ? string.Empty :
            Convert.ToDateTime(reader.GetValue(ordinal), CultureInfo.InvariantCulture).ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
    }

    private static string ReadNullableDateTime(SqlDataReader reader, string field)
    {
        int ordinal = reader.GetOrdinal(field);
        return reader.IsDBNull(ordinal) ? string.Empty :
            Convert.ToDateTime(reader.GetValue(ordinal), CultureInfo.InvariantCulture).ToString("yyyy-MM-ddTHH:mm:ss", CultureInfo.InvariantCulture);
    }

    private static void EnsureProjectInScope(string entite, string selectedEntite)
    {
        const string sql = @"
SELECT COUNT(1)
FROM [dbo].[Entite_List] AS e
WHERE e.[Entite] = @Entite AND " + ProjectScopePredicate + ";";

        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            AddText(command, "@Entite", entite);
            AddSelectedEntiteParameter(command, selectedEntite);
            connection.Open();
            if (Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture) == 0)
                throw new ArgumentException("Select a project available in the current project scope.");
        }
    }

    private static int InsertMilestone(HttpContext context, MilestoneRecord milestone)
    {
        const string sql = @"
INSERT INTO [dbo].[dpm_milestone_list]
    ([Entite], [Date_], [Milestone_No], [Milestone], [Mandatory_Optional],
     [Completion_Date], [Verification], [Comments], [Recorded_By], [Recorded_Date])
VALUES
    (@Entite, @Date_, @Milestone_No, @Milestone, @Mandatory_Optional,
     @Completion_Date, @Verification, @Comments, @Recorded_By, @Recorded_Date);
SELECT CAST(SCOPE_IDENTITY() AS int);";

        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            AddMilestoneParameters(command, milestone);
            AddAuditParameters(command, context);
            connection.Open();
            return Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture);
        }
    }

    private static void UpdateMilestone(HttpContext context, int id, MilestoneRecord milestone, string selectedEntite)
    {
        string sql = @"
UPDATE m
SET [Entite] = @Entite, [Date_] = @Date_, [Milestone_No] = @Milestone_No,
    [Milestone] = @Milestone, [Mandatory_Optional] = @Mandatory_Optional,
    [Completion_Date] = @Completion_Date, [Verification] = @Verification,
    [Comments] = @Comments, [Recorded_By] = @Recorded_By, [Recorded_Date] = @Recorded_Date
FROM [dbo].[dpm_milestone_list] AS m
INNER JOIN [dbo].[Entite_List] AS e ON e.[Entite] = m.[Entite]
WHERE m.[Id] = @Id AND " + SelectedMilestonePredicate + ";";

        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            AddMilestoneParameters(command, milestone);
            AddAuditParameters(command, context);
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            AddSelectedEntiteParameter(command, selectedEntite);
            connection.Open();
            if (command.ExecuteNonQuery() != 1)
                throw new KeyNotFoundException("The selected milestone was not found in the current project scope.");
        }
    }

    private static void DeleteMilestone(int id, string selectedEntite)
    {
        using (var connection = new SqlConnection(ConnectionString))
        {
            connection.Open();
            using (SqlTransaction transaction = connection.BeginTransaction(IsolationLevel.Serializable))
            {
                string scopeSql = @"
SELECT m.[Id]
FROM [dbo].[dpm_milestone_list] AS m WITH (UPDLOCK, HOLDLOCK)
INNER JOIN [dbo].[Entite_List] AS e ON e.[Entite] = m.[Entite]
WHERE m.[Id] = @Id AND " + SelectedMilestonePredicate + ";";
                using (var scopeCommand = new SqlCommand(scopeSql, connection, transaction))
                {
                    scopeCommand.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                    AddSelectedEntiteParameter(scopeCommand, selectedEntite);
                    if (scopeCommand.ExecuteScalar() == null)
                        throw new KeyNotFoundException("The selected milestone was not found in the current project scope.");
                }

                const string actionSql = @"
SELECT TOP (1) 1
FROM [dbo].[Action_Plan_RDD_Resultats_des_audits] WITH (UPDLOCK, HOLDLOCK)
WHERE [Ecart_Id] = @Id
  AND [Recorded_By] LIKE N'%milestone%'
  AND [Recorded_By] NOT LIKE N'%pmbok%';";
                using (var actionCommand = new SqlCommand(actionSql, connection, transaction))
                {
                    actionCommand.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                    if (actionCommand.ExecuteScalar() != null)
                        throw new MilestoneActionConflictException();
                }

                string deleteSql = @"
DELETE m
FROM [dbo].[dpm_milestone_list] AS m
INNER JOIN [dbo].[Entite_List] AS e ON e.[Entite] = m.[Entite]
WHERE m.[Id] = @Id AND " + SelectedMilestonePredicate + ";";
                using (var deleteCommand = new SqlCommand(deleteSql, connection, transaction))
                {
                    deleteCommand.Parameters.Add("@Id", SqlDbType.Int).Value = id;
                    AddSelectedEntiteParameter(deleteCommand, selectedEntite);
                    if (deleteCommand.ExecuteNonQuery() != 1)
                        throw new KeyNotFoundException("The selected milestone was not found in the current project scope.");
                }
                transaction.Commit();
            }
        }
    }

    private static ActionPlanRecord ReadActionPlan(Dictionary<string, object> values)
    {
        ActionPlanRecord record = new ActionPlanRecord
        {
            Causes = GetString(values, "Causes", false),
            Actions = GetString(values, "Actions", true),
            Deadline = GetNullableDate(values, "echeance"),
            Progress = GetDecimal(values, "Taux_d_avancement", 0),
            Comments = GetString(values, "Commentaires", false),
            Responsible = GetString(values, "Responsable", false),
            Weight = GetDecimal(values, "Action_Weight_", 0),
            Founded = GetString(values, "Fondee", false),
            Review = GetString(values, "Revue", false),
            EffectivenessCriteria = GetString(values, "Criteres_Effectivite", false),
            EfficiencyCriteria = GetString(values, "Criteres_Effecacite", false)
        };
        if (record.Progress < 0 || record.Progress > 1)
            throw new ArgumentException("Action progress must be between 0 and 1.");
        if (record.Weight < 0)
            throw new ArgumentException("Action weight cannot be negative.");
        return record;
    }

    private static decimal GetDecimal(Dictionary<string, object> values, string name, decimal defaultValue)
    {
        string text = GetString(values, name, false);
        if (string.IsNullOrWhiteSpace(text)) return defaultValue;
        decimal result;
        if (!decimal.TryParse(text, NumberStyles.Number, CultureInfo.InvariantCulture, out result))
            throw new ArgumentException(name + " must be a valid number.");
        return result;
    }

    private static int InsertActionPlan(HttpContext context, int milestoneId, ActionPlanRecord record, string selectedEntite)
    {
        Dictionary<string, object> milestone = GetMilestoneById(milestoneId, selectedEntite);
        const string sql = @"
INSERT INTO [dbo].[Action_Plan_RDD_Resultats_des_audits]
    ([Entite], [Ecart_Id], [Causes], [Actions], [echeance], [Taux_d_avancement], [Commentaires],
     [Recorded_By], [Recorded_Date], [Responsable], [Action_Weight_], [Fondee], [Revue],
     [Criteres_Effectivite], [Criteres_Effecacite])
VALUES
    (@Entite, @Ecart_Id, @Causes, @Actions, @echeance, @Taux_d_avancement, @Commentaires,
     @Recorded_By, @Recorded_Date, @Responsable, @Action_Weight_, @Fondee, @Revue,
     @Criteres_Effectivite, @Criteres_Effecacite);
SELECT CAST(SCOPE_IDENTITY() AS int);";
        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            AddActionPlanParameters(command, context, milestoneId, milestone, record);
            connection.Open();
            return Convert.ToInt32(command.ExecuteScalar(), CultureInfo.InvariantCulture);
        }
    }

    private static void UpdateActionPlan(HttpContext context, int id, int milestoneId, ActionPlanRecord record, string selectedEntite)
    {
        Dictionary<string, object> milestone = GetMilestoneById(milestoneId, selectedEntite);
        const string sql = @"
UPDATE [dbo].[Action_Plan_RDD_Resultats_des_audits]
SET [Entite] = @Entite, [Ecart_Id] = @Ecart_Id, [Causes] = @Causes, [Actions] = @Actions,
    [echeance] = @echeance, [Taux_d_avancement] = @Taux_d_avancement, [Commentaires] = @Commentaires,
    [Recorded_By] = @Recorded_By, [Recorded_Date] = @Recorded_Date, [Responsable] = @Responsable,
    [Action_Weight_] = @Action_Weight_, [Fondee] = @Fondee, [Revue] = @Revue,
    [Criteres_Effectivite] = @Criteres_Effectivite, [Criteres_Effecacite] = @Criteres_Effecacite
WHERE [Id] = @Id AND [Ecart_Id] = @Ecart_Id
  AND [Recorded_By] LIKE N'%milestone%' AND [Recorded_By] NOT LIKE N'%pmbok%';";
        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            AddActionPlanParameters(command, context, milestoneId, milestone, record);
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            connection.Open();
            if (command.ExecuteNonQuery() != 1)
                throw new KeyNotFoundException("The action-plan entry was not found for this milestone.");
        }
    }

    private static void DeleteActionPlan(int id, int milestoneId, string selectedEntite)
    {
        GetMilestoneById(milestoneId, selectedEntite);
        const string sql = @"
DELETE FROM [dbo].[Action_Plan_RDD_Resultats_des_audits]
WHERE [Id] = @Id AND [Ecart_Id] = @MilestoneId
  AND [Recorded_By] LIKE N'%milestone%' AND [Recorded_By] NOT LIKE N'%pmbok%';";
        using (var connection = new SqlConnection(ConnectionString))
        using (var command = new SqlCommand(sql, connection))
        {
            command.Parameters.Add("@Id", SqlDbType.Int).Value = id;
            command.Parameters.Add("@MilestoneId", SqlDbType.Int).Value = milestoneId;
            connection.Open();
            if (command.ExecuteNonQuery() != 1)
                throw new KeyNotFoundException("The action-plan entry was not found for this milestone.");
        }
    }

    private static void AddActionPlanParameters(SqlCommand command, HttpContext context, int milestoneId,
        Dictionary<string, object> milestone, ActionPlanRecord record)
    {
        AddText(command, "@Entite", Convert.ToString(milestone["Entite"], CultureInfo.InvariantCulture));
        command.Parameters.Add("@Ecart_Id", SqlDbType.Int).Value = milestoneId;
        AddText(command, "@Causes", record.Causes);
        AddText(command, "@Actions", record.Actions);
        AddNullableDate(command, "@echeance", record.Deadline);
        AddActionDecimal(command, "@Taux_d_avancement", record.Progress);
        AddText(command, "@Commentaires", record.Comments);
        AddText(command, "@Recorded_By", "Milestone_" + GetCurrentUser(context) + "_milestone_mgmt");
        command.Parameters.Add("@Recorded_Date", SqlDbType.DateTime).Value = DateTime.UtcNow.AddHours(1);
        AddText(command, "@Responsable", record.Responsible);
        AddActionDecimal(command, "@Action_Weight_", record.Weight);
        AddText(command, "@Fondee", record.Founded);
        AddText(command, "@Revue", record.Review);
        AddText(command, "@Criteres_Effectivite", record.EffectivenessCriteria);
        AddText(command, "@Criteres_Effecacite", record.EfficiencyCriteria);
    }

    private static void AddActionDecimal(SqlCommand command, string name, decimal value)
    {
        SqlParameter parameter = command.Parameters.Add(name, SqlDbType.Decimal);
        parameter.Precision = 18;
        parameter.Scale = 4;
        parameter.Value = value;
    }
    private static void AddMilestoneParameters(SqlCommand command, MilestoneRecord milestone)
    {
        AddText(command, "@Entite", milestone.Entite);
        command.Parameters.Add("@Date_", SqlDbType.DateTime).Value = milestone.PlannedDate;
        AddText(command, "@Milestone_No", milestone.MilestoneNumber);
        AddText(command, "@Milestone", milestone.Milestone);
        AddText(command, "@Mandatory_Optional", milestone.MandatoryOptional);
        AddNullableDate(command, "@Completion_Date", milestone.CompletionDate);
        AddText(command, "@Verification", milestone.Verification);
        AddText(command, "@Comments", milestone.Comments);
    }

    private static void AddAuditParameters(SqlCommand command, HttpContext context)
    {
        AddText(command, "@Recorded_By", GetCurrentUser(context));
        command.Parameters.Add("@Recorded_Date", SqlDbType.DateTime).Value = DateTime.Now;
    }

    private static void AddText(SqlCommand command, string name, string value)
    {
        command.Parameters.Add(name, SqlDbType.NVarChar, -1).Value =
            string.IsNullOrWhiteSpace(value) ? (object)DBNull.Value : value.Trim();
    }

    private static void AddNullableDate(SqlCommand command, string name, DateTime? value)
    {
        command.Parameters.Add(name, SqlDbType.DateTime).Value = value.HasValue ? (object)value.Value : DBNull.Value;
    }

    private static MilestoneRecord ReadMilestone(Dictionary<string, object> values)
    {
        return new MilestoneRecord
        {
            Entite = GetString(values, "Entite", true),
            PlannedDate = GetRequiredDate(values, "Date_"),
            MilestoneNumber = GetString(values, "Milestone_No", false),
            Milestone = GetString(values, "Milestone", true),
            MandatoryOptional = GetString(values, "Mandatory_Optional", false),
            CompletionDate = GetNullableDate(values, "Completion_Date"),
            Verification = GetString(values, "Verification", false),
            Comments = GetString(values, "Comments", false)
        };
    }

    private static string GetString(Dictionary<string, object> values, string name, bool required)
    {
        object value = GetValue(values, name);
        string text = value == null ? string.Empty : Convert.ToString(value, CultureInfo.InvariantCulture).Trim();
        if (required && string.IsNullOrWhiteSpace(text)) throw new ArgumentException(name + " is required.");
        return text;
    }

    private static DateTime GetRequiredDate(Dictionary<string, object> values, string name)
    {
        DateTime? result = GetNullableDate(values, name);
        if (!result.HasValue) throw new ArgumentException(name + " is required.");
        return result.Value;
    }

    private static DateTime? GetNullableDate(Dictionary<string, object> values, string name)
    {
        string text = GetString(values, name, false);
        if (string.IsNullOrWhiteSpace(text)) return null;
        DateTime result;
        if (!DateTime.TryParseExact(text, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out result))
            throw new ArgumentException(name + " must be a valid date in YYYY-MM-DD format.");
        return result;
    }

    private static Dictionary<string, object> ReadJsonBody(HttpContext context)
    {
        if (context.Request.ContentLength > 1024 * 1024) throw new ArgumentException("The request body is too large.");
        string contentType = context.Request.ContentType ?? string.Empty;
        if (!contentType.StartsWith("application/json", StringComparison.OrdinalIgnoreCase))
            throw new ArgumentException("Requests must use application/json.");

        string json;
        using (var reader = new StreamReader(context.Request.InputStream)) json = reader.ReadToEnd();
        Dictionary<string, object> body = new JavaScriptSerializer().Deserialize<Dictionary<string, object>>(json);
        if (body == null) throw new ArgumentException("A JSON object is required.");
        return body;
    }

    private static object GetValue(Dictionary<string, object> values, string name)
    {
        object value;
        return values.TryGetValue(name, out value) ? value : null;
    }

    private static int ParseId(object value)
    {
        int id;
        if (!int.TryParse(Convert.ToString(value, CultureInfo.InvariantCulture), out id) || id <= 0)
            throw new ArgumentException("A valid milestone ID is required.");
        return id;
    }



    private static string GetCurrentUser(HttpContext context)
    {
        object sessionUser = context.Session == null ? null : context.Session["User"];
        string user = sessionUser == null ? string.Empty : Convert.ToString(sessionUser, CultureInfo.InvariantCulture).Trim();
        if (!string.IsNullOrWhiteSpace(user) && !string.Equals(user, "Guest", StringComparison.OrdinalIgnoreCase)) return user;

        object sessionUsername = context.Session == null ? null : context.Session["Username"];
        user = sessionUsername == null ? string.Empty : Convert.ToString(sessionUsername, CultureInfo.InvariantCulture).Trim();
        if (!string.IsNullOrWhiteSpace(user) && !string.Equals(user, "Guest", StringComparison.OrdinalIgnoreCase)) return user;

        if (context.User != null && context.User.Identity != null &&
            context.User.Identity.IsAuthenticated && !string.IsNullOrWhiteSpace(context.User.Identity.Name))
            return context.User.Identity.Name;
        return "Unknown";
    }

    private static void WriteJson(HttpContext context, int statusCode, object value)
    {
        context.Response.StatusCode = statusCode;
        context.Response.Write(new JavaScriptSerializer().Serialize(value));
    }

    public bool IsReusable { get { return false; } }

    private sealed class MilestoneActionConflictException : Exception { }

    private sealed class ActionPlanRecord
    {
        public string Causes { get; set; }
        public string Actions { get; set; }
        public DateTime? Deadline { get; set; }
        public decimal Progress { get; set; }
        public string Comments { get; set; }
        public string Responsible { get; set; }
        public decimal Weight { get; set; }
        public string Founded { get; set; }
        public string Review { get; set; }
        public string EffectivenessCriteria { get; set; }
        public string EfficiencyCriteria { get; set; }
    }

    private sealed class MilestoneRecord
    {
        public string Entite { get; set; }
        public DateTime PlannedDate { get; set; }
        public string MilestoneNumber { get; set; }
        public string Milestone { get; set; }
        public string MandatoryOptional { get; set; }
        public DateTime? CompletionDate { get; set; }
        public string Verification { get; set; }
        public string Comments { get; set; }
    }
}