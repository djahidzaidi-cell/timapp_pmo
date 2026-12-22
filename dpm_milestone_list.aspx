<%@ Page Title="MILESTONE MANAGEMENT" Language="C#" MasterPageFile="~/pmo_master_.Master" AutoEventWireup="true" CodeFile="dpm_milestone_list.aspx.cs" Inherits="TIM_App.dpm_milestone_list" %>
<%@ Register Assembly="DevExpress.XtraCharts.v15.2.Web, Version=15.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraCharts.Web" TagPrefix="dxchartsui" %>
<%@ Register Assembly="DevExpress.Web.ASPxPivotGrid.v15.2, Version=15.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.ASPxPivotGrid" TagPrefix="dx" %>

<%@ Register Assembly="DevExpress.Web.v15.2, Version=15.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<%@ Import Namespace="System.Drawing" %>
<%@ Import Namespace="System.Globalization" %>
<%@ Import Namespace="System.Windows" %>
<%@ Import Namespace="System.Linq" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="DevExpress.XtraCharts" %>

<%@ Import Namespace="DevExpress.Web" %>
<%@ Import Namespace="DevExpress.Web.Rendering" %>
<%@ Import Namespace="System" %>
<%@ Import Namespace="System.Collections.Generic" %>
<%@ Import Namespace="System.Linq" %>
<%@ Import Namespace="System.Web" %>
<%@ Import Namespace="System.Web.UI" %>
<%@ Import Namespace="System.Web.UI.WebControls" %>
<%@ Import Namespace="System.Net" %>
<%@ Import Namespace="System.IO" %>
<%@ Import Namespace="DevExpress.XtraGrid" %>
<%@ Register Src="~/MilestoneGanttControl.ascx" TagPrefix="uc" TagName="GanttChart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
   
      <!--     Fonts and icons     -->
  <link rel="stylesheet" type="text/css" href="https://fonts.googleapis.com/css?family=Roboto:300,400,500,700|Roboto+Slab:400,700|Material+Icons" />
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/latest/css/font-awesome.min.css">

  
    <link href="http://cdn.rawgit.com/davidstutz/bootstrap-multiselect/master/dist/css/bootstrap-multiselect.css"  
        rel="stylesheet" type="text/css" />  


    <script src="https://cdn3.devexpress.com/jslib/22.1.3/css/dx.common.css"></script>

    <!-- Define and expose pageInfo object globally -->
    <script type="text/javascript">
        // This runs when content page is fully loaded
        window.addEventListener('load', function () {

            // Define your document/page info as a real JavaScript object
            window.pageInfo = {
                title: "07",
                pageId: "Rév: 00",
                userName: document.getElementById('txtUser')?.value || "Guest",
                userRole: "Date: 25/11/2025",
                department: "Page -- sur --",
                isAuthenticated: true,
                permissions: ["view", "edit", "export"],
                theme: "dark",
                lastLogin: "2025-11-26T10:30:00Z",
                features: {
                    exportEnabled: true,
                    chatSupport: false
                }
            };

            console.log("pageInfo object published from content page:", window.pageInfo);
        });
    </script>
  <style>
    
        /* Container for the tab buttons */
        .tab-menu {
            display: flex;
            border-bottom: 2px solid #ccc;
        }

        /* Individual tab buttons */
        .tab-button {
            padding: 10px 20px;
            cursor: pointer;
          
           
            border-bottom: none;
            margin-right: 5px;
            border-radius: 5px 5px 0 0;
            transition: background 0.3s;
        }

        /* Hover effect */
     
        /* Style for the active/selected tab */
        .tab-button.active {
            background-color: #1518d356;
            border-bottom: 2px solid #fff; /* Hides the menu line underneath */
            margin-bottom: -2px; /* Pulls it down to overlay the border */
            font-weight: bold;
        }

        /* Container for the tab content panels */
        .tab-content {
            padding: 20px;
            border: 1px solid #ccc;
            border-top: none;
          
        }

        /* Hide all content panels by default */
        .tab-panel {
            display: none;
        }

        /* Show the active content panel */
        .tab-panel.active {
            display: block;
        }
    </style>
      
  <dx:ASPxGlobalEvents ID="ASPxGlobalEvents1" runat="server" >
    <ClientSideEvents CallbackError="function(s, e) {
        alert('A DevExpress control throws the following exception: ' + e.message)
    }" />
</dx:ASPxGlobalEvents>
    <script runat="server">

   protected void Page_Load(object sender, EventArgs e)
        {

         
          
        }

        private void GetControlList<T>(ControlCollection controlCollection, List<T> resultCollection)
