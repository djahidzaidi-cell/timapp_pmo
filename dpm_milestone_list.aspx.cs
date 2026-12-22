using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Data.SqlClient;
using System.Configuration;
using System.Drawing;
using System.Text;
using DevExpress.Web;
using System.Data.Sql;
using System.Web.UI.HtmlControls;

namespace TIM_App
{
    public partial class dpm_milestone_list : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void ASPxGridViewro_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["Action_Id"] = (sender as ASPxGridView).GetMasterRowFieldValues("Id");
            //Session["Ecart_Id"] = (sender as ASPxGridView).GetMasterRowFieldValues("Id");
            //Session["Entite"] = (sender as ASPxGridView).GetMasterRowFieldValues("Entite");

        }
        protected void ASPxGridViewro_InitNewRow(object sender, DevExpress.Web.Data.ASPxDataInitNewRowEventArgs e)
        {
            ASPxGridView grid = (sender as ASPxGridView);
            e.NewValues["Action_Id"] = grid.GetMasterRowFieldValues("Id");

            //e.NewValues["Entite"] = grid.GetMasterRowFieldValues("Entite");
            //e.NewValues["Actions"] = "Correction: ou Action Corrective:";
            // e.NewValues["Ecarts"] = grid.GetMasterRowFieldValues("Ecarts");


            Session["CurrentDate1"] = (DateTime.UtcNow).AddHours(1);
            e.NewValues["Recorded_By"] = Session["User"] + "_milestone_ro";
            e.NewValues["Recorded_Date"] = Session["CurrentDate1"];
        }
        protected string GetCaptionText(object container)
        {
            var row = container as DevExpress.Web.GridViewGroupRowTemplateContainer;
            if (row == null) return "";

            return "-";   // Example: "ENTITE XYZ - 12 Milestones"
        }
protected string GetScoreBadgeStyle(double score)
{
    if (score >= 0.80)
        return "background: rgba(40,167,69,0.25); color: #28a745; padding: 3px 10px; border-radius: 12px; font-size: 11px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px;";
    if (score >= 0.60)
        return "background: rgba(255,193,7,0.25); color: #ffc107; padding: 3px 10px; border-radius: 12px; font-size: 11px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px;";
    if (score >= 0.40)
        return "background: rgba(253,126,20,0.25); color: #fd7e14; padding: 3px 10px; border-radius: 12px; font-size: 11px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px;";
    
    return "background: rgba(220,53,69,0.25); color: #dc3545; padding: 3px 10px; border-radius: 12px; font-size: 11px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px;";
}

protected string GetScoreLabel(double score)
{
    if (score >= 0.80) return "Excellent";
    if (score >= 0.60) return "Good";
    if (score >= 0.40) return "Fair";
    return "At Risk";
}

    }
}