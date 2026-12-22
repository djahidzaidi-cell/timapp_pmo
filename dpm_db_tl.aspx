<%@ Page Title="" Language="C#" MasterPageFile="~/pmo_master_.Master" AutoEventWireup="true" CodeBehind="dpm_db_tl.aspx.cs" Inherits="TIM_App.dpm_db_tl" %>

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



<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <!--
=========================================================
Material Dashboard - v2.1.2
=========================================================

Product Page: https://www.creative-tim.com/product/material-dashboard
Copyright 2020 Creative Tim (https://www.creative-tim.com)
Coded by Creative Tim

=========================================================
The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software. -->
      <!--     Fonts and icons     -->

  <!-- CSS Files -->

  <!-- CSS Just for demo purpose, don't include it in your project -->

  

    


      <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
      <script src="https://cdn3.devexpress.com/jslib/22.1.3/js/dx.all.js"></script>
      <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>



 
<link href="assets/css/bootstrap/bootstrap.css" rel="stylesheet" />
<link href="assets\css\bootstrap\bootstrap-grid.min.css" rel="stylesheet" />
<link href="assets\css\bootstrap\bootstrap-grid.css" rel="stylesheet" />
<link href="assets\css\bootstrap\bootstrap.min.css" rel="stylesheet" />
    <script runat="server">
        protected override void OnPreInit(EventArgs e)
        {
            base.OnPreInit(e);
           
          //  string scl2 = Session["seclevel"].ToString();
            //if (scl2.Contains("dpm"))
            //{
            //    Page.MasterPageFile = "~/Headquarter/DPS/DPS_Master.Master";
            //}
          //  if (scl2.Contains("SDEM"))
            //{
              //  Page.MasterPageFile = "~/DCS_El_Tarf/engineering/engineering_master.Master";
            //}
        }
        protected void Page_Init(object sender, EventArgs e)
        {
           
           


        }
        protected void Page_Load(object sender, EventArgs e)
        {
           

            if (!IsPostBack) {
                DateTime lastM = Convert.ToDateTime(DateTime.Today.AddMonths(-1));
               
                Session["mdate"] = lastM;
              
        
            }

            complexity_map();

          

        


         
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

            this.styl.InnerText = "";
            string myStyle = ". {    background:"+ DropDownList5.SelectedValue +";    ";
            myStyle += "  color:"+DropDownList5.SelectedValue+";    font:Arial 26px;}";
            //( Session["drp3"].ToString().Substring(0,3))+
            myStyle += " .border-gradient { border-top  : 5px solid;  border-bottom  : 0px solid;border-image-slice: 5;border-width: 4px;}";
            myStyle += ".border-gradient-purple {  border-image-source: linear-gradient(to left, transparent,transparent,  red,red,  red,red,    red,  red,red,transparent,transparent);}";
            myStyle += ".border-gradient-gold {  border-image-source: linear-gradient(to left, transparent,transparent,  gold,gold,  gold,gold,    gold,  gold,gold,transparent,transparent);}";
            myStyle += ".border-gradient-right {   border-image-source: linear-gradient(to right, gold,gold,  gold,gold,    gold,  gold,gold,  gold,gold,    gold,  gold,gold,transparent,transparent);}";
            myStyle += ".border-gradient-top {   border-image-source: linear-gradient(to top, gold,gold,  gold,gold,    gold,  gold, gold,gold,transparent,transparent);}";
            myStyle += ".backgroun-gradient-top {       background-color:linear-gradient(to top, gold,gold,  gold,gold,    gold,  gold, gold,gold,transparent,transparent);}";

            myStyle += ".progress.active .progress-bar {    -webkit-transition: none !important;    transition: none !important;}";
            this.styl.InnerText = myStyle;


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
            ASPxGridViewExporter1.WriteXlsxToResponse("KPI- " + DateTime.Now.ToString("dd-MMM-yyyy") + " By " + Session["User"]);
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

            if (e.GetValue("Complexity_Average") == DBNull.Value)
            {
                if (e.DataColumn.FieldName == "Complexity_Average")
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
            e.NewValues["Ecart_Id"] = (sender as ASPxGridView).GetMasterRowFieldValues("ID");
           // e.NewValues["Entite"] = grid.GetMasterRowFieldValues("Entite");
          //  e.NewValues["KPI_Id"] = grid.GetMasterRowFieldValues("Id");
            e.NewValues["echeance"] = DateTime.Today.AddDays(8);

            Session["CurrentDate1"] = (DateTime.UtcNow).AddHours(1);
            e.NewValues["Recorded_By"] = "5DPM_"+Session["User"];
            e.NewValues["Recorded_Date"] = Session["CurrentDate1"];
        }

        protected void ASPxGridView3_BeforePerformDataSelect(object sender, EventArgs e)
        {
            //Session["ind"] = (sender as ASPxGridView).GetMasterRowFieldValues("Indicateur");
            ////Session["retinfo"] = (sender as ASPxGridView).GetMasterRowFieldValues("Retour_d_information");
            //Session["ent"] = (sender as ASPxGridView).GetMasterRowFieldValues("Entite");
            Session["Ecart_Id"] = (sender as ASPxGridView).GetMasterRowFieldValues("ID");



        }
        protected void ASPxGridView3_CustomColumnDisplayText(object sender, ASPxGridViewColumnDisplayTextEventArgs e)
        {
            if (e.Column.FieldName == "Taux_d_avancement")
            {
                if (e.Value.Equals(1))
                {
                    e.DisplayText = "Done";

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
        //    protected void ASPxProgressBar1_Load(object sender, EventArgs e) {
        //    ASPxProgressBar progressBar = (ASPxProgressBar)sender;
        //    GridViewDataItemTemplateContainer container = (GridViewDataItemTemplateContainer)progressBar.Parent;
        //    if (ASPxGridView1.Selection.IsRowSelectedByKey(container.KeyValue))
        //        progressBar.IndicatorStyle.BackColor = System.Drawing.Color.Red;


        //}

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

            this.styl.InnerText = "";
            string myStyle = ". {    background:"+ Session["drpthm"].ToString()+";    ";
            myStyle += "  color:"+ invertColor(Session["drpthm"].ToString())+";    font:Arial 26px;}";
            //( Session["drp3"].ToString().Substring(0,3))+
            myStyle += " .border-gradient { border-top  : 5px solid;  border-bottom  : 0px solid;border-image-slice: 5;border-width: 4px;}";
            myStyle += ".border-gradient-purple {  border-image-source: linear-gradient(to left, transparent,transparent,  red,red,  red,red,    red,  red,red,transparent,transparent);}";
            myStyle += ".border-gradient-gold {  border-image-source: linear-gradient(to left, transparent,transparent,  gold,gold,  gold,gold,    gold,  gold,gold,transparent,transparent);}";
            myStyle += ".border-gradient-right {   border-image-source: linear-gradient(to right, gold,gold,  gold,gold,    gold,  gold,gold,  gold,gold,    gold,  gold,gold,transparent,transparent);}";
            myStyle += ".border-gradient-top {   border-image-source: linear-gradient(to top,transparent,"+Session["drpthm"].ToString()+","+Session["drpthm"].ToString()+", gold,transparent,transparent);}";
            myStyle += ".backgroun-gradient-top {       background-color:linear-gradient(to top, gold,gold,  gold,gold,    gold,  gold, gold,gold,transparent,transparent);}";

            myStyle += ".progress.active .progress-bar {    -webkit-transition: none !important;    transition: none !important;}";
            this.styl.InnerText = myStyle;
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
            }


        }


        protected void ASPxGridView1_DataBound(object sender, EventArgs e)
        {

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
        protected string GetCaptionText(GridViewGroupRowTemplateContainer container)
        {
            string captionText = !string.IsNullOrEmpty(container.Column.Caption) ? container.Column.Caption : container.Column.FieldName;
            return string.Format("{0} : {1} {2}", captionText, container.GroupText, container.SummaryText);
        }
        protected string GetClientName(GridViewGroupRowTemplateContainer container)
        {
            return string.Format("cb_{1}", container.VisibleIndex);
        }

        protected void Grid_CustomUnboundColumnData(object sender,    ASPxGridViewColumnDataEventArgs e) {
            if (e.Column.Name == "Complexity_Average") {
                Session["Ecart_Id1"] = Convert.ToInt16(e.GetListSourceFieldValue("Id"));
                System.Data.SqlClient.SqlConnection con = new System.Data.SqlClient.SqlConnection(ConfigurationManager.ConnectionStrings["tim17"].ToString());

                string query = "SELECT 	100 -  AVG([Action_Plan_RDD_Resultats_des_audits].Taux_d_avancement) OVER(PARTITION BY [tbl_5DPM].Factors_Methods)   as Complexity_Average   ";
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

          javascript: window.open("http://10.16.100.150/Headquarter/SMI/MOD_SMI_PM_49_report.aspx", 'windowName', "width=" + screen.availWidth + ",height=" + screen.availHeight, 'channelmode=1');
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
            if (grid.batchEditApi.HasChanges(visibleIndex, focusedColumn)) {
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
        	    grid.Refresh();
            }
        }
        function OnCallbackError(s, e) {
        	s.isError = true;
        }
    </script>


    <script type="text/javascript">
        $(() => {
            function isNotEmpty(value) {
                return value !== undefined && value !== null && value !== '';
            }
            const store = new DevExpress.data.CustomStore({
                key: 'OrderNumber',
                load(loadOptions) {
                    const deferred = $.Deferred();
                    const args = {};

                    [
                      'skip',
                      'take',
                      'requireTotalCount',
                      'requireGroupCount',
                      'sort',
                      'filter',
                      'totalSummary',
                      'group',
                      'groupSummary',
                    ].forEach((i) => {
                        if (i in loadOptions && isNotEmpty(loadOptions[i])) {
                            args[i] = JSON.stringify(loadOptions[i]);
                        }
                    });
                    $.ajax({
                        url: 'https://js.devexpress.com/Demos/WidgetsGalleryDataService/api/orders',
                        dataType: 'json',
                        data: args,
                        success(result) {
                            deferred.resolve(result.data, {
                                totalCount: result.totalCount,
                                summary: result.summary,
                                groupCount: result.groupCount,
                            });
                        },
                        error() {
                            deferred.reject('Data Loading Error');
                        },
                        timeout: 5000,
                    });

                    return deferred.promise();
                },
            });

            $('#gridContainer').dxDataGrid({
                dataSource: store,
                showBorders: true,
                remoteOperations: true,
                paging: {
                    pageSize: 12,
                },
                pager: {
                    showPageSizeSelector: true,
                    allowedPageSizes: [8, 12, 20],
                },
                columns: [{
                    dataField: 'OrderNumber',
                    dataType: 'number',
                }, {
                    dataField: 'OrderDate',
                    dataType: 'date',
                }, {
                    dataField: 'StoreCity',
                    dataType: 'string',
                }, {
                    dataField: 'StoreState',
                    dataType: 'string',
                }, {
                    dataField: 'Employee',
                    dataType: 'string',
                }, {
                    dataField: 'SaleAmount',
                    dataType: 'number',
                    format: 'currency',
                }],
            }).dxDataGrid('instance');
        });
    </script>

            <asp:UpdatePanel ID="UpdatePanel2" UpdateMode="Conditional"    runat="server">
    <ContentTemplate>

      <dx:ASPxGridViewExporter ID="gridexpo" GridViewID="ASPxPivotGrid1" runat="server"></dx:ASPxGridViewExporter>
     
       <dx:ASPxGridViewExporter ID="ASPxGridViewExporter1"   GridViewID="ASPxGridView1" runat="server"></dx:ASPxGridViewExporter>
    
    <div id="maindiv" style="margin:30px;border:groove;border-radius:30px;border-color:aquamarine" runat="server" class="bg-gradient">

     
    <div class="alert bg-gradient  mt-3" style="width:99.99%; text-align:center;display:none"> 
       <%--<strong>LES INFORMATIONS SUR LA PERFORMANCE ET L’EFFICACITE DU SMI Y COMPRIS LES TENDANCES</strong>--%>
        <strong id="page_header" runat="server" style="text-underline-position:below;margin:3px">Project Management BODY OF KNOWLEDGE - Learned Lessons Register</strong>
        &nbsp&nbsp
     Aide &nbsp<span class="material-icons fnt_ex" onclick="help()">
help
</span>

<a href="https:&#x2F;&#x2F;www.canva.com&#x2F;design&#x2F;DAGdYVuHg_c&#x2F;2PDAr3B8iP4IV7YYml5z6Q&#x2F;view?utm_content=DAGdYVuHg_c&amp;utm_campaign=designshare&amp;utm_medium=embeds&amp;utm_source=link" target="_blank" rel="noopener">projects management</a> par ZAIDI Djahid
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

   <%-- <asp:ListBox Visible="false" ID="lstEmployee" CssClass="btn  bg-gradient dropdown fa-dropbox" DataSourceID="SqlDataSource2" DataTextField="Entite" DataValueField="Entite" runat="server" SelectionMode="Multiple">  
       
    </asp:ListBox>  --%>
 <%--   <asp:Button Text="Submit" Visible="false" CssClass="btn  bg-gradient" runat="server" OnClick="Submit" />  --%>
 <div >
         <a class="btn  btn-sm bg-gradient" onclick="ASPxButton1_Click"> &nbsp
             <span class="material-icons fnt_ex" style="font-size:xx-large;vertical-align:central">
file_download
</span>
<dx:ASPxButton ID="btn103" ClientInstanceName="btn_" CssClass=" bg-gradient border border-0"  OnClick="ASPxButton1_Click" ToolTip="Export Detailed grid to Excel File"  runat="server" Text="Downlaod Detailed grid" ></dx:ASPxButton></a>  
     </div>  
     &nbsp<span style="display:none" class="material-icons fnt_ex">
file_download
</span>&nbsp<dx:ASPxButton ID="ASPxButton3" Visible="false" CssClass="btn  btn-sm bg-gradient "  OnClick="ASPxButton2_Click" ToolTip="Export Data grid to Excel File"  runat="server" Text="Export resume" ></dx:ASPxButton>
                               
      </div>  


            <div class="col-md-0  card-header bg-transparent border-success MyFont">
       
           
         </div>
                      
   
  </div>
          <label runat="server" visible="false" id="testlbl"></label>
 
  <div class="card-body  border border-2 rounded-3">
        <div class="row card-footer   border-success" > <strong>Radar Chart:</strong><br />
       
          <div class="col-sm-4 hide">
        <div class="bg-gradient" style="padding:30px;border-radius:10px;margin:1px">
       
            <div id="pivtdiv1" class="bg-gradient">
                  
           <dxchartsui:WebChartControl   ID="WebChartControl1" CssClass="border-gradient border-gradient-gold" class="bg-gradient" Visible="True" Height="800px" Width="800px" runat="server" CrosshairEnabled="True">
           
           </dxchartsui:WebChartControl>
               
       <div style="display:block" class="chartBox">
  
  <script src="https://www.chartjs.org/dist/master/chart.js"></script>
            
</div>


                <script id="chrt_data" type="text/javascript">

                  
                   
                    var cplx = []
                    function selrows(s, e){
                        gv1.SelectRows();
                    }
                   
                    function grid_SelectionChanged(s, e) {
                        //s.GetSelectedFieldValues("Dimension_PM", GetSelectedFieldValuesCallback);
                        s.GetSelectedFieldValues("complexity_pct", GetSelectedFieldValuesCallback);
                    }
                    function GetSelectedFieldValuesCallback(values) {
                        selList.BeginUpdate();
                        try {
                            selList.ClearItems();
                            for (var i = 0; i < values.length; i++) {
                                //selList.AddItem(values[i] + "");
                               
                                cplx = JSON.stringify(values[i]*1.00);
                                localStorage.setItem("cx_ls", JSON.stringify(values[i])*100); //store values
                                var storedColors = JSON.parse(localStorage.getItem("cx_ls")); //get them back
                                selList.AddItem(cplx);
                                
                                //document.getElementById("selCount").innerHTML = selList.options[i].text;
                                //alert(storedColors)
                            }
                        } finally {
                            selList.EndUpdate();
                        }
                        //document.getElementById("selCount").innerHTML = gv1.GetSelectedRowCount();
                        //document.getElementById("selCount").innerHTML = localStorage.getItem("cx_ls");
                     
                        
                        
                    }

                    //document.getElementById("selCount").innerHTML = 'test';
                      var SelServers = $("#<%=ASPxListBox1.ClientID%>");
var ServerListStg = SelServers.text();
//document.getElementById("selCount").innerHTML = ServerListStg;
                    function recalc(s, e) {
                        var row = ASPxGridView1.GetBatchEditHelper().editRowVisibleIndex;
                        var vOld = ASPxGridView1.batchEditApi.GetCellValue(row, 0);
                        //var vNew = grid.batchEditApi.GetCellValue(row, 1);  
                        var vNew = ASPxGridView1.GetEditValue(1);
                        var usage = vNew - vOld;
                        //grid.batchEditApi.SetCellValue(row, 3, usage, usage);  
                        grid.SetEditValue(3, usage);
                        //lbl.SetValue('r:' + row + ' o:' + vOld + ' n:' + vNew + ' u:' + usage);
                        //alert('r:' + row + ' o:' + vOld + ' n:' + vNew + ' u:' + usage);
                    }
                    const grades = [80, 77, 88, 95, 68];

                    function getAvg(grades) {
                        const total = grades.reduce((acc, c) => acc + c, 0);
                        return total / grades.length;
                    }

                    const average = getAvg(grades);

                   
                    //alert(average);
                    //selList.BeginUpdate();
                    //try {
                    //    selList.ClearItems();
                    //    for (var i = 0; i < values.length; i++) {
                    //        //selList.AddItem(values[i] + "");
                    //        var cplx = []
                    //        cplx = JSON.stringify(values[i] * 1.00);
                    //        //localStorage.setItem("cx_ls", JSON.stringify(values[i]) * 100); //store values
                    //        //var storedColors = JSON.parse(localStorage.getItem("cx_ls")); //get them back
                    //        selList.AddItem(cplx);
                    //        //alert(storedColors)
                    //    }
                    //} finally {
                    //    selList.EndUpdate();
                    //}
                    var marksCanvas = document.getElementById("marksChart");
                    var frcl = localStorage.getItem('frc');
                    var bckclr = localStorage.getItem('bck');

                      Chart.defaults.font.family = "arial";
                      Chart.defaults.font.size = 16;
                      Chart.defaults.color = frcl;

                 
                 
                    
                   
                    var xValues = ["Schedule", "Cost", "Technical", "Financing", "Context"];
                    var yValues = [20, 80, 55, 90, 80];
                    var marksData = {
                        labels: xValues,//["Schedule", "Cost", "Technical", "Financing", "Context"],
                        datasets: [
                          {
                              label: "DPM",
                              backgroundColor: frcl + "66",
                              borderColor: frcl + "F0",
                              borderWidth: 5,
                              data: yValues
                              //alert(storedColors)
                          }
                              //data: selList.GetSelectedValues()

                          //,
                          //{
                          //    label: "DQHSE",
                          //    backgroundColor: frcl+"33",
                          //    borderColor: frcl,
                          //    borderWidth: 4,
                          //    data: [20, 15, 10, 90, 80]
                          //    //data: [cplx]

                          //}
                          //,
                          //{
                          //    label: "DPS",
                          //    backgroundColor: frcl + "BB",
                          //    borderColor: frcl+"BB",
                          //    borderWidth: 4,

                          //    data: [40, 65, 100, 70, 90]

                          //}
                        ]
                    };

                    var chartOptions = {
                        plugins: {
                            title: {
                                display: true,
                                align: "start",
                                text: "Five-DPM Complexity Map"

                            },
                            legend: {
                                align: "start"
                            }
                        },
                        scales: {
                            r: {
                                pointLabels: {
                                    font: {
                                        size: 16
                                    }
                                },
                                angleLines: {
                                    color: frcl,
                                    borderColor: frcl,
                                },
                                gridLines: {
                                    color: frcl,
                                    borderColor: frcl,
                                },
                                grid: {
                                    color: frcl+"55"
                                },
                                radialaxis: {
                                    color: frcl,
                                    borderColor: frcl,


                                },


                            }
                        }

                    };

                    var radarChart = new Chart(marksCanvas, {
                        type: "radar",
                        data: marksData,
                        options: chartOptions
                    });
                    
                    //var items = [];
                    //for (var i = 0; i < SelServers.GetItemCount() ; i++) {
                    //    items.push(SelServers.GetItem(i));
                    //}
                    //alert(items);
                    //console.log(storedColors);
                    //document.getElementById("selCount").innerHTML = storedColors;
                  </script>

    

                  <div class="bg-gradient" >
            <canvas id="marksChart" ></canvas> 
                </div>
                  

       <dx:ASPxPivotGrid ID="ASPxPivotGrid1" Visible="false" runat="server" ClientIDMode="AutoID" DataSourceID="SqlDataSource5" EnableTheming="False" Theme="Youthful" 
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
                  

            <Border BorderStyle="Double" />
                  </dx:ASPxGridView>
                     
   </div>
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
         <div class="col-sm-0" style="display: none;">
     <h3 style="padding:30px;border-radius:10px;margin:5px" id="note" runat="server">
         5DPM’s basic premise is that each dimension provides the complex project manager with a basic
set of requirements to be satisfied and that optimizing the resources in a manner that permits the
project to be delivered in the required period within the available financing, and furnishing the
requisite level of capacity, is the end goal of the process.  <br />
           <br />
         Therefore, 5DPM starts by literally inventorying the project’s requirements and constraints and
associating each with a given dimension. The idea is that, by recognizing the constraints imposed
on the project at a very early stage, the project manager can then gain input, support, and
resources from the impacted stakeholders in a manner that permits the final project to be
satisfactory to all parties. The inventory is conducted using the structure furnished in the next
section.
         <br />
           <br />
         The five dimensions are (1) cost,(2) schedule, (3) technical, (4) context, and (5) finance. 
         Successful use of the 5DPM approach involves five methods that are unique for each project:<br />
         • Define critical project success factors by each dimension, as required.<br />
• Assemble project team.<br />
• Select project arrangements.<br />
• Prepare early cost model and finance plan.<br />
• Develop project action plans.
     </h3>
    

          </div>  
        
      <div class="card-header" style="font-size:large">

        <div style="font-size:large;display: none;">
                                  <span class="material-icons fnt_ex" style="font-size:xx-large;vertical-align:central">
class
</span>  &nbsp; <abbr title="Five-Dimensional Project Management">5DPM</abbr>&nbsp By :&nbsp&nbsp&nbsp
            Entity&nbsp
      
  <asp:DropDownList ClientInstanceName="lbl" class="btn btn-outline-primary   bg-gradient border-gradient border-gradient-bottom" Font-Size="24px" ID="DropDownList30" AppendDataBoundItems="true" runat="server"  AutoPostBack="True" 
      DataSourceID="SqlDataSource2" DataTextField="Entite" DataValueField="Entite" 
                                                               
                                                                >
                                                                <asp:ListItem style="background-color: darkred !important;" Text="Select ALL" Value="%%" Selected="true"></asp:ListItem>
      
                                                            </asp:DropDownList> 
    
          <span class="material-icons fnt_ex" style="font-size:xx-large;vertical-align:central">
widgets
</span>  &nbsp;Process&nbsp
      
  <asp:DropDownList class="btn btn-outline-primary  bg-gradient border-gradient border-gradient-bottom" ClientInstanceName="lbl" Font-Size="24px" ID="DropDownList6" AppendDataBoundItems="true" runat="server"  AutoPostBack="True" 
      DataSourceID="proc_ds" DataTextField="Entite" DataValueField="Entite" 
      
                                                               
                                                                >
                                                                <asp:ListItem style="background-color: darkred !important;" Text="Select ALL" Value="%%" Selected="true"></asp:ListItem>
      
                                                            </asp:DropDownList> 
    
     
                        &nbsp&nbsp    
                              
                                  <span class="material-icons fnt_ex">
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
          

    
       <asp:UpdatePanel runat="server" ID="pn1" UpdateMode="Conditional" >
           <ContentTemplate>
                            
      
      
        <dx:ASPxDataView ID="ASPxDataView2" runat="server" Visible="True" EnablePagingGestures="True" SettingsFlowLayout-ItemsPerPage="20" DataSourceID="SqlDataSource6"     ItemSpacing="0" OnPreRender="dvformatt"
             CssClass="table  bg-gradient border-gradient border-gradient-top border-gradient-bottom rounded-3"   EnableCallBacks="false" Layout="Flow" PagerSettings-PageSizeItemSettings-Items="20" Theme="Default">
                                       
                                        <ItemTemplate>
                                             <div style="display:none" >
                                             <div class="row">
                                                 
                            <div class="col-md-12" style="padding-bottom:0px">
                                   <%--<asp:label id="Label6" Width="100%" style="font-size:30px;text-align:center;background-color:white" runat="server" class="table table-primary disabled" Text='<%# Bind("[Entite]") %>' />--%>
                                                    &nbsp    <asp:label id="Label2" Width="80%" style="font-size:30px;text-align:left" runat="server" class="  border-gradient border-gradient-top border-gradient-right" Text='<%# Bind("[Month]") %>' />
                                 <span runat="server" visible="false" style="color:lawngreen" id="done" class="material-icons btn-outline-success disabled">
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
              
         <div id="div1" style="display:flex;font-size:x-large" >
                     
    <div class="">
                                            <asp:formview ID="Formview1" runat="server"  DataSourceID="SqlDataSource9">
                          <ItemTemplate>
                                                                  <div class="pl-4">
                         
                             <asp:Image ID="Image1" class="" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                  Total Factors (Nos.) ~&nbsp  <asp:label id="Label4"   runat="server"  style="font-size:x-large;text-align:center; color:goldenrod"  Text='<%# Bind("Factors_Methods") %>' /> 
                                         
                                                  
                     </div>
                                      

                                    </itemtemplate>
                     </asp:formview>
                                       
                                  </div>
                     
                    <div class="">
                                            <asp:formview ID="Formview4" runat="server"  DataSourceID="SqlDataSource9">
                          <ItemTemplate>
                                                                  <div class="pl-4">
                         
                             <asp:Image ID="Image1" runat="server" class="" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                 Total Parts (Level 1) ~&nbsp<asp:label id="Label5"   runat="server"   style="font-size:x-large;text-align:center;color:goldenrod"  Text='<%# Bind("Level1_Involved_Parts") %>' /> 
                                                 
                                      
                     </div>
                                      

                                    </itemtemplate>
                     </asp:formview>
                                       
                                  </div>
                    
    <div class="">
                                            <asp:formview ID="Formview2" runat="server"  DataSourceID="SqlDataSource9">
                          <ItemTemplate>
                                                                  <div class="pl-4">
                         
                             <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                  Tracker Sheet (Nos.) ~ <asp:label id="Label4"   runat="server"  style="font-size:x-large;text-align:center; color:goldenrod"  Text='<%# Bind("Appropriate_Tracker_Sheet_Name") %>' /> 
                                                                     <%--  - Total RT accepté <asp:label id="Label5"   runat="server"   style="font-size:small;text-align:center;color:gold"  Text='<%# Bind("Tot_RT_ACC") %>' /> Joint --%>
                                                 
                                             
                     </div>
                                      

                                    </itemtemplate>
                     </asp:formview>
                                       
                                  </div>
                    
    <div class="">
                                            <asp:formview ID="Formview3" runat="server"  DataSourceID="SqlDataSource9">
                          <ItemTemplate>
                                                                  <div class="pl-4">
                         
                             <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                  Extracted KPIs (Nos.) <asp:label id="Label4"   runat="server"  style="font-size:x-large;text-align:center; color:goldenrod"  Text='<%# Bind("Extracted_KPIs") %>' /> 
                                                              <%--      Joints - Total RT accepté <asp:label id="Label5"   runat="server"   style="font-size:small;text-align:center;color:gold"  Text='<%# Bind("Tot_RT_ACC") %>' /> Joint --%>   
                                                 
                                            
                     </div>
                                      

                                    </itemtemplate>

                     </asp:formview>
                                     
                                  </div>
                     
                   <div class="">
                                        <asp:formview ID="Formview5" runat="server"  DataSourceID="SqlDataSource9">
                          <ItemTemplate>
                                                                  <div class="pl-4">
                         
                             <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                  Average Complexity ~ <asp:label id="Label4"   runat="server"  style="font-size:x-large;text-align:center; color:goldenrod"  Text='<%# Bind("complexity_pct") %>' /> 
                                                              <%--      Joints - Total RT accepté <asp:label id="Label5"   runat="server"   style="font-size:small;text-align:center;color:gold"  Text='<%# Bind("Tot_RT_ACC") %>' /> Joint --%>   
                                                 
                                            
                     </div>
                                      

                                    </itemtemplate>
                     </asp:formview>

         
                                       
                                  </div>
             <div class="">
                  <asp:formview ID="Formview7" runat="server"  DataSourceID="SqlDataSource7">
                          <ItemTemplate>
                                                                  <div class="pl-4">
                         
                             <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                  Taux <abbr title="Objectifs Non-Atteints">ONA</abbr> ~  <asp:label id="Label4"   runat="server"  style="font-size:x-large;text-align:center; color:goldenrod"  Text='<%# Bind("Rate_Rep") %>' /> 
                                                              <%--      Joints - Total RT accepté <asp:label id="Label5"   runat="server"   style="font-size:small;text-align:center;color:gold"  Text='<%# Bind("Tot_RT_ACC") %>' /> Joint --%>   
                                                 
                                            
                     </div>
                                      

                                    </itemtemplate>
                     </asp:formview>   
             </div>
    
                      
              
                         
                                
             
                                    
                              </div>

                     </ContentTemplate>
               <Triggers>
                                                            <asp:AsyncPostBackTrigger ControlID="ASPxGridView1"
                                                                EventName="" />
                                                        </Triggers>
       </asp:UpdatePanel>
    
           


    <div class="row alert  bg-gradient m-1 p-1" style="width:99.99%;border-radius:10px;font-size:x-large;display:none"> 
           
        <div class="alert btn-outline-dark" style="border-radius:10px;display:flex;font-size:x-large">
    <span class="material-icons fnt_ex">
pivot_table_chart
</span>&nbsp<button id="bt" type="button" class="btn  btn-sm bg-gradient " style="display:none" onclick="res()">Show Complexity Map</button>
            <dx:ASPxButton ID="btn1"  runat="server"  CssClass="btn  btn-lg bg-gradient " ClientSideEvents-Click="res"  Text="Show Complexity Map">
                <Border BorderWidth="2" />
               
            </dx:ASPxButton>
        <span style="display:none" class="material-icons fnt_ex">
grid_on
</span>&nbsp<button id="btn2" style="display:none" type="button" class="btn  btn-lg bg-gradient" onclick="myFunction1()">Hide Grid</button>
        <span  class="material-icons fnt_ex">
announcement
</span>&nbsp<dx:ASPxButton ID="btnFilter" CssClass="btn  btn-lg bg-gradient" ClientInstanceName="btnFilter" Enabled="false" runat="server" Text="Non-achieved KPIs" AutoPostBack="false"
            Style="display: inline-table">
            <ClientSideEvents Click="function(s, e) {
	            ASPxGridView1.AutoFilterByColumn('Obj_atteint', 'Non');
            }" />
        </dx:ASPxButton>
              <span class="material-icons fnt_ex">
security_update_warning
</span>&nbsp<dx:ASPxButton ID="ASPxButton2" CssClass="btn  btn-lg bg-gradient" Enabled="false" ClientInstanceName="btnFilter" runat="server" Text="GROUP BY Dimension" AutoPostBack="true"
            Style="display: inline-table">
           <ClientSideEvents Click="function(s, e) {
	            ASPxGridView1.GroupIndex('Dimension_PM', 0);
            }" />
        </dx:ASPxButton>

                 <span class="material-icons fnt_ex">
indeterminate_check_box
</span>&nbsp<dx:ASPxButton ID="ASPxButton4" CssClass="btn  btn-lg bg-gradient" ClientInstanceName="btnFilter" Enabled="false" runat="server" Text="SPARE" AutoPostBack="false"
            Style="display: inline-table">
            <ClientSideEvents Click="function(s, e) {
	            ASPxGridView1.AutoFilterByColumn('Explication', 'NA');
            }" />
        </dx:ASPxButton>

      <span class="material-icons fnt_ex">
filter_none
</span>&nbsp<dx:ASPxButton ID="ASPxButton1"  CssClass="btn  btn-sm bg-gradient" ClientInstanceName="btnFilter" Enabled="false" runat="server" Text="SPARE" AutoPostBack="false"
            Style="display: inline-table">
            <ClientSideEvents Click="function(s, e) {
	           
                ASPxGridView1.ClearFilter();
            }" />
        </dx:ASPxButton>

              
        
      
       
            </div>
                  
                          </div>

    
        
    
      
  
    <div id="gvdiv" style="margin-top:30px">
        
       <asp:SqlDataSource ID="json_data" runat="server" ConnectionString="<%$ ConnectionStrings:tim17 %>" SelectCommand="select [Dimension_PM],[Factors_Methods],[Level1_Involved_Parts],[complexity_pct] from [dbo].[tbl_5DPM] FOR JSON AUTO"></asp:SqlDataSource>
      
       <dx:ASPxGridView ID="json_gv" Visible="false" runat="server" DataSourceID="json_data" AutoGenerateColumns="true"></dx:ASPxGridView>
          <asp:UpdatePanel ID="UpdatePanel3" runat="server" UpdateMode="Always">
                                                        <ContentTemplate>  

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

                                                         

 <a  style="display:block;font-size:xx-large;text-align:left">
  <i class="fa fa-database fa-lg" style="font-size:xx-large"></i> Five-Dimensional Project Management Database</a>                               
<%--                     <dx:ASPxLabel ID="ASPxLabel1" ClientInstanceName="label" runat="server" Text="value">
</dx:ASPxLabel>
<p>Click the button to get the "Product Name" column's value of the selected row.</p>
<dx:ASPxButton ID="ASPxButton5" runat="server" Text="Get Value" AutoPostBack="False">
    <ClientSideEvents Click="function(s, e) {
        ASPxGridView1.GetRowValues(ASPxGridView1.GetFocusedRowIndex(), 'complexity_pct', OnSetLabelText);
    }" />