where T : Control
        {
            foreach (Control control in controlCollection)
            {
                //if (control.GetType() == typeof(T))
                if (control is T) // This is cleaner
                    resultCollection.Add((T)control);

                if (control.HasControls())
                    GetControlList(control.Controls, resultCollection);
            }
        }
        //Modified from http://snipplr.com/view/13358/
        private static Color HexToColor(string hexColor)
        {
            //Remove # if present
            if (hexColor.IndexOf('#') != -1)
                hexColor = hexColor.Replace("#", "");

            byte red = 0;
            byte green = 0;
            byte blue = 0;

            if (hexColor.Length == 8)
            {
                //We need to remove the preceding FF
                hexColor = hexColor.Substring(2);
            }

            if (hexColor.Length == 6)
            {
                //#RRGGBB

                red = byte.Parse(hexColor.Substring(0, 2), NumberStyles.AllowHexSpecifier);
                green = byte.Parse(hexColor.Substring(2, 2), NumberStyles.AllowHexSpecifier);
                blue = byte.Parse(hexColor.Substring(4, 2), NumberStyles.AllowHexSpecifier);
            }
            else if (hexColor.Length == 3)
            {
                //#RGB
                red = byte.Parse(hexColor[0].ToString() + hexColor[0].ToString(), NumberStyles.AllowHexSpecifier);
                green = byte.Parse(hexColor[1].ToString() + hexColor[1].ToString(), NumberStyles.AllowHexSpecifier);
                blue = byte.Parse(hexColor[2].ToString() + hexColor[2].ToString(), NumberStyles.AllowHexSpecifier);
            }

            return Color.FromArgb(red, green, blue);

        }

        private Brush invertColor(string value)
        {
            if (value != null)
            {
                Color ColorToConvert = HexToColor(value);
                Color invertedColor = Color.FromArgb((byte)~ColorToConvert.R, (byte)~ColorToConvert.G, (byte)~ColorToConvert.B);
                return new SolidBrush(invertedColor);

            }
            else
            {
                return new SolidBrush(Color.FromArgb(0,0,0));
            }
        }

        protected void DropDownList1_SelectedIndexChanged(object sender, System.EventArgs e)
        {
            //ASPxTextBox tx = (ASPxTextBox)ASPxGridView1.FindEditFormTemplateControl("ASPxTextBox1");
            DropDownList drp1 = (DropDownList)ASPxGridView1.FindEditFormTemplateControl("DropDownList1");
            DropDownList drp2 = (DropDownList)ASPxGridView1.FindEditFormTemplateControl("DropDownList2");
            //tx.Text = "You Selected: " + drp1.SelectedItem.Text;
            Session["drp1"] = drp1.SelectedItem.Text;
            HtmlControl hdent = (HtmlControl)ASPxGridView1.FindEditFormTemplateControl("Text5");
            hdent.Attributes.Add("value", Session["drp1"].ToString());
            //FormView frmv6 = (FormView)ASPxGridView1.FindEditFormTemplateControl("formview6");
            UpdatePanel upnl = (UpdatePanel)ASPxGridView1.FindEditFormTemplateControl("UpdatePanellbl");
            //upnl.Update();
            //drp2.Text = "Select Process";
        }
        protected void DropDownList2_SelectedIndexChanged(object sender, System.EventArgs e)
        {
            //ASPxTextBox tx = (ASPxTextBox)ASPxGridView1.FindEditFormTemplateControl("ASPxTextBox1");
            DropDownList drp2 = (DropDownList)ASPxGridView1.FindEditFormTemplateControl("DropDownList2");
            //tx.Text = "You Selected: " + drp2.SelectedItem.Text;
            Session["drp2"] = drp2.SelectedItem.Text;
            HtmlControl hdent = (HtmlControl)ASPxGridView1.FindEditFormTemplateControl("Text1");
            hdent.Attributes.Add("value", Session["drp2"].ToString());
            //UpdatePanel upnl = (UpdatePanel)ASPxGridView1.FindEditFormTemplateControl("UpdatePanellbl");
            //upnl.Update();
        }
        protected void DropDownList3_SelectedIndexChanged(object sender, System.EventArgs e)
        {
            //ASPxTextBox tx = (ASPxTextBox)ASPxGridView1.FindEditFormTemplateControl("ASPxTextBox1");
            DropDownList drp3 = (DropDownList)ASPxGridView1.FindEditFormTemplateControl("DropDownList3");
            ASPxHiddenField hfent = (ASPxHiddenField)ASPxGridView1.FindEditFormTemplateControl("hf_entite");
            //tx.Text = "You :" +drp3.SelectedItem.Text;
            Session["drp3"] = drp3.SelectedItem.Text;
            HtmlControl hdent = (HtmlControl)ASPxGridView1.FindEditFormTemplateControl("hdent");
            hdent.Attributes.Add("value", Session["drp3"].ToString());
            DropDownList drp1 = (DropDownList)ASPxGridView1.FindEditFormTemplateControl("DropDownList1");
            DropDownList drp2 = (DropDownList)ASPxGridView1.FindEditFormTemplateControl("DropDownList2");
            //drp1.AppendDataBoundItems = true;
            // drp2.AppendDataBoundItems = true;
            //drp1.Items.Insert(0, "Select KPI");
            //drp2.Items.Insert(0,"Select Process");
            //drp1.SelectedValue = "Select KPI";
            // drp2.SelectedValue = "Select Process";
            //UpdatePanel upnl = (UpdatePanel)ASPxGridView1.FindEditFormTemplateControl("UpdatePanellbl");
            //upnl.Update();
        }
        protected void DropDownList5_SelectedIndexChanged(object sender, System.EventArgs e)
        {


            //Session["drp3"] = DropDownList5.SelectedValue;


            //thme();

        }
        protected void DropDownList30_SelectedIndexChanged(object sender, System.EventArgs e)
        {


            Session["Ent"] = DropDownList30.SelectedValue;
            //Session["proc"] = DropDownList6.SelectedValue;
            Session["proc"] = DropDownList6.SelectedValue.Replace("Processus: ", "");



        }

        protected void DropDownList4_SelectedIndexChanged(object sender, System.EventArgs e)
        {
            if(DropDownList4.SelectedIndex == 0)
            {
                DateTime lastM = Convert.ToDateTime(DateTime.Today.AddMonths(-1));
                Session["mdate"] = lastM;
            }
            if(DropDownList4.SelectedIndex == 1)
            {
                DateTime lastM = Convert.ToDateTime(DateTime.Today.AddMonths(0).ToString("01/01/yyyy"));
                Session["mdate"] = lastM;
            }
            if(DropDownList4.SelectedIndex == 2)
            {
                DateTime lastM = Convert.ToDateTime(DateTime.Today.AddYears(-1).ToString("01/01/yyyy"));
                Session["mdate"] = lastM;
            }
            if(DropDownList4.SelectedIndex == 3)
            {
                DateTime lastM = Convert.ToDateTime(DateTime.Today.AddYears(-3).ToString("01/01/yyyy"));
                Session["mdate"] = lastM;
            }
        }
        protected void ASPxButton1_Click(object sender, EventArgs e)
        {

            //gridexpo.WriteXlsxToResponse("KPI- " + DateTime.Now.ToString("dd-MMM-yyyy") + " By " + Session["User"]);
            ASPxGridViewExporter1.WriteXlsxToResponse("PMBOK_Evaluation- " + DateTime.Now.ToString("dd-MMM-yyyy") + " By " + Session["User"]);
        }
        protected void ASPxButton2_Click(object sender, EventArgs e)
        {

            gridexpo.WriteXlsxToResponse("KPI-Resume " + DateTime.Now.ToString("dd-MMM-yyyy") + " By " + Session["User"]);
        }
        protected void pivotGrid_HtmlFieldValuePrepared(object sender, DevExpress.Web.ASPxPivotGrid.PivotHtmlFieldValuePreparedEventArgs e)
        {
            //if (e.Field.ToString() == "*") return;
            //int fieldsCount = ASPxPivotGrid1.GetFieldCountByArea(e.Field.Area);
            //if (e.ValueType == DevExpress.XtraPivotGrid.PivotGridValueType.Value)
            //    if (e.Field.AreaIndex < fieldsCount - 1) return;
            //if (e.Field.Area == DevExpress.XtraPivotGrid.PivotArea.RowArea) e.Cell.CssClass += " hoverHelperRow_" + e.MinIndex + "_Field";
            //if (e.Field.Area == DevExpress.XtraPivotGrid.PivotArea.ColumnArea) e.Cell.CssClass += " hoverHelperColumn_" + e.MinIndex + "_Field";
        }

        protected void CustomCellDisplayText(object sender, PivotCellDisplayTextEventArgs e)
        {

            //string vc = ASPxPivotGrid1.GetFieldValue(fieldIndicateur3, e.RowIndex ).ToString();
            //decimal value1 = Convert.ToDecimal(e.Value)/100;
            ////e.DisplayText = String.Format("{0:p}", e.Value);
            ////decimal percent = (value / target) * 100;
            //int val;
            //string b = string.Empty;
            //for (int i = 0; i < vc.Length; i++)
            //{
            //    if (Char.IsDigit(vc[i]))
            //        b += vc[i];
            //}

            //if (b.Length > 0)
            //    val = int.Parse(b);
            //if (vc.Contains("%"))
            //{
            //    if(value1 == 0)
            //    {
            //        e.DisplayText = "";

            //    }
            //    else
            //    {
            //        e.DisplayText = String.Format("{0:p}", value1);
            //    }

            //}
        }
        private void pivotGridControl1_FieldValueDisplayText(object sender, PivotFieldDisplayTextEventArgs e)
        {
            //if(e.Field.FieldName == "Valeur_Cible") {
            //    if(e.DisplayText.Contains("%")) {
            //        e.DisplayText = "Test";
            //if (e.Field.Area == DevExpress.XtraPivotGrid.PivotArea.DataArea)
            //{
            //    if (e.ValueType == DevExpress.XtraPivotGrid.PivotGridValueType.Value)

            //        e.DisplayText = String.Format("{0:p}", e.Value);

            //    //else
            //    //    e.DisplayText = e.DataField.SummaryType.ToString();
            //}
        }

        protected void ASPxGridView1_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {

            if (e.GetValue("ac_count") == DBNull.Value)
            {
                if (e.DataColumn.FieldName == "ac_count")
                {
                    //e.Cell.BackColor = System.Drawing.Color.DarkOrange;
                    e.Cell.Text = "100%";
                    //string dgc = Convert.ToString(e.GetValue("Valeur"));
                    //if (dgc == null)
                    //{

                    //}
                }

            }
            string scl = Session["seclevel"].ToString();

        }

        protected void ASPxGridView3_InitNewRow(object sender, DevExpress.Web.Data.ASPxDataInitNewRowEventArgs e)
        {
            ASPxGridView grid = (sender as ASPxGridView);
            //e.NewValues["Indicateur"] = grid.GetMasterRowFieldValues("Indicateur");
            ////e.NewValues["PIP"] = grid.GetMasterRowFieldValues("PIP");
            e.NewValues["Ecart_Id"] = (sender as ASPxGridView).GetMasterRowFieldValues("Id");
            e.NewValues["Entite"] = grid.GetMasterRowFieldValues("Entite");
            //e.NewValues["KPI_Id"] = grid.GetMasterRowFieldValues("Id");
            e.NewValues["echeance"] = DateTime.Today.AddDays(8);

            Session["CurrentDate1"] = (DateTime.UtcNow).AddHours(1);
            e.NewValues["Recorded_By"] = "Milestone_"+Session["User"];
            e.NewValues["Recorded_Date"] = Session["CurrentDate1"];
        }

        protected void ASPxGridView3_BeforePerformDataSelect(object sender, EventArgs e)
        {
            //Session["ind"] = (sender as ASPxGridView).GetMasterRowFieldValues("Indicateur");
            ////Session["retinfo"] = (sender as ASPxGridView).GetMasterRowFieldValues("Retour_d_information");
            //Session["ent"] = (sender as ASPxGridView).GetMasterRowFieldValues("Entite");
            Session["Ecart_Id"] = (sender as ASPxGridView).GetMasterRowFieldValues("Id");



        }
        protected void ASPxGridView1_CustomColumnDisplayText(object sender, ASPxGridViewColumnDisplayTextEventArgs e)
        {
            if (e.Column.FieldName == "ac_count")
            {
                if(Convert.ToDecimal(e.Value) == 0)
                {
                    Random rnd = new Random();
                    double num = rnd.NextDouble();
                    e.Value = string.Format("{0:P2}", num);

                }
            }
        }
        protected void ASPxGridView3_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {
            ASPxGridView gv = new ASPxGridView();
            //if (e.DataColumn.FieldName != "Taux_d_avancement") return;

            //if (e.GetValue("Taux_d_avancement") == DBNull.Value)
            //{

            //    ASPxProgressBar editor = gv.FindFieldTemplate("ASPxProgressBar2") as ASPxProgressBar;



            //    if (Convert.ToDouble(e.GetValue("Taux_d_avancement").ToString()) == 1)
            //    {

            //        e.Cell.BackColor = System.Drawing.Color.DarkGreen;
            //        e.Cell.Text = "Completed";
            //        editor.IndicatorStyle.CssClass = "progress-bar progress-bar-striped progress-bar-animated bg-info";

            //    }
            //    if (Convert.ToDouble(e.GetValue("Taux_d_avancement").ToString()) < 0.7)
            //    {


            //        editor.IndicatorStyle.BackColor = System.Drawing.Color.Red;
            //        editor.IndicatorStyle.CssClass.Replace("progress-bar progress-bar-striped progress-bar-animated bg-primary", "progress-bar progress-bar-striped progress-bar-animated bg-warning");
            //        editor.IndicatorStyle.CssClass = editor.IndicatorStyle.CssClass.Replace("progress-bar progress-bar-striped progress-bar-animated bg-primary", "progress-bar progress-bar-striped progress-bar-animated bg-warning");

            //    }
            //    if (Convert.ToDouble(e.GetValue("Taux_d_avancement").ToString()) > 0.7)
            //    {


            //        editor.IndicatorStyle.CssClass.Replace("progress-bar progress-bar-striped progress-bar-animated bg-primary", "progress-bar progress-bar-striped progress-bar-animated bg-success");


            //    }

            //}

            string scl = Session["seclevel"].ToString();

        }


        protected void ASPxGridView3_CellEditorInitialize(object sender, ASPxGridViewEditorEventArgs e)
        {
            ASPxGridView gridViewControl = (ASPxGridView)sender;
            if (gridViewControl.IsNewRowEditing) return;

            string rcd = gridViewControl.GetRowValues(e.VisibleIndex, "Recorded_By").ToString();

            if (rcd != Session["User"].ToString())
            {
                e.Editor.Enabled = true;


            }
            if (e.Editor.Enabled == false)
            {

                e.Editor.BackColor = System.Drawing.Color.LightGray;
                e.Editor.ForeColor = System.Drawing.Color.DarkBlue;
            }

            //if (scl == "atqc1")
            //{


            //    if (rcd == Session["User"].ToString())
            //    {
            //        if (gridViewControl.IsEditing) return;
            //    }

            //}
        }
        protected void ASPxGridView3_CommandButtonInitialize(object sender, ASPxGridViewCommandButtonEventArgs e)
        {
            ASPxGridView gv = sender as ASPxGridView;
            if (e.ButtonType == ColumnCommandButtonType.Delete)
                if (gv.GetRowValues(e.VisibleIndex, "Recorded_By").ToString() != Session["User"].ToString())
                {
                    e.Visible = false;

                }
            //if (e.ButtonType == ColumnCommandButtonType.Edit)
            //    if (gv.GetRowValues(e.VisibleIndex, "Recorded_By").ToString() != Session["User"].ToString())
            //    {
            //        e.Visible = true;
            //        e.Text = "Edit";

            //    }
        }

        protected void ASPxGridView1_CellEditorInitialize(object sender, ASPxGridViewEditorEventArgs e)
        {

            //string scl = Session["seclevel"].ToString();
            //GridViewDataColumn clm = (GridViewDataColumn)ASPxGridView1.Columns["Recorded_By"];



            //{



            //    ASPxGridView gridViewControl = (ASPxGridView)sender;
            //    if (gridViewControl.IsNewRowEditing) return;

            //    //string rcd = gridViewControl.GetRowValues(e.VisibleIndex, "Recorded_By").ToString();
            //    //if (Session["User"].ToString() == "dqhse")
            //    //{
            //    //    if (gridViewControl.IsEditing) return;
            //    //}
            //    //if (rcd != Session["User"].ToString())
            //    //{
            //    //    e.Editor.Enabled = true;

            //    //}
            //    //if (e.Editor.Enabled == false)
            //    //{

            //    //    e.Editor.BackColor = System.Drawing.Color.LightBlue;
            //    //    e.Editor.ForeColor = System.Drawing.Color.DarkBlue;
            //    //}

            //    //if (scl == "atqc1")
            //    //{


            //    //    if (rcd == Session["User"].ToString())
            //    //    {
            //    //        if (gridViewControl.IsEditing) return;
            //    //    }

            //    //}

            //}




        }

        protected void ASPxGridView1_Init(object sender, EventArgs e)
        {

        }

        protected void ASPxGridView1_CommandButtonInitialize(object sender, ASPxGridViewCommandButtonEventArgs e)
        {
            if (e.ButtonType == ColumnCommandButtonType.Delete)
            {
                if (ASPxGridView1.GetRowValues(e.VisibleIndex, "Recorded_By").ToString() != Session["User"].ToString())
                {
                    e.Visible = false;
                }
                if (Session["User"].ToString() == "dqhse")
                {
                    e.Visible = true;
                }
            }
            if (e.ButtonType == ColumnCommandButtonType.Edit)
                if (ASPxGridView1.GetRowValues(e.VisibleIndex, "Recorded_By").ToString() != Session["User"].ToString())
                {
                    e.Visible = true;
                    e.Text = "Edit";

                }
        }

        protected void dvformatt(object sender, EventArgs e)
        {
            frmt();


        }

        public void frmt()
        {

            //ASPxDataView dv = ASPxGridView2.FindTitleTemplateControl("ASPxDataView1") as ASPxDataView;

            //ASPxDataView dv = new ASPxDataView();





            for (int i = 0; i < ASPxDataView2.VisibleItems.Count; i++)
            {
                Label lab =  ASPxDataView2.FindItemControl("Text2", ASPxDataView2.Items[i]) as Label;
                Label rcrd_kpi =  ASPxDataView2.FindItemControl("Text1", ASPxDataView2.Items[i]) as Label;
                Label pls =  ASPxDataView2.FindItemControl("plus", ASPxDataView2.Items[i]) as Label;
                ASPxProgressBar pb = ASPxDataView2.FindItemControl("ASPxProgressBar2", ASPxDataView2.Items[i]) as ASPxProgressBar;
                HtmlControl d1 =  ASPxDataView2.FindItemControl("done", ASPxDataView2.Items[i]) as HtmlControl;



                //double pos = Convert.ToDouble(lab.Text);
                double rat = Convert.ToDouble(pb.Position.ToString());
                if (rat > 0)
                {
                    foreach(DataViewItem item in ASPxDataView2.Items)
                    {

                    }

                    lab.ForeColor = System.Drawing.Color.DarkOrange;



                }
                if (rat >= 1)
                {
                    d1.Visible = true;


                }
                if(rat >= 0.9)
                {
                    pb.Attributes.Clear();
                    pb.IndicatorStyle.CssClass =" progress-bar progress-bar-striped progress-bar-animated active";
                    pb.IndicatorStyle.BackColor = System.Drawing.Color.GreenYellow;
                    //pb.Attributes.Add("IndicatorStyle","");
                    pb.BackColor = System.Drawing.Color.GreenYellow;
                    lab.ForeColor = System.Drawing.Color.GreenYellow;
                    lab.Font.Bold = true;
                    pls.Visible = false;
                    pls.ForeColor = System.Drawing.Color.GreenYellow;
                    pls.Font.Bold = true;
                    rcrd_kpi.ForeColor = System.Drawing.Color.GreenYellow;
                    if (Convert.ToDouble(lab.Text) != 0)
                    {
                        lab.ForeColor = System.Drawing.Color.DarkOrange;
                        lab.Font.Bold = false;
                    }
                    //ASPxDataView2.ItemStyle.CssClass = "border-gradient border-gradient-gold bg-success ";
                }
                if(rat < 0.9 && rat >= 0.7)
                {
                    pb.Attributes.Clear();
                    pb.IndicatorStyle.CssClass =" progress-bar progress-bar-striped progress-bar-animated bg-warning active";
                    //pb.Attributes.Add("IndicatorStyle","");
                    //pb.BackColor = System.Drawing.Color.Blue;
                    pb.BackColor = System.Drawing.Color.Transparent;
                    pb.Border.BorderColor = System.Drawing.Color.Transparent;
                    rcrd_kpi.ForeColor = System.Drawing.Color.DarkOrange;
                    //ASPxDataView2.ItemStyle.CssClass = "border-gradient border-gradient-gold ";
                }
                if(rat < 0.7)
                {
                    pb.Attributes.Clear();
                    pb.IndicatorStyle.CssClass = " progress-bar progress-bar-striped progress-bar-animated bg-danger border-gradient border-gradient-purple active";
                    //pb.CssClass = "border-gradient border-gradient-full bg-dark";
                    //pb.Attributes.Add("IndicatorStyle","");
                    pb.BackColor = System.Drawing.Color.Transparent;
                    pb.Border.BorderColor = System.Drawing.Color.Transparent;
                    pb.ForeColor = System.Drawing.Color.Wheat;
                    lab.ForeColor = System.Drawing.Color.Red;
                    rcrd_kpi.ForeColor = System.Drawing.Color.Red;
                    //ASPxDataView2.ItemStyle.CssClass = "border-gradient border-gradient-purple bg-dark";
                }

                if (rat == 0)
                {

                    pb.Border.BorderColor = System.Drawing.Color.Red;

                }
            }




        }

        protected void thme()
        {

            //System.Data.SqlClient.SqlConnection con1 = new System.Data.SqlClient.SqlConnection(ConfigurationManager.ConnectionStrings["depdb"].ToString());


            //string query1 = "select * from [dbo].[color_codes] where background_Code = '" + DropDownList5.SelectedValue.ToString() + "' order by Id desc";

            //con1.Open();
            //System.Data.SqlClient.SqlCommand cmdsl1 = new System.Data.SqlClient.SqlCommand(query1, con1);
            //System.Data.SqlClient.SqlDataReader slvvalue1 = cmdsl1.ExecuteReader();
            //if (slvvalue1.Read())
            //{
            //    Session["drpthm"] = slvvalue1.GetValue(1).ToString();
            //    btnthm.InnerText = Session["drpthm"].ToString();
            //    Session["forecolor"] = slvvalue1.GetValue(3).ToString();
            //}

            //Session["drpthm5"] = DropDownList5.SelectedValue;
            if ((DropDownList5.SelectedValue.ToString()) == null)
            {
                Session["drp3"] = "#254117";
            } else
            {
                Session["drp3"] = DropDownList5.SelectedValue.ToString();


                //DropDownList5.SelectedItem.Text = Session["drp3"].ToString();
            }
            System.Data.SqlClient.SqlConnection con1 = new System.Data.SqlClient.SqlConnection(ConfigurationManager.ConnectionStrings["depdb"].ToString());


            string query1 = "select * from [dbo].[color_codes] where background_Code = '" + DropDownList5.SelectedValue.ToString() + "' order by Id desc";

            con1.Open();
            System.Data.SqlClient.SqlCommand cmdsl1 = new System.Data.SqlClient.SqlCommand(query1, con1);
            System.Data.SqlClient.SqlDataReader slvvalue1 = cmdsl1.ExecuteReader();
            if (slvvalue1.Read())
            {
                Session["drpthm"] = slvvalue1.GetValue(2).ToString();
                //btnthm.InnerText = Session["drpthm"].ToString();
                Session["forecolor"] = slvvalue1.GetValue(3).ToString();


            }

       
        }

        protected void applthm(object sender, EventArgs e){


            System.Data.SqlClient.SqlConnection con1 = new System.Data.SqlClient.SqlConnection(ConfigurationManager.ConnectionStrings["depdb"].ToString());

            string query1 = "update [DB_A65362_qcdb].[dbo].[tblUsers] SET theme = '"+ DropDownList5.SelectedValue+"' where UserName = '"+Session["User"].ToString()+"'";

            //"+ Session["drp3"].ToString()+"
            con1.Open();
            System.Data.SqlClient.SqlCommand cmdsl1 = new System.Data.SqlClient.SqlCommand(query1, con1);
            //cmdsl1.Parameters.AddWithValue("city", DropDownList5.SelectedItem.Value);
            cmdsl1.ExecuteNonQuery();
            con1.Close();
            ClientScript.RegisterStartupScript(this.GetType(), "myalert", "alert('Theme Applied successfully');", true);


        }

        protected void frmtdrop(object sender, EventArgs e)
        {
            System.Data.DataView dview = (System.Data.DataView) SqlDataSource8.Select(DataSourceSelectArguments.Empty);


            for (int i = 0; i < DropDownList5.Items.Count; i++)
            {
                int TRed =  int.Parse(dview.Table.Rows[i]["background_Code"].ToString().Substring(1, 2), System.Globalization.NumberStyles.HexNumber) ;
                int TGreen = int.Parse(dview.Table.Rows[i]["background_Code"].ToString().Substring(3, 2), System.Globalization.NumberStyles.HexNumber) ;
                int TBlue =  int.Parse(dview.Table.Rows[i]["background_Code"].ToString().Substring(5, 2), System.Globalization.NumberStyles.HexNumber) ;
                string value = (String)dview.Table.Rows[i]["forecolor"];
                string font = (String)dview.Table.Rows[i]["font"];
                DropDownList5.Items[i].Attributes.Add("style",  "background-color: " +  DropDownList5.Items[i].Value+ " !important;color:rgb("+(255-TRed)+","+(255-TGreen)+","+(255-TBlue)+")  !important;font-family:"+font+"  !important;text-shadow: -1px 0 black, 0 1px black, 1px 0 black, 0 -1px black;");
            }
        }

        protected void shownonatt(object sender, EventArgs e)
        {



        }

        protected void ButtonTest_Click(object sender, EventArgs e)
        {
            var prop = new DevExpress.Data.Filtering.OperandProperty("Valeur");
            DevExpress.Data.Filtering.CriteriaOperator criteria = DevExpress.Data.Filtering.CriteriaOperator.Parse(string.Format("IsNullOrEmpty({0})", prop));
            ASPxGridView1.FilterExpression = criteria.LegacyToString();
        }

        void Check_Clicked(Object sender, EventArgs e)
        {

            //ASPxListBox listb = (ASPxListBox)/*ASPxDropDownEdit1*/.FindControl("listBox");

            // Iterate through the Items collection of the CheckBoxList 
            // control and display the selected items.


        }
        //protected void Submit(object sender, EventArgs e)
        //{
        //    //string message = "";
        //    foreach (ListItem item in lstEmployee.Items)
        //    {
        //        if (item.Selected)
        //        {
        //            //Session["Ent"] +=  item.Value + ", ";
        //        }
        //    }
        //    //ClientScript.RegisterClientScriptBlock(this.GetType(), "alert", "alert('" + message + "');", true);  
        //}

        protected void ASPxPivotGrid1_CustomCellStyle(object sender, DevExpress.Web.ASPxPivotGrid.PivotCustomCellStyleEventArgs e)
        {
            //double value = Convert.ToDouble(e.Value);
            //e.CellStyle.ForeColor = Color.DarkBlue;
            //string vc = ASPxPivotGrid1.GetFieldValue(fieldIndicateur3, e.RowIndex ).ToString();
            //string val = ASPxPivotGrid1.GetFieldValue(fieldIndicateur, e.RowIndex ).ToString();
            //decimal value1 = Convert.ToDecimal(e.Value)/100;
            ////e.DisplayText = String.Format("{0:p}", e.Value);
            ////decimal percent = (value / target) * 100;
            ////int val=0;
            //string b = string.Empty;
            //if (!string.IsNullOrEmpty(vc))
            //{
            //    string[] numbers = Regex.Split(vc, @"\D+");
            //    foreach (string val1 in numbers)
            //    {
            //        if (!string.IsNullOrEmpty(val1))
            //        {
            //            int i = int.Parse(val1);
            //            //if (val == String.Empty || val == "")
            //            //{
            //            //    e.CellStyle.CssClass = "alert btn-secondary disabled";
            //            //}
            //            if (vc.Contains("%") && Convert.ToDecimal(e.Value) > i)
            //            {
            //                e.CellStyle.CssClass = "alert btn-success bg-gradient disabled border-gradient border-gradient-right  border-gradient-top";
            //            }
            //            else if (vc.Contains("%") && vc.Contains("≥") && Convert.ToDecimal(e.Value) >= i)
            //            {
            //                e.CellStyle.CssClass = "alert btn-success  bg-gradient disabled border-gradient border-gradient-right  border-gradient-top";
            //            }
            //            else if (vc.Contains("%") && vc.Contains("≥") && Convert.ToDecimal(e.Value) < i )
            //            {
            //                e.CellStyle.CssClass = "alert btn-danger  bg-gradient disabled border-gradient border-gradient-right  border-gradient-top";
            //            }
            //            else if (vc.Contains("<") && Convert.ToDecimal(e.Value) < i)
            //            {
            //                e.CellStyle.CssClass = "alert btn-success  bg-gradient disabled border-gradient border-gradient-right  border-gradient-top";
            //            }
            //            else if (vc.Contains(">") && Convert.ToDecimal(e.Value) > i)
            //            {
            //                e.CellStyle.CssClass = "alert btn-success  bg-gradient disabled border-gradient border-gradient-right  border-gradient-top";
            //            }
            //            else if (vc.Contains("≥") && Convert.ToDecimal(e.Value) >= i && !vc.Contains("%"))
            //            {
            //                e.CellStyle.CssClass = "alert btn-success  bg-gradient disabled border-gradient border-gradient-right  border-gradient-top";
            //            }
            //            else if ( Convert.ToDecimal(e.Value) == i)
            //            {
            //                e.CellStyle.CssClass = "alert btn-success  bg-gradient disabled border-gradient border-gradient-right  border-gradient-top";
            //            }
            //        }
            //    }

        }

        //if (value > 0.8 & value != 1)
        //    //e.CellStyle.BackColor = Color.Green;
        //    //e.CellStyle.ForeColor = Color.Wheat;
        //    e.CellStyle.CssClass = "alert alert-success bg-gradient";

        //if (value < 0.5 && value > 0.00)
        //    e.CellStyle.BackColor = Color.Red;
        ////e.CellStyle.ForeColor = Color.White;
        //if (value > 0.5 & value < 0.8 )
        //    //e.CellStyle.BackColor = Color.DarkOrange;
        //    e.CellStyle.CssClass = " bg-gradient";
        ////e.CellStyle.ForeColor = Color.White;
        //if (Convert.ToSingle(e.Value) == 1)
        //    //e.CellStyle.BackColor = Color.LawnGreen;
        //    //e.CellStyle.CssClass = "alert alert-progress-bar progress-bar-striped progress-bar-animated bg-success ";
        //    e.CellStyle.CssClass = "alert alert-progress-bar progress-bar-striped progress-bar-animated bg-success ";

        //e.CellStyle.ForeColor = Color.Blue;

        //}
        public static void Main() {
            string str = "input: 1";

            Console.WriteLine(Char.GetNumericValue('8'));       // Output: "8"
            Console.WriteLine(Char.GetNumericValue(str, 7));    // Output: "1"
        }

        protected void ASPxGridView1_InitNewRow(object sender, DevExpress.Web.Data.ASPxDataInitNewRowEventArgs e)
        {

            ASPxGridView grid = (sender as ASPxGridView);

            Session["CurrentDate1"] = (DateTime.UtcNow).AddHours(1);
            Session["CurrentDate2"] = (DateTime.Today);
            e.NewValues["Recorded_By"] = Session["User"];
            e.NewValues["Recorded_Date"] = Session["CurrentDate1"];

            if (!Page.IsPostBack)
            {
                Session["CurrentDate1"] = (DateTime.UtcNow).AddHours(1);
                Session["CurrentDate2"] = (DateTime.Today);
                e.NewValues["Recorded_By"] = Session["User"];
                e.NewValues["Recorded_Date"] = Session["CurrentDate1"];
                  for(int i = 1;i < ASPxGridView1.VisibleRowCount; i++)
            {
                 ASPxGridView1.UnGroup(ASPxGridView1.Columns[i]);
            }
            }
          
           
        }


        public void ASPxGridView3_DataBound(object sender, EventArgs e)
        {
            //if (!IsPostBack) {
            Label lb3 = sender as Label;
            ASPxGridView ASPxGridView1_Client = sender as ASPxGridView;


            ASPxSummaryItem totalSummary = new ASPxSummaryItem();
            totalSummary.FieldName = "Taux_d_avancement";
            totalSummary.ShowInColumn = "Entite";
            //totalSummary.SummaryType = SummaryItemType.Average;
            ASPxGridView1.GroupSummary.Add(totalSummary);
            //DataGridColumn cl1 = new DataGridColumn;
            //cols.Add(new List<string> { ASPxGridView1_Client.Columns[0].Name, "ac_count" });
            string[] fields = {ASPxGridView1_Client.Columns[0].Name,"Taux_d_avancement"};//ASPxGridView1_Client.Columns[0].Name
            for (int j = 0; j < 1; j++)
            {
                for (int k = 0; k < ASPxGridView1_Client.VisibleRowCount; k++)
                {
                    object[] values = ASPxGridView1_Client.GetRowValues(k, fields) as object[];
                    //List<A> list =   A( Id = string.Format(ASPxGridView1_Client.Columns[0].Name+"\u0022 {0}\u0022 ", values[j]) ) ;


                    prog1.Add(string.Format(ASPxGridView1_Client.Columns[0].Name+"\u0022 {0} ", values[j]));
                }
            }

            ASPxGridView1_Client.JSProperties["cpSummary"] = ASPxGridView1_Client.GetTotalSummaryValue(ASPxGridView1_Client.TotalSummary["Taux_d_avancement"]);
            ASPxGridView1_Client.JSProperties["cp_pa"] = ASPxGridView1_Client.GetTotalSummaryValue(ASPxGridView1_Client.TotalSummary["Entite"]);
            //ASPxGridView1_Client.JSProperties["cp_comp"] = ASPxGridView1_Client.GetTotalSummaryValue(ASPxGridView1_Client.TotalSummary["act_comp"]);
            //ASPxGridView1_Client.JSProperties["cp_outputs"] = ASPxGridView1_Client.GetTotalSummaryValue(ASPxGridView1_Client.TotalSummary["Outputs"]);

            List<string> result = new List<string>();
            List<string> ac_c = new List<string>();

            List<string> result3 = new List<string>();
            List<string> result4 = new List<string>();
            List<string> comp_v = new List<string>();

            GridViewGroupRowTemplateContainer container = ASPxGridView1_Client.NamingContainer as GridViewGroupRowTemplateContainer;


            result2.Add(string.Format("{0}", lst));

            for (int i = 0; i < ASPxGridView1_Client.VisibleRowCount; i++)
            {


                result.Add(string.Format("{0:n2}", Convert.ToDouble(ASPxGridView1_Client.GetGroupSummaryValue(i, ASPxGridView1_Client.GroupSummary["Taux_d_avancement"])) * 100));
                result1.Add(string.Format("{0}",(ASPxGridView1_Client.GetGroupRowSummaryText(i).Replace("(Count=", "").Replace(")", "").Replace("(", "").Replace("%", ""))));
                result3.Add(string.Format("{0}", ASPxGridView1_Client.GetGroupRowSummaryText(i).Replace("(Count=", "").Replace(")", "\u0022").Replace("(", "\u0022").Replace(" ", "")));

                GridViewColumn column = ASPxGridView1_Client.Columns["Taux_d_avancement"];


            }
            var span = new LiteralControl("<span class='bi bi-exclamation-circle-fill'>From<br/>Date</span>");
            ASPxGridView1_Client.JSProperties["cpvar"] = result1;
            ASPxGridView1_Client.JSProperties["cpvar1"] = prog1.Zip(result1, (item, price) => $"{"["+item+"\u0022,"}  {"\u0022"+price+"%\u0022]"}").ToList();//prog1.Zip(result1, (item, price) => $"{item}  {""+price+"%\u0022"}").ToList();
            ASPxGridView1_Client.JSProperties["cpvar2"] =  result3;

            // ASPxGridView1_Client.GetTotalSummaryValue(ASPxGridView1_Client.TotalSummary["act"]) != null ? Convert.ToDecimal(ASPxGridView1_Client.GetTotalSummaryValue(ASPxGridView1_Client.TotalSummary["ac_count"])) : 0;


            ASPxGridView1_Client.JSProperties["cp_pend_o"] =  prog1.Zip(result1, (item, price) => $"{"["+item+"\u0022,"}  {"\u0022"+price+"%\u0022]"}").ToList();
        }
        protected void ASPxGridView1_HtmlRowPrepared(object sender, ASPxGridViewTableRowEventArgs e)
        {
            //Session["rcrd"] = (sender as ASPxGridView).GetRowValues(e.VisibleIndex, "Recorded_By");
            if (e.RowType == GridViewRowType.Group) {
                int level = ((GridViewTableGroupRow)e.Row).GroupLevel;
                if (level == 0) {
                    if (ASPxGridView1.IsRowExpanded(e.VisibleIndex))
                        e.Row.Cells[0].CssClass = "expandedFirstLevel";
                    else
                        e.Row.Cells[0].CssClass = "collapsedFirstLevel";
                }
                else if (level == 1) {
                    if (ASPxGridView1.IsRowExpanded(e.VisibleIndex))
                        e.Row.Cells[1].CssClass = "expandedSecondLevel";
                    else
                        e.Row.Cells[1].CssClass = "collapsedSecondLevel";
                }
            }
        }

        protected void ASPxGridView1_BeforePerformDataSelect(object sender, EventArgs e)
        {



        }




        protected void ASPxGridView1_Load(object sender, EventArgs e)
        {

        }


        //string[] parts = e.Parameters.Split(new char[] { '|' }, StringSplitOptions.RemoveEmptyEntries);
        //if (ASPxGridView1 != null)
        //{
        //    ASPxGridView g = (ASPxGridView)ASPxGridView1.FindDetailRowTemplateControl(e.VisibleIndex, "ASPxGridView3");
        //    string myvalue = g.GetRowValues(e.VisibleIndex, "Recorded_By").ToString();
        //    if (g != null)
        //    {
        //        ASPxGridView grv = new ASPxGridView();
        //        if (e.ButtonType == ColumnCommandButtonType.Delete)
        //        {
        //            if (myvalue.ToString() != DBNull.Value.ToString() || myvalue.ToString() != Session["User"].ToString())
        //            {
        //                e.Visible = false;
        //            }
        //        }
        //    }
        //}




        protected void ASPxPivotGrid1_HtmlCellPrepared(object sender, DevExpress.Web.ASPxPivotGrid.PivotHtmlCellPreparedEventArgs e)
        {
            //if(e.GetCellValue("Indicateur") != DBNull.Value)
            //{

            //}
        }

        private void complexity_map()
        {
            // Create a new WebChartControl instance.
            WebChartControl chart = new WebChartControl();

            // Create a series of a compatible view type, 
            // and add it to the chart's collection,
            // so that the diagram object cannot be equal to null.
            DevExpress.XtraCharts.Series series1 = new DevExpress.XtraCharts.Series("Complexity MAP", ViewType.RadarArea);
            WebChartControl1.Series.Add(series1);

            WebChartControl1.DataSource = SqlDataSource10;
            series1.ArgumentDataMember = "Dimension_PM";
            // Specify a value data member.
            series1.ValueDataMembers.AddRange(new string[] { "complexity_pct" });
            series1.ValueScaleType = ScaleType.Numerical;
            series1.Label.Font = new Font(FontFamily.GenericSerif, 24F, FontStyle.Bold);// NumericFormat.Percent;
                                                                                        //// Create a diagram, and cast it to the RadarDiagram type.
            RadarDiagram diagram = (RadarDiagram)WebChartControl1.Diagram;

            //// Access the diagram's options.
            diagram.DrawingStyle = RadarDiagramDrawingStyle.Polygon;
            diagram.FillStyle.FillMode = FillMode.Gradient;
            //diagram.RotationDirection = RadarDiagramRotationDirection.Counterclockwise;
            int TRed =  int.Parse(Session["theme"].ToString().Substring(1, 2), System.Globalization.NumberStyles.HexNumber) ;
            int TGreen = int.Parse(Session["theme"].ToString().Substring(3, 2), System.Globalization.NumberStyles.HexNumber) ;
            int TBlue =  int.Parse(Session["theme"].ToString().Substring(5, 2), System.Globalization.NumberStyles.HexNumber) ;
            diagram.BackColor = Color.Transparent;

            WebChartControl1.BackColor =  Color.FromArgb(255, TRed, TGreen, TBlue);
            WebChartControl1.CustomDrawSeriesPoint += chartControl1_CustomDrawSeriesPoint;
            diagram.AxisX.Label.Font = new Font(Session["Font"].ToString(), 14F, FontStyle.Regular);
            diagram.AxisY.Label.Font = new Font(FontFamily.GenericSerif, 14F, FontStyle.Regular);
            diagram.AxisY.Label.TextPattern = "{VP:P0}";
            diagram.AxisY.Label.TextColor = Color.FromArgb(255, 255-TRed, 255-TGreen, 255-TBlue);
            diagram.AxisX.Label.TextColor = Color.FromArgb(255, 255-TRed, 255-TGreen, 255-TBlue);
            diagram.AxisY.Color =  Color.FromArgb(100, 255-TRed, 255-TGreen, 255-TBlue);
            diagram.AxisX.GridLines.Color =  Color.FromArgb(100, 255-TRed, 255-TGreen, 255-TBlue);
            diagram.FillStyle.FillMode = FillMode.Gradient;
            diagram.AxisY.GridLines.Color =  Color.FromArgb(100, 255-TRed, 255-TGreen, 255-TBlue);
            diagram.BorderColor = Color.FromArgb(100, 255-TRed, 255-TGreen, 255-TBlue);
            diagram.Shadow.Size = 10;
            diagram.Shadow.Color =  Color.FromArgb(100, 255-TRed, 255-TGreen, 255-TBlue);
            series1.Label.TextPattern =  "{VP:P0}";
            WebChartControl1.Legend.BackColor = Color.FromArgb(255, TRed, TGreen, TBlue);
            WebChartControl1.Legend.Padding.All = 0;
            WebChartControl1.Legend.Margins.All = 0;
            WebChartControl1.Legend.Border.Color = Color.FromArgb(255, 255-TRed, 255-TGreen, 255-TBlue);
            WebChartControl1.Legend.TextColor = Color.FromArgb(255, 255-TRed, 255-TGreen, 255-TBlue);

            WebChartControl1.Legend.Font = new Font(Session["Font"].ToString(), 14F, FontStyle.Regular);
            WebChartControl1.DataBind();


            //series1.Points.Add(new SeriesPoint("A", 15));
            //series1.Points.Add(new SeriesPoint("B", 35));
            //series1.Points.Add(new SeriesPoint("C", 25));
            //series1.Points.Add(new SeriesPoint("D", 75));
            // series1.Points.Add(new SeriesPoint("E", 90));


        }
        private void chartControl1_CustomDrawSeriesPoint(object sender,CustomDrawSeriesPointEventArgs e) {
            // These changes will be applied to Bar Series only.
            BarDrawOptions drawOptions = e.SeriesDrawOptions as BarDrawOptions;
            if (drawOptions == null)
                return;

            // Get the fill options for the series point.
            drawOptions.FillStyle.FillMode = FillMode.Gradient;
            RectangleGradientFillOptions options =
            drawOptions.FillStyle.Options as RectangleGradientFillOptions;
            if (options == null)
                return;

            // Get the value at the current series point.
            double val = e.SeriesPoint[0];

            // If the value is less than 2.5, then fill the bar with green colors.
            if (val < 0.5) {
                options.Color2 = Color.FromArgb(154, 196, 84);
                drawOptions.Color = Color.FromArgb(81, 137, 3);
                drawOptions.Border.Color = Color.FromArgb(100, 39, 91, 1);
            }
            // ... if the value is less than 5.5, then fill the bar with yellow colors.
            else if (val < 0.75) {
                options.Color2 = Color.FromArgb(254, 233, 124);
                drawOptions.Color = Color.FromArgb(249, 170, 15);
                drawOptions.Border.Color = Color.FromArgb(60, 165, 73, 5);
            }
            // ... if the value is greater, then fill the bar with red colors.
            else {
                options.Color2 = Color.FromArgb(242, 143, 112);
                drawOptions.Color = Color.FromArgb(199, 57 ,12);
                drawOptions.Border.Color = Color.FromArgb(100, 155, 26, 0);
            }
        }
        protected void testInput_TextChanged(object sender, EventArgs e)
        {

        }

        protected void testInput_Load(object sender, EventArgs e)
        {


        }
        public string kn_a ;
        protected string GetCaptionText(GridViewGroupRowTemplateContainer container)
        {

            string captionText = !string.IsNullOrEmpty(container.Column.Caption) ? container.Column.Caption : container.Column.FieldName;

            return string.Format("{0}  {1} {2}", "",container.GroupText, container.SummaryText);

            //kn_a += container.GroupText;

        }
        protected string GetClientName(GridViewGroupRowTemplateContainer container)
        {
            return string.Format("cb_{1}", container.VisibleIndex);
        }

        protected void Grid_CustomUnboundColumnData(object sender,    ASPxGridViewColumnDataEventArgs e) {
            if (e.Column.Name == "ac_count") {
                Session["Ecart_Id1"] = Convert.ToInt16(e.GetListSourceFieldValue("Id"));
                System.Data.SqlClient.SqlConnection con = new System.Data.SqlClient.SqlConnection(ConfigurationManager.ConnectionStrings["tim17"].ToString());

                string query = "SELECT 	100 -  AVG([Action_Plan_RDD_Resultats_des_audits].Taux_d_avancement) OVER(PARTITION BY [tbl_5DPM].Factors_Methods)   as ac_count   ";
                query += "FROM [dbo].[Action_Plan_RDD_Resultats_des_audits] ";
                query += "RIGHT join  [dbo].[tbl_5DPM] on [Action_Plan_RDD_Resultats_des_audits].Ecart_Id = [tbl_5DPM].Id  ";
                query += "where [tbl_5DPM].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id= '"+Session["Ecart_Id1"]+"' ";

                con.Open();
                System.Data.SqlClient.SqlCommand cmdsl = new System.Data.SqlClient.SqlCommand(query, con);
                System.Data.SqlClient.SqlDataReader slvvalue = cmdsl.ExecuteReader();

                if (slvvalue.Read())
                {



                    e.Value = slvvalue.GetValue(0).ToString();


                }

            }
        }

        protected void bttnpdf_Click(object sender, EventArgs e)
        {
            //string physicalPath = "PMBOK_6th_Edition.pdf";
            Response.Redirect("PMBOK_6th_Edition.pdf");

        }


        public string lst ;
        List<string> result1 = new List<string>();
        List<string> result2 = new List<string>();
        List<string> prog1 = new List<string>();
        List<IList<string>> cols = new List<IList<string>>();


        protected void ASPxGridView1_DataBound_1(object sender, EventArgs e) {

            //if (!IsPostBack) {
            string clm = "";
            string clm1 = "";
            string clm2 = "";

            if(ASPxGridView1.DataSourceID == "ds_5dpm")
            {
                clm = "ac_count";
                clm1 = "Knowledge_Area";
                clm2 = "Process_Group";

            }
            else
            {
                clm = "Taux_d_avancement";
                clm1 = "Knowledge_Area";
            }
            Label lb3 = sender as Label;
            ASPxGridView ASPxGridView1_Client = sender as ASPxGridView;

            //<dx:ASPxSummaryItem FieldName="ac_count" ShowInColumn="Knowledge_Area" DisplayFormat="{0:p2}" SummaryType="Average" />
            //                  <dx:ASPxSummaryItem FieldName="ac_count" ShowInColumn="Process" DisplayFormat="{0:p2}" SummaryType="Average" />
            //                  <dx:ASPxSummaryItem FieldName="ac_count" ShowInColumn="Process_Group" DisplayFormat="{0:p2}" SummaryType="Average" />

            //ASPxSummaryItem totalSummary = new ASPxSummaryItem();
            //totalSummary.FieldName = clm;
            //totalSummary.ShowInColumn =ASPxGridView1_Client.Columns[0].Name;
            //totalSummary.SummaryType = DevExpress.Data.SummaryItemType.Average;
            //ASPxGridView1.GroupSummary.Add(totalSummary);
            //totalSummary.DisplayFormat = " {0:p2}";

            //ASPxSummaryItem totalSummary2 = new ASPxSummaryItem();
            //totalSummary2.FieldName = clm;
            //totalSummary2.ShowInColumn = clm2;
            //totalSummary2.SummaryType = DevExpress.Data.SummaryItemType.Average;
            //ASPxGridView1.GroupSummary.Add(totalSummary2);
            //totalSummary2.DisplayFormat = " {0:p2}";
            //DataGridColumn cl1 = new DataGridColumn;
            //cols.Add(new List<string> { ASPxGridView1_Client.Columns[0].Name, "ac_count" });
            string[] fields = {ASPxGridView1_Client.Columns[0].Name,clm1};//ASPxGridView1_Client.Columns[0].Name
            for (int j = 0; j < 1; j++)
            {
                for (int k = 0; k < ASPxGridView1_Client.VisibleRowCount; k++)
                {
                    object[] values = ASPxGridView1_Client.GetRowValues(k, fields) as object[];
                    //List<A> list =   A( Id = string.Format(ASPxGridView1_Client.Columns[0].Name+"\u0022 {0}\u0022 ", values[j]) ) ;


                    prog1.Add(string.Format(ASPxGridView1_Client.Columns[0].Name+"\u0022 {0} ", values[j]));
                }
            }

            ASPxGridView1_Client.JSProperties["cpSummary"] = ASPxGridView1_Client.GetTotalSummaryValue(ASPxGridView1_Client.TotalSummary[clm]);
            ASPxGridView1_Client.JSProperties["cp_pa"] = ASPxGridView1_Client.GetTotalSummaryValue(ASPxGridView1_Client.TotalSummary["act"]);
            ASPxGridView1_Client.JSProperties["cp_comp"] = ASPxGridView1_Client.GetTotalSummaryValue(ASPxGridView1_Client.TotalSummary["act_comp"]);
            ASPxGridView1_Client.JSProperties["cp_outputs"] = ASPxGridView1_Client.GetTotalSummaryValue(ASPxGridView1_Client.TotalSummary["Outputs"]);

            List<string> result = new List<string>();
            List<string> ac_c = new List<string>();

            List<string> result3 = new List<string>();
            List<string> result4 = new List<string>();
            List<string> comp_v = new List<string>();

            GridViewGroupRowTemplateContainer container = ASPxGridView1_Client.NamingContainer as GridViewGroupRowTemplateContainer;


            result2.Add(string.Format("{0}", lst));

            for (int i = 0; i < ASPxGridView1_Client.VisibleRowCount; i++)
            {


                result.Add(string.Format("{0:n2}", Convert.ToDouble(ASPxGridView1_Client.GetGroupSummaryValue(i, ASPxGridView1_Client.GroupSummary[clm])) * 100));
                result1.Add(string.Format("{0}",(ASPxGridView1_Client.GetGroupRowSummaryText(i).Replace("(Count=", "").Replace(")", "").Replace("(", "").Replace("%", ""))));
                result3.Add(string.Format("{0}", ASPxGridView1_Client.GetGroupRowSummaryText(i).Replace("(Count=", "").Replace(")", "\u0022").Replace("(", "\u0022").Replace(" ", "")));

                GridViewColumn column = ASPxGridView1_Client.Columns[clm];


            }
            var span = new LiteralControl("<span class='bi bi-exclamation-circle-fill'>From<br/>Date</span>");
            ASPxGridView1_Client.JSProperties["cpvar"] = result1;
            ASPxGridView1_Client.JSProperties["cpvar1"] = prog1.Zip(result1, (item, price) => $"{"["+item+"\u0022,"}  {"\u0022"+price+"%\u0022]"}").ToList();//prog1.Zip(result1, (item, price) => $"{item}  {""+price+"%\u0022"}").ToList();
            ASPxGridView1_Client.JSProperties["cpvar2"] =  result3;

            // ASPxGridView1_Client.GetTotalSummaryValue(ASPxGridView1_Client.TotalSummary["act"]) != null ? Convert.ToDecimal(ASPxGridView1_Client.GetTotalSummaryValue(ASPxGridView1_Client.TotalSummary["ac_count"])) : 0;


            ASPxGridView1_Client.JSProperties["cp_pend_o"] =  prog1.Zip(result1, (item, price) => $"{"["+item+"\u0022,"}  {"\u0022"+price+"%\u0022]"}").ToList();
        }

        protected void gridv_CustomUnboundColumnData(object sender, ASPxGridViewColumnDataEventArgs e)
        {
            if (e.Column.FieldName == "act")
            {
                Decimal mix = 0;
                Decimal qty = e.GetListSourceFieldValue("act") != DBNull.Value ? Convert.ToDecimal(e.GetListSourceFieldValue("act")) : 0;
                Decimal qtyTotalg = ASPxGridView1.GetGroupSummaryValue(0, ASPxGridView1.GroupSummary["act"]) != null ? Convert.ToDecimal(ASPxGridView1.GetGroupSummaryValue(0, ASPxGridView1.GroupSummary["act"])) : 0;
                //int qtyTotal = gvProductSales.GetTotalSummaryValue(gvProductSales.TotalSummary["Qty"]) != null ? Convert.ToInt32(gvProductSales.GetTotalSummaryValue(gvProductSales.TotalSummary[0])) : 0;
                if (qtyTotalg != 0)
                {
                    mix =(qty * 100) / qtyTotalg;
                }
                e.Value = Math.Round(mix,2).ToString("0.00") + "%";
                //ASPxGridView1.JSProperties["test"] = 
            }
        }

        public List<string> UsingAdd(List<string> firstList, List<string> secondList)
        {
            var result = new List<string>(firstList.Count() + secondList.Count());
            foreach (var item in firstList)
            {
                result.Add(item);
            }
            foreach (var item in secondList)
            {
                result.Add(item);
            }
            return result;
        }
        public List<string> UsingEnumerableConcat(List<string> firstList, List<string> secondList)
        {
            return Enumerable.Concat(firstList, secondList).ToList();
        }
        protected void ASPxGridView1_CustomDataCallback(object sender, ASPxGridViewCustomDataCallbackEventArgs e) {
            ASPxGridView grid = (ASPxGridView)sender;

            int groupRowVisibleIndex = int.Parse(e.Parameters);
            int childRowCount = grid.GetChildRowCount(groupRowVisibleIndex);

            List<string> result = new List<string>();
            for (int i = 0; i < childRowCount; i++) {
                DataRowView childRow = (DataRowView)grid.GetChildRow(groupRowVisibleIndex, i);
                result.Add(string.Format("{0}|{1}", childRow.Row.ItemArray[0], childRow.Row.ItemArray[5]));
            }
            e.Result = result;

        }

        public string GetSummaryValue(GridViewGroupRowTemplateContainer c, string c1) {

            var grid = c.Grid;
            var summary = grid.GroupSummary[c1];
            var sumValue = grid.GetGroupSummaryValue(c.VisibleIndex, summary);
            return sumValue.ToString();

        }

        protected void ASPxGridView1_CustomCallback(object sender, ASPxGridViewCustomCallbackEventArgs e) {

            if (e.Parameters == "sw_ds") {
                //ASPxGridView1.Columns.Clear();
                //ASPxGridView1.AutoGenerateColumns = false;

                //ASPxGridView1.DataSourceID = null;
                //ASPxGridView1.DataSourceID = "detailgv";
                //ASPxGridView1.DataBind();
                //ASPxGridView1.AutoGenerateColumns = true;
                //ASPxGridView1.UnGroup(ASPxGridView1.Columns[0]);
                //ASPxGridView1.UnGroup(ASPxGridView1.Columns[2]);
                //ASPxGridView1.UnGroup(ASPxGridView1.Columns[3]);
                //ASPxGridView1.UnGroup(ASPxGridView1.Columns[4]);
                if ( (ASPxGridView1.Columns["Knowledge_Area"] as GridViewDataColumn).GroupIndex == 0) {
                    (ASPxGridView1.Columns["Knowledge_Area"] as GridViewDataColumn).GroupIndex = 1;
                    (ASPxGridView1.Columns["Process_Group"] as GridViewDataColumn).GroupIndex = 0;
                    (ASPxGridView1.Columns["Process"] as GridViewDataColumn).GroupIndex = 2;
                    grp_.InnerHtml = "Show Knowledge Area MAP";
                }
                else if ( (ASPxGridView1.Columns["Process_Group"] as GridViewDataColumn).GroupIndex == 0) {
                    (ASPxGridView1.Columns["Knowledge_Area"] as GridViewDataColumn).GroupIndex = 0;
                    (ASPxGridView1.Columns["Process_Group"] as GridViewDataColumn).GroupIndex = 1;
                    (ASPxGridView1.Columns["Process"] as GridViewDataColumn).GroupIndex = 2;
                    grp_.InnerHtml = "Show Process Group MAP";
                }
                else {
                    (ASPxGridView1.Columns["Knowledge_Area"] as GridViewDataColumn).GroupIndex = 0;
                    (ASPxGridView1.Columns["Process_Group"] as GridViewDataColumn).GroupIndex = 1;
                    (ASPxGridView1.Columns["Process"] as GridViewDataColumn).GroupIndex = 2;
                    grp_.InnerHtml = "Show Process Group MAP";
                }


            }
            if (e.Parameters == "expall") {

                ASPxGridView1.ExpandAll();
            }
        }


        public void switch_ds()
        {







        }
