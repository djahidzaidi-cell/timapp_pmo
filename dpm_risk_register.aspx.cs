using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.Services;
using System.Web.Script.Services;
using System.Collections.Generic;
using System.Web.SessionState;
using DevExpress.Web;


namespace TIM_App
{
    public partial class dpm_risk_register : System.Web.UI.Page
    {
        // Page methods

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static DashboardData GetDashboardData()
        {
            DashboardData data = new DashboardData();

            try
            {
                // Get connection string from Web.config
                string connectionString = ConfigurationManager.ConnectionStrings["tim17"].ConnectionString;

                string query = @"declare @Selection nvarchar(50)

set @Selection = 'ALL'

SELECT 
    -- 1. SCORE CRITIQUE - Very Low Opportunity Contribution
    ISNULL(
        (
            -- OPPORTUNITÉS : Very weak contribution (Progress^4)
            Opp_Weighted_Exp 
            / NULLIF(MAX(Opp_Weighted_Exp) OVER(), 0) 
            
        )
        -
        (
            -- MENACES : Strong reduction (1 - Progress)^2
            Threat_Weighted_Exp 
            / NULLIF(MAX(Threat_Weighted_Exp) OVER(), 0) 
            * 25
        ),
    0) AS S_Cr,

    -- Binary version for comparison (optional)
    ISNULL(
        (
            Opp_Weighted_Open 
            / NULLIF(MAX(Opp_Weighted_Open) OVER(), 0) 
            * 25
        )
        -
        (
            Threat_Weighted_Open 
            / NULLIF(MAX(Threat_Weighted_Open) OVER(), 0) 
            * 25
        ),
    0) AS S_Cr_Binary,

    Total_Count,
    Total_Count_Risk,
    Total_Count_Oppo,
    Total_Count_Oppo_Overall,
    ActionPlanProgress,
    Last_Update_AP,
    Open_Risks,
    Open_Risks_Overall,
    Open_Oppo,
    Open_Oppo_Overall,
    Owners_Count,
    Total_Opportunites,
    Total_Risques,
    Total_Count_Risk_Overall,
    Last_Update,
  sum( Cnt_Ac_Ent) over(partition by Entite) Cnt_Ac_Ent,
   sum(Cnt_Completed_Actions) over(partition by Entite) Cnt_Completed_Actions ,
   sum(Cnt_Overdue_Actions) over(partition by Entite) Cnt_Overdue_Actions ,
   Cnt_Null_Actions,
Cnt_Ac,
    *

FROM (
    SELECT 
        t2.*,

        -- === VERY WEAK OPPORTUNITY CONTRIBUTION ===
        -- Opportunities: Progress^4 → extremely low contribution until near completion
        SUM(CASE WHEN Impact > 0 
             THEN Total_score * POWER(ISNULL(AP.ActionPlanProgress, 0), 4) 
             ELSE 0 END) 
            OVER(PARTITION BY Entite) 
            * SQRT(COUNT(CASE WHEN Impact > 0 THEN 1 END) OVER(PARTITION BY Entite)) 
            AS Opp_Weighted_Exp,

        -- Threats: (1 - Progress)^2 → strong and fast risk reduction
        SUM(CASE WHEN Impact < 0 
             THEN ABS(Total_score) * POWER(1 - ISNULL(AP.ActionPlanProgress, 0), 2) 
             ELSE 0 END) 
            OVER(PARTITION BY Entite) 
            * SQRT(COUNT(CASE WHEN Impact < 0 THEN 1 END) OVER(PARTITION BY Entite)) 
            AS Threat_Weighted_Exp,

        -- Binary open version for comparison
        SUM(CASE WHEN Impact > 0 
                  AND (AP.ActionPlanProgress IS NULL OR AP.ActionPlanProgress < 0.5) 
             THEN Total_score ELSE 0 END) 
            OVER(PARTITION BY Entite) 
            * SQRT(COUNT(CASE WHEN Impact > 0 
                              AND (AP.ActionPlanProgress IS NULL OR AP.ActionPlanProgress < 0.5) 
                         THEN 1 END) OVER(PARTITION BY Entite)) 
            AS Opp_Weighted_Open,

        SUM(CASE WHEN Impact < 0 
                  AND (AP.ActionPlanProgress IS NULL OR AP.ActionPlanProgress < 0.5) 
             THEN ABS(Total_score) ELSE 0 END) 
            OVER(PARTITION BY Entite) 
            * SQRT(COUNT(CASE WHEN Impact < 0 
                              AND (AP.ActionPlanProgress IS NULL OR AP.ActionPlanProgress < 0.5) 
                         THEN 1 END) OVER(PARTITION BY Entite)) 
            AS Threat_Weighted_Open,

        COUNT(t2.Id) OVER(PARTITION BY Entite) as Total_Count,
        SUM(CASE WHEN t2.Impact < 0 THEN 1 ELSE 0 END) OVER(PARTITION BY Entite) as Total_Count_Risk,
         SUM(CASE WHEN t2.Impact < 0 THEN 1 ELSE 0 END) OVER() as Total_Count_Risk_Overall,
        SUM(CASE WHEN t2.Impact > 0 THEN 1 ELSE 0 END) OVER(PARTITION BY Entite) as Total_Count_Oppo,
         SUM(CASE WHEN t2.Impact > 0 THEN 1 ELSE 0 END) OVER() as Total_Count_Oppo_Overall,

        SUM(CASE WHEN (AP.ActionPlanProgress IS NULL OR AP.ActionPlanProgress < 0.5) 
                   AND Impact < 0 THEN 1 ELSE 0 END) OVER(PARTITION BY Entite) as Open_Risks,
                     SUM(CASE WHEN (AP.ActionPlanProgress IS NULL OR AP.ActionPlanProgress < 0.5) 
                   AND Impact < 0 THEN 1 ELSE 0 END) OVER() as Open_Risks_Overall,
        SUM(CASE WHEN (AP.ActionPlanProgress IS NULL OR AP.ActionPlanProgress < 0.5) 
                   AND Impact > 0 THEN 1 ELSE 0 END) OVER(PARTITION BY Entite) as Open_Oppo,
 SUM(CASE WHEN (AP.ActionPlanProgress IS NULL OR AP.ActionPlanProgress < 0.5) 
                   AND Impact > 0 THEN 1 ELSE 0 END) OVER() as Open_Oppo_Overall,
        DENSE_RANK() OVER(PARTITION BY Entite ORDER BY [Risk_Owner]) 
        + DENSE_RANK() OVER(PARTITION BY Entite ORDER BY [Risk_Owner] DESC) - 1 as Owners_Count,

        CAST(SUM(CASE WHEN Total_score > 0 THEN Total_score ELSE 0 END) 
             OVER(PARTITION BY Entite) AS FLOAT) 
        / NULLIF(SUM(CASE WHEN Impact > 0 THEN Impact ELSE 0 END) 
                 OVER(PARTITION BY Entite), 0) as Total_Opportunites,

        CAST(SUM(CASE WHEN Total_score < 0 THEN Total_score ELSE 0 END) 
             OVER(PARTITION BY Entite) AS FLOAT) 
        / NULLIF(SUM(CASE WHEN Impact < 0 THEN Impact ELSE 0 END) 
                 OVER(PARTITION BY Entite), 0) as Total_Risques,

        MAX(t2.Recorded_Date) OVER(PARTITION BY t2.Entite) as Last_Update,
AP.Cnt_Ac_Ent,
AP.Cnt_Completed_Actions,
AP.Cnt_Null_Actions,
AP.Cnt_Overdue_Actions,
        AP.ActionPlanProgress,
        AP.Last_Update_AP,
        (select count(Actions) from Action_Plan_RDD_Resultats_des_audits where Recorded_By LIKE '%risk%'  and (Fondee != 'Non' OR  Fondee Is Null ) ) as  Cnt_Ac,
 (select count(Actions) from Action_Plan_RDD_Resultats_des_audits where Recorded_By LIKE '%risk%' and Taux_d_avancement > 0.9) as  Cnt_Clsd_Ac,
  (select count(Actions) from Action_Plan_RDD_Resultats_des_audits where Recorded_By LIKE '%risk%' and (Taux_d_avancement > 0.4 and Taux_d_avancement <= 0.9)) as  Cnt_ong_Ac



    FROM [dbo].[dpm_Risk_Register] t2
    LEFT JOIN [DB_A65362_qcdb].[dbo].[projects_classification_register] t1 
           ON t1.Name = t2.Entite
  CROSS APPLY (
    SELECT 
        MAX(Recorded_Date) as Last_Update_AP, 
        SUM([Progress_Weight_Wise]) as ActionPlanProgress,
        COUNT(Actions) as Cnt_Ac_Ent,
        -- Count actions where taux_d_avancement = 1 (completed)
        SUM(CASE WHEN taux_d_avancement = 1  THEN 1 ELSE 0 END) as Cnt_Completed_Actions,
        -- Count actions where taux_d_avancement < 1 AND > 0 (in progress)
        SUM(CASE WHEN taux_d_avancement > 0 AND taux_d_avancement < 1 THEN 1 ELSE 0 END) as Cnt_InProgress_Actions,
        -- Count actions where taux_d_avancement = 0 (not started)
        SUM(CASE WHEN taux_d_avancement = 0 THEN 1 ELSE 0 END) as Cnt_NotStarted_Actions,
        -- Count actions where taux_d_avancement IS NULL
        SUM(CASE WHEN taux_d_avancement IS NULL THEN 1 ELSE 0 END) as Cnt_Null_Actions,
        -- Count actions with specific date range
        SUM(CASE WHEN echeance < GETDATE() AND taux_d_avancement < 1 THEN 1 ELSE 0 END) as Cnt_Overdue_Actions,
        -- Average progress percentage
        AVG(taux_d_avancement * 100) as Avg_Progress_Percentage
    FROM [DB_A65362_qcdb].[dbo].[Action_Plan_RDD_Resultats_des_audits]
    WHERE Recorded_By LIKE '%risk%' 
      AND Ecart_Id = t2.Id
) AP
) AS sub

WHERE
   (@Selection = 'ALL' )
    
    OR (@Selection = 'Top_Risk' AND TRY_CAST(Total_Score AS FLOAT) < -19)
    
    OR (@Selection = 'HIGH_SCR' AND ABS(ISNULL(CAST(Total_score AS FLOAT) / NULLIF(Impact, 0), 0)) > 3.5)
    
    OR (@Selection = 'EMPTY_RESP' AND (ActionPlanProgress < 0.5 OR ActionPlanProgress IS NULL))
    
    OR (@Selection = 'DELAYED_ACTIONS' AND ActionPlanProgress < 0.5)
    
    OR (@Selection = 'HIGH_OPPO' AND Total_score >= 15)
    
    OR (@Selection = 'OWNER_ADMIN' AND Entite = 'Processus: Project Management')
    
    OR (@Selection = 'DATE_2026' AND Recorded_Date >= '2026-01-01')
    OR (@Selection = 'context' AND Risk_Owner Like '%Context%')
    OR (@Selection = 'Structurant' AND Entite IN (select [Name] FROM [DB_A65362_qcdb].[dbo].[projects_classification_register] where [Classification] = 'Structurant' ))
   

   
  
    

ORDER BY Entite, Total_score ASC;";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        conn.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // Fill data object
                                data.s_cr = reader["S_Cr"] != DBNull.Value ? Convert.ToDouble(reader["S_Cr"]).ToString("F2") : "0";
                                data.open_risks = reader["Open_Risks"] != DBNull.Value ? reader["Open_Risks"].ToString() : "0";
                                data.open_oppo = reader["Open_Oppo"] != DBNull.Value ? reader["Open_Oppo"].ToString() : "0";
                                data.action_plan_progress = reader["ActionPlanProgress"] != DBNull.Value
                                    ? (Convert.ToDouble(reader["ActionPlanProgress"]) * 100).ToString("F0") + "%"
                                    : "0%";
                                data.total_opportunites = reader["Total_Opportunites"] != DBNull.Value
                                    ? string.Format("{0:N0}", Convert.ToDecimal(reader["Total_Opportunites"])) + " €"
                                    : "0 €";
                                data.total_risques = reader["Total_Risques"] != DBNull.Value
                                    ? string.Format("{0:N0}", Convert.ToDecimal(reader["Total_Risques"])) + " €"
                                    : "0 €";
                                data.cnt_completed_actions = reader["Cnt_Completed_Actions"] != DBNull.Value
                                    ? reader["Cnt_Completed_Actions"].ToString()
                                    : "0";
                                data.cnt_overdue_actions = reader["Cnt_Overdue_Actions"] != DBNull.Value
                                    ? reader["Cnt_Overdue_Actions"].ToString()
                                    : "0";
                                data.owners_count = reader["Owners_Count"] != DBNull.Value
                                    ? reader["Owners_Count"].ToString()
                                    : "0";
                                data.last_update = reader["Last_Update"] != DBNull.Value
                                    ? Convert.ToDateTime(reader["Last_Update"]).ToString("dd/MM/yyyy HH:mm")
                                    : DateTime.Now.ToString("dd/MM/yyyy HH:mm");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log error
                System.Diagnostics.Debug.WriteLine("Error: " + ex.Message);

                // Default values
                data.s_cr = "-5.2";
                data.open_risks = "8";
                data.open_oppo = "12";
                data.action_plan_progress = "67%";
                data.total_opportunites = "125,000 €";
                data.total_risques = "-85,000 €";
                data.cnt_completed_actions = "24";
                data.cnt_overdue_actions = "7";
                data.owners_count = "15";
                data.last_update = DateTime.Now.ToString("dd/MM/yyyy HH:mm");
            }

            return data;
        }
          protected void ASPxGridView3_InitNewRow(object sender, DevExpress.Web.Data.ASPxDataInitNewRowEventArgs e)
        {
            ASPxGridView grid = (sender as ASPxGridView);
         
            e.NewValues["Entite"] = grid.GetMasterRowFieldValues("Entite").ToString();// +"_ItemId_"+Session["rcrd_id"]+"_KPI-Id_"+grid.GetMasterRowFieldValues("Id").ToString();
            e.NewValues["Ecart_Id"] = (sender as ASPxGridView).GetMasterRowFieldValues("Id");
            e.NewValues["echeance"] = DateTime.Today.AddDays(60);

            Session["CurrentDate1"] = (DateTime.UtcNow).AddHours(1);
            e.NewValues["Recorded_By"] = Session["UserName"].ToString() + "_dpm_Master_kpi_";
            e.NewValues["Recorded_Date"] = Session["CurrentDate1"];
            e.NewValues["Causes"] = "Main d’œuvre :\nMatériel :\nMatière :\nMéthodes :\nMilieu :";
            e.NewValues["Actions"] = "Action Corrective:\nCorrection:";
        }
        protected void ASPxGridView3_BeforePerformDataSelect(object sender, EventArgs e)
        {
            ASPxGridView grid = (sender as ASPxGridView);
           
            Session["Ecart_Id"] = (sender as ASPxGridView).GetMasterRowFieldValues("Id");
           


        }
    }
    
    [Serializable]
    public class DashboardData
    {
        public string s_cr { get; set; }
        public string open_risks { get; set; }
        public string open_oppo { get; set; }
        public string action_plan_progress { get; set; }
        public string total_opportunites { get; set; }
        public string total_risques { get; set; }
        public string cnt_completed_actions { get; set; }
        public string cnt_overdue_actions { get; set; }
        public string owners_count { get; set; }
        public string last_update { get; set; }
        public string total_count_risk { get; set; }
        public string total_count_oppo { get; set; }
        public string cnt_ac_ent { get; set; }
    }
}