</dx:ASPxButton>--%>
        <script>
        function OnClick(s, e) {
            cb_2.SetChecked(true);
        }
    </script>
 <div id="gv_div" style="display:flex">
         <dx:ASPxButton Visible="false" ID="ASPxButton5" runat="server" Text="Select a group row" AutoPostBack="false">
            <ClientSideEvents Click="OnClick" />
        </dx:ASPxButton>
   
    <dx:ASPxGridView ID="ASPxGridView1" runat="server" AutoGenerateColumns="False" ClientInstanceName="ASPxGridView1_Client" Theme="" EnableCallBacks="false"
            SettingsBehavior-AllowFocusedRow="True" SettingsBehavior-ColumnResizeMode="Control" SettingsBehavior-ConfirmDelete="True" Width="100%" 
            EnableCallbackCompression="False" SettingsPager-PageSize="20"  SettingsEditing-Mode="Batch" DataSourceID="ds_5dpm" KeyFieldName="ID">

            <ClientSideEvents BatchEditStartEditing="onBatchEditStartEditing" BatchEditEndEditing="onBatchEditEndEditing" 
                ColumnGrouping="function(s,e){settings.Styles.AdaptiveHeaderPanel.CssClass = 'hideHeader';  }" RowClick="function(s,e){ if (s.IsGroupRow(e.visibleIndex)) {
         if (s.IsGroupRowExpanded(e.visibleIndex))
         { s.CollapseRow(e.visibleIndex); }
         else
         { s.ExpandRow(e.visibleIndex);}
       }}"/>
            <SettingsPager PageSize="20">
            </SettingsPager>

            <SettingsEditing Mode="Batch">
                <BatchEditSettings EditMode="Row" StartEditAction="DblClick" />
            </SettingsEditing>

            <Settings ShowFilterRow="False" ShowTitlePanel="true" ShowGroupPanel="True" ShowFilterRowMenu="True" ShowHeaderFilterButton="True" ShowFooter="true" />
            <SettingsBehavior ConfirmDelete="True" AllowFocusedRow="True" AllowSelectSingleRowOnly="False" />
            <SettingsPopup>
                <EditForm Modal="True" HorizontalAlign="Center" ShowHeader="False" VerticalAlign="Middle" />
                <HeaderFilter>
                    <CalendarProperties EnableMultiSelect="True">
                    </CalendarProperties>
                </HeaderFilter>
            </SettingsPopup>
            <SettingsSearchPanel Visible="True" />
            <SettingsDetail AllowOnlyOneMasterRowExpanded="True" ShowDetailRow="True" />
            <SettingsContextMenu EnableColumnMenu="True" Enabled="True" EnableRowMenu="True">
            </SettingsContextMenu>
            <Templates>
                 <GroupRowContent>
                   
                    
                    
                     <a id="dj" runat="server" class="card card-body"  >
                          <dx:ASPxLabel Font-Size="X-Large" ID="CaptionText"  runat="server" Text='<%# GetCaptionText(Container) %>' />
                     </a>
                       
                      
                </GroupRowContent>
                <StatusBar>
                </StatusBar>
                <DetailRow>

                 

                         <div class="col-lg-12 col-md-12 col-sm-12">
           
                <div class="card-header card-header-success card-header-icon">
                  <div class="card-icon">
                 
                        <i class="card-category">  
                                     <a id="nav_bar_icon"    runat="server">Action Plan to decrease Factor Complexity</a>

                                 </i>
                   
                  </div>
                  <br />
                    <br />
                
                </div>
                    
                  
                      <dx:ASPxGridView ID="ASPxGridView3" runat="server" AutoGenerateColumns="False" EnableTheming="False" EnableCallBacks="false" CssClass="" 
                        Theme="" SettingsDetail-ShowDetailRow="False"  OnBeforePerformDataSelect="ASPxGridView3_BeforePerformDataSelect" OnInitNewRow="ASPxGridView3_InitNewRow" ClientInstanceName="grid" DataSourceID="detailgv" KeyFieldName="Id" SettingsBehavior-ColumnResizeMode="Disabled" SettingsBehavior-ConfirmDelete="True" Settings-HorizontalScrollBarMode="Hidden">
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
                            <StatusBar>
                                <div style="text-align: right">
                                    <dx:ASPxHyperLink ID="hlSave" runat="server" CssClass="btn btn-danger " Text="Save changes">
                                        <ClientSideEvents Click="function(s, e){ grid.UpdateEdit(); }" />
                                    </dx:ASPxHyperLink>
                                    <dx:ASPxHyperLink ID="hlCancel" runat="server" CssClass="btn btn-primary " Text="Cancel changes">
                                        <ClientSideEvents Click="function(s, e){ grid.CancelEdit(); hf.Set('cnangedColumns', []); }" />
                                    </dx:ASPxHyperLink>
                                </div>
                            </StatusBar>
                            <%-- Risque Opprtunity --%>

                            <%--Risque Opportunity --%>
                        </Templates>
                        <ClientSideEvents BatchEditStartEditing="onBatchEditStartEditing" BatchEditEndEditing="onBatchEditEndEditing"  />
                        <SettingsDetail AllowOnlyOneMasterRowExpanded="True" ShowDetailRow="true" ShowDetailButtons="true" />


                        <SettingsEditing Mode="Batch">
                            <BatchEditSettings EditMode="Cell" StartEditAction="DblClick" />
                        </SettingsEditing>
                        <Settings ShowFilterRow="False" ShowTitlePanel="true" ShowFooter="true" />
                        <SettingsBehavior ConfirmDelete="True" ColumnResizeMode="Control" AllowFocusedRow="True" ></SettingsBehavior>
                        <SettingsCommandButton>
                            <NewButton ButtonType="Image">
                                <Image Url="~/img/addnew.png" Width="30px">
                                </Image>
                            </NewButton>
                            <DeleteButton ButtonType="Image">
                                <Image Url="~/img/delete2.gif" Width="30px">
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
                                <MainArea BackColor="#666666" Font-Names="Arial" ForeColor="White" Wrap="True">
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
                                                   <dx:GridViewCommandColumn ShowNewButtonInHeader="True" VisibleIndex="0" ShowDeleteButton="True"></dx:GridViewCommandColumn>
                                                   <dx:GridViewDataComboBoxColumn  FieldName="Entite"  width="10%"  VisibleIndex="2">
                                 <PropertiesComboBox DataSourceID="SqlDataSource2" ValueField="Entite" TextField="Entite">
                      
                </PropertiesComboBox>
                            </dx:GridViewDataComboBoxColumn>
                                                   <dx:GridViewDataTextColumn FieldName="Ecart_Id" Caption="Factor Id" VisibleIndex="2"></dx:GridViewDataTextColumn>
                                                   <dx:GridViewDataMemoColumn FieldName="Causes"  Visible="false"  VisibleIndex="3"></dx:GridViewDataMemoColumn>
                                                   <dx:GridViewDataMemoColumn FieldName="Actions" width="30%"  VisibleIndex="4"></dx:GridViewDataMemoColumn>
                                                   <dx:GridViewDataDateColumn FieldName="echeance" Settings-AllowHeaderFilter="true"  VisibleIndex="5"></dx:GridViewDataDateColumn>
                                                   <dx:GridViewDataTextColumn FieldName="Taux_d_avancement" Visible="false"  VisibleIndex="6">
                                                        <PropertiesTextEdit DisplayFormatString="###.##%" />
                                 <CellStyle HorizontalAlign="Center"></CellStyle>
                                                   </dx:GridViewDataTextColumn>
                                                   <dx:GridViewDataMemoColumn FieldName="Commentaires"  Visible="false" VisibleIndex="7"></dx:GridViewDataMemoColumn>
                                                   <dx:GridViewDataTextColumn FieldName="Recorded_By"  VisibleIndex="8"></dx:GridViewDataTextColumn>
                                                   <dx:GridViewDataDateColumn FieldName="Recorded_Date"   Settings-AllowHeaderFilter="true"  VisibleIndex="9"></dx:GridViewDataDateColumn>
                                                   <dx:GridViewDataTextColumn FieldName="Responsable" VisibleIndex="10"></dx:GridViewDataTextColumn>
                                                   <dx:GridViewDataTextColumn FieldName="Id" ReadOnly="True" VisibleIndex="11">
                                                       <EditFormSettings Visible="False"></EditFormSettings>
                                                   </dx:GridViewDataTextColumn>

                                                   <dx:GridViewDataTextColumn FieldName="Action_Weight_"  Visible="false"   VisibleIndex="12">
                                                        <PropertiesTextEdit DisplayFormatString="###.##%" />
                                 <CellStyle HorizontalAlign="Center"></CellStyle>
                                                   </dx:GridViewDataTextColumn>
                                                   <dx:GridViewDataDateColumn FieldName="Completion_date" Visible="false"  Settings-AllowHeaderFilter="true"   VisibleIndex="13"></dx:GridViewDataDateColumn>
                                                   <dx:GridViewDataMemoColumn FieldName="Revue" Visible="false"  VisibleIndex="14"></dx:GridViewDataMemoColumn>
                                                   <dx:GridViewDataTextColumn FieldName="Fondee" Visible="false"  VisibleIndex="15"></dx:GridViewDataTextColumn>
                                                   <dx:GridViewDataMemoColumn FieldName="Criteres_Effectivite" Visible="false"   VisibleIndex="16"></dx:GridViewDataMemoColumn>
                                                   <dx:GridViewDataMemoColumn FieldName="Criteres_Effecacite" Visible="false"  VisibleIndex="17"></dx:GridViewDataMemoColumn>
                                                   <dx:GridViewDataTextColumn FieldName="Progress_Weight_Wise" Visible="false"  ReadOnly="True" VisibleIndex="18">
                                                         <PropertiesTextEdit DisplayFormatString="###.##%" />
                                 <CellStyle HorizontalAlign="Center"></CellStyle>
                                                   </dx:GridViewDataTextColumn>
                                               </Columns>
                          <TotalSummary>
                <dx:ASPxSummaryItem FieldName="Progress_Weight_Wise" ShowInColumn="Progress Weight Wise" DisplayFormat="{1}: {0:p2}" SummaryType="Sum" />
                               <dx:ASPxSummaryItem FieldName="Action_Weight_" ShowInColumn="Action_Weight_" DisplayFormat="{1}: {0:p2}" SummaryType="Sum" />
                          

            </TotalSummary>
                          <GroupSummary>
        <dx:ASPxSummaryItem FieldName="Progress_Weight_Wise" ShowInGroupFooterColumn="Progress_Weight_Wise"
            SummaryType="Sum" />
    </GroupSummary>

                        <Images>
                            <DetailCollapsedButton Url="~/img/800px-Arrow-right-small.svg.png" Width="20px">
                            </DetailCollapsedButton>
                            <DetailExpandedButton Url="~/img/arrowup.gif" ToolTip="Fermer le plan d'action" Width="50px">
                            </DetailExpandedButton>
                            <FilterRowButton Url="~/img/stteing.png" Width="15px">
                            </FilterRowButton>
                            <ParentGroupRows Url="~/img/add+photo+plus+upload+icon-1320184041118793911.png" Width="20px"></ParentGroupRows>
                        </Images>
                       
                       <Styles AdaptiveDetailButtonWidth="22">
  
               
              
   
   
    <Cell wrap="true"></Cell>
              
            </Styles>

                    </dx:ASPxGridView>
                    <asp:SqlDataSource ID="detailgv" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:tim17 %>' 
                                               DeleteCommand="DELETE FROM [Action_Plan_RDD_Resultats_des_audits] WHERE [Id] = @original_Id AND [Entite] = @original_Entite AND (([Ecart_Id] = @original_Ecart_Id) OR ([Ecart_Id] IS NULL AND @original_Ecart_Id IS NULL)) AND (([Causes] = @original_Causes) OR ([Causes] IS NULL AND @original_Causes IS NULL)) AND (([Actions] = @original_Actions) OR ([Actions] IS NULL AND @original_Actions IS NULL)) AND (([echeance] = @original_echeance) OR ([echeance] IS NULL AND @original_echeance IS NULL)) AND (([Taux_d_avancement] = @original_Taux_d_avancement) OR ([Taux_d_avancement] IS NULL AND @original_Taux_d_avancement IS NULL)) AND (([Commentaires] = @original_Commentaires) OR ([Commentaires] IS NULL AND @original_Commentaires IS NULL)) AND (([Recorded_By] = @original_Recorded_By) OR ([Recorded_By] IS NULL AND @original_Recorded_By IS NULL)) AND (([Recorded_Date] = @original_Recorded_Date) OR ([Recorded_Date] IS NULL AND @original_Recorded_Date IS NULL)) AND (([Responsable] = @original_Responsable) OR ([Responsable] IS NULL AND @original_Responsable IS NULL)) AND (([Action_Weight_] = @original_Action_Weight_) OR ([Action_Weight_] IS NULL AND @original_Action_Weight_ IS NULL)) AND (([Completion_date] = @original_Completion_date) OR ([Completion_date] IS NULL AND @original_Completion_date IS NULL)) AND (([Revue] = @original_Revue) OR ([Revue] IS NULL AND @original_Revue IS NULL)) AND (([Fondee] = @original_Fondee) OR ([Fondee] IS NULL AND @original_Fondee IS NULL)) AND (([Criteres_Effectivite] = @original_Criteres_Effectivite) OR ([Criteres_Effectivite] IS NULL AND @original_Criteres_Effectivite IS NULL)) AND (([Criteres_Effecacite] = @original_Criteres_Effecacite) OR ([Criteres_Effecacite] IS NULL AND @original_Criteres_Effecacite IS NULL))" 
                                               InsertCommand="INSERT INTO [Action_Plan_RDD_Resultats_des_audits] ([Entite], [Ecart_Id], [Causes], [Actions], [echeance], [Taux_d_avancement], [Commentaires], [Recorded_By], [Recorded_Date], [Responsable], [Action_Weight_], [Completion_date], [Revue], [Fondee], [Criteres_Effectivite], [Criteres_Effecacite]) VALUES (@Entite, @Ecart_Id, @Causes, @Actions, @echeance, @Taux_d_avancement, @Commentaires, @Recorded_By, @Recorded_Date, @Responsable, @Action_Weight_, @Completion_date, @Revue, @Fondee, @Criteres_Effectivite, @Criteres_Effecacite)" OldValuesParameterFormatString="original_{0}"
                        
                        SelectCommand="SELECT * FROM [Action_Plan_RDD_Resultats_des_audits] WHERE ([Ecart_Id] = @Ecart_Id) and Entite LIKE '%' + @Ent + '%' and Recorded_By Like '%5DPM%'"
                                               UpdateCommand="UPDATE [Action_Plan_RDD_Resultats_des_audits] SET [Entite] = @Entite, [Ecart_Id] = @Ecart_Id, [Causes] = @Causes, [Actions] = @Actions, [echeance] = @echeance, [Taux_d_avancement] = @Taux_d_avancement, [Commentaires] = @Commentaires, [Recorded_By] = @Recorded_By, [Recorded_Date] = @Recorded_Date, [Responsable] = @Responsable, [Action_Weight_] = @Action_Weight_, [Completion_date] = @Completion_date, [Revue] = @Revue, [Fondee] = @Fondee, [Criteres_Effectivite] = @Criteres_Effectivite, [Criteres_Effecacite] = @Criteres_Effecacite WHERE [Id] = @original_Id AND [Entite] = @original_Entite AND (([Ecart_Id] = @original_Ecart_Id) OR ([Ecart_Id] IS NULL AND @original_Ecart_Id IS NULL)) AND (([Causes] = @original_Causes) OR ([Causes] IS NULL AND @original_Causes IS NULL)) AND (([Actions] = @original_Actions) OR ([Actions] IS NULL AND @original_Actions IS NULL)) AND (([echeance] = @original_echeance) OR ([echeance] IS NULL AND @original_echeance IS NULL)) AND (([Taux_d_avancement] = @original_Taux_d_avancement) OR ([Taux_d_avancement] IS NULL AND @original_Taux_d_avancement IS NULL)) AND (([Commentaires] = @original_Commentaires) OR ([Commentaires] IS NULL AND @original_Commentaires IS NULL)) AND (([Recorded_By] = @original_Recorded_By) OR ([Recorded_By] IS NULL AND @original_Recorded_By IS NULL)) AND (([Recorded_Date] = @original_Recorded_Date) OR ([Recorded_Date] IS NULL AND @original_Recorded_Date IS NULL)) AND (([Responsable] = @original_Responsable) OR ([Responsable] IS NULL AND @original_Responsable IS NULL)) AND (([Action_Weight_] = @original_Action_Weight_) OR ([Action_Weight_] IS NULL AND @original_Action_Weight_ IS NULL)) AND (([Completion_date] = @original_Completion_date) OR ([Completion_date] IS NULL AND @original_Completion_date IS NULL)) AND (([Revue] = @original_Revue) OR ([Revue] IS NULL AND @original_Revue IS NULL)) AND (([Fondee] = @original_Fondee) OR ([Fondee] IS NULL AND @original_Fondee IS NULL)) AND (([Criteres_Effectivite] = @original_Criteres_Effectivite) OR ([Criteres_Effectivite] IS NULL AND @original_Criteres_Effectivite IS NULL)) AND (([Criteres_Effecacite] = @original_Criteres_Effecacite) OR ([Criteres_Effecacite] IS NULL AND @original_Criteres_Effecacite IS NULL))">
                          <DeleteParameters>
                                                   <asp:Parameter Name="original_Id" Type="Int32" />
                                                   <asp:Parameter Name="original_Entite" Type="String" />
                                                   <asp:Parameter Name="original_Ecart_Id" Type="Int32" />
                                                   <asp:Parameter Name="original_Causes" Type="String" />
                                                   <asp:Parameter Name="original_Actions" Type="String" />
                                                   <asp:Parameter Name="original_echeance" DbType="Date" />
                                                   <asp:Parameter Name="original_Taux_d_avancement" Type="Decimal" />
                                                   <asp:Parameter Name="original_Commentaires" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="original_Recorded_By" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="original_Recorded_Date" Type="DateTime"></asp:Parameter>
                                                   <asp:Parameter Name="original_Responsable" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="original_Action_Weight_" Type="Decimal"></asp:Parameter>
                                                   <asp:Parameter Name="original_Completion_date" Type="DateTime"></asp:Parameter>
                                                   <asp:Parameter Name="original_Revue" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="original_Fondee" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="original_Criteres_Effectivite" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="original_Criteres_Effecacite" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="original_Progress_Weight_Wise" Type="Decimal"></asp:Parameter>
                                               </DeleteParameters>
                                               <InsertParameters>
                                                   <asp:Parameter Name="Entite" Type="String" />
                                                   <asp:Parameter Name="Ecart_Id" Type="Int32" />
                                                   <asp:Parameter Name="Causes" Type="String" />
                                                   <asp:Parameter Name="Actions" Type="String" />
                                                   <asp:Parameter Name="echeance" DbType="Date" />
                                                   <asp:Parameter Name="Taux_d_avancement" Type="Decimal" />
                                                   <asp:Parameter Name="Commentaires" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="Recorded_By" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="Recorded_Date" Type="DateTime"></asp:Parameter>
                                                   <asp:Parameter Name="Responsable" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="Action_Weight_" Type="Decimal"></asp:Parameter>
                                                   <asp:Parameter Name="Completion_date" Type="DateTime"></asp:Parameter>
                                                   <asp:Parameter Name="Revue" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="Fondee" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="Criteres_Effectivite" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="Criteres_Effecacite" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="Progress_Weight_Wise" Type="Decimal"></asp:Parameter>
                                               </InsertParameters>

                                               <UpdateParameters>
                                                   <asp:Parameter Name="Entite" Type="String" />
                                                   <asp:Parameter Name="Ecart_Id" Type="Int32" />
                                                   <asp:Parameter Name="Causes" Type="String" />
                                                   <asp:Parameter Name="Actions" Type="String" />
                                                   <asp:Parameter Name="echeance" DbType="Date" />
                                                   <asp:Parameter Name="Taux_d_avancement" Type="Decimal" />
                                                   <asp:Parameter Name="Commentaires" Type="String" />
                                                   <asp:Parameter Name="Recorded_By" Type="String" />
                                                   <asp:Parameter Name="Recorded_Date" Type="DateTime" />
                                                   <asp:Parameter Name="Responsable" Type="String" />
                                                   <asp:Parameter Name="Action_Weight_" Type="Decimal" />
                                                   <asp:Parameter Name="Completion_date" Type="DateTime" />
                                                   <asp:Parameter Name="Revue" Type="String" />
                                                   <asp:Parameter Name="Fondee" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="Criteres_Effectivite" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="Criteres_Effecacite" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="Progress_Weight_Wise" Type="Decimal"></asp:Parameter>
                                                   <asp:Parameter Name="original_Id" Type="Int32"></asp:Parameter>
                                                   <asp:Parameter Name="original_Entite" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="original_Ecart_Id" Type="Int32"></asp:Parameter>
                                                   <asp:Parameter Name="original_Causes" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="original_Actions" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="original_echeance" DbType="Date"></asp:Parameter>
                                                   <asp:Parameter Name="original_Taux_d_avancement" Type="Decimal"></asp:Parameter>
                                                   <asp:Parameter Name="original_Commentaires" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="original_Recorded_By" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="original_Recorded_Date" Type="DateTime"></asp:Parameter>
                                                   <asp:Parameter Name="original_Responsable" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="original_Action_Weight_" Type="Decimal"></asp:Parameter>
                                                   <asp:Parameter Name="original_Completion_date" Type="DateTime"></asp:Parameter>
                                                   <asp:Parameter Name="original_Revue" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="original_Fondee" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="original_Criteres_Effectivite" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="original_Criteres_Effecacite" Type="String"></asp:Parameter>
                                                   <asp:Parameter Name="original_Progress_Weight_Wise" Type="Decimal"></asp:Parameter>
                                               </UpdateParameters>


                        <SelectParameters>
                                <asp:SessionParameter SessionField="Ecart_Id" Name="Ecart_Id" Type="Int16"></asp:SessionParameter>
                                <asp:SessionParameter SessionField="entsmi" Name="Ent" Type="String"></asp:SessionParameter>
                     </SelectParameters>
                    </asp:SqlDataSource>
                
            
            
            </div>

                </DetailRow>
                <TitlePanel>

                    <div style="display: none">
                        <dx:ASPxGridView Visible="true" runat="server" ClientInstanceName="gv1" ID="gv1" DataSourceID="SqlDataSource10" Theme="MetropolisBlue" KeyFieldName="ID">
                            <ClientSideEvents Init=" function (s, e){
                        gv1.SelectRows();
                    }"
                                EndCallback="grid_SelectionChanged" SelectionChanged="" />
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
                        <dx:ASPxHyperLink ID="hlSave" runat="server" CssClass="btn btn-success  " Text="Save changes">
                            <ClientSideEvents Click="function(s, e){ ASPxGridView1.UpdateEdit();}" />
                        </dx:ASPxHyperLink>
                        <dx:ASPxHyperLink ID="hlCancel" runat="server" CssClass="btn btn-primary  " Text="Cancel changes">
                            <ClientSideEvents Click="function(s, e){ ASPxGridView1.CancelEdit(); hf.Set('cnangedColumns', []); }" />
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
                <Memo CssClass=""></Memo>
            </StylesEditors>


             <Columns>
                <dx:GridViewCommandColumn VisibleIndex="0" ShowNewButtonInHeader="True" ShowDeleteButton="True"></dx:GridViewCommandColumn>
                <dx:GridViewDataTextColumn FieldName="Dimension_PM" Caption="Dimension" GroupIndex="0" VisibleIndex="1"></dx:GridViewDataTextColumn>
                <dx:GridViewDataMemoColumn FieldName="Factors_Methods"  VisibleIndex="2">
                <%--    <DataItemTemplate>
                   <div class="form-floating">
                   
  <textarea class="form-control" runat="server" disabled="disabled" value='<%# Bind("Factors_Methods") %>'   id="floatingTextarea"></textarea>