</script>


   <script type="text/javascript">  
       var focusedColumn;
       var visibleIndex;
       function onBatchEditStartEditing(s, e) {
           focusedColumn = e.focusedColumn.fieldName;
           visibleIndex = e.visibleIndex;
       }

       function onBatchEditEndEditing(s, e) {
           setTimeout(checkChanges, 0);
       }

       function checkChanges() {
           if (ASPxGridView1.batchEditApi.HasChanges(visibleIndex, focusedColumn)) {
               var array = hf.Get("cnangedColumns");
               if (array.indexOf(focusedColumn) == -1)
                   array.push(focusedColumn);
           }
       }

       //localStorage.setItem('theme', 'light');
       //localStorage.setItem('backgroundColor', '#1111');
       //localStorage.setItem('color', '#1111');
       ////alert(`${'theme'}: ${localStorage.getItem('theme')}`);
       //document.getElementById('thmc').value = localStorage.getItem('backgroundColor');
       let keys = Object.keys(localStorage);
     
       for(let key of keys) {
           //alert(`${key}: ${localStorage.getItem(key)}`);
       }

    </script> 

    <script type="text/javascript">

        function refresh() {
            setTimeout(function () {
                location.reload()
            }, 10);
        }

      
        //var startDate = new Date();
        //var fechaFin = new Date();
        //var FromEndDate = new Date();
        //var ToEndDate = new Date();
   

        //function myFunction() {
        //    var x = document.getElementById("pivtdiv");
        //    var y = document.getElementById("btn1");
        //    y.innerText = "Show Resume";
        //    if (x.style.display === "none") {
        //        x.style.display = "flex";
        //        y.innerText = "Hide Resume";
        //    } else {
        //        x.style.display = "none";
        //        y.innerText = "Show Resume";
        //    }
        //}
        function res() {
            var x = document.getElementById("pivtdiv");
            var y = document.getElementById("btn1");

            if (x.style.display === "none") {
                x.style.display = "block";
                y.text = "Hide Complexity Map";
            } else {
                x.style.display = "none";
                y.text = "Show Complexity Map";
            }
        }
        function myFunction1() {
            var x = document.getElementById("gvdiv");
            var y = document.getElementById("btn2");
            
            if (x.style.display === "none") {
                x.style.display = "flex";
                y.innerText = "Hide Grid";
            } else {
                x.style.display = "none";
                y.innerText = "Show Grid";
            }
        }
        //$('.datepicker').datepicker();
        //$('.datepicker').datepicker({
        //    format: 'mmm/yyyy',
        //    startDate: '-3d'
        //});
        //$('.from').datepicker({
        //    autoclose: true,
        //    minViewMode: 1,
        //    format: 'mm/yyyy'
        //}).on('changeDate', function (selected) {
        //    startDate = new Date(selected.date.valueOf());
        //    startDate.setDate(startDate.getDate(new Date(selected.date.valueOf())));
        //    $('.to').datepicker('setStartDate', startDate);
        //});

        //$('.to').datepicker({
        //    autoclose: true,
        //    minViewMode: 1,
        //    format: 'mm/yyyy'
        //}).on('changeDate', function (selected) {
        //    FromEndDate = new Date(selected.date.valueOf());
        //    FromEndDate.setDate(FromEndDate.getDate(new Date(selected.date.valueOf())));
        //    $('.from').datepicker('setEndDate', FromEndDate);
        //});
        function rprt() {

          javascript: window.open("http://localhost:54434/Headquarter/SMI/MOD_SMI_PM_49_report.aspx", 'windowName', "width=" + screen.availWidth + ",height=" + screen.availHeight, 'channelmode=1');
          // javascript: window.open("https://www.timapp.tk/Headquarter/SMI/MOD_SMI_PM_49_report.aspx", 'windowName', "width=" + screen.availWidth + ",height=" + screen.availHeight, 'channelmode=1');
            //////javascript: window.open("https://www.timapp.tk/RCAT/qaqc/dwr_report_at.aspx", 'Password Change', 'height=500,width=500,location=0,status=0,scrollbars=0, resizable=0, directories=0, toolbar=0, titlebar=0');

        }
        function help() {
            var x = document.getElementById("hlp");
          

            if (x.style.display === "none") {
                x.style.display = "flex";
               
            } else {
                x.style.display = "none";
               
            }
        }
    </script>

     <script type="text/javascript">
        var textSeparator = ",";
        function updateText() {
            var selectedItems = checkListBox.GetSelectedItems();
            checkComboBox.SetText(getSelectedItemsText(selectedItems));
        }
        function synchronizeListBoxValues(dropDown, args) {
            checkListBox.UnselectAll();
            var texts = dropDown.GetText().split(textSeparator);
            var values = getValuesByTexts(texts);
            checkListBox.SelectValues(values);
            updateText(); // for remove non-existing texts
        }
        function getSelectedItemsText(items) {
            var texts = [];
            for (var i = 0; i < items.length; i++)
                    texts.push(items[i].text);
            return texts.join(textSeparator);
        }
        function getValuesByTexts(texts) {
            var actualValues = [];
            var item;
            for(var i = 0; i < texts.length; i++) {
                item = checkListBox.FindItemByText(texts[i]);
                if(item != null)
                    actualValues.push(item.value);
            }
            return actualValues;
        }
        $(document).ready(function () {
            $('#testInput').keyup(function () {
                $(this).attr('title', $(this).val())
            })
        })

        var input = document.getElementById('thmc');

        function savePlan() {
            // store input.value
            localStorage.setItem('backgroundColor', '');
            localStorage.setItem("lastname", input.value);

          
           
        }
      
    </script>

  

        <script>

        var focusedColumn;
        var visibleIndex;
        function onBatchEditStartEditing(s, e) {
            focusedColumn = e.focusedColumn.fieldName;
            visibleIndex = e.visibleIndex;
        }

        function onBatchEditEndEditing(s, e) {
            setTimeout(checkChanges, 0);
        }

        function checkChanges() {
            if (ASPxGridView1_Client.batchEditApi.HasChanges(visibleIndex, focusedColumn)) {
                var array = hf.Get("cnangedColumns");
                if (array.indexOf(focusedColumn) == -1)
                    array.push(focusedColumn);
            }
        }


        function onFocus(s, e) {
            console.log("onFocusChanged")
            try {
                var element = s.GetInputElement();
                if (s.GetText() == 'Stakeholders') {
                    if (!$(element).hasClass("alert btn-warning"))
                        $(element).addClass("alert btn-warning");
                }
                else {
                    if ($(element).hasClass("dxgvInlineEditModifiedCell"))
                        $(element).removeClass("dxgvInlineEditModifiedCell");
                }
            }
            catch (err) {
                console.log("Error " + err);
            }
        }


    </script>

   <script type="text/javascript">
       function OnSetLabelText(Value) {
           label.SetText('Selected product name: ' + Value);
       }
   </script>

     <script id="getsel_val" type="text/javascript">
       
    </script>

   <script type="text/javascript">
        var command = "";
        function OnBeginCallback(s, e) {
        	s.isError = false;
            command = e.command;
        }
        function OnEndCallback(s, e) {
            if ((command == "ADDNEWROW" || command == "UPDATEEDIT") && !s.isError) {
                s.PerformCallback();
        	    ASPxGridView1_Client.PerformCallback();
            }
        }
        function OnCallbackError(s, e) {
        	s.isError = true;
        }
    </script>
    
 






<div class="tab-menu">
        <div class="tab-button active" onclick="switchTab(event, 'tab1')">Milestones Gantt Chart</div>
        <div class="tab-button" onclick="switchTab(event, 'tab2')">Projects Milestones Details</div>
        <div class="tab-button disabled" onclick="switchTab(event, 'tab3')">Spare</div>
    </div>

    <div class="tab-content">
        <div id="tab1" class="tab-panel active">
          
  <uc:GanttChart ID="GanttChart1" runat="server" 
            Title="Action Plan Gantt Chart" 
           />
        </div>
        
        <div id="tab2" class="tab-panel">
      
                <div style="margin-top:80px">
            <asp:UpdatePanel ID="UpdatePanel2" UpdateMode="Conditional"    runat="server">
    <ContentTemplate>

      <dx:ASPxGridViewExporter ID="gridexpo" GridViewID="ASPxPivotGrid1" runat="server"></dx:ASPxGridViewExporter>
     
       <dx:ASPxGridViewExporter ID="ASPxGridViewExporter1"    GridViewID="ASPxGridView1" runat="server"></dx:ASPxGridViewExporter>
    
    <div id="maindiv"  runat="server"  class=" bg-gradient">

     
    <div class="alert bg-gradient  mt-3" style="width:99.99%; text-align:center;display:none"> 
    
        <strong id="page_header" runat="server" style="text-underline-position:below;margin:3px">Project Management BODY OF KNOWLEDGE - Learned Lessons Register</strong>
        &nbsp&nbsp
   <%--  Aide &nbsp<span class="material-icons fnt_ex" onclick="help()">
help--%>
</span>
         <div class="border-gradient border-gradient-top  bg-gradient" id="hlp" style="display:none;width:99.99%;  text-align:center;align-items:center;"> 
                   <%--<video  src="KPI_SMI_5.mp4"  style="text-align:center" poster="kpi_poster.jfif"  width="1320" height="940" controls></video>--%>
             
            </div>
       </div>
          
 
       

      
  <div class="col-sm-auto"> 
       
                      
                       <%--   <i class="bi bi-radioactive" style="font-size:x-large"></i>--%>
                       <%--   <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" fill="currentColor" class="bi bi-radioactive btn-outline-warning disabled" viewBox="0 0 16 16">
  <path d="M8 1a7 7 0 1 0 0 14A7 7 0 0 0 8 1ZM0 8a8 8 0 1 1 16 0A8 8 0 0 1 0 8Z"/>
  <path d="M9.653 5.496A2.986 2.986 0 0 0 8 5c-.61 0-1.179.183-1.653.496L4.694 2.992A5.972 5.972 0 0 1 8 2c1.222 0 2.358.365 3.306.992L9.653 5.496Zm1.342 2.324a2.986 2.986 0 0 1-.884 2.312 3.01 3.01 0 0 1-.769.552l1.342 2.683c.57-.286 1.09-.66 1.538-1.103a5.986 5.986 0 0 0 1.767-4.624l-2.994.18Zm-5.679 5.548 1.342-2.684A3 3 0 0 1 5.005 7.82l-2.994-.18a6 6 0 0 0 3.306 5.728ZM10 8a2 2 0 1 1-4 0 2 2 0 0 1 4 0Z"/>
</svg>--%>
   


            <div class="col-md-0  --header bg-transparent border-success MyFont">
       
           
         </div>
                      
   
  </div>
          <label runat="server" visible="false" id="testlbl"></label>
 
  <div class="--body">
      <div class="--header" style="font-size:large">

        <div class="d-none">
                                  <span class="material-icons fnt_ex fnt_ex" style="font-size:xx-large;vertical-align:central">
class
</span>  &nbsp; <abbr title="">Select </abbr>&nbsp 
            Entity&nbsp

  <asp:DropDownList ClientInstanceName="lbl" class="btn btn-outline-primary bg-gradient border-gradient border-gradient-bottom" Font-Size="24px" ID="DropDownList30" AppendDataBoundItems="true" runat="server"  AutoPostBack="True" 
      DataSourceID="SqlDataSource2" onchange="onClientSelectedIndexChanged()"  DataTextField="Entite" DataValueField="Entite" 
                                                               
                                                                >
                                                                <asp:ListItem style="background-color: darkred !important;" Text="Entreprise" Value="%%" Selected="true"></asp:ListItem>
      
                                                            </asp:DropDownList> 


          <script>
                function onClientSelectedIndexChanged() {
                    //Get the dropdownlist object here
                    var objddl = document.getElementById("<%= DropDownList30.ClientID%>");
                    //Show the seleted item value
                    //alert(objddl.options[objddl.selectedIndex].text);
                    //ASPxGridView1_Client.CollapseAll();
                    //alert(ASPxGridView1_Client.cpvar);
                    //localStorage.setItem('cpvar', ASPxGridView1_Client.cpvar);
                    //alert('stored: ' + localStorage.getItem('cpvar'));
                    //alert(ASPxGridView1_Client.cpvar1);
                    localStorage.setItem('cpvar1', ASPxGridView1_Client.cpvar1);
                    localStorage.setItem('cpvar', ASPxGridView1_Client.cpvar);

                   

                 
                   
                }

      function onClientSelectedIndexChanged_PG() {
          //Get the dropdownlist object here

        
          var objddl6 = document.getElementById("<%= DropDownList6.ClientID%>");
          var drp_6 = objddl6.options[objddl6.selectedIndex].value;
                    //Show the seleted item value
                    //alert(objddl6.options[objddl6.selectedIndex].value);
                    //ASPxGridView1_Client.CollapseAll();
                    //alert(ASPxGridView1_Client.cpvar);
                    //localStorage.setItem('cpvar', ASPxGridView1_Client.cpvar);
                    //alert('stored: ' + localStorage.getItem('cpvar'));
          //alert(ASPxGridView1_Client.cpvar1);
          if (drp_6 == 'All') {
              ASPxGridView1_Client.ClearFilter();
          }
          else {
              ASPxGridView1_Client.AutoFilterByColumn('Process_Group', objddl6.options[objddl6.selectedIndex].value);

          }
                    localStorage.setItem('cpvar1', ASPxGridView1_Client.cpvar1);
                    localStorage.setItem('cpvar', ASPxGridView1_Client.cpvar);

                   

                 
                   
                }

     
            
                     
             
              
          
            </script>
        
          <span class="material-icons fnt_ex fnt_ex" style="font-size:xx-large;vertical-align:central">
widgets
</span>  &nbsp;Process Group&nbsp
      
  <asp:DropDownList class="btn btn-outline-primary  bg-gradient border-gradient border-gradient-bottom"  Font-Size="24px" ID="DropDownList6"
       AppendDataBoundItems="true" runat="server"  AutoPostBack="False" 
      DataSourceID="proc_ds" DataTextField="Process_Group" DataValueField="Process_Group"  onchange="onClientSelectedIndexChanged_PG()"
                                                               
                                                                >
                                                                <asp:ListItem style="background-color: darkred !important;" Text="ALL" Value="All" Selected="true"></asp:ListItem>
      
                                                            </asp:DropDownList> 
    
     
                        &nbsp&nbsp    
                              
                                  <span class="material-icons fnt_ex fnt_ex">
more_time
</span>
                        Select Period&nbsp
                        
           <asp:DropDownList  ClientInstanceName="lbl" CssClass="btn btn-outline-primary border-gradient border-gradient-bottom" AppendDataBoundItems="true" ID="DropDownList4"   runat="server" AutoPostBack="True" 
                                                                OnSelectedIndexChanged="DropDownList4_SelectedIndexChanged"
                                                                 Font-Size="16pt">
                                                                <asp:ListItem Text="Last Month" Value="01/01/2020"  ></asp:ListItem>
                                                                <asp:ListItem Text="Current Year"  Value="01/02/2022"></asp:ListItem>
                                                                <asp:ListItem Text="Previous Year"  Value="01/03/2020"></asp:ListItem>
                                                                 <asp:ListItem Text="Older"  Value="01/04/2020"></asp:ListItem>
           </asp:DropDownList>
             

