<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MOD_SMI_PM_50.aspx.cs" Inherits="TIM_App.Headquarter.SMI.MOD_SMI_PM_501" %>

<%@ Register Assembly="DevExpress.XtraReports.v15.2.Web, Version=15.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>
<%@ Import Namespace="System.Net" %> 
<%@ Import Namespace="System.Net.Mail" %> 
<%@ Import Namespace="System.Drawing" %> 
<%@ Import Namespace="System.Drawing.Imaging" %> 
<%@ Import Namespace="System.IO" %> 
<%@ Import Namespace="System.Collections.Generic" %> 
<%@ Import Namespace="System.Web" %> 
<%@ Import Namespace="DevExpress.XtraReports.UI" %> 
<%@ Import Namespace="System.Web.UI" %> 
<%@ Import Namespace="TIM_App.Headquarter.SMI" %> 
<%@ Import Namespace="DevExpress.XtraReports.UI" %> 
<%@ Import Namespace="DevExpress.XtraReports.Parameters" %> 
<%@ Import Namespace="TIM_App.RCAT.qaqc" %> 
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title> DEMANDE D’ACTION CORRECTIVE MOD-SMI-PM-50 Viewer</title>
    <script runat="server">

        protected void Page_Load(object sender, EventArgs e)
        {
            usrlbl.Text = Session["user"].ToString();
            //usrlbl.ForeColor = System.Drawing.Color.White;
            if (usrlbl.Text != Session["user"].ToString())
            {
                Response.Redirect("");
                //MessageBox.Show("Here is my message");
            }

            //MOD_SMI_PM_50 report = new MOD_SMI_PM_50();

            //report.Parameters["usr"].Value = System.Web.HttpContext.Current.Session["User"].ToString();



            // Show the parameter's value on a Report Header band.
            //XRLabel label = new XRLabel();
            //label.ex
            //label..Add(new DataBinding("'Username: '", typeof(String), "?usr"));
            //ReportHeaderBand reportHeader = new ReportHeaderBand();
            //reportHeader.Controls.Add(label);
            //report.Bands.Add(reportHeader);


            //this.ASPxWebDocumentViewer1.ReportSourceId = "TIM_App.Headquarter.SMI.MOD_SMI_PM_50";
            //this.ASPxWebDocumentViewer1.OpenReport(report);
            //this.ASPxWebDocumentViewer1.
            ASPxWebDocumentViewer1.OpenReport(CreateReport());




        }

        XtraReport CreateReport() {

            MOD_SMI_PM_50 report = new MOD_SMI_PM_50();
            report.Parameters["usr"].Value = System.Web.HttpContext.Current.Session["User"].ToString();

            //if(System.Web.HttpContext.Current.Session["seclevel"].ToString().Contains("admin")) {
            //    report.Parameters["ent"].Value = "%%";
            //     report.Parameters["ncr"].Value = System.Web.HttpContext.Current.Session["nat_audit"].ToString();
            //}else
            //{
            //    report.Parameters["ent"].Value = System.Web.HttpContext.Current.Session["entsmi1"].ToString();
            //    report.Parameters["ncr"].Value = System.Web.HttpContext.Current.Session["nat_audit"].ToString();
            //}

            //report.Parameters["usr"].Visible = false;
            //report.Parameters["ent"].Visible = false;
            //  report.Parameters["ncr"].Visible = false;
            report.CreateDocument();
            return report;
        }

        </script>
         
    <script type="text/javascript">
    function ValidateParameters(s, e) {
        if (e.parameter.type === "System.DateTime") {
            e.info.editor = { header: 'diva-date-time' };
        }
    }

    window.onload = function () {
        //alert(localStorage.getItem("storageName"));
    
    }