</div>
                  </DataItemTemplate>--%>
                </dx:GridViewDataMemoColumn>
                                 <dx:GridViewDataMemoColumn FieldName="Explication" Visible="false" Caption="Explication" VisibleIndex="2">
                </dx:GridViewDataMemoColumn>

                <dx:GridViewDataTextColumn FieldName="Level1_M_Id" Visible="false" VisibleIndex="4"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="Level1_P_Id" Visible="false" VisibleIndex="5"></dx:GridViewDataTextColumn>
                <dx:GridViewDataMemoColumn FieldName="Level1_Involved_Parts"  Visible="false"  Caption="Level1 Involved Parts" VisibleIndex="6">
                </dx:GridViewDataMemoColumn>
                <dx:GridViewDataTextColumn FieldName="Level2_M_Id" Visible="false" VisibleIndex="7"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="Level2_P_Id" Visible="false" VisibleIndex="8"></dx:GridViewDataTextColumn>
                <dx:GridViewDataMemoColumn FieldName="Level2_Involved_Parts"  Visible="false"  Caption="Level2 Involved Parts" VisibleIndex="9"></dx:GridViewDataMemoColumn>
                <dx:GridViewDataTextColumn FieldName="Level3_M_Id" Visible="false" VisibleIndex="10"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="Level3_P_Id" Visible="false" VisibleIndex="11"></dx:GridViewDataTextColumn>
                <dx:GridViewDataMemoColumn FieldName="Level3_Involved_Parts"  Visible="false"  Caption="Level3 Involved Parts" VisibleIndex="12"></dx:GridViewDataMemoColumn>
                <dx:GridViewDataMemoColumn FieldName="Appropriate_Tracker_Sheet_Name"  Visible="false" Caption="Appropriate Tracker Sheet Name" VisibleIndex="13"></dx:GridViewDataMemoColumn>
                  <dx:GridViewDataDateColumn FieldName="date_start" VisibleIndex="9"></dx:GridViewDataDateColumn>
                  <dx:GridViewDataDateColumn FieldName="date_end" VisibleIndex="9"></dx:GridViewDataDateColumn>
                     <dx:GridViewDataMemoColumn FieldName="Complexity_Average"  readonly="true"  caption="Complexity Average"    VisibleIndex="8">
                         
                       <PropertiesMemoEdit DisplayFormatString="###.##%" />
                </dx:GridViewDataMemoColumn>
                <dx:GridViewDataMemoColumn FieldName="complexity_pct" Visible="false" VisibleIndex="14">
                    <PropertiesMemoEdit DisplayFormatString="###.##%" />

                </dx:GridViewDataMemoColumn>
                <dx:GridViewDataTextColumn FieldName="ID" ReadOnly="True" VisibleIndex="1">
                    <EditFormSettings Visible="False"></EditFormSettings>
                </dx:GridViewDataTextColumn>
                <dx:GridViewDataMemoColumn  FieldName="Extracted_KPIs" Visible="false"  VisibleIndex="15"></dx:GridViewDataMemoColumn>
                            <dx:GridViewDataMemoColumn  FieldName="Formula"  Visible="false" VisibleIndex="16"></dx:GridViewDataMemoColumn>

            </Columns>
            <GroupSummary>
                <dx:ASPxSummaryItem FieldName="Dimension_PM" ShowInColumn="Dimension_PM"  DisplayFormat="Factors Nos. : {00:n0}" SummaryType="Count" />
               
                <dx:ASPxSummaryItem FieldName="Complexity_Average" ShowInColumn="Dimension_PM" DisplayFormat="{1}: {0:p2}" SummaryType="Average" />
                 <dx:ASPxSummaryItem FieldName="Complexity_Average" ShowInColumn="Level1_Involved_Parts" DisplayFormat="{1}: {0:p2}" SummaryType="Average" />
                 
            </GroupSummary>
           <TotalSummary>
                <dx:ASPxSummaryItem FieldName="Dimension_PM" ShowInColumn="Dimension_PM"  DisplayFormat="Factors Nos. : {00:n0}" SummaryType="Count" />
               
                <dx:ASPxSummaryItem FieldName="Complexity_Average" ShowInColumn="Dimension_PM" DisplayFormat="{1}: {0:p2}" SummaryType="Average" />
                 <dx:ASPxSummaryItem FieldName="Complexity_Average" ShowInColumn="Level1_Involved_Parts" DisplayFormat="{1}: {0:p2}" SummaryType="Average" />
                 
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
     
            <Border BorderStyle="Double" />

        </dx:ASPxGridView>

     
