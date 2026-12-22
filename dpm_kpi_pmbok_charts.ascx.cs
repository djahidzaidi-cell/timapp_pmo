using System;

namespace TIM_App
{
    public partial class dpm_kpi_pmbok_charts : System.Web.UI.UserControl
    {
        // Public property to receive inputs cleanly from any parent page
        public string Entite { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            // Default to broad selection if no filter context is provided
            if (string.IsNullOrEmpty(Entite))
            {
                Entite = "%";
            }
        }
    }
}