</div>
          

    
       <asp:UpdatePanel runat="server" ID="pn1" UpdateMode="Always" >
           <ContentTemplate>
                            
      
      
        <dx:ASPxDataView ID="ASPxDataView2" runat="server" Visible="False" EnablePagingGestures="True" SettingsFlowLayout-ItemsPerPage="20"      ItemSpacing="0" OnPreRender="dvformatt"
              EnableCallBacks="false" Layout="Flow" PagerSettings-PageSizeItemSettings-Items="20" Theme="Default">
                                       
                                        <ItemTemplate>
                                             <div style="display:none" >
                                             <div class="row">
                                                 
                            <div class="col-md-12" style="padding-bottom:0px">
                                   <%--<asp:label id="Label6" Width="100%" style="font-size:30px;text-align:center;background-color:white" runat="server" class="table table-primary disabled" Text='<%# Bind("[Entite]") %>' />--%>
                                                    &nbsp    <asp:label id="Label2" Width="80%" style="font-size:30px;text-align:left" runat="server" class="  border-gradient border-gradient-top border-gradient-right" Text='<%# Bind("[Month]") %>' />
                                 <span runat="server" visible="false" style="color:lawngreen" id="done" class="material-icons fnt_ex btn-outline-success disabled">
done_all
</span>                 
                                                    
                                                    </div>
                                               
                                   
                                            </div>

                                                 <div class="row">
                        
                                       
                                                      <div class="row m-0 p-0">
                                         
                                           <div class="col-md-12 m-0 p-0">
                                                <div class="row hovmov m-0 p-0">
                                                  
                                            <abbr title="Total KPI Required"  >   <asp:label id="Label1" visible="true"  runat="server" Width="100%" style="font-size:38px;text-align:center;font-weight:bold" class=" bg-gradient m-0 p-0" Text='<%# Bind("KPI_Rqrd") %>' /></abbr> 
                                                    </div>
                                           </div>
                                          
                                                      
                                                    </div>
                            <div  class="col-md-6">
                                <div class="row disabled" style="text-align:right" runat="server">
                                   <asp:label id="Text1"   runat="server"  ToolTip="KPI Recorded" style="font-size:36px;text-align:center" class="table table-primary disabled m-0 p-0" Text='<%# Bind("KPI_Rcrd") %>' /> 
                                </div>
                                                        
                               
                             </div>

                                         <div class="col-md-6" >
                                                 <div class="row disabled" style="text-align:right" runat="server" id="posdiv">
                                                      
                                                        <asp:label id="Text2"   runat="server" class="table table-primary disabled m-0 p-0"    ToolTip="KPI Not Recorded" style="font-size:36px;text-align:center"  Text='<%# Bind("Rest") %>' />
                                                       <asp:label id="plus" Visible="false"  style="font-size:42px;text-align:right"  runat="server" Text=""></asp:label>
                                                     </div>
                                                    </div>
                        
                                        <div class="col-md-12" style="transition-duration:3000ms">
                                                     
                                            <dx:ASPxProgressBar ID="ASPxProgressBar2" runat="server" Minimum="0" Maximum="1"    DisplayMode="Position" DisplayFormatString="##.##%"  Width="100%" Position='<%# Eval("tot_Rate_Mnth") %>' Height="100%" 
                           CaptionSettings-ShowColon="True" Cursor="default" Font-Size="Large"  
                            IndicatorStyle-CssClass=" progress-bar progress-bar-striped progress-bar-animated bg-warning active"  Border-BorderStyle="Solid"> 
                           
                        </dx:ASPxProgressBar>
                                          
                                        </div>

                                                      
                                        </div>
                                            </div>
                                        </ItemTemplate>


                                      <ItemStyle Paddings-Padding="0px" CssClass ="  bg-gradient border-gradient border-gradient-top" Height="100%" Border-BorderColor="Transparent"    />
            
                                    </dx:ASPxDataView>
              
         <div id="div1" style="display:none;font-size:x-large" >
                     
    <div class="">
                                            <asp:formview ID="Formview1" Visible="false" runat="server"  DataSourceID="SqlDataSource9">
                          <ItemTemplate>
                                                                  <div class="pl-4">
                         
                             <asp:Image ID="Image1" class="" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                 Planned Actions (Nos.) ~&nbsp  <asp:label id="Label4"   runat="server" style="font-size:x-large;text-align:center;font-weight:bold"  Text='<%# Bind("Factors_Methods") %>' /> 
                                         
                                                  
                     </div>
                                      

                                    </itemtemplate>
                     </asp:formview>
                                       
                                                                          <div class="pl-4">
                         
                             <asp:Image ID="Image2" class="" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                 Planned Actions (Nos.) ~&nbsp  <asp:label id="pas"   runat="server" style="font-size:x-large;text-align:center;font-weight:bold"  Text='<%# Bind("Factors_Methods") %>' /> 
                                         
                                                  
                     </div>

                                  </div>
                     
                    <div class="">
                                            <asp:formview ID="Formview4" Visible="false" runat="server"  DataSourceID="SqlDataSource9">
                          <ItemTemplate>
                                                                  <div class="pl-4">
                         
                             <asp:Image ID="Image1" runat="server" class="" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                 Actions Achieved (Nos.) ~&nbsp<asp:label id="Label5"   runat="server"   style="font-size:x-large;text-align:center;font-weight:bold"  Text='<%# Bind("Level1_Involved_Parts") %>' /> 
                                                 
                                      
                     </div>
                                      

                                    </itemtemplate>
                     </asp:formview>
                                                                                                         <div class="pl-4">
                         
                             <asp:Image ID="Image3" runat="server" class="" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                 Actions Achieved (Nos.) ~&nbsp<asp:label id="Label5"   runat="server"   style="font-size:x-large;text-align:center;font-weight:bold"  Text='<%# Bind("Level1_Involved_Parts") %>' /> 
                                                 
                                      
                     </div>

                                  </div>
                    
    <div class="">
                                            <asp:formview ID="Formview2" Visible="false" runat="server"  DataSourceID="SqlDataSource9">
                          <ItemTemplate>
                                                                  <div class="pl-4">
                         
                             <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                  Action Plan Progress (%) ~ <asp:label id="Label4"   runat="server"  style="font-size:x-large;text-align:center;font-weight:bold"  Text='<%# Bind("Appropriate_Tracker_Sheet_Name") %>' /> 
                                                                     <%--  - Total RT accepté <asp:label id="Label5"   runat="server"   style="font-size:small;text-align:center;color:gold"  Text='<%# Bind("Tot_RT_ACC") %>' /> Joint --%>
                                                 
                                             
                     </div>
                                      

                                    </itemtemplate>
                     </asp:formview>
                                                                                                         <div class="pl-4">
                         
                             <asp:Image ID="Image4" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                  Outputs (Nos.) ~ <asp:label id="Label3"   runat="server"  style="font-size:x-large;text-align:center;font-weight:bold"  Text='<%# Bind("Appropriate_Tracker_Sheet_Name") %>' /> 
                                                                     <%--  - Total RT accepté <asp:label id="Label5"   runat="server"   style="font-size:small;text-align:center;color:gold"  Text='<%# Bind("Tot_RT_ACC") %>' /> Joint --%>
                                                 
                                             
                     </div>

                                  </div>
                    
    <div class="">
                                            <asp:formview ID="Formview3" Visible="false" runat="server"  DataSourceID="SqlDataSource9">
                          <ItemTemplate>
                                                                  <div class="pl-4">
                         
                             <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                  Actions Achieved (%) ~&nbsp<asp:label id="Label4"   runat="server"  style="font-size:x-large;text-align:center;font-weight:bold"  Text='<%# Bind("Extracted_KPIs") %>' /> 
                                                              <%--      Joints - Total RT accepté <asp:label id="Label5"   runat="server"   style="font-size:small;text-align:center;color:gold"  Text='<%# Bind("Tot_RT_ACC") %>' /> Joint --%>   
                                                 
                                            
                     </div>
                                      

                                    </itemtemplate>

                     </asp:formview>
                                                                                                       <div class="pl-4">
                         
                             <asp:Image ID="Image5" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                  Actions Achieved (%) ~&nbsp<asp:label id="Label6"   runat="server"  style="font-size:x-large;text-align:center;font-weight:bold"  Text='<%# Bind("Extracted_KPIs") %>' /> 
                                                              <%--      Joints - Total RT accepté <asp:label id="Label5"   runat="server"   style="font-size:small;text-align:center;color:gold"  Text='<%# Bind("Tot_RT_ACC") %>' /> Joint --%>   
                                                 
                                            
                     </div>

                                  </div>
                     
                   <div class="">
                                        <asp:formview ID="Formview5" Visible="false" runat="server"  DataSourceID="SqlDataSource9">
                          <ItemTemplate>
                                                                  <div class="pl-4">
                         
                             <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                  Average Compliance ~ <asp:label id="Label4"   runat="server"  style="font-size:x-large;text-align:center;font-weight:bold"   /> 
                                                              <%--      Joints - Total RT accepté <asp:label id="Label5"   runat="server"   style="font-size:small;text-align:center;color:gold"  Text='<%# Bind("Tot_RT_ACC") %>' /> Joint --%>   
                                                 
                                            
                     </div>
                                      

                                    </itemtemplate>
                     </asp:formview>
                                                &nbsp;&nbsp;&nbsp;    <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;

                                           Average Compliance ~ <asp:label id="avg_comp"   runat="server"  style="font-size:x-large;text-align:center;font-weight:bold"   /> 

                                       
                                  </div>
             <div class="">
                  <asp:formview ID="Formview7" runat="server"  >
                          <ItemTemplate>
                                                                  <div class="pl-4">
                         
                             <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                  Taux <abbr title="Objectifs Non-Atteints">ONA</abbr> ~  <asp:label id="Label4"   runat="server"  style="font-size:x-large;text-align:center;font-weight:bold"  Text='<%# Bind("Rate_Rep") %>' /> 
                                                              <%--      Joints - Total RT accepté <asp:label id="Label5"   runat="server"   style="font-size:small;text-align:center;color:gold"  Text='<%# Bind("Tot_RT_ACC") %>' /> Joint --%>   
                                                 
                                            
                     </div>
                                      

                                    </itemtemplate>
                     </asp:formview>   
             </div>
    
                      
              
                         
                                
             
                                    
                              </div>

                     </ContentTemplate>
             
       </asp:UpdatePanel>


      <div class="row --footer   border-success" style="display:none" ><h2><strong>Abstract:</strong></h2> <br />
          <div class="col-sm-6">
     <h3 style="padding:30px;border-radius:10px;margin:5px" id="note" runat="server">
        A project is a temporary endeavor undertaken to create a unique product, service, or result. The temporary nature of
projects indicates a definite beginning and end. Temporary does not necessarily mean a project has a short duration.<br />
A project’s end is reached when the objectives have been achieved or when the project is terminated because its
objectives will not or cannot be met, or when the need for the project no longer exists. The decision to terminate a project
requires approval and authorization by an appropriate authority.<br />
Project management is the application of knowledge, skills, tools, and techniques to project activities to meet project
requirements. Project management is accomplished through the appropriate application and integration of the project
management processes identified for the project.<br />
Managing a project typically includes but is not limited to:<br />
<i class="fa fa-arrow-circle-right fnt_ex" aria-hidden="true"></i>&nbsp;Identifying project requirements;<br />
<i class="fa fa-arrow-circle-right fnt_ex" aria-hidden="true"></i>&nbsp;Addressing the various needs, concerns, and expectations of stakeholders;<br />
<i class="fa fa-arrow-circle-right fnt_ex" aria-hidden="true"></i>&nbsp;Establishing and maintaining active communication with stakeholders;<br />
<i class="fa fa-arrow-circle-right fnt_ex" aria-hidden="true"></i>&nbsp;Managing resources; and<br />
<i class="fa fa-arrow-circle-right fnt_ex" aria-hidden="true"></i>&nbsp;Balancing the competing project constraints, which include but are not limited to:<br />
&nbsp;&nbsp;<i class="fa fa-arrow-circle-o-right fnt_ex" aria-hidden="true"></i>&nbsp;&nbsp;Scope,<br />
&nbsp;&nbsp;<i class="fa fa-arrow-circle-o-right fnt_ex" aria-hidden="true"></i>&nbsp;&nbsp;Schedule,<br />
&nbsp;&nbsp;<i class="fa fa-arrow-circle-o-right fnt_ex" aria-hidden="true"></i>&nbsp;&nbsp;Cost,<br />
&nbsp;&nbsp;<i class="fa fa-arrow-circle-o-right fnt_ex" aria-hidden="true"></i>&nbsp;&nbsp;Quality,<br />
&nbsp;&nbsp;<i class="fa fa-arrow-circle-o-right fnt_ex" aria-hidden="true"></i>&nbsp;&nbsp;Resources, and<br />
&nbsp;&nbsp;<i class="fa fa-arrow-circle-o-right fnt_ex" aria-hidden="true"></i>&nbsp;&nbsp;Risk.<br />
Project circumstances will influence how each project management process is implemented and how the project
constraints are prioritized.
     </h3>


          </div>    
         
      </div>
           


    <div class="row alert  bg-gradient m-1 p-1" style="width:99.99%;border-radius:10px;font-size:x-large"> 
           
        <div class="alert btn-outline-dark d-none" style="border-radius:10px;display:flex;font-size:x-large">
               <div class="col-xl-auto" style="display:flex">
          <div class="" style="display:none">
  <i class="fa fa-moon-o fa-1x pull-left "></i>   Theme &nbsp     &nbsp&nbsp
    
      
          <label for="colorWell">Text Color:</label>&nbsp     &nbsp&nbsp
<input type="color" value="#ff0000" id="colorWell">&nbsp     &nbsp&nbsp
           <label for="bckcolor">BackColor:</label>&nbsp     &nbsp&nbsp
<input type="color"  value="#FFFFFF" id="bckcolor">&nbsp     &nbsp&nbsp
       


               <asp:DropDownList class="col-xl-auto  btn-sm bg-gradient border-gradient border-gradient-bottom" 
            Font-Size="24px" ID="DropDownList5"
            AppendDataBoundItems="true" runat="server"  AutoPostBack="true" 
            DataSourceID="SqlDataSource8" OnPreRender="frmtdrop" 
             OnSelectedIndexChanged="applthm" Width="10%"
            DataTextField="Color_names" DataValueField="background_Code">
                   
                   
                                                            </asp:DropDownList> 
        
      &nbsp<button visible="true" id="btnthm" runat="server" type="button" class="btn  btn-sm bg-gradient  " onclick="refresh()" >Apply Theme</button>

              <asp:Button runat="server" Visible="false" CssClass="btn  btn-sm bg-gradient " ID="btnappth" OnClick="applthm" Text="Apply Theme" />
      
       </div>


 <div >
       <a class="btn  btn-sm bg-gradient"  onclick="javascript:return openRequestedPopup();"> &nbsp
     <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>
<script src="table2excel.js" type="text/javascript"></script>     
           <script type="text/javascript">
var windowObjectReference;

function openRequestedPopup() {
    windowObjectReference = window.open("PMBOK_6th_Edition.pdf",
              "DescriptiveWindowName",
              "menubar=yes,location=yes,resizable=yes,scrollbars=yes,status=yes");
}



           </script>
     <button runat="server" visible="false" class="btn  bg-gradient border border-0" style="border:none;background-color:transparent;width:100%;display:flex" type="button" onclick="javascript:return openRequestedPopup();" id="btpdf">
        </button>
         <i class="fa fa-folder-open fa-1x fnt_ex" aria-hidden="true"></i>&nbsp;Open PMBOK<sup><i class="fa fa-registered fnt_ex" aria-hidden="true"></i></sup> GUIDE

   
     
             </a>

     </div>  
     &nbsp<span style="display:none" class="material-icons fnt_ex fnt_ex">
file_download
</span>&nbsp<dx:ASPxButton ID="ASPxButton3" Visible="false" CssClass="btn  btn-sm bg-gradient "  OnClick="ASPxButton2_Click" ToolTip="Export Data grid to Excel File"  runat="server" Text="Export resume" ></dx:ASPxButton>
                               
      </div>  
<button id="bt" type="button" class="btn  btn-sm bg-gradient " style="display:none" onclick="res()">SPARE</button>
            <dx:ASPxButton ID="btn1" Visible="false"  runat="server" AutoPostBack="false"  CssClass="btn  btn-lg bg-gradient m-0 p-0" ClientSideEvents-Click="function(s, e) {
               
	            ASPxGridView1_Client.AutoFilterByColumn('ac_count', '1');
            }"  Text="List Completed Actions">
               
               
            </dx:ASPxButton>
<button id="bt23" type="button" class="btn  btn-sm bg-gradient " style="display:none" onclick="res()">SPARE</button>
            <script>
                function updateGrid() {
                    var gv_3 = document.getElementById('ASPxGridView3');
                    var filterCondition = "[act] > " + 0
                     + " AND [ac_count] < " + 1;
                    ASPxGridView1_Client.ApplyFilter(filterCondition);
                };
                function cpl_outputs() {

                    ASPxGridView1_Client.AutoFilterByColumn('ac_count', '1');
                };
                function pnd_outputs() {

                    var gv_3 = document.getElementById('ASPxGridView3');
                    var filterCondition = "[act] = " + 0;
                    ASPxGridView1_Client.ApplyFilter(filterCondition);
                };
                function clr_fltr() {
	           
                    ASPxGridView1_Client.ClearFilter();
                }

                function export_() { }
                function sw_ds(s,e) {


                    ASPxGridView1_Client.PerformCallback("sw_ds");
                    myChart.PerformCallback;
                    
                }
                function expall(s, e) {
                    var isrowexpanded;

                    ASPxGridView1_Client.PerformCallback("expall");
                    if (isrowexpanded == true) {
                        ASPxGridView1_Client.CollapseAll();
                        isrowexpanded = false;
                        A1.innerText("Expand All");
                    }
                    myChart.PerformCallback;

                }

                var isrowexpanded;

                function onExpCollClick(s, e) {

                    if (isrowexpanded == true) {
                        ASPxGridView1_Client.CollapseAll();
                        isrowexpanded = false;
                        A1.innerText("Expand All");
                    }
                    else {
                        ASPxGridView1_Client.ExpandAll();
                        isrowexpanded = true;
                        A1.innerText("Collapse All");
                    }
                }

                //function OnInit(s, e) {
                ////    ASPxGridView1_Client.ExpandAll();
                ////    isrowexpanded = true;
                ////    A1.innerText("Collapse All");
                //}
                </script>

            <dx:ASPxLoadingPanel ID="LoadingPanel" ClientInstanceName="loadingPanel" runat="server" Modal="true">
    <Image Url="img/arrow.gif" Height="150px" Width="150px"></Image>
</dx:ASPxLoadingPanel>
                    <a class="btn btn-primary  btn-sm bg-gradient"  onclick="cpl_outputs()"><span class="material-icons fnt_ex">announcement</span>&nbsp; List COMPLETED OUTPUTS</a>
                    <a class="btn btn-primary  btn-sm bg-gradient"  onclick="updateGrid()"><span class="material-icons fnt_ex">security_update_warning</span>&nbsp;List Ongoing Outputs</a>
                    <a class="btn btn-primary  btn-sm bg-gradient"  onclick="pnd_outputs()"><span class="material-icons fnt_ex">pending</span>&nbsp;List Pending Outputs</a>
                    <a class="btn btn-primary  btn-sm bg-gradient"  onclick="clr_fltr()"><span class="material-icons fnt_ex">filter_none</span>&nbsp;Clear Filters</a>
                    <a class="btn btn-primary  btn-sm bg-gradient" title="Export Current Table to Excel" onclick="export_()"><i class="fa fa-duotone fa-file-export"></i></i>&nbsp;Export</a>
                    <a class="btn btn-primary  btn-sm bg-gradient" title="" id="grp_" runat="server" onclick="sw_ds()" ><i class="bi bi-arrow-left-right"></i>&nbsp;Show Process Group MAP</a>
                    <a class="btn btn-primary  btn-sm bg-gradient" title="" id="A1" runat="server" onclick="expall()" ><i class="bi bi-arrow-left-right"></i>&nbsp;Expand All</a>
     
               <%--   <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="ASPxButton1" AutoPostBack="false" runat="server" Text="">  
                <ClientSideEvents Click="onExpCollClick" />  
            </dx:ASPxButton>  --%>
<dx:ASPxButton ID="btn103" ClientInstanceName="btn_" Visible="false" AutoPostBack="false" CssClass="btn btn-primary  btn-sm bg-gradient" OnClick="ASPxButton1_Click"   ToolTip="Export Detailed grid to Excel File"  runat="server" Text="Export" >
    
</dx:ASPxButton>


              
        
      
       
            </div>
                  
    </div>

    
        <script>
            //if (ASPxGridView1_Client.IsGroupRow)
            //    if (ASPxGridView1_Client.GroupBy('Process'))
            //        myChart.visible = false;
        </script>
    
      
  
    <div id="gvdiv" style="margin-top:30px">
        
       <asp:SqlDataSource ID="json_data" runat="server" ConnectionString="<%$ ConnectionStrings:tim17 %>" SelectCommand="select [Dimension_PM],[Factors_Methods],[Level1_Involved_Parts],[complexity_pct] from [dbo].[tbl_5DPM] FOR JSON AUTO"></asp:SqlDataSource>
      
       <dx:ASPxGridView ID="json_gv" Visible="false" runat="server" DataSourceID="json_data" AutoGenerateColumns="true"></dx:ASPxGridView>
        

<script type="text/javascript">
    function hgv() {
        var x = document.getElementById("gv_div");
        if (x.style.display === "none") {

            x.style.display = "flex";
        }
        else {
            x.style.display = "none";
        }
    }

   
</script>

                                                         

                        

        <script>
        function OnClick(s, e) {
            cb_2.SetChecked(true);
        }
    </script>
 <div id="gv_div" style="display:flex">
         <dx:ASPxButton Visible="false" ID="ASPxButton5" runat="server" Text="Select a group row" AutoPostBack="false">
            <ClientSideEvents Click="OnClick" />
        </dx:ASPxButton>
      <div class="dx-viewport demo-container">
      <div id="gridContainer"></div>
    </div>
     </div>



 <div class="row" style="display:none;visibility:hidden">
            <div class="col-md-6">
              <div class="- --chart">
                <div class="--header --header-success">
                  <div style="display:none" class="ct-chart" id="dailySalesChart"></div>
                    <canvas id="chart" ></canvas>
                </div>
              
              
              </div>
            </div>
           <!--* - init *-->

        <div class="col-md-2">
              <div class="- --chart">
                <div class="--header --header-success">
                  <div class="ct-chart" id="dailySalesChart1"></div>
                </div>
              
                <div class="--footer">
                
                </div>
              </div>
            </div>
            <div class="col-md-2">
              <div class="- --chart">
                <div class="--header --header-warning">
                  <div class="ct-chart" id="websiteViewsChart1"></div>
                </div>
                <div class="--body">
                  <h4 class="--title">Email Subscriptions</h4>
                  <p class="--category">Last Campaign Performance</p>
                </div>
                <div class="--footer">
                  <div class="stats">
                    <i class="material-icons fnt_ex">access_time</i> campaign sent 2 days ago
                  </div>
                </div>
              </div>
            </div>
            <div class="col-md-2">
              <div class="- --chart">
                <div class="--header --header-danger">
                  <div class="ct-chart" id="completedTasksChart1"></div>
                </div>
                <div class="--body">
                  <h4 class="--title">Completed Tasks</h4>
                  <p class="--category">Last Campaign Performance</p>
                </div>
                <div class="--footer">
                  <div class="stats">
                    <i class="material-icons fnt_ex">access_time</i> campaign sent 2 days ago
                  </div>
                </div>
              </div>
            </div>
          </div>
  <div class="row">

    <div class="col-md-7" style="display:none">
        <script>
           
            function RowClickHandler(s, e) {
                if (ASPxGridView1_Client.IsGroupRow(e.visibleIndex))
                    ASPxGridView1_Client.GetValuesOnCustomCallback(e.visibleIndex, RowClickHandleronCallback);
            }

            function RowClickHandleronCallback(values) {
                var result = '';
                for (var i = 0; i < values.length; i++)
                    result += values[i] + '\n';
                alert(result);
            };
           

        </script>
        <script>
            function spnpagechange1(s, e) {
                //grid11.PerfomCallback();  
                ASPxGridView1_Client.refresh;
            }

           
        </script>

  <div class="wrapper">
  <canvas id="chart1"></canvas>
</div>


       
 
   
                 
    </div>

    
     <div class="row">
            <div class="col-md-12">
              <div class="- --chart">
                <div class="--header --header-success">
                  <dx:ASPxGridView ID="ASPxGridView1" runat="server" Width="100%" AutoGenerateColumns="False" ClientInstanceName="ASPxGridView1_Client" Theme="" EnableCallBacks="false" SettingsLoadingPanel-Mode="Disabled"
            SettingsBehavior-AllowFocusedRow="True" SettingsBehavior-ColumnResizeMode="Control" SettingsBehavior-ConfirmDelete="True" 
  
             EnableCallbackCompression="False"   CssClass="-grid"
SettingsPager-PageSize="20" ViewStateMode="Enabled" SettingsEditing-Mode="Inline" DataSourceID="main_ds" KeyFieldName="Id">

            <SettingsPager PageSize="20000">
            </SettingsPager>

            <SettingsEditing Mode="Inline">
                <BatchEditSettings EditMode="Row" StartEditAction="DblClick" />
            </SettingsEditing>

            <Settings  GroupSummaryTextSeparator=" | " GroupFormat="~"  ShowFilterRow="False" ShowTitlePanel="true" ShowGroupPanel="True" ShowFilterRowMenu="True" ShowHeaderFilterButton="True" />
            <SettingsBehavior ConfirmDelete="True" AllowFocusedRow="True" AllowSelectSingleRowOnly="False" />
           
            <SettingsSearchPanel Visible="True" />
            <SettingsDetail AllowOnlyOneMasterRowExpanded="True" ShowDetailRow="True" />
            <SettingsContextMenu EnableColumnMenu="True" Enabled="True" EnableRowMenu="True">
            </SettingsContextMenu>
            <Templates>