</div>

          <dx:ASPxHiddenField ID="ASPxHiddenField1" ClientInstanceName="hf" runat="server"></dx:ASPxHiddenField>
      
         
      

                                                            <asp:SqlDataSource ID="ds_5dpm" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:tim17 %>'
                                                                DeleteCommand="DELETE FROM [tbl_5DPM] WHERE [ID] = @original_ID AND (([Dimension_PM] = @original_Dimension_PM) OR ([Dimension_PM] IS NULL AND @original_Dimension_PM IS NULL)) AND (([Factors_Methods] = @original_Factors_Methods) OR ([Factors_Methods] IS NULL AND @original_Factors_Methods IS NULL)) AND (([Explication] = @original_Explication) OR ([Explication] IS NULL AND @original_Explication IS NULL)) AND (([Level1_M_Id] = @original_Level1_M_Id) OR ([Level1_M_Id] IS NULL AND @original_Level1_M_Id IS NULL)) AND (([Level1_P_Id] = @original_Level1_P_Id) OR ([Level1_P_Id] IS NULL AND @original_Level1_P_Id IS NULL)) AND (([Level1_Involved_Parts] = @original_Level1_Involved_Parts) OR ([Level1_Involved_Parts] IS NULL AND @original_Level1_Involved_Parts IS NULL)) AND (([Level2_M_Id] = @original_Level2_M_Id) OR ([Level2_M_Id] IS NULL AND @original_Level2_M_Id IS NULL)) AND (([Level2_P_Id] = @original_Level2_P_Id) OR ([Level2_P_Id] IS NULL AND @original_Level2_P_Id IS NULL)) AND (([Level2_Involved_Parts] = @original_Level2_Involved_Parts) OR ([Level2_Involved_Parts] IS NULL AND @original_Level2_Involved_Parts IS NULL)) AND (([Level3_M_Id] = @original_Level3_M_Id) OR ([Level3_M_Id] IS NULL AND @original_Level3_M_Id IS NULL)) AND (([Level3_P_Id] = @original_Level3_P_Id) OR ([Level3_P_Id] IS NULL AND @original_Level3_P_Id IS NULL)) AND (([Level3_Involved_Parts] = @original_Level3_Involved_Parts) OR ([Level3_Involved_Parts] IS NULL AND @original_Level3_Involved_Parts IS NULL)) AND (([Appropriate_Tracker_Sheet_Name] = @original_Appropriate_Tracker_Sheet_Name) OR ([Appropriate_Tracker_Sheet_Name] IS NULL AND @original_Appropriate_Tracker_Sheet_Name IS NULL)) AND (([complexity_pct] = @original_complexity_pct) OR ([complexity_pct] IS NULL AND @original_complexity_pct IS NULL)) AND (([Extracted_KPIs] = @original_Extracted_KPIs) OR ([Extracted_KPIs] IS NULL AND @original_Extracted_KPIs IS NULL)) AND (([Formula] = @original_Formula) OR ([Formula] IS NULL AND @original_Formula IS NULL))"
                                                                InsertCommand="INSERT INTO [tbl_5DPM] ([Dimension_PM], [Factors_Methods], [Explication], [Level1_M_Id], [Level1_P_Id], [Level1_Involved_Parts], [Level2_M_Id], [Level2_P_Id], [Level2_Involved_Parts], [Level3_M_Id], [Level3_P_Id], [Level3_Involved_Parts], [Appropriate_Tracker_Sheet_Name], [complexity_pct], [Extracted_KPIs], [Formula]) VALUES (@Dimension_PM, @Factors_Methods, @Explication, @Level1_M_Id, @Level1_P_Id, @Level1_Involved_Parts, @Level2_M_Id, @Level2_P_Id, @Level2_Involved_Parts, @Level3_M_Id, @Level3_P_Id, @Level3_Involved_Parts, @Appropriate_Tracker_Sheet_Name, @complexity_pct, @Extracted_KPIs, @Formula)"
                                                                OldValuesParameterFormatString="original_{0}"
                                                                SelectCommand="SELECT *,
