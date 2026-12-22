using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using DevExpress.XtraReports.UI;

namespace TIM_App.Headquarter.SMI
{
    public partial class MOD_SMI_PM_50 : DevExpress.XtraReports.UI.XtraReport
    {
        public MOD_SMI_PM_50()
        {
            InitializeComponent();
        }

        private void MOD_SMI_PM_50_BeforePrint(object sender, System.Drawing.Printing.PrintEventArgs e)
        {
            //XtraReport report = new MOD_SMI_PM_50();

            ////DevExpress.XtraReports.Parameters.Parameter param1 = new DevExpress.XtraReports.Parameters.Parameter();
            ////param1.Name = "usr";
            ////param1.Type = typeof(System.String);
            ////param1.Value = System.Web.HttpContext.Current.Session["User"].ToString();
            ////param1.Description = "Username: ";
            ////param1.Visible = true;
            ////// Add the parameter to the report.
            ////report.Parameters.Add(param1);
            ////// Specify the report's filter string.
            //////report.FilterString = "[Recorded_By] = ?usr";

            ////// Force the report creation without previously 
            ////// requesting the parameter value from end-users.
            ////report.RequestParameters = false;

            ////// Show the parameter's value on a Report Header band.
            //////XRLabel label = new XRLabel();
            //////label.ex
            //////label..Add(new DataBinding("'Username: '", typeof(String), "?usr"));
            //////ReportHeaderBand reportHeader = new ReportHeaderBand();
            //////reportHeader.Controls.Add(label);
            //////report.Bands.Add(reportHeader);


            ////XtraReport report = new MOD_SMI_PM_50();
            //report.Parameters["usr"].Value = System.Web.HttpContext.Current.Session["User"].ToString();

            //////ASPxWebDocumentViewer1.OpenReport(report);

        }
    }
}