</script>
      <script src="Scripts/jquery-3.3.1.js"></script>
    <!-- added on 20/01/2021 start -->
     <link rel="stylesheet"
          href="bower_components/chartist/dist/chartist.min.css"/>
    <link rel="stylesheet" href="//cdn.jsdelivr.net/chartist.js/latest/chartist.min.css"/>
    <script src="//cdn.jsdelivr.net/chartist.js/latest/chartist.min.js"></script>
     <!-- added on 20/01/2021 end -->
  <meta content='width=device-width, initial-scale=1.0, shrink-to-fit=no' name='viewport' />
  <!--     Fonts and icons     -->
  <link rel="stylesheet" type="text/css" href="https://fonts.googleapis.com/css?family=Roboto:300,400,500,700|Roboto+Slab:400,700|Material+Icons" />
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/latest/css/font-awesome.min.css"/>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" integrity="sha384-JcKb8q3iqJ61gNV9KGb8thSsNjpSL0n8PARn9HuZOnIxN0hoP+VmmDGMN5t9UJ0Z" crossorigin="anonymous"/>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js" integrity="sha384-B4gt1jrGC7Jh4AgTPSdUtOBvfO8shuf57BaghqFfPlYxofvL8/KUEfYiJOMMV+rV" crossorigin="anonymous"></script>
<script src="https://code.jquery.com/jquery-3.3.1.slim.min.js" integrity="sha384-q8i/X+965DzO0rT7abK41JStQIAqVgRVzpbzo5smXKp4YfRvH+8abtTE1Pi6jizo" crossorigin="anonymous"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.7/umd/popper.min.js" integrity="sha384-UO2eT0CpHqdSJQ6hJty5KVphtPhzWj9WO1clHTMGa3JDZwrnQq4sF86dIHNDz0W1" crossorigin="anonymous"></script>
  <!-- CSS Files -->
  <link href="../assets/css/material-dashboard.css?v=2.1.2" rel="stylesheet" />
  <!-- CSS Just for demo purpose, don't include it in your project -->
  <link href="../assets/demo/demo.css" rel="stylesheet" />
    <!-- Favicon -->
<link rel="apple-touch-icon" sizes="76x76" href="../assets/img/apple-icon.png"/>
<link rel="icon" type="image/png" href="../assets/img/favicon.png"/>

<!-- Fonts -->
<link rel="stylesheet" type="text/css" href="https://fonts.googleapis.com/css?family=Roboto:300,400,500,700|Roboto+Slab:400,700|Material+Icons" />

<!-- Icons -->
<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/latest/css/font-awesome.min.css"/>

<!-- Material Dashboard CSS -->
<link href="../assets/css/material-dashboard.min.css?v=1.0.0" rel="stylesheet" />
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.10.2/jquery.min.js"></script>
    <script type="text/javascript" src="https://www.google.com/jsapi"></script>
   
    <script type="text/javascript" src="https://www.gstatic.com/charts/loader.js"></script>
   
</head>
<body>
    <form id="form1" runat="server">
        <%--parameter date format--%>
      <script type="text/html" id="diva-date-time">  
        <div data-bind="dxDateBox: { value: value.extend({ throttle: 500 }), closeOnValueChange: true, format: 'datetime', disabled: disabled, formatString: 'dd/MM/yyyy', displayFormat: 'dd/MM/yyyy' }, dxValidator: { validationRules: validationRules || [] }"></div>  
    </script>    


    <%--parameter date format--%>
           <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <div>
        <div style="padding-left:50px" class="alert table-dark">
             <asp:Label ID="Label2" runat="server" style="text-align:center; font-family:Arial" Text="Username: "></asp:Label>
         <asp:textbox runat="server"  class="hide" Text="" id="usrlbl" style="font-size:small; text-align:left;color:white; background-color:transparent;border:none" Enabled="false"></asp:textbox>
            <asp:Label ID="Label1" runat="server" style="text-align:center; margin-right:10px; position:center; width:100%; font-family:Arial" Text="DEMANDE D’ACTION CORRECTIVE MOD-SMI-PM-50 Viewer"></asp:Label><br />