case 
when (SELECT  1 - SUM(Progress_Weight_Wise)  from [dbo].[Action_Plan_RDD_Resultats_des_audits] where [tbl_5DPM].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id and [Action_Plan_RDD_Resultats_des_audits].Recorded_By like '%5DPM%' and Entite like '%' + @Ent + '%') is null then 1 
when (select SUM(Action_Weight_) from [dbo].[Action_Plan_RDD_Resultats_des_audits] where [tbl_5DPM].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id and [Action_Plan_RDD_Resultats_des_audits].Recorded_By like '%5DPM%' and Entite like '%' + @Ent + '%') &gt; 1 then
(SELECT 1 -  (SUM(Progress_Weight_Wise)/COUNT(distinct Entite)) from [dbo].[Action_Plan_RDD_Resultats_des_audits] where [tbl_5DPM].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id and [Action_Plan_RDD_Resultats_des_audits].Recorded_By like '%5DPM%' and Entite like '%' + @Ent + '%')
else (SELECT 1 -  SUM(Progress_Weight_Wise) from [dbo].[Action_Plan_RDD_Resultats_des_audits] where [tbl_5DPM].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id and [Action_Plan_RDD_Resultats_des_audits].Recorded_By like '%5DPM%' and Entite like '%' + @Ent + '%')
end
as Complexity_Average
,cast((select MIN(Recorded_Date) from [dbo].[Action_Plan_RDD_Resultats_des_audits] where [tbl_5DPM].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id) as date) date_start
,(select MAX(echeance) from [dbo].[Action_Plan_RDD_Resultats_des_audits] where [tbl_5DPM].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id) date_end
FROM [tbl_5DPM]"
                                                                UpdateCommand="UPDATE [tbl_5DPM] SET [Dimension_PM] = @Dimension_PM, [Factors_Methods] = @Factors_Methods, [Explication] = @Explication, [Level1_M_Id] = @Level1_M_Id, [Level1_P_Id] = @Level1_P_Id, [Level1_Involved_Parts] = @Level1_Involved_Parts, [Level2_M_Id] = @Level2_M_Id, [Level2_P_Id] = @Level2_P_Id, [Level2_Involved_Parts] = @Level2_Involved_Parts, [Level3_M_Id] = @Level3_M_Id, [Level3_P_Id] = @Level3_P_Id, [Level3_Involved_Parts] = @Level3_Involved_Parts, [Appropriate_Tracker_Sheet_Name] = @Appropriate_Tracker_Sheet_Name, [complexity_pct] = @complexity_pct, [Extracted_KPIs] = @Extracted_KPIs, [Formula] = @Formula WHERE [ID] = @original_ID AND (([Dimension_PM] = @original_Dimension_PM) OR ([Dimension_PM] IS NULL AND @original_Dimension_PM IS NULL)) AND (([Factors_Methods] = @original_Factors_Methods) OR ([Factors_Methods] IS NULL AND @original_Factors_Methods IS NULL)) AND (([Explication] = @original_Explication) OR ([Explication] IS NULL AND @original_Explication IS NULL)) AND (([Level1_M_Id] = @original_Level1_M_Id) OR ([Level1_M_Id] IS NULL AND @original_Level1_M_Id IS NULL)) AND (([Level1_P_Id] = @original_Level1_P_Id) OR ([Level1_P_Id] IS NULL AND @original_Level1_P_Id IS NULL)) AND (([Level1_Involved_Parts] = @original_Level1_Involved_Parts) OR ([Level1_Involved_Parts] IS NULL AND @original_Level1_Involved_Parts IS NULL)) AND (([Level2_M_Id] = @original_Level2_M_Id) OR ([Level2_M_Id] IS NULL AND @original_Level2_M_Id IS NULL)) AND (([Level2_P_Id] = @original_Level2_P_Id) OR ([Level2_P_Id] IS NULL AND @original_Level2_P_Id IS NULL)) AND (([Level2_Involved_Parts] = @original_Level2_Involved_Parts) OR ([Level2_Involved_Parts] IS NULL AND @original_Level2_Involved_Parts IS NULL)) AND (([Level3_M_Id] = @original_Level3_M_Id) OR ([Level3_M_Id] IS NULL AND @original_Level3_M_Id IS NULL)) AND (([Level3_P_Id] = @original_Level3_P_Id) OR ([Level3_P_Id] IS NULL AND @original_Level3_P_Id IS NULL)) AND (([Level3_Involved_Parts] = @original_Level3_Involved_Parts) OR ([Level3_Involved_Parts] IS NULL AND @original_Level3_Involved_Parts IS NULL)) AND (([Appropriate_Tracker_Sheet_Name] = @original_Appropriate_Tracker_Sheet_Name) OR ([Appropriate_Tracker_Sheet_Name] IS NULL AND @original_Appropriate_Tracker_Sheet_Name IS NULL)) AND (([complexity_pct] = @original_complexity_pct) OR ([complexity_pct] IS NULL AND @original_complexity_pct IS NULL)) AND (([Extracted_KPIs] = @original_Extracted_KPIs) OR ([Extracted_KPIs] IS NULL AND @original_Extracted_KPIs IS NULL)) AND (([Formula] = @original_Formula) OR ([Formula] IS NULL AND @original_Formula IS NULL))">
                                                                <DeleteParameters>
                                                                    <asp:Parameter Name="original_ID" Type="Int32"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Dimension_PM" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Factors_Methods" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Explication" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Level1_M_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Level1_P_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Level1_Involved_Parts" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Level2_M_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Level2_P_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Level2_Involved_Parts" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Level3_M_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Level3_P_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Level3_Involved_Parts" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Appropriate_Tracker_Sheet_Name" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_complexity_pct" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Extracted_KPIs" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Formula" Type="String"></asp:Parameter>
                                                                </DeleteParameters>
                                                                <InsertParameters>
                                                                    <asp:Parameter Name="Dimension_PM" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Factors_Methods" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Explication" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Level1_M_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="Level1_P_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="Level1_Involved_Parts" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Level2_M_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="Level2_P_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="Level2_Involved_Parts" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Level3_M_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="Level3_P_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="Level3_Involved_Parts" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Appropriate_Tracker_Sheet_Name" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="complexity_pct" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="Extracted_KPIs" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Formula" Type="String"></asp:Parameter>
                                                                </InsertParameters>
                                                                <UpdateParameters>
                                                                    <asp:Parameter Name="Dimension_PM" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Factors_Methods" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Explication" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Level1_M_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="Level1_P_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="Level1_Involved_Parts" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Level2_M_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="Level2_P_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="Level2_Involved_Parts" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Level3_M_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="Level3_P_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="Level3_Involved_Parts" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Appropriate_Tracker_Sheet_Name" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="complexity_pct" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="Extracted_KPIs" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="Formula" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_ID" Type="Int32"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Dimension_PM" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Factors_Methods" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Explication" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Level1_M_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Level1_P_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Level1_Involved_Parts" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Level2_M_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Level2_P_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Level2_Involved_Parts" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Level3_M_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Level3_P_Id" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Level3_Involved_Parts" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Appropriate_Tracker_Sheet_Name" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_complexity_pct" Type="Double"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Extracted_KPIs" Type="String"></asp:Parameter>
                                                                    <asp:Parameter Name="original_Formula" Type="String"></asp:Parameter>
                                                                </UpdateParameters>

                                                                <SelectParameters>
                                                                     <asp:SessionParameter SessionField="entsmi" Name="Ent" Type="String"></asp:SessionParameter>
                                                                </SelectParameters>
                                                            </asp:SqlDataSource>



   </ContentTemplate>
                                                        <Triggers>
                                                            <asp:AsyncPostBackTrigger ControlID="DropDownList30" EventName="SelectedIndexChanged" />
                                                      </Triggers>
                                                    </asp:UpdatePanel>


                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:depdb %>" SelectCommand="SELECT *     FROM           dbo.Entite_List