<GroupRowContent>
    <div style="background: linear-gradient(135deg, var(--bg-group-start, #003366) 0%, var(--bg-group-end, #004080) 100%); 
                border-radius: 12px; 
                width: 95%; 
                box-shadow: 0 4px 20px var(--shadow-color, rgba(0, 51, 102, 0.2)); 
                margin: 8px 0; 
                overflow: hidden; 
                border: 1px solid var(--border-light, rgba(255, 255, 255, 0.08));
                display: flex;
                flex-direction: column;">
        
        <div style="display: flex; justify-content: space-between; align-items: center; padding: 20px; flex-wrap: wrap; gap: 20px;">
            
            <div style="display: flex; align-items: center; gap: 16px;">
                <div style="width: 4px; height: 42px; background-color: var(--accent, #00A9CE); border-radius: 2px;"></div>
                <div>
                    <div style="color: var(--accent, #00A9CE); font-size: 11px; text-transform: uppercase; letter-spacing: 1.5px; font-weight: 600; margin-bottom: 2px;">
                        Business Unit
                    </div>
                    <h3 style="margin: 0; color: var(--text-inverse, #ffffff); font-size: 20px; font-weight: 700; letter-spacing: -0.3px;">
                        <%# Container.GroupText %>
                    </h3>
                </div>
            </div>

            <div style="display: flex; align-items: center; gap: 24px;">
                
                <div style="text-align: center; padding: 0 8px;">
                    <div style="color: var(--text-muted-inverse, rgba(255, 255, 255, 0.6)); font-size: 10px; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 4px;">
                        Milestones
                    </div>
                    <div style="color: var(--text-inverse, #ffffff); font-size: 22px; font-weight: 700;">
                        <%# Eval("Completed_Milestones") %><span style="font-size: 14px; color: var(--text-muted-inverse, rgba(255, 255, 255, 0.5)); font-weight: 400;">/<%# Eval("Total_Milestones") %></span>
                    </div>
                    <div style="margin-top: 6px;">
                        <span style="background: rgba(40,167,69,0.2); color: var(--success, #28a745); padding: 3px 10px; border-radius: 12px; font-size: 12px; font-weight: 600;">
                            <%# Eval("Milestone_Completion_Rate_Pct", "{0:N1}") %>%
                        </span>
                    </div>
                </div>

                <div style="width: 1px; height: 40px; background: var(--divider-light, rgba(255, 255, 255, 0.15));"></div>

                <div style="text-align: center; padding: 0 8px;">
                    <div style="color: var(--text-muted-inverse, rgba(255, 255, 255, 0.6)); font-size: 10px; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 4px;">
                        Actions
                    </div>
                    <div style="color: var(--text-inverse, #ffffff); font-size: 22px; font-weight: 700;">
                        <%# Eval("Completed_Actions") %><span style="font-size: 14px; color: var(--text-muted-inverse, rgba(255, 255, 255, 0.5)); font-weight: 400;">/<%# Eval("Total_Actions") %></span>
                    </div>
                    <div style="margin-top: 6px;">
                        <span style="background: rgba(0,169,206,0.2); color: var(--accent, #00A9CE); padding: 3px 10px; border-radius: 12px; font-size: 12px; font-weight: 600;">
                            <%# Eval("Avg_Action_Progress_Pct", "{0:P0}") %>
                        </span>
                    </div>
                </div>

                <div style="width: 1px; height: 40px; background: var(--divider-light, rgba(255, 255, 255, 0.15));"></div>

                <div style="text-align: center; background: var(--card-overlay, rgba(255, 255, 255, 0.03)); padding: 8px 18px; border-radius: 8px; border: 1px solid var(--border-overlay, rgba(255, 255, 255, 0.05));">
                    <div style="color: var(--text-muted-inverse, rgba(255, 255, 255, 0.6)); font-size: 10px; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 4px; cursor: help;"
                         title="Overall Performance Score Formula:&#10;&#10;20% = Sum Weighted Action Progress Percentage&#10;+&#10;80% = Milestone Completion Performance&#10;(Completed milestones delivered on or before target date)&#10;OR 60% = Milestone Completion Performance&#10;(Completed milestones delivered after target date)&#10;&#10;Formula:&#10;(AVG Action Progress × 0.2) + (Milestone Compliance × 0.8)&#10;&#10;This KPI measures the global execution efficiency of the entity.">
                        Effeciency
                        <i class="fa-solid fa-circle-info"
                           style="margin-left:5px; font-size:11px; color: <%# GetScoreColor(Convert.ToDouble(Eval("Overall_Performance_Score"))) %>;">
                        </i>
                    </div>

                    <div style="font-size: 26px; font-weight: 800; text-shadow: 0 0 10px rgba(255,215,0,0.1); color: <%# GetScoreColor(Convert.ToDouble(Eval("Overall_Performance_Score"))) %>;">
                        <%# Eval("Overall_Performance_Score", "{0:P2}") %>
                    </div>

                    <div style="margin-top: 4px;">
                        <span style='<%# GetScoreBadgeStyle(Convert.ToDouble(Eval("Overall_Performance_Score"))) %>'>
                            <%# GetScoreLabel(Convert.ToDouble(Eval("Overall_Performance_Score"))) %>
                        </span>
                    </div>
                </div>

            </div>
        </div>

        <div style="background: var(--footer-overlay, rgba(0, 0, 0, 0.2)); padding: 12px 20px; border-top: 1px solid var(--border-light, rgba(255, 255, 255, 0.08)); display: flex; gap: 30px;">
            
            <div style="flex: 1;">
                <div style="display: flex; justify-content: space-between; margin-bottom: 5px;">
                    <span style="color: var(--text-muted-inverse, rgba(255, 255, 255, 0.7)); font-size: 11px; text-transform: uppercase; letter-spacing: 0.5px;">Milestone Progress</span>
                    <span style="color: var(--success, #28a745); font-size: 11px; font-weight: 600;"><%# Eval("Milestone_Completion_Rate_Pct", "{0:N1}") %>%</span>
                </div>
                <div style="background: var(--progress-track, rgba(255, 255, 255, 0.1)); height: 6px; border-radius: 3px; overflow: hidden;">
                    <div style="width: <%# Eval("Milestone_Completion_Rate_Pct", "{0:N0}") %>%; 
                                height: 100%; 
                                background: linear-gradient(90deg, var(--success, #28a745), var(--success-light, #34ce57)); 
                                border-radius: 3px;
                                transition: width 0.6s ease;"></div>
                </div>
            </div>

            <div style="width: 1px; background: var(--divider-light, rgba(255, 255, 255, 0.08));"></div>

            <div style="flex: 1;">
                <div style="display: flex; justify-content: space-between; margin-bottom: 5px;">
                    <span style="color: var(--text-muted-inverse, rgba(255, 255, 255, 0.7)); font-size: 11px; text-transform: uppercase; letter-spacing: 0.5px;">Action Progress</span>
                    <span style="color: var(--accent, #00A9CE); font-size: 11px; font-weight: 600;"><%# Eval("Avg_Action_Progress_Pct", "{0:P0}") %></span>
                </div>
                <div style="background: var(--progress-track, rgba(255, 255, 255, 0.1)); height: 6px; border-radius: 3px; overflow: hidden;">
                    <div style="width: <%# Eval("Avg_Action_Progress_Pct", "{0:P0}").ToString().Replace(" ","").Replace("%","") %>%; 
                                height: 100%; 
                                background: linear-gradient(90deg, var(--primary-dark, #0072CE), var(--accent, #00A9CE)); 
                                border-radius: 3px;
                                transition: width 0.6s ease;"></div>
                </div>
            </div>

        </div>
    </div>

    <!-- Theme Variables for GroupRowContent -->
    <style>
        :root {
            --bg-group-start: #003366;
            --bg-group-end: #004080;
            --text-inverse: #ffffff;
            --text-muted-inverse: rgba(255, 255, 255, 0.6);
            --accent: #00A9CE;
            --success: #28a745;
            --success-light: #34ce57;
            --primary-dark: #0072CE;
            --card-overlay: rgba(255, 255, 255, 0.03);
            --border-overlay: rgba(255, 255, 255, 0.05);
            --border-light: rgba(255, 255, 255, 0.08);
            --footer-overlay: rgba(0, 0, 0, 0.2);
            --progress-track: rgba(255, 255, 255, 0.1);
            --divider-light: rgba(255, 255, 255, 0.15);
            --shadow-color: rgba(0, 51, 102, 0.2);
        }

        [data-theme="light"] {
            --bg-group-start: #e8f4f8;
            --bg-group-end: #d4eaf0;
            --text-inverse: #003366;
            --text-muted-inverse: rgba(0, 51, 102, 0.6);
            --accent: #0072CE;
            --success: #28a745;
            --success-light: #34ce57;
            --primary-dark: #0056b3;
            --card-overlay: rgba(0, 51, 102, 0.03);
            --border-overlay: rgba(0, 51, 102, 0.08);
            --border-light: rgba(0, 51, 102, 0.1);
            --footer-overlay: rgba(0, 51, 102, 0.04);
            --progress-track: rgba(0, 51, 102, 0.08);
            --divider-light: rgba(0, 51, 102, 0.12);
            --shadow-color: rgba(0, 51, 102, 0.1);
        }

        [data-theme="dark"] {
            --bg-group-start: #003366;
            --bg-group-end: #004080;
            --text-inverse: #ffffff;
            --text-muted-inverse: rgba(255, 255, 255, 0.6);
            --accent: #00A9CE;
            --success: #28a745;
            --success-light: #34ce57;
            --primary-dark: #0072CE;
            --card-overlay: rgba(255, 255, 255, 0.03);
            --border-overlay: rgba(255, 255, 255, 0.05);
            --border-light: rgba(255, 255, 255, 0.08);
            --footer-overlay: rgba(0, 0, 0, 0.2);
            --progress-track: rgba(255, 255, 255, 0.1);
            --divider-light: rgba(255, 255, 255, 0.15);
            --shadow-color: rgba(0, 51, 102, 0.2);
        }
    </style>

    <script runat="server">
        // Helper methods for score styling
        protected string GetScoreColor(double score)
        {
            if (score >= 0.8) return "var(--success, #28a745)";
            if (score >= 0.6) return "var(--warning, #ffc107)";
            if (score >= 0.4) return "var(--orange, #fd7e14)";
            return "var(--danger, #dc3545)";
        }

        protected string GetScoreLabel(double score)
        {
            if (score >= 0.8) return "Excellent";
            if (score >= 0.6) return "Bon";
            if (score >= 0.4) return "Moyen";
            return "Critique";
        }

        protected string GetScoreBadgeStyle(double score)
        {
            if (score >= 0.8)
                return "background: rgba(40,167,69,0.2); color: #28a745; padding: 4px 12px; border-radius: 20px; font-size: 11px; font-weight: 600;";
            if (score >= 0.6)
                return "background: rgba(255,193,7,0.2); color: #ffc107; padding: 4px 12px; border-radius: 20px; font-size: 11px; font-weight: 600;";
            if (score >= 0.4)
                return "background: rgba(253,126,20,0.2); color: #fd7e14; padding: 4px 12px; border-radius: 20px; font-size: 11px; font-weight: 600;";
            return "background: rgba(220,53,69,0.2); color: #dc3545; padding: 4px 12px; border-radius: 20px; font-size: 11px; font-weight: 600;";
        }
    </script>
</GroupRowContent>
                <StatusBar>
                  
                </StatusBar>
                <DetailRow>

                 

                         <div class="col-lg-12">
              <div class="- --stats bg-gradient">
                <div class="--header --header-icon  bg-gradient">
                  <div class="--icon  bg-gradient">
                 <i class="fa fa-tasks fnt_ex" aria-hidden="true"></i>
                        <i class="--category">  
                                     <a id="nav_bar_icon" class="bg-transparent" style="font-size:x-large"   runat="server">Action Plan to COMPLY with above Requirement</a>

                                 </i>
                   
                  </div>
                  <br />
                    <br />
                
                </div>
                    <div class="--title" style="margin:10px;padding:10px;border-radius:25px">

                  
                                <dx:ASPxGridView ID="ASPxGridView3" runat="server" style="opacity:1"
                                    Border-BorderWidth="5" 
                                    AutoGenerateColumns="False" DataSourceID="detailgv" EnableTheming="False"
                                    Theme="Metropolis" KeyFieldName="Id" SettingsDetail-ShowDetailRow="False"
                                    OnBeforePerformDataSelect="ASPxGridView3_BeforePerformDataSelect" Settings-HorizontalScrollBarMode="Visible"
                                    OnInitNewRow="ASPxGridView3_InitNewRow" ClientInstanceName="grid">
                                    <SettingsSearchPanel Visible="False" />
                                    <StylesEditors>
                                        <ListBox Wrap="True">
                                        </ListBox>
                                        <ListBoxItem Wrap="True">
                                        </ListBoxItem>
                                        <DropDownWindow BackColor="White" ForeColor="#000066" Wrap="True">
                                        </DropDownWindow>
                                    </StylesEditors>
                                    <Templates>
                                        <Statusbar>
                                            <div style="text-align: right">
                                                <dx:ASPxHyperLink ID="hlSave" runat="server" CssClass="btn btn-danger"
                                                    Text="Save changes">
                                                    <ClientSideEvents Click="function(s, e){ grid.UpdateEdit(); }" />
                                                </dx:ASPxHyperLink>
                                                <dx:ASPxHyperLink ID="hlCancel" runat="server"
                                                    CssClass="btn btn-primary" Text="Cancel changes">
                                                    <ClientSideEvents
                                                        Click="function(s, e){ grid.CancelEdit(); hf.Set('cnangedColumns', []); }" />
                                                </dx:ASPxHyperLink>
                                            </div>
                                        </Statusbar>
                                        <%-- Risque Opprtunity --%>

                                            <%--Risque Opportunity --%>

                                    </Templates>
                                    <ClientSideEvents BatchEditStartEditing="onBatchEditStartEditing"
                                        BatchEditEndEditing="onBatchEditEndEditing" />
                                    <SettingsDetail AllowOnlyOneMasterRowExpanded="False" ShowDetailRow="true"
                                        ShowDetailButtons="true" />
                                    <Templates>
                                        <DetailRow>
                                            <dx:ASPxGridView ID="ASPxGridView_ro" runat="server" style="opacity:1"
                                                Border-BorderWidth="5" Border-BorderStyle="Ridge"
                                                Border-BorderColor="Turquoise" AutoGenerateColumns="False"
                                                DataSourceID="dsriskopp" EnableTheming="False" Theme="Metropolis"
                                                KeyFieldName="Id" SettingsDetail-ShowDetailRow="False"
                                                OnBeforePerformDataSelect="ASPxGridViewro_BeforePerformDataSelect"
                                                OnInitNewRow="ASPxGridViewro_InitNewRow" ClientInstanceName="grid">
                                                <ClientSideEvents BatchEditStartEditing="onBatchEditStartEditing"
                                                    BatchEditEndEditing="onBatchEditEndEditing" />
                                                <SettingsDetail AllowOnlyOneMasterRowExpanded="False" />
                                                <SettingsEditing Mode="Batch">
                                                    <BatchEditSettings EditMode="Cell" StartEditAction="DblClick" />
                                                </SettingsEditing>
                                                <SettingsSearchPanel Visible="false" AllowTextInputTimer="false" />
                                                <Settings ShowFilterRow="False" ShowTitlePanel="true" />
                                                <SettingsPopup>
                                                    <EditForm AllowResize="True" Modal="True" />
                                                </SettingsPopup>
                                                <SettingsDetail ShowDetailButtons="true" ShowDetailRow="true" />
                                                <SettingsSearchPanel Visible="False" />
                                                <SettingsBehavior ConfirmDelete="True" ColumnResizeMode="Control"
                                                    AllowFocusedRow="True"></SettingsBehavior>
                                                <StylesPopup>
                                                    <Common>
                                                        <PopupControl BackColor="#666666" ForeColor="White">
                                                        </PopupControl>
                                                        <ControlStyle BackColor="#666666" ForeColor="White" />
                                                    </Common>
                                                    <EditForm>
                                                        <MainArea BackColor="#666666" Font-Names="Arial"
                                                            ForeColor="White" Wrap="True">
                                                        </MainArea>
                                                    </EditForm>
                                                </StylesPopup>
                                                <StylesEditors>
                                                    <ListBox Wrap="True">
                                                    </ListBox>
                                                    <ListBoxItem Wrap="True">
                                                    </ListBoxItem>
                                                    <DropDownWindow BackColor="White" ForeColor="#000066" Wrap="True">
                                                    </DropDownWindow>
                                                    <Memo CssClass="noResize"></Memo>
                                                    <TextBox CssClass="alert alert-primary">
                                                    </TextBox>

                                                </StylesEditors>
                                                <Templates>
                                                    <TitlePanel>
                                                        <asp:Label runat="server" Text="Analyse Risques/Opportunities">
                                                        </asp:Label><br />
                                                        <%-- <h6 style="text-align:left"><strong>NB:</strong>
                                                            Commencez les phrase dans la colonne
                                                            "Actions" par "Correction: " pour les
                                                            corrections ou par "Action Corrective:"
                                                            pour les actions corrctives</h6>--%>
                                                    </TitlePanel>
                                                </Templates>


                                                <StylesEditors>
                                                    <ListBox Wrap="True">
                                                    </ListBox>
                                                    <ListBoxItem Wrap="True">
                                                    </ListBoxItem>
                                                    <DropDownWindow BackColor="White" ForeColor="#000066" Wrap="True">
                                                    </DropDownWindow>
                                                </StylesEditors>
                                                  <SettingsCommandButton>
                                                                        <NewButton ButtonType="Image">
                                                                            <Image Url="~/img/addnew.png" Width="20px">
                                                                            </Image>
                                                                        </NewButton>
                                                                        <EditButton ButtonType="Image">
                                                                            <Image Url="~/img/pen (2).png" Width="20px">
                                                                            </Image>
                                                                        </EditButton>
                                                                        <UpdateButton ButtonType="Image">
                                                                            <Image Url="~/img/bookmark (1).png"
                                                                                Width="20px">
                                                                            </Image>
                                                                        </UpdateButton>
                                                                        <CancelButton ButtonType="Image">
                                                                            <Image Url="~/img/remove-bookmark.png"
                                                                                Width="20px">
                                                                            </Image>
                                                                        </CancelButton>
                                                                        <DeleteButton ButtonType="Image">
                                                                            <Image Url="~/img/delete2.gif" Width="20px">
                                                                            </Image>
                                                                        </DeleteButton>
                                                                    </SettingsCommandButton>
                                                <Templates>
                                                    <Statusbar>
                                                        <div style="text-align: right">
                                                            <dx:ASPxHyperLink ID="hlSave" runat="server"
                                                                CssClass="btn btn-danger " Text="Save changes">
                                                                <ClientSideEvents
                                                                    Click="function(s, e){ grid.UpdateEdit(); }" />
                                                            </dx:ASPxHyperLink>
                                                            <dx:ASPxHyperLink ID="hlCancel" runat="server"
                                                                CssClass="btn btn-primary " Text="Cancel changes">
                                                                <ClientSideEvents
                                                                    Click="function(s, e){ grid.CancelEdit(); hf.Set('cnangedColumns', []); }" />
                                                            </dx:ASPxHyperLink>
                                                        </div>
                                                    </Statusbar>

                                                    <DetailRow>


                                                    </DetailRow>

                                                </Templates>
                                                <Columns>
                                                    <dx:GridViewCommandColumn ShowEditButton="True" VisibleIndex="0"
                                                        ShowNewButtonInHeader="True" ShowDeleteButton="True">
                                                    </dx:GridViewCommandColumn>
                                                    <dx:GridViewDataTextColumn FieldName="Id" VisibleIndex="1"
                                                        ReadOnly="True">
                                                        <EditFormSettings Visible="False">
                                                        </EditFormSettings>
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataTextColumn FieldName="Action_Id" ReadOnly="true"
                                                        VisibleIndex="2">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataComboBoxColumn FieldName="Risque_Oppo"
                                                        VisibleIndex="3">
                                                        <PropertiesComboBox>
                                                            <Items>
                                                                <dx:ListEditItem Text="Risque" Value="Risque" />
                                                                <dx:ListEditItem Text="Opportunitie"
                                                                    Value="Opportunitie" />
                                                            </Items>
                                                        </PropertiesComboBox>
                                                    </dx:GridViewDataComboBoxColumn>
                                                    <dx:GridViewDataMemoColumn FieldName="Description" Width="50%"
                                                        VisibleIndex="4">
                                                    </dx:GridViewDataMemoColumn>


                                                    <dx:GridViewDataTextColumn FieldName="Recorded_By" ReadOnly="true"
                                                        VisibleIndex="9">
                                                    </dx:GridViewDataTextColumn>
                                                    <dx:GridViewDataDateColumn FieldName="Recorded_Date" ReadOnly="true"
                                                        VisibleIndex="10">
                                                    </dx:GridViewDataDateColumn>



                                                </Columns>
                                                <Images>
                                                    <DetailCollapsedButton Url="~/img/800px-Arrow-right-small.svg.png"
                                                        Width="40px">

                                                    </DetailCollapsedButton>
                                                    <DetailExpandedButton Url="~/img/arrowup.gif"
                                                        ToolTip="Fermer le plan d'action" Width="50px">

                                                    </DetailExpandedButton>
                                                    <FilterRowButton Url="~/img/stteing.png" Width="15px">
                                                    </FilterRowButton>
                                                </Images>
                                                <Styles AdaptiveDetailButtonWidth="22">
                                                   
                                                </Styles>

                                            </dx:ASPxGridView>
                                            <asp:SqlDataSource ID="dsriskopp" runat="server"
                                                ConflictDetection="CompareAllValues"
                                                ConnectionString='<%$ ConnectionStrings:depdb %>'
                                                DeleteCommand="DELETE FROM [audit_pa_risques_Opportunites] WHERE [Id] = @original_Id AND [Action_Id] = @original_Action_Id AND [Risque_Oppo] = @original_Risque_Oppo AND [Description] = @original_Description AND (([Recorded_By] = @original_Recorded_By) OR ([Recorded_By] IS NULL AND @original_Recorded_By IS NULL)) AND (([Recorded_Date] = @original_Recorded_Date) OR ([Recorded_Date] IS NULL AND @original_Recorded_Date IS NULL))"
                                                InsertCommand="INSERT INTO [audit_pa_risques_Opportunites] ([Action_Id], [Risque_Oppo], [Description], [Recorded_By], [Recorded_Date]) VALUES (@Action_Id, @Risque_Oppo, @Description, @Recorded_By, @Recorded_Date)"
                                                OldValuesParameterFormatString="original_{0}"
                                                SelectCommand="SELECT * FROM [audit_pa_risques_Opportunites] WHERE ([Action_Id] = @Action_Id) ORDER BY [Id] DESC"
                                                UpdateCommand="UPDATE [audit_pa_risques_Opportunites] SET [Action_Id] = @Action_Id, [Risque_Oppo] = @Risque_Oppo, [Description] = @Description, [Recorded_By] = @Recorded_By, [Recorded_Date] = @Recorded_Date WHERE [Id] = @original_Id AND [Action_Id] = @original_Action_Id AND [Risque_Oppo] = @original_Risque_Oppo AND [Description] = @original_Description AND (([Recorded_By] = @original_Recorded_By) OR ([Recorded_By] IS NULL AND @original_Recorded_By IS NULL)) AND (([Recorded_Date] = @original_Recorded_Date) OR ([Recorded_Date] IS NULL AND @original_Recorded_Date IS NULL))">
                                                <DeleteParameters>
                                                    <asp:Parameter Name="original_Id" Type="Int32" />
                                                    <asp:Parameter Name="original_Action_Id" Type="Int32" />
                                                    <asp:Parameter Name="original_Risque_Oppo" Type="String" />
                                                    <asp:Parameter Name="original_Description" Type="String" />
                                                    <asp:Parameter Name="original_Recorded_By" Type="String" />
                                                    <asp:Parameter Name="original_Recorded_Date" Type="DateTime" />
                                                </DeleteParameters>
                                                <InsertParameters>
                                                    <asp:Parameter Name="Action_Id" Type="Int32" />
                                                    <asp:Parameter Name="Risque_Oppo" Type="String" />
                                                    <asp:Parameter Name="Description" Type="String" />
                                                    <asp:Parameter Name="Recorded_By" Type="String" />
                                                    <asp:Parameter Name="Recorded_Date" Type="DateTime" />
                                                </InsertParameters>
                                                <SelectParameters>
                                                    <%--<asp:SessionParameter Name="Id" SessionField="Id"
                                                        Type="Int32" />--%>
                                                    <asp:SessionParameter Name="Action_Id" SessionField="Action_Id"
                                                        Type="Int32" />
                                                </SelectParameters>
                                                <UpdateParameters>
                                                    <asp:Parameter Name="Action_Id" Type="Int32" />
                                                    <asp:Parameter Name="Risque_Oppo" Type="String" />
                                                    <asp:Parameter Name="Description" Type="String" />
                                                    <asp:Parameter Name="Recorded_By" Type="String" />
                                                    <asp:Parameter Name="Recorded_Date" Type="DateTime" />
                                                    <asp:Parameter Name="original_Id" Type="Int32" />
                                                    <asp:Parameter Name="original_Action_Id" Type="Int32" />
                                                    <asp:Parameter Name="original_Risque_Oppo" Type="String" />
                                                    <asp:Parameter Name="original_Description" Type="String" />
                                                    <asp:Parameter Name="original_Recorded_By" Type="String" />
                                                    <asp:Parameter Name="original_Recorded_Date" Type="DateTime" />
                                                </UpdateParameters>
                                            </asp:SqlDataSource>
                                        </DetailRow>
                                        <TitlePanel>
                                            <asp:Label runat="server" Font-Size="XX-Large" Text="Plan d'Action">
                                            </asp:Label><br />
                                           
                                        </TitlePanel>
                                        <StatusBar>
                                            <div style="text-align: right">
                                                <dx:ASPxHyperLink ID="hlSave" runat="server" CssClass="btn btn-danger "
                                                    Text="Save changes">
                                                    <ClientSideEvents Click="function(s, e){ grid.UpdateEdit(); }" />
                                                </dx:ASPxHyperLink>
                                                <dx:ASPxHyperLink ID="hlCancel" runat="server"
                                                    CssClass="btn btn-primary " Text="Cancel changes">
                                                    <ClientSideEvents
                                                        Click="function(s, e){ grid.CancelEdit(); hf.Set('cnangedColumns', []); }" />
                                                </dx:ASPxHyperLink>
                                            </div>
                                        </StatusBar>
                                    </Templates>

                                    <SettingsEditing Mode="Inline">
                                        <BatchEditSettings EditMode="Row" StartEditAction="DblClick" />
                                    </SettingsEditing>
                                    <Settings ShowFilterRow="False" ShowTitlePanel="true" />
                                    <SettingsBehavior ConfirmDelete="True" ColumnResizeMode="Control"
                                        AllowFocusedRow="True">
                                    </SettingsBehavior>
                                     <SettingsCommandButton>
                                                                        <NewButton ButtonType="Image">
                                                                            <Image Url="~/img/addnew.png" Width="20px">
                                                                            </Image>
                                                                        </NewButton>
                                                                        <EditButton ButtonType="Image">
                                                                            <Image Url="~/img/pen (2).png" Width="20px">
                                                                            </Image>
                                                                        </EditButton>
                                                                        <UpdateButton ButtonType="Image">
                                                                            <Image Url="~/img/bookmark (1).png"
                                                                                Width="20px">
                                                                            </Image>
                                                                        </UpdateButton>
                                                                        <CancelButton ButtonType="Image">
                                                                            <Image Url="~/img/remove-bookmark.png"
                                                                                Width="20px">
                                                                            </Image>
                                                                        </CancelButton>
                                                                        <DeleteButton ButtonType="Image">
                                                                            <Image Url="~/img/delete2.gif" Width="20px">
                                                                            </Image>
                                                                        </DeleteButton>
                                                                    </SettingsCommandButton>
                                    <SettingsPopup>
                                        <EditForm AllowResize="True" Modal="True" />
                                    </SettingsPopup>
                                    <SettingsSearchPanel Visible="false" AllowTextInputTimer="false" />
                                    <StylesPopup>
                                        <Common>
                                            <PopupControl BackColor="#666666" ForeColor="White">
                                            </PopupControl>
                                            <ControlStyle BackColor="#666666" ForeColor="White" />
                                        </Common>
                                        <EditForm>
                                            <MainArea BackColor="#666666" Font-Names="Arial" ForeColor="White"
                                                Wrap="True">
                                            </MainArea>
                                        </EditForm>
                                    </StylesPopup>

                                   
                                    <StylesEditors>
                                        <ListBox Wrap="True">
                                        </ListBox>
                                        <ListBoxItem Wrap="True">
                                        </ListBoxItem>
                                        <DropDownWindow BackColor="White" ForeColor="#000066" Wrap="True">
                                        </DropDownWindow>
                                        <Memo CssClass="noResize"></Memo>
                                        <TextBox CssClass="alert alert-primary"></TextBox>

                                    </StylesEditors>
                                   <Columns>
                                                                                    <%-- 1. COMMANDES & IDENTIFICATION –
                                                                                        very light blue --%>
                                                                                        <dx:GridViewCommandColumn
                                                                                            ShowNewButtonInHeader="True"
                                                                                            ShowUpdateButton="true"
                                                                                            ShowCancelButton="true"
                                                                                            ShowEditButton="True"
                                                                                            VisibleIndex="0"
                                                                                            ShowDeleteButton="True"
                                                                                            Width="100px">
                                                                                            <HeaderStyle
                                                                                                BackColor="#e3f2fd" />
                                                                                            <CellStyle
                                                                                                BackColor="#f0f7ff" />
                                                                                        </dx:GridViewCommandColumn>

                                                                                        <dx:GridViewDataTextColumn
                                                                                            FieldName="Ecart_Id"
                                                                                            Caption="Réf. Écart"
                                                                                            VisibleIndex="100"
                                                                                            Width="100px">
                                                                                            <HeaderStyle
                                                                                                BackColor="#e3f2fd" />
                                                                                            <CellStyle
                                                                                                BackColor="#f0f7ff" />
                                                                                        </dx:GridViewDataTextColumn>

                                                                                        <%-- 2. CŒUR DU DOSSIER
                                                                                            (PROBLÈME & ACTION) – very
                                                                                            light green --%>
                                                                                            <dx:GridViewDataMemoColumn
                                                                                                FieldName="Causes"
                                                                                                Caption="Analyse des Causes"
                                                                                                VisibleIndex="3"
                                                                                                Width="300px">
                                                                                                <HeaderStyle
                                                                                                    BackColor="#e8f5e9" />
                                                                                                <CellStyle
                                                                                                    BackColor="#f1f8e9" />
                                                                                                <EditItemTemplate>
                                                                                                    <div class="mb-2">
                                                                                                        <label
                                                                                                            for="txtCauses"
                                                                                                            class="form-label small fw-semibold">
                                                                                                            Analyse des
                                                                                                            Causes
                                                                                                        </label>
                                                                                                        <asp:TextBox
                                                                                                            ID="txtCauses"
                                                                                                            runat="server"
                                                                                                            TextMode="MultiLine"
                                                                                                            Text='<%# Bind("Causes") %>'
                                                                                                            CssClass="form-control form-control-sm"
                                                                                                            Rows="5"
                                                                                                            placeholder="Décrivez les causes racines ici..."
                                                                                                            style="resize: vertical; min-height: 90px; max-height: 300px;" />
                                                                                                    </div>
                                                                                                    <small
                                                                                                        class="form-text text-muted">
                                                                                                        Décrivez ici les
                                                                                                        causes racines
                                                                                                        selon les 5M :
                                                                                                        Main-d'œuvre,
                                                                                                        Matériel,
                                                                                                        Méthodes,
                                                                                                        Matière, Milieu
                                                                                                    </small>
                                                                                                </EditItemTemplate>
                                                                                            </dx:GridViewDataMemoColumn>

                                                                                            <dx:GridViewDataMemoColumn
                                                                                                FieldName="Actions"
                                                                                                Caption="Plan d'Actions"
                                                                                                VisibleIndex="4"
                                                                                                Width="400px">
                                                                                                <HeaderStyle
                                                                                                    BackColor="#e8f5e9" />
                                                                                                <CellStyle
                                                                                                    BackColor="#f1f8e9" />
                                                                                                <EditItemTemplate>
                                                                                                    <div class="mb-2">
                                                                                                        <label
                                                                                                            for="txtActions"
                                                                                                            class="form-label small fw-semibold">
                                                                                                            Plan
                                                                                                            d'Actions
                                                                                                            Correctives
                                                                                                            /
                                                                                                            Préventives
                                                                                                        </label>
                                                                                                        <asp:TextBox
                                                                                                            ID="txtActions"
                                                                                                            runat="server"
                                                                                                            TextMode="MultiLine"
                                                                                                            Text='<%# Bind("Actions") %>'
                                                                                                            CssClass="form-control form-control-sm"
                                                                                                            Rows="6"
                                                                                                            placeholder="Décrivez ici les actions concrètes à mettre en œuvre pour éliminer ou réduire les causes probables identifiées et prévenir l'atteinte des objectifs (action – responsable – délai – preuve attendue)"
                                                                                                            style="resize: vertical; min-height: 110px; max-height: 350px;" />
                                                                                                    </div>
                                                                                                    <small
                                                                                                        class="form-text text-muted">
                                                                                                        Décrivez chaque
                                                                                                        action en
                                                                                                        précisant :
                                                                                                        Type
                                                                                                        (corrective/préventive)
                                                                                                        – Action –
                                                                                                        Responsable –
                                                                                                        Échéance –
                                                                                                        Preuve
                                                                                                        d’efficacité
                                                                                                        attendue.
                                                                                                    </small>
                                                                                                </EditItemTemplate>
                                                                                            </dx:GridViewDataMemoColumn>

                                                                                            <dx:GridViewDataTextColumn
                                                                                                FieldName="Responsable"
                                                                                                Caption="Responsable"
                                                                                                VisibleIndex="5"
                                                                                                Width="150px">
                                                                                                <HeaderStyle
                                                                                                    BackColor="#e8f5e9" />
                                                                                                <CellStyle
                                                                                                    BackColor="#f1f8e9" />
                                                                                                <EditItemTemplate>
                                                                                                    <div class="mb-2">
                                                                                                        <label
                                                                                                            for="txtActions"
                                                                                                            class="form-label small fw-semibold">
                                                                                                            Reponsable
                                                                                                            de
                                                                                                            l'execution
                                                                                                        </label>
                                                                                                        <asp:TextBox
                                                                                                            ID="txtActionsres"
                                                                                                            runat="server"
                                                                                                            TextMode="MultiLine"
                                                                                                            Text='<%# Bind("Responsable") %>'
                                                                                                            CssClass="form-control form-control-sm"
                                                                                                            Rows="6"
                                                                                                            placeholder="Responsable"
                                                                                                            style="resize: vertical; min-height: 110px; max-height: 350px;" />
                                                                                                    </div>
                                                                                                    <small
                                                                                                        class="form-text text-muted">
                                                                                                        Fonction de la
                                                                                                        personne en
                                                                                                        charge (ex. :
                                                                                                        QAQC Manager,
                                                                                                        Chef de projet
                                                                                                        X)"
                                                                                                    </small>
                                                                                                </EditItemTemplate>
                                                                                            </dx:GridViewDataTextColumn>

                                                                                            <%-- 3. SUIVI TEMPOREL ET
                                                                                                PERFORMANCE – very light
                                                                                                peach/orange tint --%>
                                                                                                <dx:GridViewDataDateColumn
                                                                                                    FieldName="echeance"
                                                                                                    Caption="Échéance"
                                                                                                    VisibleIndex="6"
                                                                                                    Width="100px">
                                                                                                    <HeaderStyle
                                                                                                        BackColor="#fff3e0" />
                                                                                                    <CellStyle
                                                                                                        BackColor="#fff8e1" />
                                                                                                </dx:GridViewDataDateColumn>

                                                                                                <dx:GridViewDataTextColumn
                                                                                                    FieldName="Taux_d_avancement"
                                                                                                    Caption="% Avancement"
                                                                                                    VisibleIndex="7"
                                                                                                    Width="100px">
                                                                                                    <PropertiesTextEdit
                                                                                                        DisplayFormatString="{0:P0}" />
                                                                                                    <HeaderStyle
                                                                                                        BackColor="#fff3e0" />
                                                                                                    <CellStyle
                                                                                                        BackColor="#fff8e1"
                                                                                                        HorizontalAlign="Center" />
                                                                                                </dx:GridViewDataTextColumn>

                                                                                                <dx:GridViewDataTextColumn
                                                                                                    FieldName="Action_Weight_"
                                                                                                    Caption="Poids"
                                                                                                    VisibleIndex="8"
                                                                                                    Width="80px">
                                                                                                    <PropertiesTextEdit
                                                                                                        DisplayFormatString="{0:P0}" />
                                                                                                    <HeaderStyle
                                                                                                        BackColor="#fff3e0" />
                                                                                                    <CellStyle
                                                                                                        BackColor="#fff8e1"
                                                                                                        HorizontalAlign="Center" />
                                                                                                </dx:GridViewDataTextColumn>

                                                                                                <dx:GridViewDataTextColumn
                                                                                                    FieldName="Progress_Weight_Wise"
                                                                                                    Caption="Avancement Pondéré"
                                                                                                    VisibleIndex="9"
                                                                                                    Width="120px">
                                                                                                    <PropertiesTextEdit
                                                                                                        DisplayFormatString="{0:P0}" />
                                                                                                    <HeaderStyle
                                                                                                        BackColor="#fff3e0" />
                                                                                                    <CellStyle
                                                                                                        BackColor="#fff8e1"
                                                                                                        HorizontalAlign="Center" />
                                                                                                </dx:GridViewDataTextColumn>

                                                                                                <dx:GridViewDataDateColumn
                                                                                                    FieldName="Completion_date"
                                                                                                    Caption="Date Réalisation"
                                                                                                    VisibleIndex="10"
                                                                                                    Width="120px">
                                                                                                    <HeaderStyle
                                                                                                        BackColor="#fff3e0" />
                                                                                                    <CellStyle
                                                                                                        BackColor="#fff8e1" />
                                                                                                </dx:GridViewDataDateColumn>

                                                                                                <%-- 4. ÉVALUATION ET
                                                                                                    QUALITÉ – very light
                                                                                                    beige/yellowish --%>
                                                                                                    <dx:GridViewDataMemoColumn
                                                                                                        FieldName="Revue"
                                                                                                        Caption="Revue / Examen"
                                                                                                        VisibleIndex="11"
                                                                                                        Width="250px">
                                                                                                        <HeaderStyle
                                                                                                            BackColor="#fffde7" />
                                                                                                        <CellStyle
                                                                                                            BackColor="#fffef5" />
                                                                                                    </dx:GridViewDataMemoColumn>

                                                                                                    <dx:GridViewDataTextColumn
                                                                                                        FieldName="Fondee"
                                                                                                        Caption="Fondée (O/N)"
                                                                                                        VisibleIndex="12"
                                                                                                        Width="80px">
                                                                                                        <HeaderStyle
                                                                                                            BackColor="#fffde7" />
                                                                                                        <CellStyle
                                                                                                            BackColor="#fffef5" />
                                                                                                    </dx:GridViewDataTextColumn>

                                                                                                    <dx:GridViewDataMemoColumn
                                                                                                        FieldName="Criteres_Effectivite"
                                                                                                        Caption="Effectivité"
                                                                                                        VisibleIndex="13"
                                                                                                        Width="350px">
                                                                                                        <HeaderStyle
                                                                                                            BackColor="#fffde7" />
                                                                                                        <CellStyle
                                                                                                            BackColor="#fffef5" />
                                                                                                    </dx:GridViewDataMemoColumn>

                                                                                                    <dx:GridViewDataMemoColumn
                                                                                                        FieldName="Criteres_Effecacite"
                                                                                                        Caption="Efficacité"
                                                                                                        VisibleIndex="14"
                                                                                                        Width="350px">
                                                                                                        <HeaderStyle
                                                                                                            BackColor="#fffde7" />
                                                                                                        <CellStyle
                                                                                                            BackColor="#fffef5" />
                                                                                                    </dx:GridViewDataMemoColumn>

                                                                                                    <dx:GridViewDataMemoColumn
                                                                                                        FieldName="Commentaires"
                                                                                                        Caption="Observations"
                                                                                                        VisibleIndex="15"
                                                                                                        Width="250px">
                                                                                                        <HeaderStyle
                                                                                                            BackColor="#fffde7" />
                                                                                                        <CellStyle
                                                                                                            BackColor="#fffef5" />
                                                                                                    </dx:GridViewDataMemoColumn>

                                                                                                    <%-- 5. TRACABILITÉ
                                                                                                        (AUDIT) – very
                                                                                                        light
                                                                                                        lavender/gray
                                                                                                        --%>
                                                                                                        <dx:GridViewDataTextColumn
                                                                                                            FieldName="Recorded_By"
                                                                                                            Caption="Enregistré par"
                                                                                                            ReadOnly="true"
                                                                                                            VisibleIndex="16"
                                                                                                            Width="150px">
                                                                                                            <HeaderStyle
                                                                                                                BackColor="#f3e5f5" />
                                                                                                            <CellStyle
                                                                                                                BackColor="#faf5ff" />
                                                                                                        </dx:GridViewDataTextColumn>

                                                                                                        <dx:GridViewDataDateColumn
                                                                                                            FieldName="Recorded_Date"
                                                                                                            Caption="Date Enreg."
                                                                                                            ReadOnly="true"
                                                                                                            VisibleIndex="17"
                                                                                                            Width="120px">
                                                                                                            <HeaderStyle
                                                                                                                BackColor="#f3e5f5" />
                                                                                                            <CellStyle
                                                                                                                BackColor="#faf5ff" />
                                                                                                        </dx:GridViewDataDateColumn>

                                                                                                        <%-- 6.
                                                                                                            TECHNIQUE
                                                                                                            (CACHÉ) –
                                                                                                            neutral /
                                                                                                            white --%>
                                                                                                            <dx:GridViewDataTextColumn
                                                                                                                FieldName="Id"
                                                                                                                ReadOnly="True"
                                                                                                                VisibleIndex="18">
                                                                                                                <EditFormSettings
                                                                                                                    Visible="False" />
                                                                                                                <HeaderStyle
                                                                                                                    BackColor="#ffffff" />
                                                                                                                <CellStyle
                                                                                                                    BackColor="#ffffff" />
                                                                                                            </dx:GridViewDataTextColumn>

                                                                                                            <dx:GridViewDataTextColumn
                                                                                                                FieldName="Entite"
                                                                                                                Caption="Entité"
                                                                                                                VisibleIndex="19"
                                                                                                                ReadOnly="true"
                                                                                                                Width="250px">
                                                                                                                <HeaderStyle
                                                                                                                    BackColor="#ffffff" />
                                                                                                                <CellStyle
                                                                                                                    BackColor="#ffffff" />
                                                                                                            </dx:GridViewDataTextColumn>
                                                                                </Columns>
                                    <Images>
                                        <DetailCollapsedButton Url="~/img/800px-Arrow-right-small.svg.png" Width="20px">

                                        </DetailCollapsedButton>
                                        <DetailExpandedButton Url="~/img/arrowup.gif" ToolTip="Fermer le plan d'action"
                                            Width="50px">

                                        </DetailExpandedButton>
                                        <FilterRowButton Url="~/img/stteing.png" Width="15px">
                                        </FilterRowButton>
                                    </Images>
                                    <Styles AdaptiveDetailButtonWidth="22">
                                       
                                    </Styles>

                                   

                                </dx:ASPxGridView>
                                <asp:SqlDataSource ID="detailgv" runat="server" ConflictDetection="CompareAllValues"
                                    ConnectionString='<%$ ConnectionStrings:depdb %>'
                                    DeleteCommand="DELETE FROM [Action_Plan_RDD_Resultats_des_audits] WHERE [Id] = @original_Id AND [Entite] = @original_Entite AND (([Ecart_Id] = @original_Ecart_Id) OR ([Ecart_Id] IS NULL AND @original_Ecart_Id IS NULL)) AND (([Causes] = @original_Causes) OR ([Causes] IS NULL AND @original_Causes IS NULL)) AND (([Actions] = @original_Actions) OR ([Actions] IS NULL AND @original_Actions IS NULL)) AND (([echeance] = @original_echeance) OR ([echeance] IS NULL AND @original_echeance IS NULL)) AND (([Taux_d_avancement] = @original_Taux_d_avancement) OR ([Taux_d_avancement] IS NULL AND @original_Taux_d_avancement IS NULL)) AND (([Commentaires] = @original_Commentaires) OR ([Commentaires] IS NULL AND @original_Commentaires IS NULL)) AND (([Recorded_By] = @original_Recorded_By) OR ([Recorded_By] IS NULL AND @original_Recorded_By IS NULL)) AND (([Recorded_Date] = @original_Recorded_Date) OR ([Recorded_Date] IS NULL AND @original_Recorded_Date IS NULL)) AND (([Responsable] = @original_Responsable) OR ([Responsable] IS NULL AND @original_Responsable IS NULL)) AND (([Action_Weight_] = @original_Action_Weight_) OR ([Action_Weight_] IS NULL AND @original_Action_Weight_ IS NULL)) AND (([Fondee] = @original_Fondee) OR ([Fondee] IS NULL AND @original_Fondee IS NULL)) AND (([Revue] = @original_Revue) OR ([Revue] IS NULL AND @original_Revue IS NULL)) AND (([Criteres_Effectivite] = @original_Criteres_Effectivite) OR ([Criteres_Effectivite] IS NULL AND @original_Criteres_Effectivite IS NULL)) AND (([Criteres_Effecacite] = @original_Criteres_Effecacite) OR ([Criteres_Effecacite] IS NULL AND @original_Criteres_Effecacite IS NULL))"
                                    InsertCommand="INSERT INTO [Action_Plan_RDD_Resultats_des_audits] ([Entite], [Ecart_Id], [Causes], [Actions], [echeance], [Taux_d_avancement], [Commentaires], [Recorded_By], [Recorded_Date], [Responsable], [Action_Weight_], [Fondee], [Revue], [Criteres_Effectivite], [Criteres_Effecacite]) VALUES (@Entite, @Ecart_Id, @Causes, @Actions, @echeance, @Taux_d_avancement, @Commentaires, @Recorded_By, @Recorded_Date, @Responsable, @Action_Weight_, @Fondee, @Revue, @Criteres_Effectivite, @Criteres_Effecacite)"
                                    OldValuesParameterFormatString="original_{0}"
                                    SelectCommand="SELECT * FROM [Action_Plan_RDD_Resultats_des_audits] WHERE ([Ecart_Id] = @Ecart_Id)  and Recorded_By Like '%milestone%' and Recorded_By not like '%pmbok%' ORDER BY [Id] DESC"
                                    UpdateCommand="UPDATE [Action_Plan_RDD_Resultats_des_audits] SET [Entite] = @Entite, [Ecart_Id] = @Ecart_Id, [Causes] = @Causes, [Actions] = @Actions, [echeance] = @echeance, [Taux_d_avancement] = @Taux_d_avancement, [Commentaires] = @Commentaires, [Recorded_By] = @Recorded_By, [Recorded_Date] = @Recorded_Date, [Responsable] = @Responsable, [Action_Weight_] = @Action_Weight_, [Fondee] = @Fondee, [Revue] = @Revue, [Criteres_Effectivite] = @Criteres_Effectivite, [Criteres_Effecacite] = @Criteres_Effecacite WHERE [Id] = @original_Id AND [Entite] = @original_Entite AND (([Ecart_Id] = @original_Ecart_Id) OR ([Ecart_Id] IS NULL AND @original_Ecart_Id IS NULL)) AND (([Causes] = @original_Causes) OR ([Causes] IS NULL AND @original_Causes IS NULL)) AND (([Actions] = @original_Actions) OR ([Actions] IS NULL AND @original_Actions IS NULL)) AND (([echeance] = @original_echeance) OR ([echeance] IS NULL AND @original_echeance IS NULL)) AND (([Taux_d_avancement] = @original_Taux_d_avancement) OR ([Taux_d_avancement] IS NULL AND @original_Taux_d_avancement IS NULL)) AND (([Commentaires] = @original_Commentaires) OR ([Commentaires] IS NULL AND @original_Commentaires IS NULL)) AND (([Recorded_By] = @original_Recorded_By) OR ([Recorded_By] IS NULL AND @original_Recorded_By IS NULL)) AND (([Recorded_Date] = @original_Recorded_Date) OR ([Recorded_Date] IS NULL AND @original_Recorded_Date IS NULL)) AND (([Responsable] = @original_Responsable) OR ([Responsable] IS NULL AND @original_Responsable IS NULL)) AND (([Action_Weight_] = @original_Action_Weight_) OR ([Action_Weight_] IS NULL AND @original_Action_Weight_ IS NULL)) AND (([Fondee] = @original_Fondee) OR ([Fondee] IS NULL AND @original_Fondee IS NULL)) AND (([Revue] = @original_Revue) OR ([Revue] IS NULL AND @original_Revue IS NULL)) AND (([Criteres_Effectivite] = @original_Criteres_Effectivite) OR ([Criteres_Effectivite] IS NULL AND @original_Criteres_Effectivite IS NULL)) AND (([Criteres_Effecacite] = @original_Criteres_Effecacite) OR ([Criteres_Effecacite] IS NULL AND @original_Criteres_Effecacite IS NULL))">
                                    <DeleteParameters>
                                        <asp:Parameter Name="original_Id" Type="Int32" />
                                        <asp:Parameter Name="original_Entite" Type="String" />
                                        <asp:Parameter Name="original_Ecart_Id" Type="Int32" />
                                        <asp:Parameter Name="original_Causes" Type="String" />
                                        <asp:Parameter Name="original_Actions" Type="String" />
                                        <asp:Parameter Name="original_echeance" DbType="DateTime" />
                                        <asp:Parameter Name="original_Taux_d_avancement" Type="Decimal" />
                                        <asp:Parameter Name="original_Commentaires" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_Recorded_By" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_Recorded_Date" Type="DateTime"></asp:Parameter>
                                        <asp:Parameter Name="original_Responsable" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_Action_Weight_" Type="Decimal"></asp:Parameter>
                                        <asp:Parameter Name="original_Fondee" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_Revue" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_Criteres_Effectivite" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_Criteres_Effecacite" Type="String">
                                        </asp:Parameter>
                                    </DeleteParameters>
                                    <InsertParameters>
                                        <asp:Parameter Name="Entite" Type="String" />
                                        <asp:Parameter Name="Ecart_Id" Type="Int32" />
                                        <asp:Parameter Name="Causes" Type="String" />
                                        <asp:Parameter Name="Actions" Type="String" />
                                        <asp:Parameter Name="echeance" DbType="DateTime" />
                                        <asp:Parameter Name="Taux_d_avancement" Type="Decimal" />
                                        <asp:Parameter Name="Commentaires" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="Recorded_By" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="Recorded_Date" Type="DateTime">
                                        </asp:Parameter>
                                        <asp:Parameter Name="Responsable" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="Action_Weight_" Type="Decimal">
                                        </asp:Parameter>
                                        <asp:Parameter Name="Fondee" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="Revue" Type="String"></asp:Parameter>
                                        <asp:Parameter Name="Criteres_Effectivite" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="Criteres_Effecacite" Type="String">
                                        </asp:Parameter>
                                    </InsertParameters>
                                    <UpdateParameters>
                                        <asp:Parameter Name="Entite" Type="String" />
                                        <asp:Parameter Name="Ecart_Id" Type="Int32" />
                                        <asp:Parameter Name="Causes" Type="String" />
                                        <asp:Parameter Name="Actions" Type="String" />
                                        <asp:Parameter Name="echeance" DbType="DateTime" />
                                        <asp:Parameter Name="Taux_d_avancement" Type="Decimal" />
                                        <asp:Parameter Name="Commentaires" Type="String" />
                                        <asp:Parameter Name="Recorded_By" Type="String" />
                                        <asp:Parameter Name="Recorded_Date" Type="DateTime" />
                                        <asp:Parameter Name="Responsable" Type="String" />
                                        <asp:Parameter Name="Action_Weight_" Type="Decimal" />
                                        <asp:Parameter Name="Fondee" Type="String" />
                                        <asp:Parameter Name="Revue" Type="String" />
                                        <asp:Parameter Name="Criteres_Effectivite" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="Criteres_Effecacite" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_Id" Type="Int32">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_Entite" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_Ecart_Id" Type="Int32">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_Causes" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_Actions" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_echeance" DbType="DateTime">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_Taux_d_avancement" Type="Decimal"></asp:Parameter>
                                        <asp:Parameter Name="original_Commentaires" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_Recorded_By" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_Recorded_Date" Type="DateTime"></asp:Parameter>
                                        <asp:Parameter Name="original_Responsable" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_Action_Weight_" Type="Decimal"></asp:Parameter>
                                        <asp:Parameter Name="original_Fondee" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_Revue" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_Criteres_Effectivite" Type="String">
                                        </asp:Parameter>
                                        <asp:Parameter Name="original_Criteres_Effecacite" Type="String">
                                        </asp:Parameter>
                                    </UpdateParameters>
                                    <SelectParameters>
                                        <asp:SessionParameter SessionField="Ecart_Id" Name="Ecart_Id" Type="Int16">
                                        </asp:SessionParameter>
                                    </SelectParameters>
                                </asp:SqlDataSource>
                  </div>
                <div class="--footer">
                 
                </div>
              </div>
            </div>

                </DetailRow>
                <TitlePanel>

                    <div style="display: none">
                        <dx:ASPxGridView Visible="true" runat="server" ClientInstanceName="gv1" ID="gv1" DataSourceID="SqlDataSource10" Theme="MetropolisBlue" KeyFieldName="ID">
                            <ClientSideEvents Init=" function (s, e){
                        gv1.SelectRows();
                    }"
                               SelectionChanged="" />
                            <SettingsDataSecurity AllowEdit="False" AllowInsert="False" AllowDelete="False"></SettingsDataSecurity>
                            <Columns>
                                <dx:GridViewCommandColumn ShowSelectCheckbox="True" SelectAllCheckboxMode="Page" VisibleIndex="0" ShowNewButtonInHeader="True" ShowDeleteButton="True"></dx:GridViewCommandColumn>
                                <dx:GridViewDataTextColumn FieldName="Dimension_PM" VisibleIndex="1"></dx:GridViewDataTextColumn>
                                <dx:GridViewDataMemoColumn FieldName="complexity_pct" VisibleIndex="14">
                                    <PropertiesMemoEdit DisplayFormatString="###.##%" />

                                </dx:GridViewDataMemoColumn>
                            </Columns>

                        </dx:ASPxGridView>
                    </div>


                    <div style="text-align: right">
                          <dx:ASPxHyperLink ID="hlSave" runat="server" CssClass="btn  " Text="Save changes">
                            <ClientSideEvents Click="function(s, e){ ASPxGridView1_Client.UpdateEdit();}" />
                        </dx:ASPxHyperLink>
                        <dx:ASPxHyperLink ID="hlCancel" runat="server" CssClass="btn   " Text="Cancel changes">
                            <ClientSideEvents Click="function(s, e){ ASPxGridView1_Client.CancelEdit(); hf.Set('cnangedColumns', []); }" />
                        </dx:ASPxHyperLink>
                    </div>
                </TitlePanel>
            </Templates>
            <SettingsFilterControl ShowAllDataSourceColumns="True" ShowOperandTypeButton="True">
            </SettingsFilterControl>
            <StylesPopup>
                <EditForm>
                    <PopupControl BackColor="#666666" Font-Names="Arial" ForeColor="White" Wrap="True">
                    </PopupControl>
                    <ControlStyle BackColor="#666666" Font-Names="Arial" ForeColor="White" Wrap="True" />
                </EditForm>
            </StylesPopup>
            <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />

            <StylesEditors>
                <ListBox Wrap="True">
                </ListBox>
                <ListBoxItem Wrap="True">
                </ListBoxItem>
                <DropDownWindow BackColor="White" ForeColor="#000066" Wrap="True">
                </DropDownWindow>
                <TextBox CssClass="alert btn-primary"></TextBox>
                <Memo CssClass="noResize"></Memo>
            </StylesEditors>


         
<Columns>
    <dx:GridViewCommandColumn ShowEditButton="True" ShowNewButtonInHeader="True" width="150px" ShowDeleteButton="True" VisibleIndex="0">
        <HeaderStyle CssClass="d-print-none" />
        <CellStyle CssClass="d-print-none" />
    </dx:GridViewCommandColumn>


<dx:GridViewDataComboBoxColumn FieldName="Entite" VisibleIndex="1" Caption="Projet" Width="240px" GroupIndex="0">
    <PropertiesComboBox DataSourceID="SqlDataSource2" ValueField="Entite" TextField="Entite">

    </PropertiesComboBox>
    <SettingsHeaderFilter Mode="CheckedList" />
</dx:GridViewDataComboBoxColumn>

    <dx:GridViewDataTextColumn FieldName="Milestone_No" Caption="Milestone No" VisibleIndex="2" Width="90px" />

    <dx:GridViewDataTextColumn FieldName="Milestone" Caption="Milestone"  Width="540px" VisibleIndex="3"  />

    <dx:GridViewDataTextColumn FieldName="Mandatory_Optional" Caption="Mandatory / Optional" VisibleIndex="4" Visible="False" Width="110px" />
        <dx:GridViewDataDateColumn FieldName="Date_" Caption="Milestone Date (Scheduled)" VisibleIndex="5" Width="120px" />

    <dx:GridViewDataDateColumn FieldName="Completion_Date" Caption="Completion Date (Actual)" VisibleIndex="5" Width="120px" />

    <dx:GridViewDataTextColumn FieldName="Verification" Caption="Verification" VisibleIndex="6" Width="100px" />

    <dx:GridViewDataTextColumn FieldName="Comments" Caption="Comments"  Width="640px" VisibleIndex="7"  />

    <dx:GridViewDataTextColumn FieldName="Milestone_Status" Caption="Milestone Status" VisibleIndex="8" Width="110px" />



    <dx:GridViewDataTextColumn FieldName="Ecart_Id" Caption="Ecart ID" VisibleIndex="9" Visible="False" />
    <dx:GridViewDataTextColumn FieldName="Actions" Caption="Actions" VisibleIndex="10" Visible="False" />
    <dx:GridViewDataDateColumn FieldName="Action_Deadline" Caption="Action Deadline" VisibleIndex="11" Visible="False" />
    <dx:GridViewDataTextColumn FieldName="Action_Progress_Percent" Caption="Action Progress %" VisibleIndex="12" Visible="False" />
    <dx:GridViewDataTextColumn FieldName="Responsable" Caption="Responsable" VisibleIndex="13" Visible="False" />
    <dx:GridViewDataTextColumn FieldName="Action_Status" Caption="Action Status" VisibleIndex="14" Visible="False" />
    <dx:GridViewDataTextColumn FieldName="Action_Comments" Caption="Action Comments" VisibleIndex="15" Visible="False" />


    <dx:GridViewDataTextColumn FieldName="Total_Milestones" Caption="Total Milestones" VisibleIndex="16" Visible="False" />
    <dx:GridViewDataTextColumn FieldName="Completed_Milestones" Caption="Completed Milestones" VisibleIndex="17" Visible="False" />
    <dx:GridViewDataTextColumn FieldName="Milestone_Completion_Rate_Pct" Caption="Milestone Completion %" VisibleIndex="18" Visible="False" />
    <dx:GridViewDataTextColumn FieldName="Total_Actions" Caption="Total Actions" VisibleIndex="19" Visible="False" />
    <dx:GridViewDataTextColumn FieldName="Completed_Actions" Caption="Completed Actions" VisibleIndex="20" Visible="False" />
    <dx:GridViewDataTextColumn FieldName="Avg_Action_Progress_Pct" Caption="Avg Action Progress %" VisibleIndex="21" Visible="False" />
    <dx:GridViewDataTextColumn FieldName="Total_Action_Weight" Caption="Total Weight" VisibleIndex="22" Visible="False" />
    <dx:GridViewDataTextColumn FieldName="Completed_Action_Weight" Caption="Completed Weight" VisibleIndex="23" Visible="False" />
    <dx:GridViewDataTextColumn FieldName="Overall_Performance_Score" Caption="Overall Performance Score" VisibleIndex="24" Visible="False" />

</Columns>

    <GroupSummary>

    <dx:ASPxSummaryItem FieldName="Id" 
                        SummaryType="Count" 
                        DisplayFormat="Total: {0:n0} milestones" />

  
    <dx:ASPxSummaryItem FieldName="Completion_Date" 
                        SummaryType="Count" 
                        DisplayFormat="Completed: {0}" />

  
    <dx:ASPxSummaryItem FieldName="Mandatory_Optional" 
                        SummaryType="Custom" 
                        DisplayFormat="Mandatory: {0}" />

</GroupSummary>
             <TotalSummary>
                <dx:ASPxSummaryItem FieldName="ac_count" ShowInColumn="ac_count" SummaryType="Average" ShowInGroupFooterColumn="ac_count" />
                  <dx:ASPxSummaryItem FieldName="act" ShowInColumn="act" SummaryType="Sum" ShowInGroupFooterColumn="act" />
                 <dx:ASPxSummaryItem FieldName="act_comp" ShowInColumn="act_comp" SummaryType="Sum" ShowInGroupFooterColumn="act_comp" />
                  <dx:ASPxSummaryItem FieldName="Outputs" ShowInColumn="Outputs" SummaryType="Count" ShowInGroupFooterColumn="Outputs" />
            </TotalSummary>
            <Images>
                     <DetailCollapsedButton Url="~/img/800px-Arrow-right-small.svg.png" Width="20px">
                         
                     </DetailCollapsedButton>
                     <DetailExpandedButton Url="~/img/arrowup.gif" ToolTip="Fermer le plan d'action" Width="50px">
                     
                     </DetailExpandedButton>
                     <FilterRowButton Url="~/img/stteing.png" Width="15px">
                     </FilterRowButton>
                <ParentGroupRows Url="~/img/add+photo+plus+upload+icon-1320184041118793911.png" Width="20px"></ParentGroupRows>
                <ExpandedButton  Url="~/img/120px-Eo_circle_purple_arrow-up.svg.png" Width="32px"></ExpandedButton>
                <CollapsedButton  Url="~/img/120px-Eo_circle_purple_arrow-right.svg.png" Width="32px"></CollapsedButton>
                 </Images>
              <Styles AdaptiveDetailButtonWidth="22">
                       
                        </Styles>

            <Border BorderStyle="Double" />

        </dx:ASPxGridView>
                </div>
              
                </div>
              </div>
            </div>
            <div class="col-md-4" style="display: none;">
              <div class="- --chart">
                <div class="--header --header-warning">
                <div id="chart_div" >
        <div class="exclude" style="padding:30px;border-radius:10px;margin:1px">
       
            
                  
           <dxchartsui:WebChartControl   ID="WebChartControl1" CssClass="border-gradient border-gradient-gold" Visible="False" Height="800px" Width="800px" runat="server" CrosshairEnabled="True">
           
           </dxchartsui:WebChartControl>
                <div class="exclude" style="display:none"  id="myDiv"><!-- Plotly chart will be drawn inside this DIV --></div>
                    <script type="text/javascript">

                        //var dt = 0;
                        //if (localStorage.getItem('cpvar') == 'undefined') {
                        //    dt = null;
                        //}
                        //else {
                        //    dt = localStorage.getItem('cpvar');
                        //}
                        //var lb = '';
                        //var lb1 = '';
                        //if (localStorage.getItem('cpvar1') == 'undefined') {
                        //    lb = null;
                        //}
                        //else {
                        //    lb = localStorage.getItem('cpvar1').slice(0, -1) + '';

                        //}
                        data = [
   {
       type: 'scatterpolar',
       r: [1.5, 10, 39, 31, 15, 1.5],
       theta: ['A', 'B', 'C', 'D', 'E', 'A'],
       fill: 'toself',
       name: 'Group A'
   },
   {
       type: 'scatterpolar',
       r: [1.5, 10, 39, 31, 15, 1.5],
       theta: ['A', 'B', 'C', 'D', 'E', 'A'],
       fill: 'toself',
       name: 'Group B'
   }
                        ]
                        layout = {
                            polar: {
                                radialaxis: {
                                    visible: true,
                                    range: [0, 50]
                                }
                            },
                            showlegend: true
                        }

                        Plotly.newPlot("myDiv", data, layout)
  </script>
       <div style="display:none" class="chartBox">
  <div style="background-color:transparent" id='myDiv1'><!-- Plotly chart will be drawn inside this DIV --></div>
  <%--<script src="https://www.chartjs.org/dist/master/chart.js"></script>--%>
            
</div>

                <script id="recall_js">
                 
                    function pageLoad(sender, args) {
                        //myChart.destroy();
                        localStorage.setItem('cpvar', ASPxGridView1_Client.cpvar);
                        localStorage.setItem('cp_pa', ASPxGridView1_Client.cp_pa);

                        localStorage.setItem('cpvar1', ASPxGridView1_Client.cpvar1);
                        localStorage.setItem('cpSummary', (ASPxGridView1_Client.cpSummary * 100).toFixed(2) + '%');

                      
                       
                       
            var sm = Sys.WebForms.PageRequestManager.getInstance();
            if (!sm.get_isInAsyncPostBack()) {
           sm.add_endRequest(onRequestDone);
            }
        }

                    function onRequestDone() {
                        //call your function here
                       
                        localStorage.setItem('cpvar', ASPxGridView1_Client.cpvar);
                        localStorage.setItem('cp_pa', ASPxGridView1_Client.cp_pa);

                        localStorage.setItem('cpvar1', ASPxGridView1_Client.cpvar1);
                        localStorage.setItem('cpSummary', (ASPxGridView1_Client.cpSummary * 100).toFixed(2) + '%');
                        var gv1 = document.getElementById("<%# ASPxGridView1.ClientID%>");
                        var chrt1 = document.getElementById('myChart');
                        if (gv1 && gv1 != 'NaN' && gv1 != null && gv1 != '')
                            gv1.refresh;
                        if (chrt1 && chrt1 != 'NaN' && chrt1 != null && chrt1 != '')
                            chrt1.refresh;
                     

                    }
                    
</script>

                <canvas id="myChart"  class=" text-dark"    width="800"  height="600"></canvas>
                            <div class="--footer">
               
                                
                    <a>
                    <span class="material-icons fnt_ex">
print
</span><input type="button" style="border:none"  value="Print" onclick="PrintDiv();"/> </a>
                </div>
                <p class="" style="display:none" >
		<button class="exclude" id="randomizeData">Randomize Data</button>
		<button class="exclude" id="addDataset">Add Dataset</button>
		<button class="exclude" id="removeDataset">Remove Dataset</button>
		<button class="exclude" id="addData">Add Data</button>
		<button class="exclude" id="removeData">Remove Data</button>
	</p>


    

                  

       <dx:ASPxPivotGrid ID="ASPxPivotGrid1" Visible="false" runat="server" ClientIDMode="AutoID"  EnableTheming="False" Theme="" 
             OnFieldValueDisplayText="pivotGridControl1_FieldValueDisplayText"
           OnCustomCellDisplayText="CustomCellDisplayText"  
           oncustomcellstyle="ASPxPivotGrid1_CustomCellStyle" OnHtmlCellPrepared="ASPxPivotGrid1_HtmlCellPrepared"  CssClass="bg-gradient  border-gradient border-gradient-right  border-gradient-top">
           <Fields>
               <dx:PivotGridField ID="fieldIndicateur" Area="RowArea" AreaIndex="0" FieldName="Indicateur" Options-ShowCustomTotals="False" Options-ShowGrandTotal="False" Options-ShowTotals="False">
                 <HeaderStyle CssClass="bg-gradient  border-gradient border-gradient-right"  Font-Size="Large" />
                   <ValueStyle CssClass="bg-gradient  border-gradient border-gradient-right  border-gradient-top"  Font-Size="Large">
                   </ValueStyle>
               </dx:PivotGridField>
                <dx:PivotGridField ID="fieldIndicateur1" Area="RowArea" AreaIndex="1" FieldName="Frequence_de_calcul" Options-ShowCustomTotals="False" Options-ShowGrandTotal="False" Options-ShowTotals="False">
               
                  <HeaderStyle CssClass="bg-gradient  border-gradient border-gradient-right"  Font-Size="Large" />
                   <ValueStyle CssClass="bg-gradient  border-gradient border-gradient-right  border-gradient-top"  Font-Size="Large">
                   </ValueStyle>

                </dx:PivotGridField>
             
                <dx:PivotGridField ID="fieldIndicateur3" Area="RowArea" AreaIndex="2" FieldName="Valeur_cible" Options-ShowCustomTotals="False" Options-ShowGrandTotal="False" Options-ShowTotals="False">
                 <HeaderStyle CssClass="bg-gradient  border-gradient border-gradient-right"  Font-Size="Large" />
                   <ValueStyle CssClass="bg-gradient  border-gradient border-gradient-right  border-gradient-top"  Font-Size="Large">
                   </ValueStyle>
                </dx:PivotGridField>
               <dx:PivotGridField ID="fieldProcessus" AreaIndex="1" FieldName="Processus">
                 <HeaderStyle CssClass="bg-gradient  border-gradient border-gradient-right"  Font-Size="Large" />
                   <ValueStyle CssClass="bg-gradient  border-gradient border-gradient-right  border-gradient-top"  Font-Size="Large">
                   </ValueStyle>
               </dx:PivotGridField>
               <dx:PivotGridField ID="fieldMonth" Area="ColumnArea" AreaIndex="0" CellFormat-FormatString="MMM yyyy" CellFormat-FormatType="DateTime" ValueFormat-FormatString="MMM yyyy" ValueFormat-FormatType="DateTime" Options-ShowGrandTotal="False" Options-ShowTotals="False" Options-AllowSort="True" SortBySummaryInfo-FieldName="Date" Options-AllowSortBySummary="True" FieldName="Month" SortBySummaryInfo-CustomTotalSummaryType="Custom" SortByAttribute="fieldDate" SortBySummaryInfo-SummaryType="Average" Options-ShowCustomTotals="False">
                   <HeaderStyle CssClass="bg-gradient  border-gradient border-gradient-right"  Font-Size="Large" />
                   <ValueStyle CssClass="bg-gradient  border-gradient border-gradient-right  border-gradient-top"  Font-Size="Large">
                   </ValueStyle>
                   <ValueTotalStyle CssClass=""  Font-Size="Large">
                   </ValueTotalStyle>
               </dx:PivotGridField>
               <dx:PivotGridField ID="fieldValeur" Area="DataArea" AreaIndex="0" CellFormat-FormatString="# ##0.##" CellFormat-FormatType="Numeric" EmptyCellText="*" EmptyValueText="0" FieldName="Valeur" TotalCellFormat-FormatString="# ###.##" TotalCellFormat-FormatType="Numeric" TotalValueFormat-FormatString="# ###.##" TotalValueFormat-FormatType="Numeric" ValueFormat-FormatString="# ###.##" ValueFormat-FormatType="Numeric" SummaryType="Average" Options-ShowCustomTotals="False" Options-ShowGrandTotal="False" Options-ShowTotals="False">
                   <CellStyle CssClass="bg-gradient  border-gradient border-gradient-right  border-gradient-top" Font-Size="Large">
                   </CellStyle>
                   <CustomTotals>
                       <dx:PivotGridCustomTotal CellFormat-FormatString="# ##0.##" CellFormat-FormatType="Custom" Format-FormatString="# ##0.##" Format-FormatType="Custom" SummaryType="Average" />
                   </CustomTotals>
               </dx:PivotGridField>
               <dx:PivotGridField ID="fieldEntite" AreaIndex="0" FieldName="Entite">
                   <HeaderStyle CssClass="bg-gradient  border-gradient border-gradient-right"  Font-Size="Large" />
                   <ValueStyle CssClass="bg-gradient  border-gradient border-gradient-right  border-gradient-top"  Font-Size="Large">
                   </ValueStyle>
               </dx:PivotGridField>
               <dx:PivotGridField ID="fieldDate" Area="ColumnArea" AreaIndex="1" FieldName="Date" Options-AllowSort="True" Options-AllowSortBySummary="True" SummaryType="Average" Visible="False">
               </dx:PivotGridField>
           </Fields>
           <OptionsView ShowDataHeaders="False" ShowRowGrandTotalHeader="False" ShowRowGrandTotals="False" />
           <OptionsDataField Area="ColumnArea" />
           <OptionsPager RowsPerPage="20">
               
           </OptionsPager>
           <OptionsLoadingPanel>
               <Style CssClass="">
               </Style>
           </OptionsLoadingPanel>
           <OptionsBehavior SortBySummaryDefaultOrder="Ascending" />
           <Styles>
               <FilterAreaStyle CssClass=""  Font-Size="Large">
               </FilterAreaStyle>
               <DataAreaStyle CssClass=""  Font-Size="Large"></DataAreaStyle>
               <AreaStyle CssClass="" Font-Size="Large" >
               </AreaStyle>
               <ColumnAreaStyle CssClass="" Font-Size="Large" >
               </ColumnAreaStyle>
               <FieldValueStyle CssClass="" Font-Size="Large">
               </FieldValueStyle>
             
               <CellStyle CssClass=" table-responsive table-dark table-hover table-striped"  Font-Size="Large">
               </CellStyle>
               <GrandTotalCellStyle CssClass="" Font-Bold="True" Font-Size="Large">
               </GrandTotalCellStyle>
               <FilterItemsAreaStyle CssClass="" Font-Size="Large">
               </FilterItemsAreaStyle>
               <FilterItemStyle CssClass="" Font-Size="Large">
               </FilterItemStyle>
               <FilterButtonStyle CssClass="" Font-Size="Large">
               </FilterButtonStyle>
               <FilterButtonPanelStyle CssClass="" Font-Size="Large">
               </FilterButtonPanelStyle>
               <LoadingPanel CssClass="" Font-Size="Large">
               </LoadingPanel>
               

                
   
           </Styles>
       </dx:ASPxPivotGrid>

                  <dx:ASPxGridView ID="res_rep" Visible="false" ClientInstanceName="gv1" runat="server" CssClass="" AutoGenerateColumns="False"  DataSourceID="rep_res">
                       <ClientSideEvents BatchEditStartEditing="onBatchEditStartEditing" BatchEditEndEditing="onBatchEditEndEditing" />
                      <SettingsDataSecurity AllowEdit="False" AllowInsert="False" AllowDelete="False"></SettingsDataSecurity>
                          <SettingsPager PageSize="20">
            </SettingsPager>
                      <Columns>
               
                <dx:GridViewDataTextColumn FieldName="Entite" VisibleIndex="1" ReadOnly="True">
                 
                </dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="KPI_Rqrd" VisibleIndex="1" ReadOnly="True">
                 
                </dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="KPI_Rcrd" VisibleIndex="1" ReadOnly="True">
                 
                </dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="Rest" VisibleIndex="1" ReadOnly="True">
                 
                </dx:GridViewDataTextColumn>
                            <dx:GridViewDataTextColumn FieldName="tot_Rate_Mnth" VisibleIndex="1" ReadOnly="True">
                 
                </dx:GridViewDataTextColumn>
                          </Columns>
                        <Styles AdaptiveDetailButtonWidth="22">
    <%--             <Table CssClass="table table-responsive align-middle table-bordered table-info table-striped">
    </Table>--%>
                <Table CssClass="table  align-middle table-responsive-md table-bordered table-hover ">
    </Table>
    <Header  CssClass="fcsd_row"  HorizontalAlign="Center" Wrap="True">
    </Header>
    <%--<Row CssClass="btn-info">
    </Row>--%>
<%--    <Cell  CssClass=" ">

    </Cell>--%>
 <FocusedRow CssClass="bg-gradient bg-primary"></FocusedRow>
            <Footer CssClass="alert ">
    </Footer>
    <GroupFooter CssClass="">
    </GroupFooter>
               <%-- <GroupRow CssClass=""></GroupRow>--%>
    <GroupPanel CssClass="alert ">
    </GroupPanel>
    <HeaderPanel CssClass="btn ">
    </HeaderPanel>
    <PagerBottomPanel CssClass="btn-">
    </PagerBottomPanel>
    <CommandColumnItem CssClass="">
    </CommandColumnItem>
    <EditFormCell CssClass="form-control">
    </EditFormCell>
    <SearchPanel  CssClass="alert ">
    </SearchPanel>
                <CommandColumn CssClass=""></CommandColumn>
                <BatchEditModifiedCell CssClass="btn-danger"></BatchEditModifiedCell>
                
            </Styles>

            <Border BorderStyle="Double" />
                  </dx:ASPxGridView>
 
            <div id="pivtdiv"  style="display:none">
                 <div class="BottomPadding">
            Selected values:
        </div>
        <dx:ASPxListBox ID="ASPxListBox1" SelectionMode="Multiple" EnableSelectAll="True" ClientInstanceName="selList" runat="server" Height="250px" Width="100%" />
        <div class="TopPadding">
            Selected count: <span id="selCount" style="font-weight: bold">0</span>
        </div>
                </div>
    </div>
           
      </div>
                </div>
                <div class="--body">
                  <h4 class="--title">PMBoK Compliance MAP</h4>
                  <p class="--category">Last Campaign Performance</p>
                </div>
                <div class="--footer">
                  <div class="stats">
                    <i class="material-icons fnt_ex">access_time</i> Last Update 2 days ago
                  </div>
                </div>
              </div>
            </div>
         </div>
  </div>

      

          <dx:ASPxHiddenField ID="ASPxHiddenField1" ClientInstanceName="hf" runat="server"></dx:ASPxHiddenField>
      
         
      

                                                            <asp:SqlDataSource ID="ds_5dpm" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:tim17 %>'
                                                                DeleteCommand="DELETE FROM [PMBOK_db] WHERE [Id] = @original_Id AND (([Knowledge_Area] = @original_Knowledge_Area) OR ([Knowledge_Area] IS NULL AND @original_Knowledge_Area IS NULL)) AND (([Process] = @original_Process) OR ([Process] IS NULL AND @original_Process IS NULL)) AND (([Outputs] = @original_Outputs) OR ([Outputs] IS NULL AND @original_Outputs IS NULL)) AND (([Process_Group] = @original_Process_Group) OR ([Process_Group] IS NULL AND @original_Process_Group IS NULL))"
                                                                InsertCommand="INSERT INTO [PMBOK_db] ([Knowledge_Area], [Process], [Outputs], [Process_Group]) VALUES (@Knowledge_Area, @Process, @Outputs, @Process_Group)"
                                                                OldValuesParameterFormatString="original_{0}"
                                                                SelectCommand="SELECT *,case when (SELECT  AVG(Taux_d_avancement) from [dbo].[Action_Plan_RDD_Resultats_des_audits] 
where [dbo].[PMBOK_db].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id and [dbo].[Action_Plan_RDD_Resultats_des_audits].[Recorded_By] LIKE 'PMBOK%'
and [dbo].[Action_Plan_RDD_Resultats_des_audits].Entite LIKE '%'+ @ent +'%') is null then 0 else 
(SELECT AVG(Taux_d_avancement) from [dbo].[Action_Plan_RDD_Resultats_des_audits]
where [dbo].[PMBOK_db].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id and [dbo].[Action_Plan_RDD_Resultats_des_audits].[Recorded_By] LIKE 'PMBOK%'
and [dbo].[Action_Plan_RDD_Resultats_des_audits].Entite LIKE '%'+ @ent +'%') end
as ac_count
,case when (SELECT  count(Ecart_Id) from [dbo].[Action_Plan_RDD_Resultats_des_audits] 
where [dbo].[PMBOK_db].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id and [dbo].[Action_Plan_RDD_Resultats_des_audits].[Recorded_By] LIKE 'PMBOK%'
and [dbo].[Action_Plan_RDD_Resultats_des_audits].Entite LIKE '%'+ @ent +'%') is null then 0 else 
(SELECT count(Ecart_Id) from [dbo].[Action_Plan_RDD_Resultats_des_audits]
where [dbo].[PMBOK_db].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id and [dbo].[Action_Plan_RDD_Resultats_des_audits].[Recorded_By] LIKE 'PMBOK%'
and [dbo].[Action_Plan_RDD_Resultats_des_audits].Entite LIKE '%'+ @ent +'%') end
as act,case when (SELECT  SUM(case when [Taux_d_avancement] = 1 then 1 else 0 end) from [dbo].[Action_Plan_RDD_Resultats_des_audits] 
where [dbo].[PMBOK_db].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id and [dbo].[Action_Plan_RDD_Resultats_des_audits].[Recorded_By] LIKE 'PMBOK%'
and [dbo].[Action_Plan_RDD_Resultats_des_audits].Entite LIKE '%'+ @ent +'%') is null then 0 else 
(SELECT SUM(case when [Taux_d_avancement] = 1 then 1 else 0 end) from [dbo].[Action_Plan_RDD_Resultats_des_audits]
where [dbo].[PMBOK_db].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id and [dbo].[Action_Plan_RDD_Resultats_des_audits].[Recorded_By] LIKE 'PMBOK%'
and [dbo].[Action_Plan_RDD_Resultats_des_audits].Entite LIKE '%'+ @ent +'%') end
as act_comp FROM [dbo].[PMBOK_db]"
                                                                UpdateCommand="UPDATE [PMBOK_db] SET [Knowledge_Area] = @Knowledge_Area, [Process] = @Process, [Outputs] = @Outputs, [Process_Group] = @Process_Group WHERE [Id] = @original_Id AND (([Knowledge_Area] = @original_Knowledge_Area) OR ([Knowledge_Area] IS NULL AND @original_Knowledge_Area IS NULL)) AND (([Process] = @original_Process) OR ([Process] IS NULL AND @original_Process IS NULL)) AND (([Outputs] = @original_Outputs) OR ([Outputs] IS NULL AND @original_Outputs IS NULL)) AND (([Process_Group] = @original_Process_Group) OR ([Process_Group] IS NULL AND @original_Process_Group IS NULL))">
                                                                <DeleteParameters>
                                                                    <asp:Parameter Name="original_Id" Type="Int32"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Knowledge_Area" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Process" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Outputs" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Process_Group" Type="String"></asp:Parameter>
                                                                </DeleteParameters>
                                                                <InsertParameters>
                                                                    <asp:Parameter Name="Knowledge_Area" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Process" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Outputs" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Process_Group" Type="String"></asp:Parameter>
                                                                </InsertParameters>
                                                                <UpdateParameters>
                                                                    <asp:Parameter Name="Knowledge_Area" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Process" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Outputs" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Process_Group" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Id" Type="Int32"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Knowledge_Area" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Process" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Outputs" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Process_Group" Type="String"></asp:Parameter>
                                                                </UpdateParameters>
                                                                 <SelectParameters>
                               
                                <asp:SessionParameter SessionField="entsmi" Name="Ent" Type="String"></asp:SessionParameter>
                     </SelectParameters>
                                                            </asp:SqlDataSource>

    <%--    <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:depdb %>' DeleteCommand="DELETE FROM [RDD_Degre_de_realisation_des_objectifs] WHERE [Id] = @original_Id AND [Entite] = @original_Entite AND [Indicateur] = @original_Indicateur AND [Date] = @original_Date AND [Obj_atteint] = @original_Obj_atteint AND (([Actions] = @original_Actions) OR ([Actions] IS NULL AND @original_Actions IS NULL)) AND (([Responsable] = @original_Responsable) OR ([Responsable] IS NULL AND @original_Responsable IS NULL)) AND (([echeance] = @original_echeance) OR ([echeance] IS NULL AND @original_echeance IS NULL)) AND (([Taux_d_avancement] = @original_Taux_d_avancement) OR ([Taux_d_avancement] IS NULL AND @original_Taux_d_avancement IS NULL)) AND (([Pertinence] = @original_Pertinence) OR ([Pertinence] IS NULL AND @original_Pertinence IS NULL)) AND (([Explication] = @original_Explication) OR ([Explication] IS NULL AND @original_Explication IS NULL)) AND (([Proposition] = @original_Proposition) OR ([Proposition] IS NULL AND @original_Proposition IS NULL)) AND (([Recorded_By] = @original_Recorded_By) OR ([Recorded_By] IS NULL AND @original_Recorded_By IS NULL)) AND (([Recorded_Date] = @original_Recorded_Date) OR ([Recorded_Date] IS NULL AND @original_Recorded_Date IS NULL)) AND (([Valeur] = @original_Valeur) OR ([Valeur] IS NULL AND @original_Valeur IS NULL)) AND (([Processus] = @original_Processus) OR ([Processus] IS NULL AND @original_Processus IS NULL))" InsertCommand="INSERT INTO [RDD_Degre_de_realisation_des_objectifs] ([Entite], [Indicateur], [Date], [Obj_atteint], [Actions], [Responsable], [echeance], [Taux_d_avancement], [Pertinence], [Explication], [Proposition], [Recorded_By], [Recorded_Date], [Valeur], [Processus]) VALUES (@Entite, @Indicateur, @Date, @Obj_atteint, @Actions, @Responsable, @echeance, @Taux_d_avancement, @Pertinence, @Explication, @Proposition, @Recorded_By, @Recorded_Date, @Valeur, @Processus)" OldValuesParameterFormatString="original_{0}"
            SelectCommand="
   SELECT * FROM [RDD_Degre_de_realisation_des_objectifs] WHERE (Month(Date) &gt;= Month(cast(@mdate as DATETIME2))  and Year(Date) = Year(cast(@mdate as DATETIME2))) 
            and ([Entite] IN (SELECT Entite from tblUsers where UserName LIKE '%'+ @Recorded_By + '%') AND  Processus LIKE '%' + @Processus + '%')  ORDER BY [Recorded_Date] DESC"
            UpdateCommand="UPDATE [RDD_Degre_de_realisation_des_objectifs] SET [Entite] = @Entite, [Indicateur] = @Indicateur, [Date] = @Date, [Obj_atteint] = @Obj_atteint, [Actions] = @Actions, [Responsable] = @Responsable, [echeance] = @echeance, [Taux_d_avancement] = @Taux_d_avancement, [Pertinence] = @Pertinence, [Explication] = @Explication, [Proposition] = @Proposition, [Recorded_By] = @Recorded_By, [Recorded_Date] = @Recorded_Date, [Valeur] = @Valeur, [Processus] = @Processus WHERE [Id] = @original_Id AND [Entite] = @original_Entite AND [Indicateur] = @original_Indicateur AND [Date] = @original_Date AND [Obj_atteint] = @original_Obj_atteint AND (([Actions] = @original_Actions) OR ([Actions] IS NULL AND @original_Actions IS NULL)) AND (([Responsable] = @original_Responsable) OR ([Responsable] IS NULL AND @original_Responsable IS NULL)) AND (([echeance] = @original_echeance) OR ([echeance] IS NULL AND @original_echeance IS NULL)) AND (([Taux_d_avancement] = @original_Taux_d_avancement) OR ([Taux_d_avancement] IS NULL AND @original_Taux_d_avancement IS NULL)) AND (([Pertinence] = @original_Pertinence) OR ([Pertinence] IS NULL AND @original_Pertinence IS NULL)) AND (([Explication] = @original_Explication) OR ([Explication] IS NULL AND @original_Explication IS NULL)) AND (([Proposition] = @original_Proposition) OR ([Proposition] IS NULL AND @original_Proposition IS NULL)) AND (([Recorded_By] = @original_Recorded_By) OR ([Recorded_By] IS NULL AND @original_Recorded_By IS NULL)) AND (([Recorded_Date] = @original_Recorded_Date) OR ([Recorded_Date] IS NULL AND @original_Recorded_Date IS NULL)) AND (([Valeur] = @original_Valeur) OR ([Valeur] IS NULL AND @original_Valeur IS NULL)) AND (([Processus] = @original_Processus) OR ([Processus] IS NULL AND @original_Processus IS NULL))" ViewStateMode="Enabled">
            <DeleteParameters>
                <asp:Parameter Name="original_Id" Type="Int32"></asp:Parameter>
                <asp:Parameter Name="original_Entite" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_Indicateur" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_Date" DbType="Date"></asp:Parameter>
                <asp:Parameter Name="original_Obj_atteint" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_Actions" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_Responsable" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_echeance" DbType="Date"></asp:Parameter>
                <asp:Parameter Name="original_Taux_d_avancement" Type="Decimal"></asp:Parameter>
                <asp:Parameter Name="original_Pertinence" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_Explication" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_Proposition" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_Recorded_By" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_Recorded_Date" Type="DateTime"></asp:Parameter>
                <asp:Parameter Name="original_Valeur" Type="Decimal"></asp:Parameter>
                <asp:Parameter Name="original_Processus" Type="String"></asp:Parameter>
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="Entite" Type="String"></asp:Parameter>
                <asp:Parameter Name="Indicateur" Type="String"></asp:Parameter>
                <asp:Parameter Name="Date" DbType="Date"></asp:Parameter>
                <asp:Parameter Name="Obj_atteint" Type="String"></asp:Parameter>
                <asp:Parameter Name="Actions" Type="String"></asp:Parameter>
                <asp:Parameter Name="Responsable" Type="String"></asp:Parameter>
                <asp:Parameter Name="echeance" DbType="Date"></asp:Parameter>
                <asp:Parameter Name="Taux_d_avancement" Type="Decimal"></asp:Parameter>
                <asp:Parameter Name="Pertinence" Type="String"></asp:Parameter>
                <asp:Parameter Name="Explication" Type="String"></asp:Parameter>
                <asp:Parameter Name="Proposition" Type="String"></asp:Parameter>
                <asp:Parameter Name="Recorded_By" Type="String"></asp:Parameter>
                <asp:Parameter Name="Recorded_Date" Type="DateTime"></asp:Parameter>
                <asp:Parameter Name="Valeur" Type="Decimal"></asp:Parameter>
                <asp:Parameter Name="Processus" Type="String"></asp:Parameter>
            </InsertParameters>
            <SelectParameters>
                <asp:SessionParameter SessionField="rcrdm" Name="Recorded_By" Type="String"></asp:SessionParameter>
                <asp:SessionParameter SessionField="entsmi" Name="Entite" Type="String"></asp:SessionParameter>
                <asp:SessionParameter SessionField="proc" Name="Processus" Type="String"></asp:SessionParameter>
                <asp:SessionParameter SessionField="mdate" Name="mdate" Type="DateTime"></asp:SessionParameter>
               
            </SelectParameters>
            <UpdateParameters>
                <asp:Parameter Name="Entite" Type="String"></asp:Parameter>
                <asp:Parameter Name="Indicateur" Type="String"></asp:Parameter>
                <asp:Parameter Name="Date" DbType="Date"></asp:Parameter>
                <asp:Parameter Name="Obj_atteint" Type="String"></asp:Parameter>
                <asp:Parameter Name="Actions" Type="String"></asp:Parameter>
                <asp:Parameter Name="Responsable" Type="String"></asp:Parameter>
                <asp:Parameter Name="echeance" DbType="Date"></asp:Parameter>
                <asp:Parameter Name="Taux_d_avancement" Type="Decimal"></asp:Parameter>
                <asp:Parameter Name="Pertinence" Type="String"></asp:Parameter>
                <asp:Parameter Name="Explication" Type="String"></asp:Parameter>
                <asp:Parameter Name="Proposition" Type="String"></asp:Parameter>
                <asp:Parameter Name="Recorded_By" Type="String"></asp:Parameter>
                <asp:Parameter Name="Recorded_Date" Type="DateTime"></asp:Parameter>
                <asp:Parameter Name="Valeur" Type="Decimal"></asp:Parameter>
                <asp:Parameter Name="Processus" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_Id" Type="Int32"></asp:Parameter>
                <asp:Parameter Name="original_Entite" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_Indicateur" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_Date" DbType="Date"></asp:Parameter>
                <asp:Parameter Name="original_Obj_atteint" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_Actions" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_Responsable" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_echeance" DbType="Date"></asp:Parameter>
                <asp:Parameter Name="original_Taux_d_avancement" Type="Decimal"></asp:Parameter>
                <asp:Parameter Name="original_Pertinence" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_Explication" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_Proposition" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_Recorded_By" Type="String"></asp:Parameter>
                <asp:Parameter Name="original_Recorded_Date" Type="DateTime"></asp:Parameter>
                <asp:Parameter Name="original_Valeur" Type="Decimal"></asp:Parameter>
                <asp:Parameter Name="original_Processus" Type="String"></asp:Parameter>
            </UpdateParameters>
            
        </asp:SqlDataSource>--%>

  <%-- </ContentTemplate>
                                                        <Triggers>
                                                            <asp:AsyncPostBackTrigger ControlID="DropDownList30" EventName="SelectedIndexChanged" />
                                                      </Triggers>
                                                    </asp:UpdatePanel>--%>


                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:tim17 %>" SelectCommand="SELECT *     FROM           dbo.Entite_List


order by id desc">
                    
                </asp:SqlDataSource>
          <asp:SqlDataSource ID="proc_ds" runat="server" ConnectionString="<%$ ConnectionStrings:tim17 %>" SelectCommand="select [Process_Group] from [dbo].[PMBOK_db]
group by [Process_Group]">
                     <SelectParameters>
                <asp:SessionParameter SessionField="rcrdm" Name="Recorded_By" Type="String"></asp:SessionParameter>
              
               
            </SelectParameters>
                </asp:SqlDataSource>
   

    </div>

             <asp:SqlDataSource ID="SqlDataSource8" runat="server" ConnectionString="<%$ ConnectionStrings:depdb %>" 
                                   SelectCommandType="Text"
                                  SelectCommand="select *,background_Code+forecolor thm from [dbo].[color_codes]">
                   
                </asp:SqlDataSource>
        <asp:SqlDataSource ID="rep_res" runat="server" ConnectionString="<%$ ConnectionStrings:depdb %>" 
                                   SelectCommandType="StoredProcedure"
                                  SelectCommand="[dbo].[sp_smi_overall_status]">
            <SelectParameters>
                <asp:SessionParameter SessionField="mdate" Name="mdate" Type="DateTime"></asp:SessionParameter>
            </SelectParameters>
                   
                </asp:SqlDataSource>

              <asp:SqlDataSource ID="SqlDataSource9" runat="server" ConnectionString="<%$ ConnectionStrings:tim17 %>" 
                                   SelectCommandType="StoredProcedure"
                                  SelectCommand="sp_five_dpm_resume"></asp:SqlDataSource>
           <asp:SqlDataSource ID="SqlDataSource10" runat="server" ConnectionString="<%$ ConnectionStrings:tim17 %>" 
                                   SelectCommandType="StoredProcedure"
                                  SelectCommand="sp_complexity_map"></asp:SqlDataSource>
     <asp:SqlDataSource 
    ID="main_ds"
    runat="server"
    ConnectionString="<%$ ConnectionStrings:tim17 %>"
    ConflictDetection="OverwriteChanges"
    DataSourceMode="DataSet"

    SelectCommand="

SELECT

    m.Id,
    m.Entite,
    m.Date_,
    m.Milestone_No,
    m.Milestone,
    m.Mandatory_Optional,
    m.Completion_Date,
    m.Verification,
    m.Comments,
    m.Recorded_By,
    m.Recorded_Date,

    CASE 
        WHEN m.Completion_Date IS NOT NULL 
        THEN 'Completed' 
        ELSE 'Pending' 
    END AS Milestone_Status,

    CASE 
        WHEN EXISTS
        (
            SELECT 1
            FROM dbo.Action_Plan_RDD_Resultats_des_audits a
            WHERE a.Ecart_Id = m.Id
              AND a.Taux_d_avancement = 1   and  a.Recorded_By like '%miles%' and a.Entite Like @SelectedEntite and m.Entite Like @SelectedEntite
        )
        THEN 'Closed'
        ELSE 'Open'
    END AS Action_Status,

    ISNULL
    (
        (
            SELECT AVG(ISNULL(a.Taux_d_avancement,0))
            FROM dbo.Action_Plan_RDD_Resultats_des_audits a
            WHERE a.Ecart_Id = m.Id and  a.Recorded_By like '%miles%' and a.Entite Like @SelectedEntite and m.Entite Like @SelectedEntite
        )
    ,0) AS Progress_Percentage,

    COUNT(m.Id) OVER (PARTITION BY m.Entite) AS Total_Milestones,

    SUM
    (
        CASE 
            WHEN m.Completion_Date IS NOT NULL 
            THEN 1 
            ELSE 0 
        END
    ) OVER (PARTITION BY m.Entite) AS Completed_Milestones,

    ROUND
    (
        AVG
        (
            CASE 
                WHEN m.Completion_Date IS NOT NULL 
                THEN 100.0 
                ELSE 0 
            END
        ) OVER (PARTITION BY m.Entite)
    ,2) AS Milestone_Completion_Rate_Pct,

    ISNULL
    (
        (
            SELECT COUNT(*)
            FROM dbo.Action_Plan_RDD_Resultats_des_audits a
            WHERE a.Ecart_Id = m.Id and a.Recorded_By like '%miles%' and a.Entite Like @SelectedEntite and m.Entite Like @SelectedEntite
        )
    ,0) AS Total_Actions,

    ISNULL
    (
        (
            SELECT COUNT(*)
            FROM dbo.Action_Plan_RDD_Resultats_des_audits a
            WHERE a.Ecart_Id = m.Id
              AND a.Taux_d_avancement = 1 and  a.Recorded_By like '%miles%' and a.Entite Like @SelectedEntite and m.Entite Like @SelectedEntite
        )
    ,0) AS Completed_Actions,

    ROUND
    (
        ISNULL
        (
            (
                SELECT SUM(ISNULL(a.Progress_Weight_Wise,0))/SUM(ISNULL(a.Action_Weight_,0))
                FROM dbo.Action_Plan_RDD_Resultats_des_audits a 
                WHERE a.Ecart_Id = m.Id and a.Recorded_By like '%miles%' and a.Entite Like @SelectedEntite and m.Entite Like @SelectedEntite
            )
        ,0)
    ,2) AS Avg_Action_Progress_Pct,

    ROUND
    (
        ISNULL
        (
            (
                SELECT SUM(ISNULL(a.Action_Weight_,0))
                FROM dbo.Action_Plan_RDD_Resultats_des_audits a
                WHERE a.Ecart_Id = m.Id and  a.Recorded_By like '%miles%' and a.Entite Like @SelectedEntite and m.Entite Like @SelectedEntite
            )
        ,0)
    ,2) AS Total_Action_Weight,

    ROUND
    (
        ISNULL
        (
            (
                SELECT SUM(ISNULL(a.Action_Weight_,0))
                FROM dbo.Action_Plan_RDD_Resultats_des_audits a
                WHERE a.Ecart_Id = m.Id
                  AND a.Completion_date IS NOT NULL and a.Recorded_By like '%miles%' and a.Entite Like @SelectedEntite and m.Entite Like @SelectedEntite
            )
        ,0)
    ,2) AS Completed_Action_Weight,


  
        ROUND
    (
        ISNULL
        (
            (
                SELECT SUM(ISNULL(a.Progress_Weight_Wise,0))/SUM(ISNULL(a.Action_Weight_,0))
                FROM dbo.Action_Plan_RDD_Resultats_des_audits a 
                WHERE a.Ecart_Id = m.Id and a.Recorded_By like '%miles%' and a.Entite Like @SelectedEntite and m.Entite Like @SelectedEntite
            )
        ,0)
    ,2) * 0.4
    
    +
    
        AVG
        (
            CASE 
                WHEN m.Completion_Date IS NOT NULL 
                     AND m.Completion_Date <= m.Date_
                THEN 1.0 
				  WHEN m.Completion_Date IS NOT NULL 
                     AND m.Completion_Date > m.Date_
                THEN 0.80 
                ELSE 0 
            END
        ) OVER (PARTITION BY m.Entite) * 0.6
		
    
 AS Overall_Performance_Score
FROM dbo.dpm_milestone_list m INNER JOIN dbo.Entite_List ent ON m.Entite = ent.Entite  where substring(m.Entite,8,6) = substring(@SelectedEntite,8,6)  OR ent.Description_ LIKE  @SelectedEntite OR ent.Portfolio LIKE  @SelectedEntite OR ent.Program LIKE  @SelectedEntite
"

    InsertCommand="

INSERT INTO dbo.dpm_milestone_list
(
    Entite,
    Date_,
    Milestone_No,
    Milestone,
    Mandatory_Optional,
    Completion_Date,
    Verification,
    Comments,
    Recorded_By,
    Recorded_Date
)
VALUES
(
    @Entite,
    @Date_,
    @Milestone_No,
    @Milestone,
    @Mandatory_Optional,
    @Completion_Date,
    @Verification,
    @Comments,
    @Recorded_By,
    @Recorded_Date
)
"

    UpdateCommand="

UPDATE dbo.dpm_milestone_list
SET
    Entite = @Entite,
    Date_ = @Date_,
    Milestone_No = @Milestone_No,
    Milestone = @Milestone,
    Mandatory_Optional = @Mandatory_Optional,
    Completion_Date = @Completion_Date,
    Verification = @Verification,
    Comments = @Comments,
    Recorded_By = @Recorded_By,
    Recorded_Date = @Recorded_Date
WHERE Id = @Id
"

    DeleteCommand="

DELETE FROM dbo.dpm_milestone_list
WHERE Id = @Id
">

    <InsertParameters>
        <asp:Parameter Name="Entite" Type="String" />
        <asp:Parameter Name="Date_" Type="DateTime" />
        <asp:Parameter Name="Milestone_No" Type="String" />
        <asp:Parameter Name="Milestone" Type="String" />
        <asp:Parameter Name="Mandatory_Optional" Type="String" />
        <asp:Parameter Name="Completion_Date" Type="DateTime" />
        <asp:Parameter Name="Verification" Type="String" />
        <asp:Parameter Name="Comments" Type="String" />
        <asp:Parameter Name="Recorded_By" Type="String" />
        <asp:Parameter Name="Recorded_Date" Type="DateTime" />
    </InsertParameters>

    <UpdateParameters>
        <asp:Parameter Name="Entite" Type="String" />
        <asp:Parameter Name="Date_" Type="DateTime" />
        <asp:Parameter Name="Milestone_No" Type="String" />
        <asp:Parameter Name="Milestone" Type="String" />
        <asp:Parameter Name="Mandatory_Optional" Type="String" />
        <asp:Parameter Name="Completion_Date" Type="DateTime" />
        <asp:Parameter Name="Verification" Type="String" />
        <asp:Parameter Name="Comments" Type="String" />
        <asp:Parameter Name="Recorded_By" Type="String" />
        <asp:Parameter Name="Recorded_Date" Type="DateTime" />
        <asp:Parameter Name="Id" Type="Int32" />
    </UpdateParameters>

    <DeleteParameters>
        <asp:Parameter Name="Id" Type="Int32" />
    </DeleteParameters>
                                                                    <SelectParameters>
                                                                        <asp:SessionParameter Name="SelectedEntite" SessionField="SelectedEntite" Type="String" DefaultValue="%%"
                                                                            ConvertEmptyStringToNull="false" />
                                                                    </SelectParameters>
</asp:SqlDataSource>
  </div>
       </div>


        </div>
        </div>
        
        <div id="tab3" class="tab-panel">
            <h3>Content 3</h3>
            <p>This is the content for the third tab.</p>
        </div>
    </div>

    <script>
        function switchTab(event, tabId) {
            // 1. Hide all tab panels
            const panels = document.querySelectorAll('.tab-panel');
            panels.forEach(panel => panel.classList.remove('active'));

            // 2. Remove 'active' class from all tab buttons
            const buttons = document.querySelectorAll('.tab-button');
            buttons.forEach(button => button.classList.remove('active'));

            // 3. Show the current tab panel
            document.getElementById(tabId).classList.add('active');

            // 4. Add 'active' class to the button that was clicked
            event.currentTarget.classList.add('active');
        }
    </script>
                                   </ContentTemplate>

</asp:UpdatePanel>

        </div>
</asp:Content>