<%--             <asp:Label ID="Label3" runat="server" style="text-align:center; margin-right:10px; position:center; width:100%; font-family:Arial" Text="ITP Ref.                      Format Ref. "></asp:Label>--%>
            </div>
        <dx:ASPxWebDocumentViewer ID="ASPxWebDocumentViewer1" runat="server" ColorScheme="light" >
        </dx:ASPxWebDocumentViewer>
    </div>
    </form>
      <!--   Core JS Files   -->
  <script src="../assets/js/core/jquery.min.js"></script>
  <script src="../assets/js/core/popper.min.js"></script>
  <script src="../assets/js/core/bootstrap-material-design.min.js"></script>
  <script src="../assets/js/plugins/perfect-scrollbar.jquery.min.js"></script>
  <!-- Plugin for the momentJs  -->
  <script src="../assets/js/plugins/moment.min.js"></script>
  <!--  Plugin for Sweet Alert -->
  <script src="../assets/js/plugins/sweetalert2.js"></script>
  <!-- Forms Validations Plugin -->
  <script src="../assets/js/plugins/jquery.validate.min.js"></script>
  <!-- Plugin for the Wizard, full documentation here: https://github.com/VinceG/twitter-bootstrap-wizard -->
  <script src="../assets/js/plugins/jquery.bootstrap-wizard.js"></script>
  <!--	Plugin for Select, full documentation here: http://silviomoreto.github.io/bootstrap-select -->
  <script src="../assets/js/plugins/bootstrap-selectpicker.js"></script>
  <!--  Plugin for the DateTimePicker, full documentation here: https://eonasdan.github.io/bootstrap-datetimepicker/ -->
  <script src="../assets/js/plugins/bootstrap-datetimepicker.min.js"></script>
  <!--  DataTables.net Plugin, full documentation here: https://datatables.net/  -->
  <script src="../assets/js/plugins/jquery.dataTables.min.js"></script>
  <!--	Plugin for Tags, full documentation here: https://github.com/bootstrap-tagsinput/bootstrap-tagsinputs  -->
  <script src="../assets/js/plugins/bootstrap-tagsinput.js"></script>
  <!-- Plugin for Fileupload, full documentation here: http://www.jasny.net/bootstrap/javascript/#fileinput -->
  <script src="../assets/js/plugins/jasny-bootstrap.min.js"></script>
  <!--  Full Calendar Plugin, full documentation here: https://github.com/fullcalendar/fullcalendar    -->
  <script src="../assets/js/plugins/fullcalendar.min.js"></script>
  <!-- Vector Map plugin, full documentation here: http://jvectormap.com/documentation/ -->
  <script src="../assets/js/plugins/jquery-jvectormap.js"></script>
  <!--  Plugin for the Sliders, full documentation here: http://refreshless.com/nouislider/ -->
  <script src="../assets/js/plugins/nouislider.min.js"></script>
  <!-- Include a polyfill for ES6 Promises (optional) for IE11, UC Browser and Android browser support SweetAlert -->
  <script src="https://cdnjs.cloudflare.com/ajax/libs/core-js/2.4.1/core.js"></script>
  <!-- Library for adding dinamically elements -->
  <script src="../assets/js/plugins/arrive.min.js"></script>
  <!--  Google Maps Plugin    -->
  <script src="https://maps.googleapis.com/maps/api/js?key=YOUR_KEY_HERE"></script>
  <!-- Chartist JS -->
  <script src="../assets/js/plugins/chartist.min.js"></script>
  <!--  Notifications Plugin    -->
  <script src="../assets/js/plugins/bootstrap-notify.js"></script>
  <!-- Control Center for Material Dashboard: parallax effects, scripts for the example pages etc -->
  <script src="../assets/js/material-dashboard.js?v=2.1.2" type="text/javascript"></script>
  <!-- Material Dashboard DEMO methods, don't include it in your project! -->
  <script src="../assets/demo/demo.js"></script>
</body>
</html>