WHERE Entite Not Like '%Processus%'
 and (year(start_on) &lt;= year(getdate() ) or start_on is null)
 and (year(end_on) &gt;= year(getdate()) )
                    and Entite IN (SELECT Entite from tblUsers where UserName LIKE '%'+ @Recorded_By + '%')
order by id desc">
                     <SelectParameters>
                <asp:SessionParameter SessionField="rcrdm" Name="Recorded_By" Type="String"></asp:SessionParameter>
              
               
            </SelectParameters>
                </asp:SqlDataSource>
          <asp:SqlDataSource ID="proc_ds" runat="server" ConnectionString="<%$ ConnectionStrings:depdb %>" SelectCommand="SELECT *     FROM           dbo.Entite_List

WHERE Entite Like '%Processus%'
 
order by id desc">
                     <SelectParameters>
                <asp:SessionParameter SessionField="rcrdm" Name="Recorded_By" Type="String"></asp:SessionParameter>
              
               
            </SelectParameters>
                </asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:depdb %>" SelectCommand="
 SELECT [Id]
      ,[Entite]
      ,[Processus]
      ,[Indicateur]
      ,[Mode_de_calcul]
      ,[Frequence_de_calcul]
      ,[Valeur_cible]
      ,[Recorded_By]
      ,[Recorded_Date]
  FROM [DB_A65362_qcdb].[dbo].[LISTE_DES_INDICATEURS]
