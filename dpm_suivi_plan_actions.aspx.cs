using System;
using System.Web.UI;

namespace TIM_App
{
    // Code-behind for dpm_suivi_plan_actions.aspx.
    // The page only hosts two user controls (DpmSuiviActions1, GanttChart1) and the hfActiveTab hidden field,
    // so all data access and UI logic now live in the .ascx controls and their handlers.
    public partial class dpm_suivi_plan_actions : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Nothing to bind here: the user controls load their own data.
        }
    }
}