">

        </asp:SqlDataSource>
         <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:depdb %>" SelectCommand="
 SELECT 
      [Processus]
      
  FROM [DB_A65362_qcdb].[dbo].[LISTE_DES_INDICATEURS]
             GROUP By Processus
">

        </asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSource5" runat="server" ConnectionString="<%$ ConnectionStrings:depdb %>" SelectCommand="
			SELECT
   DATEADD(MONTH, DATEDIFF(MONTH, 0, Date), 0) AS Month,*,[RDD_Degre_de_realisation_des_objectifs].Indicateur,[RDD_Degre_de_realisation_des_objectifs].Date,Valeur,[RDD_Degre_de_realisation_des_objectifs].Indicateur +' (FC:'+Frequence_de_calcul+')'
FROM
   [RDD_Degre_de_realisation_des_objectifs] left join [dbo].[LISTE_DES_INDICATEURS] on [RDD_Degre_de_realisation_des_objectifs].[Indicateur] = [dbo].[LISTE_DES_INDICATEURS].[Indicateur]
   and [RDD_Degre_de_realisation_des_objectifs].[Processus] = [dbo].[LISTE_DES_INDICATEURS].[Processus]
            WHERE  ([RDD_Degre_de_realisation_des_objectifs].[Entite] IN (SELECT Entite from tblUsers where UserName LIKE '%'+ @Recorded_By +'%') AND  [RDD_Degre_de_realisation_des_objectifs].Processus LIKE '%' + @Processus + '%')
            And Year([RDD_Degre_de_realisation_des_objectifs].Date) = year(@mdate)
			order by [RDD_Degre_de_realisation_des_objectifs].Date desc
">
             <SelectParameters>
                <asp:SessionParameter SessionField="rcrdm" Name="Recorded_By" Type="String"></asp:SessionParameter>
                     <asp:SessionParameter SessionField="proc" Name="Processus" Type="String"></asp:SessionParameter>
                  <asp:SessionParameter SessionField="mdate" Name="mdate" Type="DateTime"></asp:SessionParameter>
            </SelectParameters>
        </asp:SqlDataSource>
    </div>

      <asp:SqlDataSource ID="SqlDataSource6" runat="server" ConnectionString="<%$ ConnectionStrings:depdb %>" 
                                   SelectCommandType="StoredProcedure"
                                  SelectCommand="sp_SMI_Reporting_Rate">
                    <SelectParameters>
                  <asp:SessionParameter Name="Ent" SessionField="Ent" Type="String" />
                         <asp:SessionParameter Name="Recorded_By" SessionField="rcrdm" Type="String" />
                         <asp:SessionParameter Name="Processus" SessionField="proc" Type="String" />
                        <asp:SessionParameter SessionField="mdate" Name="mdate" Type="DateTime"></asp:SessionParameter>
            </SelectParameters>

                </asp:SqlDataSource>
                <asp:SqlDataSource ID="SqlDataSource7" runat="server" ConnectionString="<%$ ConnectionStrings:depdb %>" 
                                   SelectCommandType="StoredProcedure"
                                  SelectCommand="sp_SMI_Performance">
                    <SelectParameters>
                  <asp:SessionParameter Name="Ent" SessionField="Ent" Type="String" />
                         <asp:SessionParameter Name="Recorded_By" SessionField="rcrdm" Type="String" />
                         <asp:SessionParameter Name="Processus" SessionField="proc" Type="String" />
                        <asp:SessionParameter SessionField="mdate" Name="mdate" Type="DateTime"></asp:SessionParameter>
            </SelectParameters>

                </asp:SqlDataSource>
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
                                  SelectCommand="sp_five_dpm_resume">
                  <SelectParameters>
                        <asp:SessionParameter SessionField="entsmi" Name="Ent" Type="String"></asp:SessionParameter>
                  </SelectParameters>
              </asp:SqlDataSource>
           <asp:SqlDataSource ID="SqlDataSource10" runat="server" ConnectionString="<%$ ConnectionStrings:tim17 %>" 
                                   SelectCommandType="StoredProcedure"
                                  SelectCommand="sp_complexity_map"></asp:SqlDataSource>
                                 
  </div>
       </div>
        </div>

                                   </ContentTemplate>

</asp:UpdatePanel>

      
</asp:Content>

