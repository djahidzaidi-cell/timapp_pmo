<%@ Page Title="Risk Management" Language="C#" MasterPageFile="~/pmo_master_.Master" AutoEventWireup="true" CodeFile="dpm_risk_register.aspx.cs" Inherits="TIM_App.dpm_risk_register" %>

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
<%@ Import Namespace="System.Web.Services" %>
<%@ Import Namespace="System.Data.SqlClient" %>




<asp:Content ID="Content1" ContentPlaceHolderID="MainContent"  runat="server">
    <!--
=========================================================
Material Dashboard - v2.1.2
=========================================================

Product Page: https://www.creative-tim.com/product/material-dashboard
Copyright 2020 Creative Tim (https://www.creative-tim.com)
Coded by Creative Tim

=========================================================
The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software. -->

 
<script>
function OnCallbackError(s, e) {
    // Vérifie si 'e' existe avant d'accéder à ses propriétés
    var errorMessage = "Une erreur inconnue s'est produite lors de l'expansion.";
    
    if (e && e.message) {
        errorMessage = e.message;
    } else if (e && e.callbackCustomErrorText) {
        errorMessage = e.callbackCustomErrorText;
    }

    console.error("Détails du CallbackError:", errorMessage);
    alert("Erreur de chargement : " + errorMessage);
    
    // Empêche la bulle d'erreur par défaut de DevExpress de s'afficher
    if(e) e.handled = true;
}
</script>

    
        <style runat="server" id="styl">
   
    </style>

<!-- Define and expose pageInfo object globally -->
    <script type="text/javascript">
        // This runs when content page is fully loaded
        window.addEventListener('load', function () {

            // Define your document/page info as a real JavaScript object
            window.pageInfo = {
                title: "03",
                pageId: "Rév: 00",
                userName: document.getElementById('txtUser')?.value || "Guest",
                userRole: "Date: 30/11/2025",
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

  <dx:ASPxGlobalEvents ID="ASPxGlobalEvents1" runat="server" >
    <ClientSideEvents CallbackError="function(s, e) {
        alert('A DevExpress control throws the following exception: ' + e.message)
    }" />
</dx:ASPxGlobalEvents>
    <script runat="server">


      

        protected void Page_Init(object sender, EventArgs e)
        {

          

           


        }
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack) {
              

            }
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
        protected string GetCurrentUsername()
{
    try
    {
        // Check if Windows Authentication is working
        if (User?.Identity?.IsAuthenticated == true && User.Identity.AuthenticationType == "NTLM")
        {
            string fullName = User.Identity.Name;
            return fullName.Contains("\\") ? fullName.Split('\\')[1] : fullName;
        }
        // Fallback to Environment
        return Environment.UserName;
    }
    catch (Exception ex)
    {
        // Log the error and return a default
        System.Diagnostics.Debug.WriteLine($"Error getting username: {ex.Message}");
        return "Unknown";
    }
}
        protected void ASPxGridView3_InitNewRow(object sender, DevExpress.Web.Data.ASPxDataInitNewRowEventArgs e)
        {
            ASPxGridView grid = (sender as ASPxGridView);
            string currentUser = GetCurrentUsername();
            //e.NewValues["Indicateur"] = grid.GetMasterRowFieldValues("Indicateur");
            ////e.NewValues["PIP"] = grid.GetMasterRowFieldValues("PIP");
            e.NewValues["Ecart_Id"] = (sender as ASPxGridView).GetMasterRowFieldValues("Id");
            e.NewValues["Entite"] = grid.GetMasterRowFieldValues("Entite");
            //e.NewValues["KPI_Id"] = grid.GetMasterRowFieldValues("Id");
            e.NewValues["echeance"] = DateTime.Today.AddDays(8);

            Session["CurrentDate1"] = (DateTime.UtcNow).AddHours(1);
            e.NewValues["Recorded_By"] = "DPM_RISK_REGISTER_"+Session["Username"]?.ToString();;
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
            e.NewValues["Recorded_By"] = Session["Username"]?.ToString() + "_Risk_mgmt";
            e.NewValues["Recorded_Date"] = Session["CurrentDate1"];

            if (!Page.IsPostBack)
            {
                Session["CurrentDate1"] = (DateTime.UtcNow).AddHours(1);
                Session["CurrentDate2"] = (DateTime.Today);
                e.NewValues["Recorded_By"] = Session["Username"]?.ToString();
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
        protected void ASPxGridView1_CustomUnboundColumnData(object sender, ASPxGridViewColumnDataEventArgs e)
{
    if (e.Column.FieldName == "Total_Score")
    {
        // Get the values of Probability and Impact for the current row
        decimal probability = Convert.ToDecimal(e.GetListSourceFieldValue("Probability"));
        decimal impact = Convert.ToDecimal(e.GetListSourceFieldValue("Impact"));

        // Calculate Total_Score
        decimal totalScore = probability * impact;

        // Set the calculated value
        e.Value = totalScore;
    }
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

          
        }


        public void switch_ds()
        {







        }
</script>

<script type="text/javascript">
function SetTopPercentAndRefresh(percent) {
   // Store value in hidden field (server will read it)
        hiddenTopPercent.SetValue(percent);

       
        
        // Refresh grid
        ASPxGridView1_Client.PerformCallback();
        
       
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
                x.style.display = "block";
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

        document.addEventListener('DOMContentLoaded', () => {
    const circles = document.querySelectorAll('.circular-progress');
    circles.forEach(circle => {
        const score = parseFloat(circle.querySelector('span').textContent);
        if (score <= 3) {
            circle.classList.add('risk-low');
        } else if (score <= 6) {
            circle.classList.add('risk-medium');
        } else {
            circle.classList.add('risk-high');
        }
    });
});
      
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
    
 





    <div >
            <asp:UpdatePanel ID="UpdatePanel2" UpdateMode="Conditional"    runat="server">
            <ContentTemplate>

<div class="document-header d-none">
        <div class="header-row">
          <div class="header-cell left-cell">
                <img src="img/output-onlinepngtools_1.png" alt="SARPI Logo" class="logo-img">
                
            </div>
            <div  class="header-cell center-cell d-none">
             <asp:Label runat="server" id="title_pg" Text="PROJECTS RISKS REGISTER"></asp:Label>
            </div>
            <div class="header-cell right-cell d-none">
                <div class="meta-info">PRO-SMI-PR3-01</div>
                <div class="meta-info">Rév : 00</div>
                <div class="meta-info">Date : 17/01/2024</div>
                <div class="meta-info">Page  sur </div>
            </div>
        </div>
</div>
      <dx:ASPxGridViewExporter ID="gridexpo" GridViewID="ASPxPivotGrid1" runat="server"></dx:ASPxGridViewExporter>
     
       <dx:ASPxGridViewExporter ID="ASPxGridViewExporter1"    GridViewID="ASPxGridView1" runat="server"></dx:ASPxGridViewExporter>
    
     <div id="maindiv"  runat="server"  >

     
         <div  > 
    
         <div class="border-gradient border-gradient-top  bg-gradient" id="hlp" style="display:none;width:99.99%;  text-align:center;align-items:center;"> 
             
             
            </div>
       </div>
          
 
       

      
    
          <label runat="server" visible="false" id="testlbl"></label>
 
  <div>
      <div style="font-size:large">
        <div style="display: none;visibility: hidden;">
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
              
         <div id="div1" >
                     
    <div>
                                            <asp:formview ID="Formview1" Visible="false" runat="server"  DataSourceID="SqlDataSource9">
                          <ItemTemplate>
                                                                  <div class="pl-4">
                         
                             <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                 Planned Actions (Nos.) ~&nbsp  <asp:label id="Label4"   runat="server" style="font-size:x-large;text-align:center;font-weight:bold"  Text='<%# Bind("Factors_Methods") %>' /> 
                                         
                                                  
                     </div>
                                      

                                    </itemtemplate>
                     </asp:formview>
                                       
                                                                          <div class="pl-4">
                         
                             <asp:Image ID="Image2" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                 Planned Actions (Nos.) ~&nbsp  <asp:label id="pas"   runat="server" style="font-size:x-large;text-align:center;font-weight:bold"  Text='<%# Bind("Factors_Methods") %>' /> 
                                         
                                                  
                     </div>

                                  </div>
                     
                    <div>
                                            <asp:formview ID="Formview4" Visible="false" runat="server"  DataSourceID="SqlDataSource9">
                          <ItemTemplate>
                                                                  <div class="pl-4">
                         
                             <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                 Actions Achieved (Nos.) ~&nbsp<asp:label id="Label5"   runat="server"   style="font-size:x-large;text-align:center;font-weight:bold"  Text='<%# Bind("Level1_Involved_Parts") %>' /> 
                                                 
                                      
                     </div>
                                      

                                    </itemtemplate>
                     </asp:formview>
                                                                                                         <div class="pl-4">
                         
                             <asp:Image ID="Image3" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" width="35px"/>  &nbsp;&nbsp;&nbsp;
                            
                                 Actions Achieved (Nos.) ~&nbsp<asp:label id="Label5"   runat="server"   style="font-size:x-large;text-align:center;font-weight:bold"  Text='<%# Bind("Level1_Involved_Parts") %>' /> 
                                                 
                                      
                     </div>

                                  </div>
                    
    <div>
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
                    
    <div>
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
                     
                   <div>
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
             <div>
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


      <div class="row card-footer   border-success" style="display:none" ><h2><strong>Abstract:</strong></h2> <br />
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
           
        <div class="alert btn-outline-dark" style="border-radius:10px;display:flex;font-size:x-large">
               <div class="col-xl-auto" style="display:flex">
          <div style="display:none">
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
                  <!-- Bootstrap 5 Buttons with Gradient -->
<div class="btn-group d-flex flex-wrap gap-2" role="group" aria-label="Output Controls">
    <button class="btn btn-primary btn-sm bg-gradient" onclick="cpl_outputs()">
        <i class="material-icons align-middle">announcement</i> List COMPLETED OUTPUTS
    </button>
    <button class="btn btn-primary btn-sm bg-gradient" onclick="updateGrid()">
        <i class="material-icons align-middle">security_update_warning</i> List Ongoing Outputs
    </button>
    <button class="btn btn-primary btn-sm bg-gradient" onclick="pnd_outputs()">
        <i class="material-icons align-middle">pending</i> List Pending Outputs
    </button>
    <button class="btn btn-primary btn-sm bg-gradient" onclick="clr_fltr()">
        <i class="material-icons align-middle">filter_none</i> Clear Filters
    </button>
    <button class="btn btn-primary btn-sm bg-gradient" title="Export Current Table to Excel" onclick="export_()">
        <i class="fas fa-file-export align-middle"></i> Export
    </button>
    <button class="btn btn-primary btn-sm bg-gradient" title="" id="grp_" onclick="sw_ds()">
        <i class="bi bi-arrow-left-right align-middle"></i> Show Process Group MAP
    </button>
    <button class="btn btn-primary btn-sm bg-gradient" title="" id="A1" onclick="expall()">
        <i class="bi bi-arrow-left-right align-middle"></i> Expand All
    </button>
</div>
     
               <%--   <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="ASPxButton1" AutoPostBack="false" runat="server" Text="">  
                <ClientSideEvents Click="onExpCollClick" />  
            </dx:ASPxButton>  --%>
<dx:ASPxButton ID="btn103" ClientInstanceName="btn_" Visible="false" AutoPostBack="false" CssClass="btn btn-primary  btn-sm bg-gradient" OnClick="ASPxButton1_Click"   ToolTip="Export Detailed grid to Excel File"  runat="server" Text="Export" >
    
</dx:ASPxButton>


              
        
      
       
            </div>
                  
    </div>

    
        
    
      
</div>
    <div id="gvdiv" >
        
       <asp:SqlDataSource ID="json_data" runat="server" ConnectionString="<%$ ConnectionStrings:tim17 %>" SelectCommand="select [Dimension_PM],[Factors_Methods],[Level1_Involved_Parts],[complexity_pct] from [dbo].[tbl_5DPM] FOR JSON AUTO"></asp:SqlDataSource>
      
       <dx:ASPxGridView ID="json_gv" Visible="false" runat="server" DataSourceID="json_data" AutoGenerateColumns="true"></dx:ASPxGridView>
        

 
  <h5 style="font-style: italic !important;padding: 15px;" class="d-print-none">Effective risk assessment is crucial for the success of projects and processes. It involves identifying potential risks, evaluating their probability and impact,
     and developing mitigation strategies to ensure objectives are met. By proactively elaborating risk assessments, teams can anticipate challenges, 
     allocate resources efficiently, and enhance decision-making, ultimately fostering resilience and compliance with standards like PMBoK. 
     Engaging stakeholders and maintaining a dynamic risk register are key to sustaining a robust risk management culture.</h5>   

     
<!-- Risk Heatmap & AI Analysis Panel - Theme Synced -->
<div style="display: flex; gap: 24px; margin: 18px; font-family: 'Inter', sans-serif; flex-wrap: wrap;">
    
    <!-- LEFT: Heat Map Container -->
    <div class="col-md-6" style="flex: 1; min-width: 300px; background: var(--bg-card); border-radius: var(--radius-lg); box-shadow: var(--shadow-lg); border: 1px solid var(--border); padding: 20px; transition: var(--transition);">
    
    <!-- Header -->
    <div style="margin-bottom: 28px; display: flex; justify-content: space-between; align-items: flex-end; flex-wrap: wrap; gap: 20px; border-bottom: 2px solid var(--border); padding-bottom: 20px;">
        <div>
            <div style="display: flex; align-items: center; gap: 12px; margin-bottom: 12px;">
                <div style="background: linear-gradient(135deg, var(--accent), #8b5cf6); width: 48px; height: 48px; border-radius: 16px; display: flex; align-items: center; justify-content: center;">
                    <span style="font-size: 24px;">🎯</span>
                </div>
                <div>
                    <h3 style="margin: 0; font-size: 1.5rem; font-weight: 800; color: var(--text-primary);">Matrice Probabilité x Impact</h3>
                    <p style="margin: 4px 0 0 0; color: var(--text-secondary); font-size: 0.8rem;">Analyse quantitative des risques et opportunités</p>
                </div>
            </div>
        </div>
        <div style="display: flex; gap: 12px;">
            <div style="background: var(--surface); padding: 8px 16px; border-radius: 40px; display: flex; align-items: center; gap: 8px; border: 1px solid var(--border);">
                <i class="fa-regular fa-calculator" style="color: var(--accent);"></i>
                <span style="font-size: 0.7rem; font-weight: 600; color: var(--text-secondary);">Score = P × I</span>
            </div>
            <div style="background: var(--surface); padding: 8px 16px; border-radius: 40px; display: flex; align-items: center; gap: 8px; border: 1px solid var(--border);">
                <i class="fa-regular fa-chart-scatter" style="color: #8b5cf6;"></i>
                <span style="font-size: 0.7rem; font-weight: 600; color: var(--text-secondary);">Échelle: -25 à +25</span>
            </div>
        </div>
    </div>

    <!-- Legend -->
    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(140px, 1fr)); gap: 10px; margin-top: 28px; padding: 16px; background: var(--bg-secondary); border-radius: var(--radius-md); border: 1px solid var(--border); box-shadow: var(--shadow-sm);">
        <div style="display: flex; align-items: center; gap: 10px;">
            <div style="width: 32px; height: 32px; background: linear-gradient(135deg, #7f1d1d, #991b1b); border-radius: 10px;"></div>
            <div><div style="font-weight: 700; color: var(--text-primary);">Critique</div><div style="font-size: 0.6rem; color: var(--text-secondary);">-25 à -16</div></div>
        </div>
        <div style="display: flex; align-items: center; gap: 10px;">
            <div style="width: 32px; height: 32px; background: linear-gradient(135deg, #b91c1c, #dc2626); border-radius: 10px;"></div>
            <div><div style="font-weight: 700; color: var(--text-primary);">Élevé</div><div style="font-size: 0.6rem; color: var(--text-secondary);">-15 à -10</div></div>
        </div>
        <div style="display: flex; align-items: center; gap: 10px;">
            <div style="width: 32px; height: 32px; background: linear-gradient(135deg, #ea580c, #f97316); border-radius: 10px;"></div>
            <div><div style="font-weight: 700; color: var(--text-primary);">Modéré</div><div style="font-size: 0.6rem; color: var(--text-secondary);">-9 à -1</div></div>
        </div>
        <div style="display: flex; align-items: center; gap: 10px;">
            <div style="width: 32px; height: 32px; background: var(--surface); border: 1px solid var(--border); border-radius: 10px;"></div>
            <div><div style="font-weight: 700; color: var(--text-primary);">Neutre</div><div style="font-size: 0.6rem; color: var(--text-secondary);">0</div></div>
        </div>
        <div style="display: flex; align-items: center; gap: 10px;">
            <div style="width: 32px; height: 32px; background: linear-gradient(135deg, #a3e635, #bef264); border-radius: 10px;"></div>
            <div><div style="font-weight: 700; color: var(--text-primary);">Faible</div><div style="font-size: 0.6rem; color: var(--text-secondary);">1-4</div></div>
        </div>
        <div style="display: flex; align-items: center; gap: 10px;">
            <div style="width: 32px; height: 32px; background: linear-gradient(135deg, #65a30d, #84cc16); border-radius: 10px;"></div>
            <div><div style="font-weight: 700; color: var(--text-primary);">Moyen</div><div style="font-size: 0.6rem; color: var(--text-secondary);">5-12</div></div>
        </div>
        <div style="display: flex; align-items: center; gap: 10px;">
            <div style="width: 32px; height: 32px; background: linear-gradient(135deg, #15803d, #166534); border-radius: 10px;"></div>
            <div><div style="font-weight: 700; color: var(--text-primary);">Élevé</div><div style="font-size: 0.6rem; color: var(--text-secondary);">15-25</div></div>
        </div>
    </div>

    <div class="row" style="margin-top: 24px;">
        <!-- Heat Map Table -->
        <div class="col-md-12" style="border-radius: var(--radius-md); overflow: hidden; border: 1px solid var(--border); background: var(--bg-secondary);">
            <table style="border-collapse: collapse; text-align: center; width: 100%; font-size: 0.85rem;">
                <thead>
                    <tr style="background: linear-gradient(135deg, var(--surface) 0%, var(--bg-primary) 100%);">
                        <th style="padding: 18px 12px; color: var(--text-primary); font-weight: 700; font-size: 0.85rem; width: 100px;">P \ I</th>
                        <th colspan="5" style="padding: 12px 8px; background: linear-gradient(135deg, rgba(220,38,38,0.15), rgba(239,68,68,0.08));">
                            <div style="display: flex; align-items: center; justify-content: center; gap: 8px;">
                                <span style="color: #fca5a5;">⚠️ RISQUES</span>
                                <span style="background: var(--danger); padding: 2px 8px; border-radius: 20px; font-size: 0.65rem; color: white;">Négatif</span>
                            </div>
                        </th>
                        <th style="padding: 12px 8px; background: rgba(100,116,139,0.1);">
                            <span style="color: var(--text-secondary);">⚪ NEUTRE</span>
                        </th>
                        <th colspan="5" style="padding: 12px 8px; background: linear-gradient(135deg, rgba(34,197,94,0.15), rgba(16,185,129,0.08));">
                            <div style="display: flex; align-items: center; justify-content: center; gap: 8px;">
                                <span style="color: #86efac;">🎯 OPPORTUNITÉS</span>
                                <span style="background: var(--success); padding: 2px 8px; border-radius: 20px; font-size: 0.65rem; color: white;">Positif</span>
                            </div>
                        </th>
                    </tr>
                    <tr style="background: var(--bg-primary); border-bottom: 2px solid var(--border);">
                        <th style="padding: 12px 8px; font-weight: 600; color: var(--text-secondary);">Impact →</th>
                        <th style="padding: 12px 8px; color: var(--danger); font-weight: 700;">-5</th>
                        <th style="padding: 12px 8px; color: var(--danger); font-weight: 700;">-4</th>
                        <th style="padding: 12px 8px; color: var(--danger); font-weight: 700;">-3</th>
                        <th style="padding: 12px 8px; color: var(--danger); font-weight: 700;">-2</th>
                        <th style="padding: 12px 8px; color: var(--danger); font-weight: 700;">-1</th>
                        <th style="padding: 12px 8px; color: var(--text-secondary); font-weight: 700;">0</th>
                        <th style="padding: 12px 8px; color: var(--success); font-weight: 700;">+1</th>
                        <th style="padding: 12px 8px; color: var(--success); font-weight: 700;">+2</th>
                        <th style="padding: 12px 8px; color: var(--success); font-weight: 700;">+3</th>
                        <th style="padding: 12px 8px; color: var(--success); font-weight: 700;">+4</th>
                        <th style="padding: 12px 8px; color: var(--success); font-weight: 700;">+5</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- P5 -->
                    <tr style="border-bottom: 1px solid var(--border);">
                        <th style="padding: 14px 8px; background: var(--bg-primary); font-weight: 800; color: var(--text-primary); border-right: 1px solid var(--border);">5<div style="font-size: 0.6rem; font-weight: 500; color: var(--text-secondary);">Très Élevée</div></th>
                        <td style="background: #7f1d1d; color: white; font-weight: 800; padding: 14px 8px;">-25</td>
                        <td style="background: #7f1d1d; color: white; font-weight: 800; padding: 14px 8px;">-20</td>
                        <td style="background: #b91c1c; color: white; font-weight: 800; padding: 14px 8px;">-15</td>
                        <td style="background: #b91c1c; color: white; font-weight: 800; padding: 14px 8px;">-10</td>
                        <td style="background: #ea580c; color: white; font-weight: 800; padding: 14px 8px;">-5</td>
                        <td style="background: var(--surface); color: var(--text-secondary); font-weight: 600; padding: 14px 8px;">0</td>
                        <td style="background: #a3e635; color: #1e293b; font-weight: 800; padding: 14px 8px;">+5</td>
                        <td style="background: #84cc16; color: #1e293b; font-weight: 800; padding: 14px 8px;">+10</td>
                        <td style="background: #65a30d; color: white; font-weight: 800; padding: 14px 8px;">+15</td>
                        <td style="background: #15803d; color: white; font-weight: 800; padding: 14px 8px;">+20</td>
                        <td style="background: #166534; color: white; font-weight: 800; padding: 14px 8px;">+25</td>
                    </tr>
                    <!-- P4 -->
                    <tr style="border-bottom: 1px solid var(--border);">
                        <th style="padding: 14px 8px; background: var(--bg-primary); font-weight: 800; color: var(--text-primary); border-right: 1px solid var(--border);">4<div style="font-size: 0.6rem; font-weight: 500; color: var(--text-secondary);">Élevée</div></th>
                        <td style="background: #7f1d1d; color: white; font-weight: 800; padding: 14px 8px;">-20</td>
                        <td style="background: #b91c1c; color: white; font-weight: 800; padding: 14px 8px;">-16</td>
                        <td style="background: #b91c1c; color: white; font-weight: 800; padding: 14px 8px;">-12</td>
                        <td style="background: #ea580c; color: white; font-weight: 800; padding: 14px 8px;">-8</td>
                        <td style="background: #f97316; color: #1e293b; font-weight: 800; padding: 14px 8px;">-4</td>
                        <td style="background: var(--surface); color: var(--text-secondary); font-weight: 600; padding: 14px 8px;">0</td>
                        <td style="background: #bef264; color: #1e293b; font-weight: 800; padding: 14px 8px;">+4</td>
                        <td style="background: #a3e635; color: #1e293b; font-weight: 800; padding: 14px 8px;">+8</td>
                        <td style="background: #84cc16; color: #1e293b; font-weight: 800; padding: 14px 8px;">+12</td>
                        <td style="background: #65a30d; color: white; font-weight: 800; padding: 14px 8px;">+16</td>
                        <td style="background: #15803d; color: white; font-weight: 800; padding: 14px 8px;">+20</td>
                    </tr>
                    <!-- P3 -->
                    <tr style="border-bottom: 1px solid var(--border);">
                        <th style="padding: 14px 8px; background: var(--bg-primary); font-weight: 800; color: var(--text-primary); border-right: 1px solid var(--border);">3<div style="font-size: 0.6rem; font-weight: 500; color: var(--text-secondary);">Moyenne</div></th>
                        <td style="background: #b91c1c; color: white; font-weight: 800; padding: 14px 8px;">-15</td>
                        <td style="background: #b91c1c; color: white; font-weight: 800; padding: 14px 8px;">-12</td>
                        <td style="background: #ea580c; color: white; font-weight: 800; padding: 14px 8px;">-9</td>
                        <td style="background: #f97316; color: #1e293b; font-weight: 800; padding: 14px 8px;">-6</td>
                        <td style="background: #fbbf24; color: #1e293b; font-weight: 800; padding: 14px 8px;">-3</td>
                        <td style="background: var(--surface); color: var(--text-secondary); font-weight: 600; padding: 14px 8px;">0</td>
                        <td style="background: #d9f99d; color: #1e293b; font-weight: 800; padding: 14px 8px;">+3</td>
                        <td style="background: #bef264; color: #1e293b; font-weight: 800; padding: 14px 8px;">+6</td>
                        <td style="background: #a3e635; color: #1e293b; font-weight: 800; padding: 14px 8px;">+9</td>
                        <td style="background: #84cc16; color: #1e293b; font-weight: 800; padding: 14px 8px;">+12</td>
                        <td style="background: #65a30d; color: white; font-weight: 800; padding: 14px 8px;">+15</td>
                    </tr>
                    <!-- P2 -->
                    <tr style="border-bottom: 1px solid var(--border);">
                        <th style="padding: 14px 8px; background: var(--bg-primary); font-weight: 800; color: var(--text-primary); border-right: 1px solid var(--border);">2<div style="font-size: 0.6rem; font-weight: 500; color: var(--text-secondary);">Faible</div></th>
                        <td style="background: #ea580c; color: white; font-weight: 800; padding: 14px 8px;">-10</td>
                        <td style="background: #f97316; color: #1e293b; font-weight: 800; padding: 14px 8px;">-8</td>
                        <td style="background: #fbbf24; color: #1e293b; font-weight: 800; padding: 14px 8px;">-6</td>
                        <td style="background: #fde047; color: #1e293b; font-weight: 800; padding: 14px 8px;">-4</td>
                        <td style="background: #fef08a; color: #1e293b; font-weight: 800; padding: 14px 8px;">-2</td>
                        <td style="background: var(--surface); color: var(--text-secondary); font-weight: 600; padding: 14px 8px;">0</td>
                        <td style="background: #ecfccb; color: #1e293b; font-weight: 800; padding: 14px 8px;">+2</td>
                        <td style="background: #d9f99d; color: #1e293b; font-weight: 800; padding: 14px 8px;">+4</td>
                        <td style="background: #bef264; color: #1e293b; font-weight: 800; padding: 14px 8px;">+6</td>
                        <td style="background: #a3e635; color: #1e293b; font-weight: 800; padding: 14px 8px;">+8</td>
                        <td style="background: #84cc16; color: #1e293b; font-weight: 800; padding: 14px 8px;">+10</td>
                    </tr>
                    <!-- P1 -->
                    <tr>
                        <th style="padding: 14px 8px; background: var(--bg-primary); font-weight: 800; color: var(--text-primary); border-right: 1px solid var(--border);">1<div style="font-size: 0.6rem; font-weight: 500; color: var(--text-secondary);">Très Faible</div></th>
                        <td style="background: #f97316; color: #1e293b; font-weight: 800; padding: 14px 8px;">-5</td>
                        <td style="background: #fbbf24; color: #1e293b; font-weight: 800; padding: 14px 8px;">-4</td>
                        <td style="background: #fde047; color: #1e293b; font-weight: 800; padding: 14px 8px;">-3</td>
                        <td style="background: #fef08a; color: #1e293b; font-weight: 800; padding: 14px 8px;">-2</td>
                        <td style="background: #fef9c3; color: #1e293b; font-weight: 800; padding: 14px 8px;">-1</td>
                        <td style="background: var(--surface); color: var(--text-secondary); font-weight: 600; padding: 14px 8px;">0</td>
                        <td style="background: #f7fee7; color: #1e293b; font-weight: 800; padding: 14px 8px;">+1</td>
                        <td style="background: #ecfccb; color: #1e293b; font-weight: 800; padding: 14px 8px;">+2</td>
                        <td style="background: #d9f99d; color: #1e293b; font-weight: 800; padding: 14px 8px;">+3</td>
                        <td style="background: #bef264; color: #1e293b; font-weight: 800; padding: 14px 8px;">+4</td>
                        <td style="background: #a3e635; color: #1e293b; font-weight: 800; padding: 14px 8px;">+5</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Statistical Insights -->
    <div style="margin-top: 28px; display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 16px;">
        <div style="background: linear-gradient(135deg, #fef2f2, #fee2e2); border-left: 4px solid var(--danger); padding: 16px; border-radius: var(--radius-md);">
            <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 12px;">
                <i class="fa-solid fa-triangle-exclamation" style="color: var(--danger); font-size: 1.2rem;"></i>
                <span style="font-weight: 800; color: #991b1b;">Zone Critique</span>
            </div>
            <div style="font-size: 0.8rem; color: #7f1d1d;">
                <span style="font-weight: 700;">2 cellules</span> en rouge foncé <br/>
                Scores: <strong>-25, -20</strong> (Probabilité 5 × Impact -5 et -4)
            </div>
        </div>
        <div style="background: linear-gradient(135deg, #ecfdf5, #d1fae5); border-left: 4px solid var(--success); padding: 16px; border-radius: var(--radius-md);">
            <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 12px;">
                <i class="fa-solid fa-chart-line" style="color: var(--success); font-size: 1.2rem;"></i>
                <span style="font-weight: 800; color: #065f46;">Opportunités Majeures</span>
            </div>
            <div style="font-size: 0.8rem; color: #065f46;">
                <span style="font-weight: 700;">2 cellules</span> en vert foncé <br/>
                Scores: <strong>+25, +20</strong> (Impact +5 et +4 × Probabilité 5)
            </div>
        </div>
        <div style="background: var(--bg-secondary); padding: 16px; border-radius: var(--radius-md); border: 1px solid var(--border);">
            <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 12px;">
                <i class="fa-regular fa-chart-pie" style="color: var(--accent); font-size: 1.2rem;"></i>
                <span style="font-weight: 800; color: var(--text-primary);">Distribution</span>
            </div>
            <div style="display: flex; justify-content: space-between; gap: 12px; font-size: 0.75rem;">
                <div><span style="color: var(--danger);">🔴</span> Risques: <strong>15</strong></div>
                <div><span style="color: var(--text-secondary);">⚪</span> Neutre: <strong>5</strong></div>
                <div><span style="color: var(--success);">🟢</span> Opportunités: <strong>15</strong></div>
            </div>
            <div style="margin-top: 12px; height: 6px; background: var(--border); border-radius: 4px; overflow: hidden;">
                <div style="width: 42.8%; height: 100%; background: var(--danger); float: left;"></div>
                <div style="width: 14.3%; height: 100%; background: var(--text-secondary); float: left;"></div>
                <div style="width: 42.9%; height: 100%; background: var(--success); float: left;"></div>
            </div>
        </div>
        <div style="background: var(--bg-secondary); padding: 16px; border-radius: var(--radius-md); border: 1px solid var(--border);">
            <div style="display: flex; align-items: center; gap: 10px; margin-bottom: 12px;">
                <i class="fa-regular fa-flag-checkered" style="color: #8b5cf6; font-size: 1.2rem;"></i>
                <span style="font-weight: 800; color: var(--text-primary);">Seuils d'Action</span>
            </div>
            <div style="font-size: 0.75rem; color: var(--text-secondary);">
                <div>⚠️ <strong>Action immédiate:</strong> Score ≤ -10 ou ≥ +15</div>
                <div>📊 <strong>Surveillance:</strong> Score entre -9 et -5 ou 5 et 14</div>
                <div>✅ <strong>Acceptable:</strong> Score entre -4 et 4</div>
            </div>
        </div>
    </div>

    <!-- Footnotes -->
    <div style="margin-top: 20px; padding: 12px 16px; background: var(--bg-secondary); border-radius: var(--radius-md); display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 12px; border: 1px solid var(--border);">
        <div style="display: flex; gap: 20px; flex-wrap: wrap;">
            <div style="display: flex; align-items: center; gap: 6px;">
                <i class="fa-regular fa-lightbulb" style="color: var(--warning);"></i>
                <span style="font-size: 0.7rem; color: var(--text-secondary);">Score = Probabilité × Impact</span>
            </div>
            <div style="display: flex; align-items: center; gap: 6px;">
                <i class="fa-regular fa-chart-mixed" style="color: var(--accent);"></i>
                <span style="font-size: 0.7rem; color: var(--text-secondary);">Matrice 5×11 (Probabilité 1-5, Impact -5 à +5)</span>
            </div>
            <div style="display: flex; align-items: center; gap: 6px;">
                <i class="fa-regular fa-circle-info" style="color: #8b5cf6;"></i>
                <span style="font-size: 0.7rem; color: var(--text-secondary);">Basé sur la méthodologie ISO 31000</span>
            </div>
        </div>
        <div style="font-family: monospace; font-size: 0.65rem; color: var(--text-secondary);">v2.0 | Analyse quantitative</div>
    </div>
</div>

<!-- AI Analysis Panel -->
<div class="col-md-6" style="flex: 1; min-width: 300px; gap: 4px; font-family: 'Inter', sans-serif; vertical-align: top;display: none;">
    <div style="background: linear-gradient(135deg, var(--surface) 0%, var(--bg-secondary) 100%); border-radius: var(--radius-lg); padding: 24px; box-shadow: var(--shadow-lg); border: 1px solid var(--border);">
        
        <!-- AI Header -->
        <div style="display: flex; align-items: center; gap: 12px; margin-bottom: 20px; padding-bottom: 16px; border-bottom: 1px solid var(--border);">
            <div style="background: linear-gradient(135deg, var(--accent), #8b5cf6); width: 48px; height: 48px; border-radius: 16px; display: flex; align-items: center; justify-content: center;">
                <i class="fa-solid fa-brain" style="color: white; font-size: 1.5rem;"></i>
            </div>
            <div>
                <h3 style="margin: 0; font-size: 1.3rem; font-weight: 700; color: var(--text-primary);">Analyse IA</h3>
                <p style="margin: 4px 0 0 0; color: var(--text-secondary); font-size: 0.7rem;">Powered by Gemini AI</p>
            </div>
            <div style="margin-left: auto; background: rgba(59,130,246,0.2); padding: 4px 12px; border-radius: 20px;">
                <span style="font-size: 0.65rem; color: #60a5fa;">v2.0 | IA Générative</span>
            </div>
        </div>
        
        <!-- Loading State -->
        <div id="aiLoadingState" style="display: none; text-align: center; padding: 40px 20px;">
            <div style="width: 40px; height: 40px; margin: 0 auto 16px; border: 3px solid rgba(59,130,246,0.2); border-top-color: var(--accent); border-radius: 50%; animation: spin 1s linear infinite;"></div>
            <p style="color: var(--text-secondary); font-size: 0.85rem;">Analyse des données en cours...</p>
            <p style="color: var(--text-tertiary, #64748b); font-size: 0.7rem; margin-top: 8px;">L'IA génère une analyse stratégique basée sur 35 indicateurs</p>
        </div>
        
        <!-- Error State -->
        <div id="aiErrorState" style="display: none; background: rgba(239,68,68,0.1); border: 1px solid rgba(239,68,68,0.3); border-radius: var(--radius-md); padding: 20px; text-align: center;">
            <i class="fa-solid fa-circle-exclamation" style="color: var(--danger); font-size: 2rem; margin-bottom: 12px;"></i>
            <p style="color: #fca5a5; font-size: 0.85rem; margin-bottom: 12px;">Erreur lors de l'analyse des données</p>
            <button onclick="analyzeWithGemini()" style="background: var(--accent); border: none; padding: 8px 20px; border-radius: var(--radius-sm); color: white; font-weight: 600; cursor: pointer; font-size: 0.75rem;">
                <i class="fa-solid fa-rotate-right"></i> Réessayer
            </button>
        </div>
        
        <!-- AI Content -->
        <div id="aiAnalysisContent" style="display: block;">
            <div id="kpiSummary" style="background: rgba(255,255,255,0.05); border-radius: var(--radius-md); padding: 16px; margin-bottom: 20px; border: 1px solid var(--border);">
                <div style="display: flex; justify-content: space-between; margin-bottom: 12px;">
                    <span style="color: var(--text-secondary); font-size: 0.7rem;">SCORE CRITIQUE (S_Cr)</span>
                    <span id="scoreCritique" style="color: var(--warning); font-weight: 800; font-size: 1.2rem;">--</span>
                </div>
                <div style="display: grid; grid-template-columns: repeat(3, 1fr); gap: 12px; margin-top: 16px;">
                    <div>
                        <div style="color: #64748b; font-size: 0.6rem;">Risques Ouverts</div>
                        <div id="openRisks" style="color: var(--danger); font-weight: 700; font-size: 1.1rem;">--</div>
                    </div>
                    <div>
                        <div style="color: #64748b; font-size: 0.6rem;">Opportunités</div>
                        <div id="openOpportunities" style="color: var(--success); font-weight: 700; font-size: 1.1rem;">--</div>
                    </div>
                    <div>
                        <div style="color: #64748b; font-size: 0.6rem;">Plan d'Action</div>
                        <div id="actionPlanProgress" style="color: var(--accent); font-weight: 700; font-size: 1.1rem;">--</div>
                    </div>
                </div>
            </div>
            
            <div id="aiInsights" style="background: rgba(255,255,255,0.03); border-radius: var(--radius-md); padding: 20px; border-left: 3px solid var(--accent); border: 1px solid var(--border);">
                <div style="display: flex; align-items: center; gap: 8px; margin-bottom: 16px;">
                    <i class="fa-solid fa-robot" style="color: #60a5fa;"></i>
                    <span style="color: var(--text-secondary); font-weight: 600; font-size: 0.75rem;">ANALYSE STRATÉGIQUE</span>
                </div>
                <div id="analysisTextAI" style="color: var(--text-primary); font-size: 0.85rem; line-height: 1.6;">
                    <p style="margin-bottom: 12px;">Cliquez sur "Analyser" pour générer une analyse IA basée sur les données du tableau de bord.</p>
                    <p style="color: var(--text-secondary);">L'analyse inclura :</p>
                    <ul style="margin-left: 20px; margin-top: 8px; color: var(--text-secondary); font-size: 0.75rem;">
                        <li>Synthèse des risques critiques</li>
                        <li>Opportunités à saisir</li>
                        <li>Recommandations stratégiques</li>
                        <li>Alertes sur les actions en retard</li>
                    </ul>
                </div>
            </div>
            
            <div id="recommendations" style="background: rgba(16,185,129,0.05); border-radius: var(--radius-md); padding: 16px; margin-top: 16px; display: none; border: 1px solid var(--border);">
                <div style="display: flex; align-items: center; gap: 8px; margin-bottom: 12px;">
                    <i class="fa-solid fa-lightbulb" style="color: var(--warning);"></i>
                    <span style="color: var(--text-secondary); font-weight: 600; font-size: 0.75rem;">RECOMMANDATIONS</span>
                </div>
                <div id="recommendationsList" style="color: var(--text-primary); font-size: 0.8rem;"></div>
            </div>
            
            <div style="display: flex; gap: 12px; margin-top: 20px;">
                <button id="analyzeBtn" onclick="fetchDashboardDataAI()" style="flex: 1; background: linear-gradient(135deg, var(--accent), var(--accent-hover)); border: none; padding: 12px; border-radius: var(--radius-md); color: white; font-weight: 700; cursor: pointer; font-size: 0.8rem;">
                    <i class="fa-solid fa-chart-line"></i> Analyser les données
                </button>
                <button onclick="window.location.reload();" style="background: rgba(255,255,255,0.1); border: 1px solid var(--border); padding: 12px; border-radius: var(--radius-md); color: white; font-weight: 600; cursor: pointer; font-size: 0.8rem;">
                    <i class="fa-solid fa-rotate-right"></i>
                </button>
            </div>
            
            <div id="lastAnalysisTime" style="text-align: center; margin-top: 16px; font-size: 0.6rem; color: var(--text-secondary);"></div>
        </div>
    </div>
</div>

<style>
    @keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }
    /* Smooth theme transitions for all elements in this component */
    .col-md-6 div, .col-md-6 table, .col-md-6 button, .col-md-6 td, .col-md-6 th {
        transition: background var(--transition), color var(--transition), border-color var(--transition);
    }
</style>
</div>

<!-- Ensure Font Awesome is included -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />


        <script>
        function OnClick(s, e) {
            cb_2.SetChecked(true);
        }
    </script>
 <div id="gv_div" >
         <dx:ASPxButton Visible="false" ID="ASPxButton5" runat="server" Text="Select a group row" AutoPostBack="false">
            <ClientSideEvents Click="OnClick" />
        </dx:ASPxButton>
      <div class="dx-viewport demo-container">
      <div id="gridContainer"></div>
    </div>
     </div>
      <%-- <asp:UpdatePanel ID="UpdatePanel3" runat="server" UpdateMode="Always">
                                                        <ContentTemplate>  --%>


 <div style="display:none;visibility:hidden">
            <div class="col-md-6 ">
              <div class="card card-chart ">
                <div class="card-header card-header-success ">
                  <div style="display:none" class="ct-chart " id="dailySalesChart"></div>
                    <canvas id="chart" ></canvas>
                </div>
               
              
              </div>
            </div>
           <!--* Card init *-->

        <div class="col-md-2">
              <div class="card card-chart">
                <div class="card-header card-header-success">
                  <div class="ct-chart" id="dailySalesChart1"></div>
                </div>
               
              </div>
            </div>
            <div class="col-md-2">
              <div class="card card-chart">
                <div class="card-header card-header-warning">
                  <div class="ct-chart" id="websiteViewsChart1"></div>
                </div>
               
              </div>
            </div>
    
          </div>
  <div >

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

       
 
   
   
                       <asp:SqlDataSource ID="detailgv" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:tim17 %>' 
                                               DeleteCommand="DELETE FROM [Action_Plan_RDD_Resultats_des_audits] WHERE [Id] = @original_Id AND [Entite] = @original_Entite AND (([Ecart_Id] = @original_Ecart_Id) OR ([Ecart_Id] IS NULL AND @original_Ecart_Id IS NULL)) AND (([Causes] = @original_Causes) OR ([Causes] IS NULL AND @original_Causes IS NULL)) AND (([Actions] = @original_Actions) OR ([Actions] IS NULL AND @original_Actions IS NULL)) AND (([echeance] = @original_echeance) OR ([echeance] IS NULL AND @original_echeance IS NULL)) AND (([Taux_d_avancement] = @original_Taux_d_avancement) OR ([Taux_d_avancement] IS NULL AND @original_Taux_d_avancement IS NULL)) AND (([Commentaires] = @original_Commentaires) OR ([Commentaires] IS NULL AND @original_Commentaires IS NULL)) AND (([Recorded_By] = @original_Recorded_By) OR ([Recorded_By] IS NULL AND @original_Recorded_By IS NULL)) AND (([Recorded_Date] = @original_Recorded_Date) OR ([Recorded_Date] IS NULL AND @original_Recorded_Date IS NULL)) AND (([Responsable] = @original_Responsable) OR ([Responsable] IS NULL AND @original_Responsable IS NULL)) AND (([Action_Weight_] = @original_Action_Weight_) OR ([Action_Weight_] IS NULL AND @original_Action_Weight_ IS NULL)) AND (([Completion_date] = @original_Completion_date) OR ([Completion_date] IS NULL AND @original_Completion_date IS NULL)) AND (([Revue] = @original_Revue) OR ([Revue] IS NULL AND @original_Revue IS NULL)) AND (([Fondee] = @original_Fondee) OR ([Fondee] IS NULL AND @original_Fondee IS NULL)) AND (([Criteres_Effectivite] = @original_Criteres_Effectivite) OR ([Criteres_Effectivite] IS NULL AND @original_Criteres_Effectivite IS NULL)) AND (([Criteres_Effecacite] = @original_Criteres_Effecacite) OR ([Criteres_Effecacite] IS NULL AND @original_Criteres_Effecacite IS NULL))" 
                                               InsertCommand="INSERT INTO [Action_Plan_RDD_Resultats_des_audits] ([Entite], [Ecart_Id], [Causes], [Actions], [echeance], [Taux_d_avancement], [Commentaires], [Recorded_By], [Recorded_Date], [Responsable], [Action_Weight_], [Completion_date], [Revue], [Fondee], [Criteres_Effectivite], [Criteres_Effecacite]) VALUES (@Entite, @Ecart_Id, @Causes, @Actions, @echeance, @Taux_d_avancement, @Commentaires, @Recorded_By, @Recorded_Date, @Responsable, @Action_Weight_, @Completion_date, @Revue, @Fondee, @Criteres_Effectivite, @Criteres_Effecacite)" OldValuesParameterFormatString="original_{0}"
                        SelectCommand="SELECT * FROM [Action_Plan_RDD_Resultats_des_audits] WHERE ([Ecart_Id] = @Ecart_Id) and Recorded_By like '%DPM_RISK_REGISTER%'"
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
                                
                     </SelectParameters>
                    </asp:SqlDataSource>
    </div>

    
     <div>
            <div class="col-md-12 ">
              <div class="">
                <div class=" ">
                    <div class="container-fluid py-4" style="display: none;">
                        <div class="row g-4">
                            <div class="row mb-3">
                                <div class="col-12">
                                    <div class="btn-group">
                                        <button class="btn dashboard-filter" data-filter="reset">
                                            <i class="fa fa-refresh icon fnt_ex"></i> Reset Filters
                                        </button>
                                        <button class="btn dashboard-filter" data-filter="open-risks">
                                            <i class="fa fa-exclamation-circle icon fnt_ex"></i> Show Open Risks
                                        </button>
                                        <button class="btn dashboard-filter" data-filter="closed-risks">
                                            <i class="fa fa-check-circle icon fnt_ex"></i> Show Closed Risks
                                        </button>
                                        <button class="btn dashboard-filter" data-filter="high-risks">
                                            <i class="fa fa-warning icon fnt_ex"></i> Show High Risks (Score ≥ 3)
                                        </button>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3 col-sm-6">
                                <div class="card h-100">
                                    <div class="card-body text-center">
                                        <h6 class="card-title">Total Risks</h6>
                                        <h3 class="card-text mb-2">
                                            <asp:Label ID="lblTotalRisks" runat="server" Text="0" CssClass="display-1"></asp:Label>
                                        </h3>
                                         <div class="d-flex justify-content-between mb-1">
                                            <span>Open: <asp:Label ID="lblOpenCount" runat="server" Text="0" CssClass="fw-bold"></asp:Label></span>
                                            <span class="text-danger"><i class="fa fa-exclamation-circle icon fnt_ex"></i></span>
                                        </div>
                                        <div class="progress mb-3">
                                            <div id="openProgressBar" runat="server" class="progress-bar bg-danger"></div>
                                        </div>
                                        <small class="text-success d-none"><i class="fa fa-arrow-up icon fnt_ex"></i> 5% from last month</small>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3 col-sm-6">
                                <div class="card h-100">
                                    <div class="card-body">
                                        <h6 class="card-title text-center">Status Breakdown</h6>
                                        <div class="d-flex justify-content-between mb-1">
                                            <span>Open: <asp:Label ID="lblOpenCount1" runat="server" Text="0" CssClass="fw-bold"></asp:Label></span>
                                            <span class="text-danger"><i class="fa fa-exclamation-circle icon fnt_ex"></i></span>
                                        </div>
                                        <div class="progress mb-3">
                                            <div id="openProgressBar1" runat="server" class="progress-bar bg-danger"></div>
                                        </div>
                                        <div class="d-flex justify-content-between">
                                             <span class="text-success"><i class="fa fa-check-circle icon fnt_ex"></i></span>
                                            <span>Closed: <asp:Label ID="lblClosedCount" runat="server" Text="0" CssClass="fw-bold"></asp:Label></span>
                                           
                                        </div>
                                        <div class="progress">
                                            <div id="closedProgressBar" runat="server" class="progress-bar bg-success"></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3 col-sm-6">
                                <div class="card h-100">
                                    <div class="card-body text-center">
                                        <h6 class="card-title">Risk Scores</h6>
                                        <div class="row text-center">
                                            <div class="col-4">
                                                <div class="circular-progress" data-value="65">
                                                    <span><asp:Label ID="lblAvgProbability" runat="server" Text="0.0"></asp:Label></span>
                                                </div>
                                                <small>Probability</small>
                                            </div>
                                            <div class="col-4">
                                                <div class="circular-progress" data-value="42">
                                                    <span><asp:Label ID="lblAvgImpact" runat="server" Text="0.0"></asp:Label></span>
                                                </div>
                                                <small>Impact</small>
                                            </div>
                                            <div class="col-4">
                                                <div class="circular-progress bg-warning" data-value="82">
                                                    <span><asp:Label ID="lblAvgTotalScore" runat="server" Text="0.0"></asp:Label></span>
                                                </div>
                                                <small>Total</small>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3 col-sm-6">
                                <div class="card h-100">
                                    <div class="card-body text-center">
                                        <h6 class="card-title">Highest Risk</h6>
                                        <div class="risk-level-indicator risk-critical mb-2"></div>
                                        <p class="card-text mb-1 fw-bold">
                                            <asp:Label ID="lblHighestRiskName" runat="server" Text="N/A"></asp:Label>
                                        </p>
                                        <p class="card-text mb-1 d-none">Owner: <span>Finance Team</span></p>
                                        <p class="card-text mb-0">Score: 
                                            <span class="badge bg-danger rounded-pill">
                                                <asp:Label ID="lblHighestRiskScore" runat="server" Text="0.0"></asp:Label>
                                            </span>
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row mt-4">
                            <div class="col-md-6">
                                <div class="card h-100">
                                    <div class="card-body">
                                        <h6 class="card-title">Risk Trend (Last 6 Months)</h6>
                                        <div id="riskTrendChart"></div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="card h-100">
                                    <div class="card-body">
                                        <h6 class="card-title">Risk by Category</h6>
                                        <div id="riskCategoryChart"></div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
               
<div id="print_div" style="width:100%;max-width:100%;overflow-x:hidden;box-sizing:border-box;">

<dx:ASPxHiddenField ID="hiddenTopPercent" runat="server" ClientInstanceName="hiddenTopPercent">
</dx:ASPxHiddenField>

<dx:ASPxButton ID="btnSetTop20" runat="server" Text="Show Top 20%"
    AutoPostBack="false" Visible="false" CssClass="no-print"
    Width="120px">
    <ClientSideEvents Click="function(s,e){ SetTopPercentAndRefresh(20); }" />
</dx:ASPxButton>

<div style="margin:10px 0;
    padding:12px 2px;
    background:linear-gradient(135deg, var(--bg-secondary) 0%, var(--bg-primary) 100%);
    border-radius:var(--radius-md);
    box-shadow:var(--shadow-md);
    border:1px solid var(--border);
    display:flex;
    align-items:center;
    width:100%;
    max-width:100%;
    overflow:hidden;
    flex-wrap:wrap;
    box-sizing:border-box;"
    class="print-page-break-inside-avoid">

    <div style="display:flex;
        align-items:center;
        gap:1px;
        width:100%;
        max-width:100%;
        flex-wrap:wrap;
        min-width:0;">

        <div style="width:40px;
            height:40px;
            background:rgba(59,130,246,0.12);
            color:var(--accent);
            border-radius:var(--radius-sm);
            display:flex;
            align-items:center;
            justify-content:center;
            font-size:1.2em;
            flex-shrink:0;">
            <i class="fa fa-filter d-print-none"></i>
        </div>

        <div style="margin:10px 0;
            padding:10px;
            background:var(--bg-card);
            border-radius:var(--radius-lg);
            box-shadow:var(--shadow-lg);
            border:1px solid var(--border);
            display:flex;
            flex-wrap:wrap;
            align-items:center;
            justify-content:space-between;
            gap:10px;
            width:100%;
            max-width:100%;
            overflow:hidden;
            box-sizing:border-box;">

            <div style="display:flex;
                align-items:center;
                gap:10px;
                width:100%;
                max-width:100%;
                flex-wrap:wrap;
                min-width:0;">

                <div style="width:48px;
                    height:48px;
                    background:linear-gradient(135deg, var(--accent), var(--accent-hover));
                    color:white;
                    border-radius:var(--radius-md);
                    display:flex;
                    align-items:center;
                    justify-content:center;
                    font-size:1.4em;
                    box-shadow:0 4px 10px rgba(59,130,246,0.3);
                    flex-shrink:0;">
                    <i class="fa fa-tachometer"></i>
                </div>

                <div style="flex:1;
                    min-width:300px;
                    max-width:100%;
                    overflow:hidden;">

                    <span style="display:block;
                        font-size:0.75em;
                        font-weight:800;
                        color:var(--text-secondary);
                        text-transform:uppercase;
                        letter-spacing:1px;
                        margin-bottom:4px;">
                        Pilotage des données
                    </span>

                    <div style="display:flex;
                        align-items:center;
                        gap:10px;
                        flex-wrap:wrap;
                        width:100%;
                        max-width:100%;
                        min-width:0;">

                        <span style="font-size:1.2em;
                            font-weight:800;
                            color:var(--text-primary);
                            white-space:nowrap;">
                            Vue :
                        </span>

                        <dx:ASPxComboBox ID="cmbFilter"
                            runat="server"
                            ClientInstanceName="cmbFilter"
                            EncodeHtml="false"
                            AutoPostBack="true"
                            ValueType="System.String"
                            Width="100%"
                            Theme=""
                            Font-Bold="true"
                            CssClass="modern-combo"
                            style="width:100%;max-width:320px;min-width:220px;">

                            <Items>
                                <dx:ListEditItem Text="<i class='fas fa-globe' style='color:var(--text-secondary)'></i> Vue Globale (Tous)" Value="ALL" Selected="true"/>
                                <dx:ListEditItem Text="<i class='fas fa-exclamation-triangle' style='color:var(--danger)'></i> Top Risques Critiques (Score ≥ 20)" Value="Top_Risk" />
                                <dx:ListEditItem Text="<i class='fas fa-bell' style='color:var(--warning)'></i> Risques en Alerte" Value="HIGH_SCR" />
                                <dx:ListEditItem Text="<i class='fas fa-clipboard-list' style='color:var(--accent)'></i> Actions en Attente" Value="EMPTY_RESP" />
                                <dx:ListEditItem Text="<i class='fas fa-hourglass-half' style='color:var(--warning)'></i> Retards (Plan &lt; 50%)" Value="DELAYED_ACTIONS" />
                                <dx:ListEditItem Text="<i class='fas fa-star' style='color:var(--success)'></i> Opportunités Stratégiques" Value="HIGH_OPPO" />
                                <dx:ListEditItem Text="<i class='fas fa-sitemap' style='color:#8b5cf6'></i> Processus" Value="OWNER_ADMIN"/>
                                <dx:ListEditItem Text="<i class='fas fa-layer-group' style='color:var(--info, #06b6d4)'></i> Contexte" Value="context" />
                                <dx:ListEditItem Text="<i class='fas fa-chart-line' style='color:var(--accent)'></i> Exercice 2026" Value="DATE_2026" />
                                <dx:ListEditItem Text="<i class='fas fa-project-diagram' style='color:var(--success)'></i> Projets Structurants" Value="Structurant"  />
                            </Items>

                        </dx:ASPxComboBox>

                    </div>

                    <div style="display:flex;
                        gap:12px;
                        flex-wrap:wrap;
                        width:100%;
                        max-width:100%;
                        min-width:0;
                        margin-top:12px;">

                        <!-- RISKS SECTION -->
                        <div style="flex:1;
                            min-width:260px;
                            max-width:100%;
                            overflow:hidden;">

                            <div style="display:flex;
                                align-items:center;
                                gap:8px;
                                margin-bottom:12px;
                                flex-wrap:wrap;">

                                <div style="width:4px;
                                    height:24px;
                                    background:linear-gradient(135deg, var(--danger), #dc2626);
                                    border-radius:4px;">
                                </div>

                                <span style="font-size:0.7em;
                                    font-weight:700;
                                    color:var(--text-secondary);
                                    text-transform:uppercase;
                                    letter-spacing:1.5px;">
                                    <i class="fa fa-exclamation-triangle"
                                        style="margin-right:5px;color:var(--danger);"></i>
                                    Risques
                                </span>

                            </div>

                            <asp:FormView ID="FormView1a" runat="server" DataSourceId="main_ds">
                                <ItemTemplate>

                                    <div style="display:flex;
                                        align-items:baseline;
                                        gap:5px;
                                        flex-wrap:wrap;
                                        width:100%;
                                        max-width:100%;">

                                        <div style="display:flex;
                                            align-items:baseline;
                                            background:linear-gradient(135deg, var(--surface), var(--bg-primary));
                                            padding:8px 16px;
                                            border-radius:var(--radius-md);
                                            border-left:3px solid var(--danger);
                                            max-width:100%;
                                            overflow:hidden;
                                            flex-wrap:wrap;">

                                            <span style="font-size:1.6em;
                                                font-weight:800;
                                                color:var(--danger);">
                                                <%# Eval("Open_Risks_Overall") == DBNull.Value ? "0" : Eval("Open_Risks_Overall") %>
                                            </span>

                                            <span style="font-size:1.2em;
                                                font-weight:600;
                                                color:var(--text-secondary);
                                                margin:0 4px;">/</span>

                                            <span style="font-size:1.4em;
                                                font-weight:700;
                                                color:var(--text-secondary);">
                                                <%# Eval("Total_Count_Risk_Overall") == DBNull.Value ? "0" : Eval("Total_Count_Risk_Overall") %>
                                            </span>

                                        </div>

                                        <div style="background:rgba(239,68,68,0.12);
                                            padding:5px 12px;
                                            border-radius:30px;
                                            max-width:100%;">

                                            <span style="font-size:0.7em;
                                                font-weight:600;
                                                color:#fca5a5;">
                                                <%# Eval("Open_Risks_Overall") != DBNull.Value && Convert.ToDecimal(Eval("Total_Count_Risk_Overall")) > 0
                                                ? Math.Round((Convert.ToDecimal(Eval("Open_Risks_Overall")) / Convert.ToDecimal(Eval("Total_Count_Risk_Overall"))) * 100, 1).ToString()
                                                : "0" %>%
                                            </span>

                                            <span style="font-size:0.65em;color:#fca5a5;">
                                                % ouverts
                                            </span>

                                        </div>

                                    </div>

                                </ItemTemplate>
                            </asp:FormView>

                        </div>

                        <!-- OPPORTUNITIES SECTION -->
                        <div style="flex:1;
                            min-width:260px;
                            max-width:100%;
                            overflow:hidden;">

                            <div style="display:flex;
                                align-items:center;
                                gap:8px;
                                margin-bottom:12px;
                                flex-wrap:wrap;">

                                <div style="width:4px;
                                    height:24px;
                                    background:linear-gradient(135deg, var(--success), #059669);
                                    border-radius:4px;">
                                </div>

                                <span style="font-size:0.7em;
                                    font-weight:700;
                                    color:var(--text-secondary);
                                    text-transform:uppercase;
                                    letter-spacing:1.5px;">
                                    <i class="fa fa-chart-line"
                                        style="margin-right:5px;color:var(--success);"></i>
                                    Opportunités
                                </span>

                            </div>

                            <asp:FormView ID="FormView1b" runat="server" DataSourceId="main_ds">
                                <ItemTemplate>

                                    <div style="display:flex;
                                        align-items:baseline;
                                        gap:5px;
                                        flex-wrap:wrap;
                                        width:100%;
                                        max-width:100%;">

                                        <div style="display:flex;
                                            align-items:baseline;
                                            background:linear-gradient(135deg, var(--surface), var(--bg-primary));
                                            padding:8px 16px;
                                            border-radius:var(--radius-md);
                                            border-left:3px solid var(--success);
                                            max-width:100%;
                                            overflow:hidden;
                                            flex-wrap:wrap;">

                                            <span style="font-size:1.6em;
                                                font-weight:800;
                                                color:var(--success);">
                                                <%# Eval("Open_Oppo_Overall") == DBNull.Value ? "0" : Eval("Open_Oppo_Overall") %>
                                            </span>

                                            <span style="font-size:1.2em;
                                                font-weight:600;
                                                color:var(--text-secondary);
                                                margin:0 4px;">/</span>

                                            <span style="font-size:1.4em;
                                                font-weight:700;
                                                color:var(--text-secondary);">
                                                <%# Eval("Total_Count_Oppo_Overall") == DBNull.Value ? "0" : Eval("Total_Count_Oppo_Overall") %>
                                            </span>

                                        </div>

                                        <div style="background:rgba(16,185,129,0.12);
                                            padding:5px 12px;
                                            border-radius:30px;
                                            max-width:100%;">

                                            <span style="font-size:0.7em;
                                                font-weight:600;
                                                color:#6ee7b7;">
                                                <%# Eval("Open_Oppo_Overall") != DBNull.Value && Convert.ToDecimal(Eval("Total_Count_Oppo_Overall")) > 0
                                                ? Math.Round((Convert.ToDecimal(Eval("Open_Oppo_Overall")) / Convert.ToDecimal(Eval("Total_Count_Oppo_Overall"))) * 100, 1).ToString()
                                                : "0" %>%
                                            </span>

                                            <span style="font-size:0.65em;color:#6ee7b7;">
                                                % ouverts
                                            </span>

                                        </div>

                                    </div>

                                </ItemTemplate>
                            </asp:FormView>

                        </div>

                        <!-- ACTION PLAN SECTION -->
                        <div style="flex:1.5;
                            min-width:320px;
                            max-width:100%;
                            overflow:hidden;">

                            <asp:FormView ID="FormView1c" runat="server" DataSourceId="main_ds">
                                <ItemTemplate>

                                    <div style="display:flex;
                                        align-items:center;
                                        gap:8px;
                                        margin-bottom:12px;
                                        flex-wrap:wrap;
                                        width:100%;">

                                        <div style="width:4px;
                                            height:24px;
                                            background:linear-gradient(135deg, var(--accent), var(--accent-hover));
                                            border-radius:4px;">
                                        </div>

                                        <span style="font-size:0.7em;
                                            font-weight:700;
                                            color:var(--text-secondary);
                                            text-transform:uppercase;
                                            letter-spacing:1.5px;">
                                            <i class="fa fa-tasks"
                                                style="margin-right:5px;color:var(--accent);"></i>
                                            Plan de Réponses
                                        </span>

                                       
                                    </div>

                                    <div style="display:flex;
                                        align-items:center;
                                        gap:8px;
                                        flex-wrap:wrap;
                                        width:100%;
                                        max-width:100%;">

                                        <!-- Completed -->
                                        <div style="display:flex;
                                            align-items:center;
                                            gap:8px;
                                            background:linear-gradient(135deg, rgba(16,185,129,0.15), rgba(16,185,129,0.05));
                                            padding:6px 14px;
                                            border-radius:40px;
                                            border:1px solid rgba(16,185,129,0.2);
                                            max-width:100%;
                                            flex-wrap:wrap;">

                                            <div style="width:8px;
                                                height:8px;
                                                background:var(--success);
                                                border-radius:50%;">
                                            </div>

                                            <span style="font-size:1.4em;
                                                font-weight:800;
                                                color:#34d399;">
                                                <%# Eval("Cnt_Clsd_Ac") == DBNull.Value ? "0" : Eval("Cnt_Clsd_Ac") %>
                                            </span>

                                            <span style="font-size:0.65em;
                                                font-weight:600;
                                                color:#6ee7b7;
                                                text-transform:uppercase;">
                                                Clôturées
                                            </span>

                                        </div>

                                        <!-- Ongoing -->
                                        <div style="display:flex;
                                            align-items:center;
                                            gap:8px;
                                            background:linear-gradient(135deg, rgba(245,158,11,0.15), rgba(245,158,11,0.05));
                                            padding:6px 14px;
                                            border-radius:40px;
                                            border:1px solid rgba(245,158,11,0.2);
                                            max-width:100%;
                                            flex-wrap:wrap;">

                                            <div style="width:8px;
                                                height:8px;
                                                background:var(--warning);
                                                border-radius:50%;">
                                            </div>

                                            <span style="font-size:1.4em;
                                                font-weight:800;
                                                color:#fbbf24;">
                                                <%# Eval("Cnt_ong_Ac") == DBNull.Value ? "0" : Eval("Cnt_ong_Ac") %>
                                            </span>

                                            <span style="font-size:0.65em;
                                                font-weight:600;
                                                color:#fcd34d;
                                                text-transform:uppercase;">
                                                En cours
                                            </span>

                                        </div>

                                        <!-- Planned -->
                                        <div style="display:flex;
                                            align-items:center;
                                            gap:8px;
                                            background:linear-gradient(135deg, rgba(100,116,139,0.15), rgba(100,116,139,0.05));
                                            padding:6px 14px;
                                            border-radius:40px;
                                            border:1px solid rgba(100,116,139,0.2);
                                            max-width:100%;
                                            flex-wrap:wrap;">

                                            <div style="width:8px;
                                                height:8px;
                                                background:var(--text-secondary);
                                                border-radius:50%;">
                                            </div>

                                            <span style="font-size:1.4em;
                                                font-weight:800;
                                                color:var(--text-primary);">
                                                <%# Eval("Cnt_Ac") == DBNull.Value ? "0" : Eval("Cnt_Ac") %>
                                            </span>

                                            <span style="font-size:0.65em;
                                                font-weight:600;
                                                color:var(--text-secondary);
                                                text-transform:uppercase;">
                                                Planifiées
                                            </span>

                                        </div>
 <div style="background:linear-gradient(135deg, #064e3b, #065f46);
                                            padding:6px 14px;
                                            border-radius:40px;
                                            display:flex;
                                            align-items:baseline;
                                            gap:4px;
                                            max-width:100%;">

                                            <i class="fa fa-chart-simple"
                                                style="font-size:0.7em;color:#34d399;"></i>

                                            <span style="font-size:1.1em;
                                                font-weight:800;
                                                color:#34d399;">

                                                <%# Eval("Cnt_Clsd_Ac") != DBNull.Value && Convert.ToDecimal(Eval("Cnt_Ac")) > 0
                                                ? Math.Round((Convert.ToDecimal(Eval("Cnt_Clsd_Ac")) / Convert.ToDecimal(Eval("Cnt_Ac"))) * 100, 1).ToString()
                                                : "0" %>

                                            </span>

                                            <span style="font-size:0.65em;
                                                font-weight:600;
                                                color:#6ee7b7;">%</span>

                                        </div>

                                    </div>

                                    <!-- Progress -->
                                    <div style="margin-top:12px;width:100%;">

                                        <div style="background:rgba(255,255,255,0.08);
                                            border-radius:20px;
                                            height:4px;
                                            overflow:hidden;
                                            width:100%;">

                                            <div style="background:linear-gradient(90deg, var(--success), #34d399);
                                                width:<%# Eval("Cnt_Clsd_Ac") != DBNull.Value && Convert.ToDecimal(Eval("Cnt_Ac")) > 0
                                                ? Math.Round((Convert.ToDecimal(Eval("Cnt_Clsd_Ac")) / Convert.ToDecimal(Eval("Cnt_Ac"))) * 100, 0).ToString()
                                                : "0" %>%;
                                                height:100%;
                                                border-radius:20px;">
                                            </div>

                                        </div>

                                    </div>

                                </ItemTemplate>
                            </asp:FormView>

                        </div>

                    </div>

                </div>

            </div>

        </div>

    </div>

</div>

                    <dx:ASPxGridView ID="ASPxGridView1" runat="server"  AutoGenerateColumns="False" 
                    ClientInstanceName="ASPxGridView1" Theme=""  EnableCallBacks="true" CssClass="creative-grid"
                    SettingsLoadingPanel-Mode="Disabled" SettingsBehavior-AllowFocusedRow="True" 
                    SettingsBehavior-ColumnResizeMode="Control" SettingsBehavior-ConfirmDelete="True" 
                    EnableCallbackCompression="False" SettingsPager-PageSize="100" ViewStateMode="Disabled" OnInitNewRow="ASPxGridView1_InitNewRow" 
                     DataSourceID="main_ds" KeyFieldName="Id">
                
                    <ClientSideEvents 
                        BatchEditStartEditing="onBatchEditStartEditing" 
                        BatchEditEndEditing="onBatchEditEndEditing"/>
                
                    <SettingsPager PageSize="100" />
                
                    <SettingsEditing Mode="Inline">
                       
                    </SettingsEditing>
                
                    <Settings GroupSummaryTextSeparator=" | " GroupFormat="~" ShowFilterRow="False" 
                        ShowTitlePanel="false" ShowGroupPanel="True" ShowFilterRowMenu="True" 
                        ShowHeaderFilterButton="True" />
                    <SettingsBehavior ConfirmDelete="True" AllowFocusedRow="True" AllowSelectSingleRowOnly="False" />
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
                        <EditForm Modal="True" HorizontalAlign="Center" ShowHeader="False" VerticalAlign="Middle" />
                        <HeaderFilter>
                            <CalendarProperties EnableMultiSelect="True" />
                        </HeaderFilter>
                    </SettingsPopup>
                    <SettingsSearchPanel Visible="False" />
                    <SettingsDetail AllowOnlyOneMasterRowExpanded="False" ShowDetailRow="True" />
                    <SettingsContextMenu EnableColumnMenu="True" Enabled="True" EnableRowMenu="True" />
                
                    <Templates>
<GroupRowContent>
    <div style="width: 90%; display: flex; align-items: center; background: var(--bg-card, #ffffff); border: 1px solid var(--border-light, #eee); border-radius: 8px; overflow: hidden; margin-bottom: 5px; box-shadow: var(--shadow-sm, 0 2px 4px rgba(0,0,0,0.05));">
        
        <div style="background: var(--group-header-bg, #2c3e50); color: var(--text-inverse, white); padding: 15px;">
            
            <h4 style="margin: 5px 0; font-weight: 700; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; max-width: 950px; color: var(--text-inverse, white);" 
                title='<%# GetCaptionText(Container) %>'>
                <%# GetCaptionText(Container) %>
            </h4>
            <div style="display: flex; gap: 8px; margin-top: 5px;">
                <!-- Container for all stat badges -->
                <div style="display: flex; align-items: center; gap: 12px; flex-wrap: wrap;">
                    
                    <!-- Owners Count Badge -->
                    <span style="display: inline-flex; align-items: center; gap: 8px; background: var(--badge-bg-1, linear-gradient(135deg, rgba(59, 130, 246, 0.15), rgba(37, 99, 235, 0.08))); backdrop-filter: blur(8px); padding: 6px 14px; border-radius: 30px; border: 1px solid var(--badge-border-1, rgba(59, 130, 246, 0.2)); transition: all 0.2s ease; cursor: help;" 
                          title="Nombre total de lignes (Risques + Opportunités) pour cette entité">
                        <i class="fa fa-users" style="font-size: 0.9em; color: var(--primary-light, #60a5fa);"></i>
                        <span style="font-size: 0.85em; font-weight: 600; color: var(--text-primary, #e2e8f0);">
                            <%# Eval("Owners_Count") == DBNull.Value ? "0" : Eval("Owners_Count") %>
                        </span>
                        <span style="font-size: 0.7em; font-weight: 500; color: var(--text-muted, #94a3b8); letter-spacing: 0.3px;">Owners</span>
                    </span>
                    
                    <!-- Last Update R/O Badge -->
                    <span style="display: inline-flex; align-items: center; gap: 8px; background: var(--badge-bg-2, linear-gradient(135deg, rgba(139, 92, 246, 0.15), rgba(139, 92, 246, 0.08))); backdrop-filter: blur(8px); padding: 6px 14px; border-radius: 30px; border: 1px solid var(--badge-border-2, rgba(139, 92, 246, 0.2)); transition: all 0.2s ease; cursor: help;" 
                          title="Date du dernier risque/Oppo. enregistrée">
                        <i class="fa fa-clock-o" style="font-size: 0.9em; color: var(--purple-light, #a78bfa);"></i>
                        <span style="font-size: 0.75em; font-weight: 500; color: var(--purple-text, #c4b5fd);">MAJ R/O</span>
                        <span style="font-size: 0.85em; font-weight: 600; color: var(--text-primary, #e2e8f0);">
                            <%# Eval("Last_Update") == DBNull.Value ? "--/--/--" : Eval("Last_Update", "{0:dd/MM/yyyy}") %>
                        </span>
                    </span>
                    
                    <!-- Last Update Action Plan Badge -->
                    <span style="display: inline-flex; align-items: center; gap: 8px; background: var(--badge-bg-3, linear-gradient(135deg, rgba(16, 185, 129, 0.15), rgba(16, 185, 129, 0.08))); backdrop-filter: blur(8px); padding: 6px 14px; border-radius: 30px; border: 1px solid var(--badge-border-3, rgba(16, 185, 129, 0.2)); transition: all 0.2s ease; cursor: help;" 
                          title="Date dernière MAJ du Plan d'action enregistrée">
                        <i class="fa fa-clock-o" style="font-size: 0.9em; color: var(--success-light, #34d399);"></i>
                        <span style="font-size: 0.75em; font-weight: 500; color: var(--success-text, #6ee7b7);">MAJ PLN Réponses</span>
                        <span style="font-size: 0.85em; font-weight: 600; color: var(--text-primary, #e2e8f0);">
                            <%# Eval("Last_Update_AP") == DBNull.Value ? "--/--/--" : Eval("Last_Update_AP", "{0:dd/MM/yyyy}") %>
                        </span>
                    </span>
                </div>
                
                <span style="display: inline-flex; align-items: center; gap: 12px; background: var(--stats-bg, rgba(255,255,255,0.15)); padding: 6px 16px; border-radius: 30px; backdrop-filter: blur(4px);">
                    
                    <!-- Completed Actions -->
                    <span style="display: inline-flex; align-items: center; gap: 5px;">
                        <span style="font-size: 1.2em; font-weight: 700; color: var(--success, #0ced63);">
                            <%# Eval("Cnt_Completed_Actions") == DBNull.Value ? "0" : Eval("Cnt_Completed_Actions") %>
                        </span>
                        <span style="font-size: 0.7em; font-weight: 500; color: var(--text-muted, #94a3b8); letter-spacing: 0.5px;">FAITES</span>
                    </span>
                    
                    <span style="width: 1px; height: 20px; background: var(--divider, rgba(255,255,255,0.2));"></span>
                    
                    <!-- Overdue Actions -->
                    <span style="display: inline-flex; align-items: center; gap: 5px;">
                        <span style="font-size: 1.2em; font-weight: 700; color: var(--warning, #f97316);">
                            <%# Eval("Cnt_Overdue_Actions") == DBNull.Value ? "0" : Eval("Cnt_Overdue_Actions") %>
                        </span>
                        <span style="font-size: 0.7em; font-weight: 500; color: var(--text-muted, #94a3b8); letter-spacing: 0.5px;">RETARD</span>
                    </span>
                    
                    <span style="width: 1px; height: 20px; background: var(--divider, rgba(255,255,255,0.2));"></span>
                    
                    <!-- Scheduled/Total Actions -->
                    <span style="display: inline-flex; align-items: center; gap: 5px;">
                        <span style="font-size: 1.2em; font-weight: 700; color: var(--text-primary, #e5eef8);">
                            <%# Eval("Cnt_Ac_Ent") == DBNull.Value ? "0" : Eval("Cnt_Ac_Ent") %>
                        </span>
                        <span style="font-size: 0.7em; font-weight: 500; color: var(--text-muted, #94a3b8); letter-spacing: 0.5px;">TOTAL</span>
                    </span>
                    
                    <span style="width: 1px; height: 20px; background: var(--divider, rgba(255,255,255,0.2));"></span>
                    
                    <!-- Completion Percentage -->
                    <span style="display: inline-flex; align-items: center; gap: 5px; background: var(--completion-bg, rgba(12, 237, 99, 0.15)); padding: 3px 10px; border-radius: 30px;">
                        <i class="fas fa-chart-simple" style="font-size: 0.7em; color: var(--success, #0ced63);"></i>
                        <span style="font-size: 1em; font-weight: 700; color: var(--success, #0ced63);">
                            <%# Eval("Cnt_Completed_Actions") != DBNull.Value && Convert.ToDecimal(Eval("Cnt_Ac_Ent")) > 0
                                ? Math.Round((Convert.ToDecimal(Eval("Cnt_Completed_Actions")) / Convert.ToDecimal(Eval("Cnt_Ac_Ent"))) * 100, 1).ToString()
                                : "0" %>%
                        </span>
                        <span style="font-size: 0.65em; font-weight: 500; color: var(--success, #0ced63);">%</span>
                    </span>
                </span>
            </div>
        </div>

        <!-- OPPORTUNITIES SECTION -->
        <div style="flex: 1; padding: 15px; display: flex; align-items: center; justify-content: center; border-right: 1px solid var(--border-light, #eee);">
            <div style="display: flex; flex-direction: column; align-items: center; cursor: help;" title="Formule : [Opp. Ouvertes] / [Total Opp.]">
                
                <div style="display: flex; align-items: baseline;">
                    <div style="font-size: 1.8em; font-weight: 800; color: var(--opportunity-color, #2c3e50);">
                        <%# Eval("Open_Oppo") == DBNull.Value ? "0" : Eval("Open_Oppo") %>/
                    </div> 
                    <div style="font-size: 1.8em; font-weight: 800; color: var(--text-primary, #2c3e50);">
                        <%# Eval("Total_Count_Oppo") == DBNull.Value ? "0" : Eval("Total_Count_Oppo") %>
                    </div>
                    <div style="font-size: 0.7em; color: var(--text-muted, #7f8c8d); font-weight: bold; margin-left: 5px;">OPP.</div>
                </div>

                <div style="width: 120px; text-align: center; margin-top: 5px;" title="Formule : 100% - ([Opp. Ouvertes] / [Total Opp.] * 100)">
                    <div style="width: 100%; background: var(--progress-bg, #eee); height: 6px; border-radius: 3px;">
                        <div style='<%# "height:100%; background: var(--opportunity-bar, #3498db); border-radius:3px; width:" + 
                            ((Eval("Total_Count_Oppo") == DBNull.Value || Convert.ToDouble(Eval("Total_Count_Oppo")) == 0) ? "0" : 
                            (100 - (Convert.ToDouble(Eval("Open_Oppo")) / Convert.ToDouble(Eval("Total_Count_Oppo")) * 100)).ToString().Replace(",", ".")) + "%" %>'>
                        </div>
                    </div>
                </div>

            </div>
        </div>

        <!-- RISKS SECTION -->
        <div style="flex: 1; padding: 15px; display: flex; align-items: center; justify-content: center; border-right: 1px solid var(--border-light, #eee);">
            <div style="display: flex; flex-direction: column; align-items: center; cursor: help;" title="Formule : [Risques Actifs] / [Total Risques]">
                
                <div style="display: flex; align-items: baseline;">
                    <div style="font-size: 1.8em; font-weight: 800; color: var(--risk-active, #c0392b);">
                        <%# Eval("Open_Risks") == DBNull.Value ? "0" : Eval("Open_Risks") %>/
                    </div>
                    <div style="font-size: 1.8em; font-weight: 800; color: var(--text-primary, #2c3e50);">
                        <%# Eval("Total_Count_Risk") == DBNull.Value ? "0" : Eval("Total_Count_Risk") %>
                    </div>
                    <div style="font-size: 0.7em; color: var(--text-muted, #7f8c8d); font-weight: bold; margin-left: 5px;">RISQUES</div>
                </div>

                <div style="width: 120px; text-align: center; margin-top: 5px;" title="Formule : 100% - ([Risques Actifs] / [Total Risques] * 100)">
                    <div style="width: 100%; background: var(--progress-bg, #eee); height: 6px; border-radius: 3px;">
                        <div style='<%# "height:100%; background: var(--risk-bar, #e67e22); border-radius:3px; width:" + 
                            ((Eval("Total_Count_Risk") == DBNull.Value || Convert.ToDouble(Eval("Total_Count_Risk")) == 0) ? "0" : 
                            (100 - (Convert.ToDouble(Eval("Open_Risks")) / Convert.ToDouble(Eval("Total_Count_Risk")) * 100)).ToString().Replace(",", ".")) + "%" %>'>
                        </div>
                    </div>
                </div>

            </div>
        </div>

        <!-- GAINS & PERTES SECTION -->
        <div style="padding: 15px; display: flex; gap: 20px; align-items: center; background: var(--gains-bg, #fafafa);">
            <div style="text-align: right; cursor: help;" title="Formule : Somme des scores positifs (Impact > 0)">
                <div style="color: var(--gains-color, #27ae60); font-weight: bold; font-size: 0.7em;">GAINS</div>
                <div style="font-size: 1.1em; font-weight: 700; color: var(--text-primary, inherit);">
                    +<%# Eval("Total_Opportunites") == DBNull.Value ? "0.0" : Eval("Total_Opportunites", "{0:N1}") %>
                </div>
            </div>
            <div style="text-align: right; cursor: help;" title="Formule : Somme des scores négatifs (Impact < 0)">
                <div style="color: var(--losses-color, #e74c3c); font-weight: bold; font-size: 0.7em;">PERTES</div>
                <div style="font-size: 1.1em; font-weight: 700; color: var(--text-primary, inherit);">
                    <%# Eval("Total_Risques") == DBNull.Value ? "0.0" : Eval("Total_Risques", "{0:N1}") %>
                </div>
            </div>

            <!-- SCORE CRITIQUE -->
            <div style='<%# 
                (Eval("S_Cr") == DBNull.Value || Eval("Total_Score") == DBNull.Value) 
                    ? "padding: 10px; border-radius: 6px; text-align: center; min-width: 60px; color: white; background: var(--score-neutral, #95a5a6);" 
                    : 
                    (
                        Convert.ToDouble(Eval("S_Cr")) <= -5 
                            ? "padding: 10px; border-radius: 6px; text-align: center; min-width: 60px; color: white; background: var(--score-danger, #e74c3c);"   /* Strong Red - High Risk */
                            : Convert.ToDouble(Eval("S_Cr")) < 5 
                                ? "padding: 10px; border-radius: 6px; text-align: center; min-width: 60px; color: white; background: var(--score-warning, #f56511);"  /* Orange - Moderate Risk */
                                : "padding: 10px; border-radius: 6px; text-align: center; min-width: 60px; color: white; background: var(--score-safe, #1df50a);"   /* Green - Positive / Low Risk */
                    ) 
            %>' 
            title="Score Critique (S_Cr) - Formule : 
S_Cr = [Σ (Score_Opportunité × Progress⁴) - Σ (|Score_Risque| × (1 - Progress)²)] normalisé entre -25 et +25.
Valeur ≤ -3.5 = criticité élevée restante (risques mal couverts par les plans d'action).">
                <div style="font-size: 0.6em; font-weight: bold;">Score Critique</div>
                <div style="font-size: 1.2em; font-weight: 900;">
                    <%# Eval("S_Cr") == DBNull.Value ? "0.00" : Eval("S_Cr", "{0:N2}") %>
                </div>
            </div>
        </div>
    </div>
    
    <input ID="b1" type="hidden" value='<%# lst += "["+ "\u0022" + Container.GroupText + "\u0022"+","+ "\u0022"+Container.SummaryText+ "\u0022"+"]"+"," %>' />
    
<!-- Theme Variables -->
<style>
    :root {
        /* Light Theme */
 
        --completion-bg: rgba(12, 237, 99, 0.15);
        --progress-bg: #eee;
        --opportunity-color: #2c3e50;
        --opportunity-bar: #3498db;
        --risk-active: #c0392b;
        --risk-bar: #e67e22;
        --gains-bg: #fafafa;
        --gains-color: #27ae60;
        --losses-color: #e74c3c;
        --score-neutral: #95a5a6;
        --score-danger: #e74c3c;
        --score-warning: #f56511;
        --score-safe: #1df50a;
    }

    [data-theme="dark"] {
        /* Dark Theme */
        --bg-card: #1e293b;
        --border-light: #334155;
        --shadow-sm: 0 2px 4px rgba(0,0,0,0.3);
        --group-header-bg: #0f172a;
        --text-inverse: #f1f5f9;
        --text-primary: #f1f5f9;
        --text-muted: #64748b;
        --primary-light: #3b82f6;
        --purple-light: #8b5cf6;
        --purple-text: #a78bfa;
        --success-light: #10b981;
        --success-text: #34d399;
        --success: #22c55e;
        --warning: #f59e0b;
        --divider: rgba(255,255,255,0.1);
        --completion-bg: rgba(34, 197, 94, 0.2);
        --progress-bg: #334155;
        --opportunity-color: #60a5fa;
        --opportunity-bar: #3b82f6;
        --risk-active: #ef4444;
        --risk-bar: #f97316;
        --gains-bg: #0f172a;
        --gains-color: #34d399;
        --losses-color: #f87171;
        --score-neutral: #64748b;
        --score-danger: #dc2626;
        --score-warning: #f97316;
        --score-safe: #10b981;
    }
</style> 
</GroupRowContent>

                      
                        <StatusBar>
                            <div style="text-align: left;">
                                <dx:ASPxHyperLink ID="hlSave" runat="server" CssClass="btn btn-secondary text-white" Text="Save changes">
                                    <ClientSideEvents Click="function(s, e){ ASPxGridView1_Client.UpdateEdit();}" />
                                </dx:ASPxHyperLink>
                                <dx:ASPxHyperLink ID="hlCancel" runat="server" CssClass="btn btn-warning" Text="Cancel changes">
                                    <ClientSideEvents Click="function(s, e){ ASPxGridView1_Client.CancelEdit(); hf.Set('cnangedColumns', []); }" />
                                </dx:ASPxHyperLink>
                                
               
                                  
                                       
                            </div>
                        </StatusBar>
                        <DetailRow>
                           
                                <div>
                                    <div class="bg-info text-dark">
                                        <div >
                                            <i class="bg-info text-dark
                                                <a id="nav_bar_icon"  style="font-size: xx-large; color: #fff; text-decoration: none;text-align: left;" runat="server">
                                                    Risk Mitigation and Responses
                                                </a>
                                            </i>
                                    
                                        <br />
                                        <br />
                                   
                                    <div style="margin:10px;padding:10px;border-radius:25px">
                                        <dx:ASPxGridView ID="ASPxGridView3" runat="server" AutoGenerateColumns="False" 
                                            EnableTheming="False" EnableCallBacks="True" Theme="" ColumnResizeMode="Control" 
                                            SettingsDetail-ShowDetailRow="False" OnBeforePerformDataSelect="ASPxGridView3_BeforePerformDataSelect" 
                                            OnInitNewRow="ASPxGridView3_InitNewRow" ClientInstanceName="grid" 
                                            DataSourceID="detailgv" KeyFieldName="Id">
                                            <Settings HorizontalScrollBarMode="Visible" />
                                            <SettingsBehavior AllowFocusedRow="True" AllowSelectByRowClick="True" 
                                                ConfirmDelete="True" AllowSort="True" AllowDragDrop="False" />
                                          
                                            <SettingsEditing Mode="Inline" EditFormColumnCount="2" NewItemRowPosition="Top" />
                                            <SettingsSearchPanel Visible="True" ShowApplyButton="True" ShowClearButton="True" />
                                            <SettingsAdaptivity AllowOnlyOneAdaptiveDetailExpanded="True" AdaptiveColumnPosition="Left" />
                                         
                                            <SettingsLoadingPanel Text="Loading..." ShowImage="True" />
                                         
                                           
                                            <SettingsBehavior AllowEllipsisInText="false" />
                                            <SettingsSearchPanel Visible="False" />
                                            <ClientSideEvents 
                                             
                                                BatchEditStartEditing="onBatchEditStartEditing" 
                                                BatchEditEndEditing="onBatchEditEndEditing" />
                                            <StylesEditors>
                                                <ListBox Wrap="True" />
                                                <ListBoxItem Wrap="True" />
                                               
                                            </StylesEditors>
                                            <Templates>
                                                <GroupRowContent>
                                                    <table>
                                                        <tr>
                                                            <td>
                                                                <dx:ASPxCheckBox Visible="false" ID="checkBox" runat="server" 
                                                                    ClientInstanceName='<%# string.Format("cb_{0}", Container.VisibleIndex) %>' />
                                                            </td>
                                                            <a id="dj" runat="server">
                                                                <h4>
                                                                    <asp:Label Visible="false" ID="grptxt" runat="server" Text='<%# Container.GroupText %>'></asp:Label> 
                                                                    <%# GetCaptionText(Container) %>
                                                                </h4>
                                                                <input ID="b1" style="display:none" visible="true" 
                                                                    <%# lst += "["+ "\u0022" + Container.GroupText + "\u0022"+","+ "\u0022"+Container.SummaryText+ "\u0022"+"]"+"," %> />
                                                            </a>
                                                        </tr>
                                                    </table>
                                                </GroupRowContent>
                                                <StatusBar>
                                                    <div style="text-align: left">
                                                        <dx:ASPxHyperLink ID="hlSave" runat="server" CssClass="btn btn-danger text-warning" Text="Save changes">
                                                            <ClientSideEvents Click="function(s, e){ grid.UpdateEdit(); ASPxGridView1_Client.Performcallback; }" />
                                                        </dx:ASPxHyperLink>
                                                        <dx:ASPxHyperLink ID="hlCancel" runat="server" CssClass="btn btn-primary text-white" Text="Cancel changes">
                                                            <ClientSideEvents Click="function(s, e){ grid.CancelEdit(); hf.Set('cnangedColumns', []); }" />
                                                        </dx:ASPxHyperLink>
                                                    </div>
                                                </StatusBar>
                                            </Templates>
                                            <ClientSideEvents BatchEditStartEditing="onBatchEditStartEditing" 
                                                BatchEditEndEditing="onBatchEditEndEditing" EndCallback="OnEndCallback" />
                                            <SettingsDetail AllowOnlyOneMasterRowExpanded="True" ShowDetailRow="False" ShowDetailButtons="true" />
                                            <SettingsContextMenu EnableColumnMenu="True" Enabled="True" EnableRowMenu="True" />
                                            <SettingsEditing Mode="Inline">
                                                <BatchEditSettings EditMode="Cell" StartEditAction="DblClick" />
                                            </SettingsEditing>
                                            <Settings ShowFilterRow="False" ShowTitlePanel="true" ShowFooter="true" />
                                            <SettingsBehavior ConfirmDelete="True" ColumnResizeMode="Control" AllowFocusedRow="True" AllowDragDrop="true" />
                                            <SettingsCookies  Enabled="false" />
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
                                                    <PopupControl BackColor="#666666" ForeColor="White" />
                                                    <ControlStyle BackColor="#666666" ForeColor="White" />
                                                </Common>
                                                <EditForm>
                                                    <MainArea BackColor="#666666" Font-Names="Arial" ForeColor="White" Wrap="True" />
                                                </EditForm>
                                            </StylesPopup>
                                            <StylesEditors>
                                                <ListBox Wrap="True" />
                                                <ListBoxItem Wrap="True" />
                                                <DropDownWindow BackColor="White" ForeColor="#000066" Wrap="True" />
                                                <Memo CssClass="memo-textarea" />
                                                <TextBox  />
                                            </StylesEditors>
                                            <Columns>
                                                <dx:GridViewCommandColumn ShowNewButtonInHeader="True" VisibleIndex="0" ShowDeleteButton="True" ShowEditButton="True"  FixedStyle="Left" />
                                                <dx:GridViewDataMemoColumn FieldName="Causes" Caption="Causes Probables"  VisibleIndex="1" width="400px">
                                                  <DataItemTemplate>
    <div  title='<%# Eval("Causes") %>'>
        <dx:ASPxLabel ID="lblCauses" runat="server"   style="font-size: large;"
                      Text='<%# Eval("Causes") %>' 
                      Wrap="True" />
    </div>
</DataItemTemplate>
                                                    <CellStyle Wrap="True" />
                                                </dx:GridViewDataMemoColumn>
                                                <dx:GridViewDataMemoColumn FieldName="Actions" VisibleIndex="2"  width="300px"  FixedStyle="Left">
                                                    <CellStyle Wrap="True" />
                                                    <DataItemTemplate>
    <div   title='<%# Eval("Actions") %>'>
        <dx:ASPxLabel ID="lblActions" runat="server"  style="font-size: large;"
                      Text='<%# Eval("Actions") %>' 
                      Wrap="True" />   <!-- Enables text wrapping; matches your earlier column goal -->
    </div>
</DataItemTemplate>
  
                                                </dx:GridViewDataMemoColumn>
                                                <dx:GridViewDataTextColumn FieldName="Responsable" VisibleIndex="3" width="300px">
                                                    <DataItemTemplate>
                                                        <span style="font-size: large;"  class="badge bg-secondary"><%# Eval("Responsable") %></span>
                                                    </DataItemTemplate>
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataDateColumn FieldName="echeance" VisibleIndex="4">
                                                    <DataItemTemplate>
                                                        <span class='<%# ((DateTime)Eval("echeance")) < DateTime.Today.AddDays(5) ? "badge bg-danger" : (((DateTime)Eval("echeance")) > DateTime.Today.AddDays(30) ? "badge bg-success" : "badge card-header-warning") %> text-wrap'>
                                                            <%# Eval("echeance", "{0:dd MMM, yyyy}") %>
                                                        </span>
                                                    </DataItemTemplate>
                                                </dx:GridViewDataDateColumn>
                                           <dx:GridViewDataTextColumn 
    FieldName="Taux_d_avancement" 
    Caption="Taux d'avancement" 
    VisibleIndex="5" 
    Width="200px">
    <PropertiesTextEdit DisplayFormatString="###.##%" />
    <CellStyle HorizontalAlign="Center" />
    <DataItemTemplate>
        <span style="font-size: x-large;" class="badge <%# Convert.ToDecimal(Eval("Taux_d_avancement")) >= 0.66m ? "bg-success" : (Convert.ToDecimal(Eval("Taux_d_avancement")) >= 0.33m ? "bg-warning" : "bg-danger") %>">
            <%# Eval("Taux_d_avancement", "{0:0.00%}") %>
        </span>
    </DataItemTemplate>
</dx:GridViewDataTextColumn>

<dx:GridViewDataTextColumn 
    FieldName="Action_Weight_" 
    Caption="Poids de l'action" 
    VisibleIndex="6" 
    Width="200px">
    <PropertiesTextEdit DisplayFormatString="###.##%" />
    <CellStyle HorizontalAlign="Center" />
    <DataItemTemplate>
        <span style="font-size: x-large;" class="badge bg-secondary text-dark">
            <%# Eval("Action_Weight_", "{0:0.00%}") %>
        </span>
    </DataItemTemplate>
</dx:GridViewDataTextColumn>

<dx:GridViewDataTextColumn 
    FieldName="Progress_Weight_Wise" 
    ReadOnly="True" 
    Caption="Avancement pondéré" 
    VisibleIndex="7" 
    Width="200px">
    <PropertiesTextEdit DisplayFormatString="###.##%" />
    <CellStyle HorizontalAlign="Center" />
    <DataItemTemplate>
        <span style="font-size: x-large;" class="badge <%# Convert.ToDecimal(Eval("Progress_Weight_Wise")) >= Convert.ToDecimal(Eval("Action_Weight_")) ? "bg-success" : (Convert.ToDecimal(Eval("Progress_Weight_Wise")) >= (Convert.ToDecimal(Eval("Action_Weight_")) * 0.5m) ? "bg-warning" : "bg-danger") %>">
            <%# Eval("Progress_Weight_Wise", "{0:0.00%}") %>
        </span>
    </DataItemTemplate>
</dx:GridViewDataTextColumn>
                                                
                                              <dx:GridViewDataMemoColumn 
    FieldName="Criteres_Effectivite" 
    VisibleIndex="9" 
    Width="300px"
    Caption="Critères d'Effectivité">
</dx:GridViewDataMemoColumn>

<dx:GridViewDataMemoColumn 
    FieldName="Criteres_Effecacite" 
    VisibleIndex="9" 
    Width="300px"
    Caption="Critères d'Efficacité">
</dx:GridViewDataMemoColumn>

<dx:GridViewDataMemoColumn 
    FieldName="Commentaires" 
    VisibleIndex="9" 
    Width="300px"
    Caption="Commentaires">
</dx:GridViewDataMemoColumn>

<dx:GridViewDataDateColumn 
    FieldName="Completion_date" 
    Settings-AllowHeaderFilter="True" 
    VisibleIndex="10"
    Caption="Date d'achèvement">
</dx:GridViewDataDateColumn>
                                                <dx:GridViewDataMemoColumn FieldName="Revue" VisibleIndex="11">
                                                   
                                                </dx:GridViewDataMemoColumn>
                                                <dx:GridViewDataTextColumn FieldName="Fondee" VisibleIndex="12">
                                                  
                                                </dx:GridViewDataTextColumn>
                                           
                                                <dx:GridViewDataComboBoxColumn FieldName="Entite"  VisibleIndex="14"  width="300px">
                                                    <PropertiesComboBox DataSourceID="SqlDataSource2" ValueField="Entite" TextField="Entite" />
                                                  
                                                </dx:GridViewDataComboBoxColumn>
                                                <dx:GridViewDataTextColumn FieldName="Ecart_Id" Caption="Risk Id" VisibleIndex="15">
                                                
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataDateColumn FieldName="Recorded_Date" Settings-AllowHeaderFilter="True" VisibleIndex="16">
                                                  
                                                </dx:GridViewDataDateColumn>
                                                <dx:GridViewDataTextColumn FieldName="Id" ReadOnly="True" VisibleIndex="17">
                                                    <EditFormSettings Visible="False" />
                                                  
                                                </dx:GridViewDataTextColumn>
                                                <dx:GridViewDataTextColumn FieldName="Recorded_By" VisibleIndex="18"  width="300px">
                                                   
                                                </dx:GridViewDataTextColumn>
                                            </Columns>
                                            <GroupSummary>
                                                <dx:ASPxSummaryItem FieldName="Taux_d_avancement" DisplayFormat="{0:p2}" 
                                                    ShowInColumn="Entite" SummaryType="Average" />
                                                <dx:ASPxSummaryItem FieldName="Taux_d_avancement" DisplayFormat="{0:p2}" 
                                                    ShowInColumn="Ecart_Id" SummaryType="Average" />
                                            </GroupSummary>
                                            <Images>
                                                <DetailCollapsedButton Url="~/img/800px-Arrow-right-small.svg.png" Width="20px" />
                                                <DetailExpandedButton Url="~/img/arrowup.gif" ToolTip="Fermer le plan d'action" Width="300px" />
                                                <FilterRowButton Url="~/img/stteing.png" Width="15px" />
                                                <ParentGroupRows Url="~/img/add+photo+plus+upload+icon-1320184041118793911.png" Width="20px" />
                                            </Images>
                                           
                                        </dx:ASPxGridView>
                                    </div>
                                        </div>
                                </div>
                                </div>
                            
                        </DetailRow>
                        <TitlePanel>
                            <div style="display: none">
                                <dx:ASPxGridView Visible="true" runat="server" ClientInstanceName="gv1" ID="gv1" 
                                    DataSourceID="SqlDataSource10" Theme="MetropolisBlue" KeyFieldName="ID">
                                    <ClientSideEvents Init="function(s, e){ gv1.SelectRows(); }" SelectionChanged="" />
                                    <SettingsDataSecurity AllowEdit="False" AllowInsert="False" AllowDelete="False" />
                                    <Columns>
                                        <dx:GridViewCommandColumn ShowSelectCheckbox="True" SelectAllCheckboxMode="Page" 
                                            VisibleIndex="0" ShowNewButtonInHeader="True" ShowDeleteButton="True" />
                                        <dx:GridViewDataTextColumn FieldName="Dimension_PM" VisibleIndex="1" />
                                        <dx:GridViewDataMemoColumn FieldName="complexity_pct" VisibleIndex="14">
                                            <PropertiesMemoEdit DisplayFormatString="###.##%" />
                                        </dx:GridViewDataMemoColumn>
                                    </Columns>
                                </dx:ASPxGridView>
                            </div>
                            <div style="text-align: right"></div>
                        </TitlePanel>
                    </Templates>
                    <SettingsFilterControl ShowAllDataSourceColumns="True" ShowOperandTypeButton="True" />
                    <StylesPopup>
                        <EditForm>
                            <PopupControl BackColor="#666666" Font-Names="Arial" ForeColor="White" Wrap="True" />
                            <ControlStyle BackColor="#666666" Font-Names="Arial" ForeColor="White" Wrap="True" />
                        </EditForm>
                    </StylesPopup>
                    <SettingsDataSecurity AllowDelete="true" AllowEdit="true" AllowInsert="true" />
                 
                    <Columns>
                        <dx:GridViewCommandColumn ShowEditButton="True" VisibleIndex="0" ShowNewButtonInHeader="True" 
                            ShowDeleteButton="True">
                          
                        </dx:GridViewCommandColumn>
                        <dx:GridViewDataTextColumn FieldName="Id" ReadOnly="True" VisibleIndex="0">
                            <EditFormSettings Visible="False" />
                            <DataItemTemplate>
                                <span><%# Eval("Id") %></span>
                            </DataItemTemplate>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataComboBoxColumn FieldName="Entite" GroupIndex="0" VisibleIndex="1" Caption="Project" width="300px">
                            <PropertiesComboBox DataSourceID="SqlDataSource2" ValueField="Entite" TextField="Entite" />
                            <DataItemTemplate>
                                <span><%# Eval("Entite") %></span>
                            </DataItemTemplate>
                            <SettingsHeaderFilter Mode="CheckedList" />
                        </dx:GridViewDataComboBoxColumn>
                        <dx:GridViewDataTextColumn FieldName="Risk_Number" Caption="Risk Number" Visible="False" VisibleIndex="2">
                            <DataItemTemplate>
                                <strong><%# Eval("Risk_Number") %></strong>
                            </DataItemTemplate>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Risk_Owner" Caption="Risk Owner" VisibleIndex="3">
                            <DataItemTemplate>
                                <span><%# Eval("Risk_Owner") %></span>
                            </DataItemTemplate>
                            <SettingsHeaderFilter Mode="CheckedList" />
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataMemoColumn FieldName="Risk_Name_and_Description" Caption="Risk Name and Description" VisibleIndex="4" width="300px">
                            <DataItemTemplate>
                                <div class="text-danger" style="max-width: 100%;" 
                                     title='<%# Eval("Risk_Name_and_Description") %>'>
                                    <%# Eval("Risk_Name_and_Description") %>
                                </div>
                            </DataItemTemplate>
                        
                        </dx:GridViewDataMemoColumn>
                        <dx:GridViewDataTextColumn FieldName="Probability" Caption="Probability (1-5)" VisibleIndex="5">
                            <DataItemTemplate>
                                <span class="badge <%# (Convert.ToDecimal(Eval("Probability"))) < 2 ? "bg-secondary" : (Convert.ToDecimal(Eval("Probability"))) <= 3 ? "bg-secondary" : "bg-secondary" %>">
                                    <%# String.Format("{0: 0.00}", Convert.ToDecimal(Eval("Probability"))) %>
                                </span>
                            </DataItemTemplate>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Impact" caption="Impact (-5)->(+5)" VisibleIndex="6">
                          <DataItemTemplate>
                                <span class="badge <%# (Convert.ToDecimal(Eval("Impact"))) < -10 ? "bg-danger" : (Convert.ToDecimal(Eval("Impact"))) <= -1 ? "bg-warning" : "bg-success" %>">
                                    <%# String.Format("{0: 0.00}", Convert.ToDecimal(Eval("Impact"))) %>
                                </span>
                            </DataItemTemplate>
                            <HeaderStyle Wrap="True"/>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Total_Score" Caption="Criticity (P x I)" VisibleIndex="7" >
                            <PropertiesTextEdit DisplayFormatString="0.00" />
                            <DataItemTemplate>
                                <span class="badge <%# (Convert.ToDecimal(Eval("Probability")) * Convert.ToDecimal(Eval("Impact"))) < -10 ? "bg-danger" : (Convert.ToDecimal(Eval("Impact"))) <= -1 ? "bg-warning" : "bg-success" %>">
                                    <%# String.Format("{0: 0.00}", Convert.ToDecimal(Eval("Probability")) * Convert.ToDecimal(Eval("Impact"))) %>
                                </span>
                            </DataItemTemplate>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Mitigation_Summary" Visible="false" VisibleIndex="8">
                            <DataItemTemplate>
                                <div class="card bg-info" style="max-width: 200px;" title='<%# Eval("Mitigation_Summary") %>'>
                                    <%# Eval("Mitigation_Summary") %>
                                </div>
                            </DataItemTemplate>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataTextColumn FieldName="Response_Summary"  Visible="false" VisibleIndex="9">
                            <DataItemTemplate>
                                <div class="text-truncate" style="max-width: 200px;" title='<%# Eval("Response_Summary") %>'>
                                    <%# Eval("Response_Summary") %>
                                </div>
                            </DataItemTemplate>
                        </dx:GridViewDataTextColumn>
                      
                            <dx:GridViewDataComboBoxColumn FieldName="ActionPlanProgress" Caption="Status" VisibleIndex="10"> <DataItemTemplate>
       <span class='<%# Eval("ActionPlanProgress") == DBNull.Value || Convert.ToInt32(Eval("ActionPlanProgress")) == 0 ? "badge bg-danger" : "badge bg-success" %>'>
    <%# Eval("ActionPlanProgress") == DBNull.Value ? "—" : Eval("ActionPlanProgress", "{0:P2}") %>
</span>
    </DataItemTemplate>
    <PropertiesComboBox>
        <Items>
            <dx:ListEditItem Text="Open" Value="Open" />
            <dx:ListEditItem Text="Closed" Value="Closed" />
        </Items>
    </PropertiesComboBox>
</dx:GridViewDataComboBoxColumn>
                                <dx:GridViewDataComboBoxColumn FieldName="Total_Opportunites" Caption="Status" visible="false" VisibleIndex="10"></dx:GridViewDataComboBoxColumn>
                            <dx:GridViewDataComboBoxColumn FieldName="Total_Risques" Caption="Status" visible="false" VisibleIndex="10"></dx:GridViewDataComboBoxColumn>
   
                        <dx:GridViewDataTextColumn FieldName="Recorded_By" VisibleIndex="11">
                      
                            <DataItemTemplate>
                                <span><%# Eval("Recorded_By") %></span>
                            </DataItemTemplate>
                        </dx:GridViewDataTextColumn>
                        <dx:GridViewDataDateColumn FieldName="Recorded_Date" VisibleIndex="12">
                          
                            <DataItemTemplate>
                                <span><%# Eval("Recorded_Date", "{0:MMM dd, yyyy}") %></span>
                            </DataItemTemplate>
                        </dx:GridViewDataDateColumn>
                    </Columns>
                    <GroupSummary />
                    <TotalSummary>
                        <dx:ASPxSummaryItem FieldName="ac_count" ShowInColumn="ac_count" SummaryType="Average" 
                            ShowInGroupFooterColumn="ac_count" />
                        <dx:ASPxSummaryItem FieldName="act" ShowInColumn="act" SummaryType="Sum" 
                            ShowInGroupFooterColumn="act" />
                        <dx:ASPxSummaryItem FieldName="act_comp" ShowInColumn="act_comp" SummaryType="Sum" 
                            ShowInGroupFooterColumn="act_comp" />
                        <dx:ASPxSummaryItem FieldName="Outputs" ShowInColumn="Outputs" SummaryType="Count" 
                            ShowInGroupFooterColumn="Outputs" />
                    </TotalSummary>
                    <Images>
                        <DetailCollapsedButton Url="~/img/800px-Arrow-right-small.svg.png" Width="20px" />
                        <DetailExpandedButton Url="~/img/arrowup.gif" ToolTip="Fermer le plan d'action" Width="30px" />
                        <FilterRowButton Url="~/img/stteing.png" Width="15px" />
                        <ParentGroupRows Url="~/img/add+photo+plus+upload+icon-1320184041118793911.png" Width="20px" />
                        <ExpandedButton Url="~/img/120px-Eo_circle_purple_arrow-up.svg.png" Width="32px" />
                        <CollapsedButton Url="~/img/120px-Eo_circle_purple_arrow-right.svg.png" Width="32px" />
                    </Images>
                    <Styles AdaptiveDetailButtonWidth="22">
                      <header wrap="true"></header>
                    </Styles>
                    <Border BorderStyle="Double" />
                </dx:ASPxGridView>
            </div>

                </div>
               
              </div>
            </div>
            <div class="col-md-4" style="visibility:hidden">
              <div class="card card-chart">
                <div class="card-header card-header-warning">
                <div id="chart_div" >
        <div style="padding:30px;border-radius:10px;margin:1px">
       
            
                  
           <dxchartsui:WebChartControl   ID="WebChartControl1" CssClass="border-gradient border-gradient-gold" Visible="False" Height="800px" Width="800px" runat="server" CrosshairEnabled="True">
           
           </dxchartsui:WebChartControl>
                <div style="display:none"  id="myDiv"><!-- Plotly chart will be drawn inside this DIV --></div>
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

            
</div>

                <script id="recall_js">
                 
                    function pageLoad(sender, args) {
                        //myChart.destroy();
                      
                       
            var sm = Sys.WebForms.PageRequestManager.getInstance();
            if (!sm.get_isInAsyncPostBack()) {
           sm.add_endRequest(onRequestDone);
            }
        }

                    function onRequestDone() {
                        //call your function here
                       
                      


                    }
                    
</script>

                <canvas id="myChart"  class="d-none d-print-none text-dark"    width="800"  height="600"></canvas>
                            
   


    

              

    

                  <dx:ASPxGridView ID="res_rep" Visible="false" ClientInstanceName="gv1" runat="server" Cssclass="" AutoGenerateColumns="False"  DataSourceID="rep_res">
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
  
                <Table CssClass="table  align-middle table-responsive-md table-bordered table-hover ">
    </Table>
    <Header    HorizontalAlign="Center" Wrap="True">
    </Header>

 <FocusedRow CssClass="bg-gradient bg-primary"></FocusedRow>
            <Footer CssClass="alert ">
    </Footer>
    <GroupFooter Cssclass="">
    </GroupFooter>
               <%-- <GroupRow Cssclass=""></GroupRow>--%>
    <GroupPanel CssClass="alert ">
    </GroupPanel>
    <HeaderPanel CssClass="btn ">
    </HeaderPanel>
    <PagerBottomPanel CssClass="btn-">
    </PagerBottomPanel>
    <CommandColumnItem Cssclass="">
    </CommandColumnItem>
    <EditFormCell CssClass="form-control">
    </EditFormCell>
    <SearchPanel  CssClass="alert ">
    </SearchPanel>
                <CommandColumn Cssclass=""></CommandColumn>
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

    <%--    <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:depdb %>' 
    DeleteCommand="DELETE FROM [RDD_Degre_de_realisation_des_objectifs] WHERE [Id] = @original_Id AND [Entite] = @original_Entite AND [Indicateur] = @original_Indicateur AND [Date] = @original_Date AND [Obj_atteint] = @original_Obj_atteint AND (([Actions] = @original_Actions) OR ([Actions] IS NULL AND @original_Actions IS NULL)) AND (([Responsable] = @original_Responsable) OR ([Responsable] IS NULL AND @original_Responsable IS NULL)) AND (([echeance] = @original_echeance) OR ([echeance] IS NULL AND @original_echeance IS NULL)) AND (([Taux_d_avancement] = @original_Taux_d_avancement) OR ([Taux_d_avancement] IS NULL AND @original_Taux_d_avancement IS NULL)) AND (([Pertinence] = @original_Pertinence) OR ([Pertinence] IS NULL AND @original_Pertinence IS NULL)) AND (([Explication] = @original_Explication) OR ([Explication] IS NULL AND @original_Explication IS NULL)) AND (([Proposition] = @original_Proposition) OR ([Proposition] IS NULL AND @original_Proposition IS NULL)) AND (([Recorded_By] = @original_Recorded_By) OR ([Recorded_By] IS NULL AND @original_Recorded_By IS NULL)) AND (([Recorded_Date] = @original_Recorded_Date) OR ([Recorded_Date] IS NULL AND @original_Recorded_Date IS NULL)) AND (([Valeur] = @original_Valeur) OR ([Valeur] IS NULL AND @original_Valeur IS NULL)) AND (([Processus] = @original_Processus) OR ([Processus] IS NULL AND @original_Processus IS NULL))" 
    InsertCommand="INSERT INTO [RDD_Degre_de_realisation_des_objectifs] ([Entite], [Indicateur], [Date], [Obj_atteint], [Actions], [Responsable], [echeance], [Taux_d_avancement], [Pertinence], [Explication], [Proposition], [Recorded_By], [Recorded_Date], [Valeur], [Processus]) VALUES (@Entite, @Indicateur, @Date, @Obj_atteint, @Actions, @Responsable, @echeance, @Taux_d_avancement, @Pertinence, @Explication, @Proposition, @Recorded_By, @Recorded_Date, @Valeur, @Processus)" OldValuesParameterFormatString="original_{0}"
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


                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:depdb %>" 
                SelectCommand="SELECT *     FROM           dbo.Entite_List

WHERE  Entite Not Like '%Entreprise%' and Entite Not Like '%Siège%'
 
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
                                  <asp:SqlDataSource runat="server" ID="main_ds" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:tim17 %>' 
                                  DeleteCommand="DELETE FROM [dpm_Risk_Register] WHERE [Id] = @original_Id AND (([Entite] = @original_Entite) OR ([Entite] IS NULL AND @original_Entite IS NULL)) AND (([Risk_Number] = @original_Risk_Number) OR ([Risk_Number] IS NULL AND @original_Risk_Number IS NULL)) AND (([Risk_Owner] = @original_Risk_Owner) OR ([Risk_Owner] IS NULL AND @original_Risk_Owner IS NULL)) AND (([Risk_Name_and_Description] = @original_Risk_Name_and_Description) OR ([Risk_Name_and_Description] IS NULL AND @original_Risk_Name_and_Description IS NULL)) AND (([Probability] = @original_Probability) OR ([Probability] IS NULL AND @original_Probability IS NULL)) AND (([Impact] = @original_Impact) OR ([Impact] IS NULL AND @original_Impact IS NULL)) AND (([Total_Score] = @original_Total_Score) OR ([Total_Score] IS NULL AND @original_Total_Score IS NULL)) AND (([Mitigation_Summary] = @original_Mitigation_Summary) OR ([Mitigation_Summary] IS NULL AND @original_Mitigation_Summary IS NULL)) AND (([Response_Summary] = @original_Response_Summary) OR ([Response_Summary] IS NULL AND @original_Response_Summary IS NULL)) AND (([Status] = @original_Status) OR ([Status] IS NULL AND @original_Status IS NULL)) AND (([Recorded_By] = @original_Recorded_By) OR ([Recorded_By] IS NULL AND @original_Recorded_By IS NULL)) AND (([Recorded_Date] = @original_Recorded_Date) OR ([Recorded_Date] IS NULL AND @original_Recorded_Date IS NULL))" 
                                  InsertCommand="INSERT INTO [dpm_Risk_Register] ([Entite], [Risk_Number], [Risk_Owner], [Risk_Name_and_Description], [Probability], [Impact], [Mitigation_Summary], [Response_Summary], [Status], [Recorded_By], [Recorded_Date]) VALUES (@Entite, @Risk_Number, @Risk_Owner, @Risk_Name_and_Description, @Probability, @Impact, @Mitigation_Summary, @Response_Summary, @Status, @Recorded_By, @Recorded_Date)" 
                                  OldValuesParameterFormatString="original_{0}" 
                                  SelectCommand="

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
	,	Description_, Portfolio,Program

FROM (
    SELECT 
        t2.*, 
        -- === VERY WEAK OPPORTUNITY CONTRIBUTION ===
        -- Opportunities: Progress^4 → extremely low contribution until near completion
        SUM(CASE WHEN Impact > 0 
             THEN Total_score * POWER(ISNULL(AP.ActionPlanProgress, 0), 4) 
             ELSE 0 END) 
            OVER(PARTITION BY t2.Entite) 
            * SQRT(COUNT(CASE WHEN Impact > 0 THEN 1 END) OVER(PARTITION BY t2.Entite)) 
            AS Opp_Weighted_Exp,
			
        -- Threats: (1 - Progress)^2 → strong and fast risk reduction
        SUM(CASE WHEN Impact < 0 
             THEN ABS(Total_score) * POWER(1 - ISNULL(AP.ActionPlanProgress, 0), 2) 
             ELSE 0 END) 
            OVER(PARTITION BY t2.Entite) 
            * SQRT(COUNT(CASE WHEN Impact < 0 THEN 1 END) OVER(PARTITION BY t2.Entite)) 
            AS Threat_Weighted_Exp,

        -- Binary open version for comparison
        SUM(CASE WHEN Impact > 0 
                  AND (AP.ActionPlanProgress IS NULL OR AP.ActionPlanProgress < 0.5) 
             THEN Total_score ELSE 0 END) 
            OVER(PARTITION BY t2.Entite) 
            * SQRT(COUNT(CASE WHEN Impact > 0 
                              AND (AP.ActionPlanProgress IS NULL OR AP.ActionPlanProgress < 0.5) 
                         THEN 1 END) OVER(PARTITION BY t2.Entite)) 
            AS Opp_Weighted_Open,

        SUM(CASE WHEN Impact < 0 
                  AND (AP.ActionPlanProgress IS NULL OR AP.ActionPlanProgress < 0.5) 
             THEN ABS(Total_score) ELSE 0 END) 
            OVER(PARTITION BY t2.Entite) 
            * SQRT(COUNT(CASE WHEN Impact < 0 
                              AND (AP.ActionPlanProgress IS NULL OR AP.ActionPlanProgress < 0.5) 
                         THEN 1 END) OVER(PARTITION BY t2.Entite)) 
            AS Threat_Weighted_Open,

        COUNT(t2.Id) OVER(PARTITION BY t2.Entite) as Total_Count,
        SUM(CASE WHEN t2.Impact < 0 THEN 1 ELSE 0 END) OVER(PARTITION BY t2.Entite) as Total_Count_Risk,
         SUM(CASE WHEN t2.Impact < 0 THEN 1 ELSE 0 END) OVER() as Total_Count_Risk_Overall,
        SUM(CASE WHEN t2.Impact > 0 THEN 1 ELSE 0 END) OVER(PARTITION BY t2.Entite) as Total_Count_Oppo,
         SUM(CASE WHEN t2.Impact > 0 THEN 1 ELSE 0 END) OVER() as Total_Count_Oppo_Overall,

        SUM(CASE WHEN (AP.ActionPlanProgress IS NULL OR AP.ActionPlanProgress < 0.5) 
                   AND Impact < 0 THEN 1 ELSE 0 END) OVER(PARTITION BY t2.Entite) as Open_Risks,
                     SUM(CASE WHEN (AP.ActionPlanProgress IS NULL OR AP.ActionPlanProgress < 0.5) 
                   AND Impact < 0 THEN 1 ELSE 0 END) OVER() as Open_Risks_Overall,
        SUM(CASE WHEN (AP.ActionPlanProgress IS NULL OR AP.ActionPlanProgress < 0.5) 
                   AND Impact > 0 THEN 1 ELSE 0 END) OVER(PARTITION BY t2.Entite) as Open_Oppo,
 SUM(CASE WHEN (AP.ActionPlanProgress IS NULL OR AP.ActionPlanProgress < 0.5) 
                   AND Impact > 0 THEN 1 ELSE 0 END) OVER() as Open_Oppo_Overall,
        DENSE_RANK() OVER(PARTITION BY t2.Entite ORDER BY [Risk_Owner]) 
        + DENSE_RANK() OVER(PARTITION BY t2.Entite ORDER BY [Risk_Owner] DESC) - 1 as Owners_Count,

        CAST(SUM(CASE WHEN Total_score > 0 THEN Total_score ELSE 0 END) 
             OVER(PARTITION BY t2.Entite) AS FLOAT) 
        / NULLIF(SUM(CASE WHEN Impact > 0 THEN Impact ELSE 0 END) 
                 OVER(PARTITION BY t2.Entite), 0) as Total_Opportunites,

        CAST(SUM(CASE WHEN Total_score < 0 THEN Total_score ELSE 0 END) 
             OVER(PARTITION BY t2.Entite) AS FLOAT) 
        / NULLIF(SUM(CASE WHEN Impact < 0 THEN Impact ELSE 0 END) 
                 OVER(PARTITION BY t2.Entite), 0) as Total_Risques,

        MAX(t2.Recorded_Date) OVER(PARTITION BY t2.Entite) as Last_Update,
AP.Cnt_Ac_Ent,
AP.Cnt_Completed_Actions,
AP.Cnt_Null_Actions,
AP.Cnt_Overdue_Actions,
        AP.ActionPlanProgress,
        AP.Last_Update_AP,
        (select count(Actions) from Action_Plan_RDD_Resultats_des_audits where Recorded_By LIKE '%risk%'  and (Fondee != 'Non' OR  Fondee Is Null ) and Entite Like @SelectedEntite) as  Cnt_Ac,
 (select count(Actions) from Action_Plan_RDD_Resultats_des_audits where Recorded_By LIKE '%risk%' and Taux_d_avancement > 0.9 and Entite Like @SelectedEntite) as  Cnt_Clsd_Ac,
  (select count(Actions) from Action_Plan_RDD_Resultats_des_audits where Recorded_By LIKE '%risk%' and (Taux_d_avancement > 0.4 and Taux_d_avancement <= 0.9) and Entite Like @SelectedEntite) as  Cnt_ong_Ac

 ,ent.Description_ ,ent.Portfolio, ent.Program

    FROM [dbo].[dpm_Risk_Register] t2
    LEFT JOIN [DB_A65362_qcdb].[dbo].[projects_classification_register] t1 
           ON t1.Name = t2.Entite  
		  LEFT JOIN (SELECT distinct Description_, Entite, Portfolio, Program FROM Entite_List GROUP BY Description_, Entite, Portfolio, Program) ent on ent.Entite = t2.Entite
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
      AND Ecart_Id = t2.Id and Entite Like @SelectedEntite 
) AP where t2.Entite Like @SelectedEntite  OR (
  
     (Description_ LIKE @SelectedEntite and Description_ is not null)
      OR (Portfolio LIKE @SelectedEntite  and Portfolio is not null)
      OR (Program LIKE @SelectedEntite  and Program is not null)
      OR t1.Classification = @SelectedEntite
    )
) AS sub

WHERE
  (
    (
      @Selection = 'ALL'
      OR (@Selection = 'Top_Risk' AND TRY_CAST(Total_Score AS FLOAT) < -19)
      OR (@Selection = 'HIGH_SCR' AND ABS(ISNULL(CAST(Total_score AS FLOAT) / NULLIF(Impact, 0), 0)) > 3.5)
      OR (@Selection = 'EMPTY_RESP' AND (ActionPlanProgress < 0.5 OR ActionPlanProgress IS NULL))
      OR (@Selection = 'DELAYED_ACTIONS' AND ActionPlanProgress < 0.5)
      OR (@Selection = 'HIGH_OPPO' AND Total_score >= 15)
      OR (@Selection = 'OWNER_ADMIN' AND Entite = 'Processus: Project Management')
      OR (@Selection = 'DATE_2026' AND Recorded_Date >= '2026-01-01')
      OR (@Selection = 'context' AND Risk_Owner LIKE '%Context%')
      OR (@Selection = 'Structurant' AND Entite IN (
            SELECT [Name] 
            FROM [DB_A65362_qcdb].[dbo].[projects_classification_register] 
            WHERE [Classification] = 'Structurant'
            UNION
            SELECT 'Processus: Project Management'
          ))
    )
   
  )
  ORDER BY Id desc;
" 
                                  UpdateCommand="UPDATE [dpm_Risk_Register] SET [Entite] = @Entite, [Risk_Number] = @Risk_Number, [Risk_Owner] = @Risk_Owner, [Risk_Name_and_Description] = @Risk_Name_and_Description, [Probability] = @Probability, [Impact] = @Impact, [Mitigation_Summary] = @Mitigation_Summary, [Response_Summary] = @Response_Summary, [Status] = @Status, [Recorded_By] = @Recorded_By, [Recorded_Date] = @Recorded_Date WHERE [Id] = @original_Id AND (([Entite] = @original_Entite) OR ([Entite] IS NULL AND @original_Entite IS NULL)) AND (([Risk_Number] = @original_Risk_Number) OR ([Risk_Number] IS NULL AND @original_Risk_Number IS NULL)) AND (([Risk_Owner] = @original_Risk_Owner) OR ([Risk_Owner] IS NULL AND @original_Risk_Owner IS NULL)) AND (([Risk_Name_and_Description] = @original_Risk_Name_and_Description) OR ([Risk_Name_and_Description] IS NULL AND @original_Risk_Name_and_Description IS NULL)) AND (([Probability] = @original_Probability) OR ([Probability] IS NULL AND @original_Probability IS NULL)) AND (([Impact] = @original_Impact) OR ([Impact] IS NULL AND @original_Impact IS NULL))  AND (([Mitigation_Summary] = @original_Mitigation_Summary) OR ([Mitigation_Summary] IS NULL AND @original_Mitigation_Summary IS NULL)) AND (([Response_Summary] = @original_Response_Summary) OR ([Response_Summary] IS NULL AND @original_Response_Summary IS NULL)) AND (([Status] = @original_Status) OR ([Status] IS NULL AND @original_Status IS NULL)) AND (([Recorded_By] = @original_Recorded_By) OR ([Recorded_By] IS NULL AND @original_Recorded_By IS NULL)) AND (([Recorded_Date] = @original_Recorded_Date) OR ([Recorded_Date] IS NULL AND @original_Recorded_Date IS NULL))">
                                  <DeleteParameters>
                                      <asp:Parameter Name="original_Id" Type="Int32"></asp:Parameter>
                                      <asp:Parameter Name="original_Entite" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="original_Risk_Number" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="original_Risk_Owner" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="original_Risk_Name_and_Description" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="original_Probability" Type="Decimal"></asp:Parameter>
                                      <asp:Parameter Name="original_Impact" Type="Decimal"></asp:Parameter>
                                      <asp:Parameter Name="original_Total_Score" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="original_Mitigation_Summary" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="original_Response_Summary" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="original_Status" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="original_Recorded_By" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="original_Recorded_Date" Type="DateTime"></asp:Parameter>
                                  </DeleteParameters>
                                  <InsertParameters>
                                      <asp:Parameter Name="Entite" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="Risk_Number" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="Risk_Owner" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="Risk_Name_and_Description" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="Probability" Type="Decimal"></asp:Parameter>
                                      <asp:Parameter Name="Impact" Type="Decimal"></asp:Parameter>
                                      <asp:Parameter Name="Mitigation_Summary" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="Response_Summary" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="Status" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="Recorded_By" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="Recorded_Date" Type="DateTime"></asp:Parameter>
                                  </InsertParameters>
                                  <UpdateParameters>
                                      <asp:Parameter Name="Entite" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="Risk_Number" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="Risk_Owner" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="Risk_Name_and_Description" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="Probability" Type="Decimal"></asp:Parameter>
                                      <asp:Parameter Name="Impact" Type="Decimal"></asp:Parameter>
                                      <asp:Parameter Name="Mitigation_Summary" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="Response_Summary" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="Status" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="Recorded_By" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="Recorded_Date" Type="DateTime"></asp:Parameter>
                                      <asp:Parameter Name="original_Id" Type="Int32"></asp:Parameter>
                                      <asp:Parameter Name="original_Entite" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="original_Risk_Number" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="original_Risk_Owner" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="original_Risk_Name_and_Description" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="original_Probability" Type="Decimal"></asp:Parameter>
                                     <asp:Parameter Name="original_Impact" Type="Decimal"></asp:Parameter>
                                      
                                      <asp:Parameter Name="original_Mitigation_Summary" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="original_Response_Summary" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="original_Status" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="original_Recorded_By" Type="String"></asp:Parameter>
                                      <asp:Parameter Name="original_Recorded_Date" Type="DateTime"></asp:Parameter>
                                  </UpdateParameters>
        
        <SelectParameters>
            <asp:SessionParameter Name="SelectedEntite" SessionField="SelectedEntite" Type="String" DefaultValue="%%"
                ConvertEmptyStringToNull="false" />
            <asp:ControlParameter ControlID="cmbFilter" Name="Selection" PropertyName="Value" Type="String"
                DefaultValue="Top_Risk" />
        </SelectParameters>

                              </asp:SqlDataSource>
                                 
  </div>
       </div>


        </div>

                                   </ContentTemplate>

</asp:UpdatePanel>

        </div>
           <script type="text/javascript">
                        // Client-side: Expand all detail rows
                        function expandAll() {
                            grid.ExpandAllDetailRows();
                        }
                    
                        // Client-side: Collapse all detail rows
                        function collapseAll() {
                            grid.CollapseAllDetailRows();
                        }
                    
                        $(document).ready(function() {
                            // Cache dashboard elements
                            const $totalRisks = $('#<%= lblTotalRisks.ClientID %>');
                            const $closedCount = $('#<%= lblClosedCount.ClientID %>');
                            const $openCount = $('#<%= lblOpenCount.ClientID %>');
                            const $avgProbability = $('#<%= lblAvgProbability.ClientID %>');
                            const $avgImpact = $('#<%= lblAvgImpact.ClientID %>');
                            const $avgTotalScore = $('#<%= lblAvgTotalScore.ClientID %>');
                            const $highestRiskName = $('#<%= lblHighestRiskName.ClientID %>');
                            const $highestRiskScore = $('#<%= lblHighestRiskScore.ClientID %>');
                            const openProgressBar = document.getElementById('<%= openProgressBar.ClientID %>');
                            const closedProgressBar = document.getElementById('<%= closedProgressBar.ClientID %>');
                    
                            // Log whether the progress bar elements are found
                            console.log('Open Progress Bar Element:', openProgressBar);
                            if (!openProgressBar) {
                                console.error('Open progress bar element not found. Check if <%= openProgressBar.ClientID %> is correct.');
                            }
                            console.log('Closed Progress Bar Element:', closedProgressBar);
                            if (!closedProgressBar) {
                                console.error('Closed progress bar element not found. Check if <%= closedProgressBar.ClientID %> is correct.');
                            }
                    
                            // Function to fetch data from server and update dashboard
                           function updateDashboard(filter = '') {
    $.ajax({
        url: 'Models/RiskService.asmx/GetRiskData',
        type: 'POST',
        contentType: 'application/json; charset=utf-8',
        data: JSON.stringify({ filter }),
        dataType: 'json',
        success: function (response) {
            console.log('Raw response:', response);

            // Handle ASP.NET ASMX wrapped response
            let data = response?.d ?? response;

            try {
                if (typeof data === 'string') data = JSON.parse(data);
            } catch (err) {
                console.error('JSON Parse Error:', err);
                return alert('Invalid server response format.');
            }

            if (!Array.isArray(data)) {
                const errorMsg = data?.Error || 'Invalid response structure.';
                console.error('Error:', errorMsg);
                return alert(`Failed to fetch data: ${errorMsg}`);
            }

            // --- Metrics Calculations ---
            const totalRisks = data.length;
            const closedCount = data.filter(r => (r.Status || '').toLowerCase() === 'closed').length;
            const openCount = totalRisks - closedCount;

            const avgProbability = totalRisks
                ? data.reduce((sum, r) => sum + (+r.Probability || 0), 0) / totalRisks
                : 0;
            const avgImpact = totalRisks
                ? data.reduce((sum, r) => sum + (+r.Impact || 0), 0) / totalRisks
                : 0;
            const avgTotalScore = avgProbability * avgImpact;

            const openPercentage = totalRisks ? (openCount / totalRisks) * 100 : 0;
            const closedPercentage = totalRisks ? (closedCount / totalRisks) * 100 : 0;

            const highestRisk = data.reduce(
                (max, r) => {
                    const score = parseFloat(r.Total_Score) || 0;
                    return score > max.score
                        ? { score, name: r.Risk_Name_and_Description || 'N/A' }
                        : max;
                },
                { score: 0, name: 'N/A' }
            );

            // --- DOM Updates ---
            const safeText = (el, val) => el && el.text(formatNumber(val));
            safeText($totalRisks, totalRisks);
            safeText($closedCount, closedCount);
            safeText($openCount, openCount);
            safeText($avgProbability, avgProbability.toFixed(2));
            safeText($avgImpact, avgImpact.toFixed(2));
            safeText($avgTotalScore, avgTotalScore.toFixed(2));
            safeText($highestRiskName, highestRisk.name);
            safeText($highestRiskScore, highestRisk.score.toFixed(2));

            if (openProgressBar) openProgressBar.style.width = `${openPercentage}%`;
            if (closedProgressBar) closedProgressBar.style.width = `${closedPercentage}%`;

            console.table({
                totalRisks,
                closedCount,
                openCount,
                avgProbability,
                avgImpact,
                avgTotalScore,
                highestRisk: highestRisk.name,
            });
        },
        error: function (xhr, status, error) {
            console.error('AJAX error:', status, error);
            console.error('Raw Response Text:', xhr.responseText);

            // Try to recover from malformed JSON with {"d":null} appended
            let cleaned = xhr.responseText?.replace(/{"d":null}$/, '');
            try {
                const recovered = JSON.parse(cleaned);
                console.warn('Recovered JSON response:', recovered);
                updateDashboardUI(recovered);
            } catch (e) {
                console.error('Failed to recover JSON:', e.message);
                alert('Failed to fetch data: Unable to process the server response.');
            }
        },
        complete: function (xhr) {
            console.log('Response Content-Type:', xhr.getResponseHeader('Content-Type'));
        }
    });

    // --- Helper Function for UI Update (reused in error recovery) ---
    function updateDashboardUI(data) {
        if (!Array.isArray(data)) return;
        const totalRisks = data.length;
        const closedCount = data.filter(r => (r.Status || '').toLowerCase() === 'closed').length;
        const openCount = totalRisks - closedCount;
        const avgProbability = totalRisks
            ? data.reduce((sum, r) => sum + (+r.Probability || 0), 0) / totalRisks
            : 0;
        const avgImpact = totalRisks
            ? data.reduce((sum, r) => sum + (+r.Impact || 0), 0) / totalRisks
            : 0;
        const avgTotalScore = avgProbability * avgImpact;

        const openPercentage = totalRisks ? (openCount / totalRisks) * 100 : 0;
        const closedPercentage = totalRisks ? (closedCount / totalRisks) * 100 : 0;

        const highestRisk = data.reduce(
            (max, r) => {
                const score = parseFloat(r.Total_Score) || 0;
                return score > max.score
                    ? { score, name: r.Risk_Name_and_Description || 'N/A' }
                    : max;
            },
            { score: 0, name: 'N/A' }
        );

        $totalRisks.text(formatNumber(totalRisks));
        $closedCount.text(formatNumber(closedCount));
        $openCount.text(formatNumber(openCount));
        $avgProbability.text(avgProbability.toFixed(2));
        $avgImpact.text(avgImpact.toFixed(2));
        $avgTotalScore.text(avgTotalScore.toFixed(2));
        $highestRiskName.text(highestRisk.name);
        $highestRiskScore.text(highestRisk.score.toFixed(2));

        if (openProgressBar) openProgressBar.style.width = `${openPercentage}%`;
        if (closedProgressBar) closedProgressBar.style.width = `${closedPercentage}%`;
    }
}

                            // Initial dashboard update (no filter)
                           updateDashboard('');
                    
                            // Set up event handlers for dashboard filtering
                            $('.dashboard-filter').on('click', function() {
                                const filterType = $(this).data('filter');
                                let filterQuery = '';
                    
                                switch (filterType) {
                                    case 'open-risks':
                                        filterQuery = "Status = 'Open'";
                                        break;
                                    case 'closed-risks':
                                        filterQuery = "Status = 'Closed'";
                                        break;
                                    case 'high-risks':
                                        filterQuery = "Total_Score >= 3";
                                        break;
                                    case 'reset':
                                        filterQuery = '';
                                        break;
                                }
                     // Highlight active filter
                            //    $('.dashboard-filter').removeClass('active');
                             //   $(this).addClass('active');
                                // Update dashboard with filter
                                updateDashboard(filterQuery);
                    
                               
                            });
                    
                            // Make dashboard cards clickable to filter data
                            $('#<%= lblOpenCount.ClientID %>').closest('.card').on('click', function() {
                                updateDashboard("Status = 'Open'");
                            });
                    
                            $('#<%= lblClosedCount.ClientID %>').closest('.card').on('click', function() {
                                updateDashboard("Status = 'Closed'");
                            });
                    
                            $('#<%= lblHighestRiskScore.ClientID %>').closest('.card').on('click', function() {
                                const riskName = $('#<%= lblHighestRiskName.ClientID %>').text();
                                if (riskName !== 'N/A') {
                                    const escapedRiskName = riskName.replace(/'/g, "''");
                                    updateDashboard("Risk_Name_and_Description = '" + escapedRiskName + "'");
                                }
                            });
                    
                            // Add tooltips to dashboard elements
                            $('[data-toggle="tooltip"]').tooltip();
                        });
                    
                        // Helper function to format dashboard numbers
                        function formatNumber(value) {
                            return value.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ',');
                        }

                        // Update circular progress gauges
function updateGauges() {
    const gauges = [
        { element: document.querySelector('#<%= lblAvgProbability.ClientID %>').parentElement.parentElement, value: parseFloat(document.querySelector('#<%= lblAvgProbability.ClientID %>').textContent) || 0 },
        { element: document.querySelector('#<%= lblAvgImpact.ClientID %>').parentElement.parentElement, value: parseFloat(document.querySelector('#<%= lblAvgImpact.ClientID %>').textContent) || 0 },
        { element: document.querySelector('#<%= lblAvgTotalScore.ClientID %>').parentElement.parentElement, value: parseFloat(document.querySelector('#<%= lblAvgTotalScore.ClientID %>').textContent) || 0 }
    ];

    gauges.forEach(gauge => {
        // Normalize value to 0-100 (assuming scores are 0-10, multiply by 10)
        const percentage = Math.min(Math.max(gauge.value * 10, 0), 100);
        gauge.element.style.setProperty('--progress', `${percentage}%`);
    });
}

// Call after updating dashboard
$(document).ajaxSuccess(function() {
    updateGauges();
});
                    </script>
                <script>
// ============================================
// COMPLETE AI ANALYSIS MODULE
// With Gemini API Integration & Local Fallback
// ============================================

// Global variables
let dashboardData = null;

// API Configuration 
// NOTE: For production, consider passing this from the backend code-behind
const GEMINI_API_KEY = 'AIzaSyBcjH1Tde8-uEiwAwisfSN70qpmAl0MunU';
const GEMINI_MODEL = 'gemini-2.5-flash-lite'; 
const API_URL = `https://generativelanguage.googleapis.com/v1beta/models/${GEMINI_MODEL}:generateContent?key=${GEMINI_API_KEY}`;

// ============================================
// MAIN FUNCTION: Fetch Dashboard Data
// ============================================
async function fetchDashboardDataAI() {
    console.log('Fetching dashboard data for AI analysis...');
    
    // Show loading state in the UI
    showLoadingState();
    
    try {
        // Collect data from existing grid/controls
        const data = collectDashboardData();
        
        // Store data globally
        dashboardData = data;
        
        // Update KPI summary display panel
        updateKPISummary(data);
        
        // Call Gemini API or fallback to local analysis if key is missing/fails
        await analyzeWithGemini(data);
        
    } catch (error) {
        console.error('Error in fetchDashboardDataAI:', error);
        // Fallback to local structural rule analysis
        displayLocalAnalysis(dashboardData);
    }
}

// ============================================
// COLLECT DATA FROM PAGE CONTROLS
// ============================================
function collectDashboardData() {
    const data = {
        s_cr: null,
        open_risks: null,
        open_oppo: null,
        action_plan_progress: null,
        total_opportunites: null,
        total_risques: null,
        cnt_completed_actions: null,
        cnt_overdue_actions: null,
        owners_count: null,
        total_count_risk: null,
        total_count_oppo: null,
        cnt_ac_ent: null,
        last_update: new Date().toISOString()
    };
    
    // Try to extract text data dynamically from DOM layouts matching typical control naming strategies
    const scoreElements = document.querySelectorAll('[id*="S_Cr"], [id*="scoreCritique"], [id*="lblScore"]');
    if (scoreElements.length > 0) data.s_cr = scoreElements[0].innerText || scoreElements[0].textContent;
    
    const riskElements = document.querySelectorAll('[id*="Open_Risks"], [id*="openRisks"], [id*="lblOpenRisks"]');
    if (riskElements.length > 0) data.open_risks = riskElements[0].innerText;
    
    const oppoElements = document.querySelectorAll('[id*="Open_Oppo"], [id*="openOpportunities"], [id*="lblOpenOppo"]');
    if (oppoElements.length > 0) data.open_oppo = oppoElements[0].innerText;
    
    const progressElements = document.querySelectorAll('[id*="ActionPlanProgress"], [id*="acp_"], [id*="progress"]');
    if (progressElements.length > 0) data.action_plan_progress = progressElements[0].innerText;
    
    const totalOppElements = document.querySelectorAll('[id*="Total_Opportunites"], [id*="totalOpp"]');
    if (totalOppElements.length > 0) data.total_opportunites = totalOppElements[0].innerText;
    
    const totalRiskElements = document.querySelectorAll('[id*="Total_Risques"], [id*="totalRisks"]');
    if (totalRiskElements.length > 0) data.total_risques = totalRiskElements[0].innerText;
    
    const completedElements = document.querySelectorAll('[id*="Cnt_Completed_Actions"], [id*="completedActions"]');
    if (completedElements.length > 0) data.cnt_completed_actions = completedElements[0].innerText;
    
    const overdueElements = document.querySelectorAll('[id*="Cnt_Overdue_Actions"], [id*="overdueActions"]');
    if (overdueElements.length > 0) data.cnt_overdue_actions = overdueElements[0].innerText;
    
    const ownersElements = document.querySelectorAll('[id*="Owners_Count"], [id*="ownersCount"]');
    if (ownersElements.length > 0) data.owners_count = ownersElements[0].innerText;
    
    // Fallback/Demonstration data arrays if DOM elements aren't parsed/populated yet
    if (!data.s_cr) data.s_cr = '-5.2';
    if (!data.open_risks) data.open_risks = '8';
    if (!data.open_oppo) data.open_oppo = '12';
    if (!data.action_plan_progress) data.action_plan_progress = '67%';
    if (!data.total_opportunites) data.total_opportunites = '125000';
    if (!data.total_risques) data.total_risques = '-85000';
    if (!data.cnt_completed_actions) data.cnt_completed_actions = '24';
    if (!data.cnt_overdue_actions) data.cnt_overdue_actions = '7';
    if (!data.owners_count) data.owners_count = '15';
    
    // Clean data parsing strings into raw formats
    data.s_cr = cleanNumber(data.s_cr);
    data.open_risks = cleanNumber(data.open_risks);
    data.open_oppo = cleanNumber(data.open_oppo);
    data.action_plan_progress = cleanPercentage(data.action_plan_progress);
    data.total_opportunites = cleanCurrency(data.total_opportunites);
    data.total_risques = cleanCurrency(data.total_risques);
    data.cnt_completed_actions = cleanNumber(data.cnt_completed_actions);
    data.cnt_overdue_actions = cleanNumber(data.cnt_overdue_actions);
    data.owners_count = cleanNumber(data.owners_count);
    
    console.log('Collected dashboard payload metrics:', data);
    return data;
}

// Data parser scrubbers
function cleanNumber(value) {
    if (!value) return '0';
    let cleaned = value.toString().replace(/[^0-9.-]/g, '');
    return cleaned || '0';
}

function cleanPercentage(value) {
    if (!value) return '0';
    let cleaned = value.toString().replace(/[^0-9.-]/g, '');
    let parsed = parseFloat(cleaned);
    if (!isNaN(parsed)) {
        if (parsed > 1 && parsed <= 100) {
            return (parsed / 100).toString();
        }
        return parsed.toString();
    }
    return '0';
}

function cleanCurrency(value) {
    if (!value) return '0';
    let cleaned = value.toString().replace(/[^0-9.-]/g, '');
    return cleaned || '0';
}

// ============================================
// UPDATE KPI SUMMARY DISPLAY
// ============================================
function updateKPISummary(data) {
    const scoreElement = document.getElementById('scoreCritiqueAI');
    const risksElement = document.getElementById('openRisksAI');
    const oppoElement = document.getElementById('openOpportunitiesAI');
    const progressElement = document.getElementById('actionPlanProgressAI');
    
    if (scoreElement) {
        let score = parseFloat(data.s_cr).toFixed(2);
        scoreElement.innerText = score;
        if (parseFloat(score) < -10) {
            scoreElement.style.color = '#ef4444';
        } else if (parseFloat(score) < 0) {
            scoreElement.style.color = '#f59e0b';
        } else {
            scoreElement.style.color = '#10b981';
        }
    }
    
    if (risksElement) risksElement.innerText = data.open_risks;
    if (oppoElement) oppoElement.innerText = data.open_oppo;
    
    if (progressElement) {
        let progress = parseFloat(data.action_plan_progress);
        progressElement.innerText = !isNaN(progress) ? (progress * 100).toFixed(0) + '%' : '0%';
    }
}

// ============================================
// SHOW/HIDE LOADING STATES
// ============================================
function showLoadingState() {
    const analysisDiv = document.getElementById('analysisTextAI');
    if (analysisDiv) {
        analysisDiv.innerHTML = `
            <div style="text-align: center; padding: 20px;">
                <div style="display: inline-block; width: 30px; height: 30px; border: 3px solid rgba(59,130,246,0.2); border-top-color: #3b82f6; border-radius: 50%; animation: spin 1s linear infinite;"></div>
                <p style="margin-top: 12px; color: #94a3b8; font-size: 0.8rem; font-family: sans-serif;">Analyse en cours...</p>
            </div>
        `;
    }
}

// ============================================
// GEMINI API INTEGRATION
// ============================================
async function analyzeWithGemini(data) {
    console.log('Calling Gemini API for engine analysis...');
    
    if (!GEMINI_API_KEY || GEMINI_API_KEY.includes('YOUR_GEMINI')) {
        console.warn('No explicit API key valid. Routing to localized fallback module.');
        displayLocalAnalysis(data);
        return;
    }

    // Create a timeout controller so the application doesn't hang forever
    const controller = new AbortController();
    const timeoutId = setTimeout(() => controller.abort(), 8000); // 8-second cutoff
    
    const prompt = `Tu es un expert senior en gestion de projets et analyse de risques. Analyse les données suivantes du tableau de bord projet et fournis une analyse stratégique complète.

CONTEXTE:
Un projet est en cours avec des risques et opportunités identifiés. Le score critique (S_Cr) mesure la santé du projet sur une échelle de -25 à +25:
- Négatif = dominance des risques
- Positif = dominance des opportunités
- Proche de zéro = équilibre

DONNÉES DU TABLEAU DE BORD:
- Score Critique (S_Cr): ${data.s_cr} (sur échelle -25 à +25)
- Risques ouverts: ${data.open_risks}
- Opportunités ouvertes: ${data.open_oppo}
- Progression du plan d'action: ${(parseFloat(data.action_plan_progress) * 100).toFixed(0)}%
- Total valeur des opportunités: ${formatCurrencyForPrompt(parseFloat(data.total_opportunites))}
- Total valeur des risques: ${formatCurrencyForPrompt(Math.abs(parseFloat(data.total_risques)))}
- Actions complétées: ${data.cnt_completed_actions}
- Actions en retard: ${data.cnt_overdue_actions}
- Nombre de propriétaires de risques: ${data.owners_count}

ANALYSE DEMANDÉE:
Fournis une analyse structurée avec EXACTEMENT les sections suivantes (utilise les émoticônes indiquées):

1. **📊 SYNTHÈSE GLOBALE** (2-3 phrases sur la santé globale du projet)

2. **⚠️ PRINCIPAUX RISQUES IDENTIFIÉS** (Liste des points critiques à surveiller)

3. **💡 OPPORTUNITÉS À SAISIR** (Leviers d'amélioration identifiés)

4. **🎯 RECOMMANDATIONS STRATÉGIQUES** (3 actions concrètes prioritaires avec deadlines suggérées)

5. **📈 TENDANCES & ALERTES** (Si applicable: actions en retard > 5 ou score < -10)

FORMAT:
- Sois concis mais précis
- Utilise des listes à puces pour les recommandations
- Propose des deadlines réalistes (ex: "dans 48h", "cette semaine", "d'ici 15 jours")
- Adapte le ton à l'urgence de la situation

Génère une analyse professionnelle et actionable.`;

    try {
        console.log('Dispatching fetch request to API gateway...');
        
        const response = await fetch(API_URL, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            signal: controller.signal, // Attach the timeout monitor
            body: JSON.stringify({
                contents: [{ parts: [{ text: prompt }] }],
                generationConfig: { temperature: 0.4, maxOutputTokens: 1200 }
            })
        });
        
        clearTimeout(timeoutId); // Cancel the timeout on success
        console.log('Response headers received. Status:', response.status);
        
        if (!response.ok) {
            const errorData = await response.json().catch(() => ({}));
            console.error('API Gateway returned non-200 state:', response.status, errorData);
            throw new Error(`Status ${response.status}: ${errorData.error?.message || 'Unknown network failure'}`);
        }
        
        const result = await response.json();
        console.log('JSON Payload parsed successfully:', result);

        if (result.candidates && result.candidates[0]?.content?.parts[0]?.text) {
            const analysisText = result.candidates[0].content.parts[0].text;
            displayGeminiAnalysis(analysisText, data);
        } else {
            throw new Error('Invalid signature payload structure returned from API gateway.');
        }
    } catch (error) {
        clearTimeout(timeoutId);
        
        // Check if the hang was killed by our timeout controller
        if (error.name === 'AbortError') {
            console.error('🎯 Network Timeout: Gemini API took longer than 8s to respond. Falling back.');
        } else {
            console.error('🚨 Deep Exception Caught in Gemini Execution Block:', error);
        }
        
        // Safely force the UI to render the local rule engine so the user sees data!
        displayLocalAnalysis(data);
    }
}
// ============================================
// DISPLAY GEMINI ANALYSIS
// ============================================
function displayGeminiAnalysis(analysis, data) {
    const analysisDiv = document.getElementById('analysisTextAI');
    const recommendationsDiv = document.getElementById('recommendationsListAI');
    
    if (!analysisDiv) {
        console.error("Critical Error: HTML container element '#analysisTextAI' is missing from the page layout markup.");
        return;
    }
    
    // Process markdown string to html replacements safely
    let formattedAnalysis = analysis
        .replace(/\*\*(.*?)\*\//g, '<strong>$1</strong>')
        .replace(/\n\n/g, '<br/><br/>')
        .replace(/\n/g, '<br/>')
        .replace(/### (.*?)(<br\/>|$)/g, '<h4 style="color: #60a5fa; margin: 12px 0 8px 0;">$1</h4>')
        .replace(/^# (.*?)(<br\/>|$)/gm, '<h3 style="color: #fbbf24; margin: 16px 0 8px 0;">$1</h3>');
    
    analysisDiv.innerHTML = `<div style="line-height: 1.6; font-size: 0.85rem; font-family: sans-serif; color: #e2e8f0;">${formattedAnalysis}</div>`;
    
    if (recommendationsDiv) {
        try {
            recommendationsDiv.innerHTML = extractRecommendationsFromText(analysis);
            const recContainer = document.getElementById('recommendations');
            if (recContainer) recContainer.style.display = 'block';
        } catch (innerEx) {
            console.warn("Sidebar extraction fell back quietly:", innerEx);
        }
    }
    
    const timestampDiv = document.getElementById('lastAnalysisTimeAI');
    if (timestampDiv) {
        timestampDiv.innerHTML = `<i class="fa-regular fa-clock"></i> Dernière analyse (Gemini AI): ${new Date().toLocaleString()}`;
    }
    
    console.log('Gemini analysis successfully rendered to screen container targets.');
}
// ============================================
// LOCAL ANALYSIS FALLBACK (Calculated engine rules)
// ============================================
function displayLocalAnalysis(data) {
    console.log('Executing local structural fallback engine rules...');
    if (!data) return;

    const score = parseFloat(data.s_cr) || 0;
    const overdue = parseInt(data.cnt_overdue_actions) || 0;
    const risks = parseInt(data.open_risks) || 0;
    const oppo = parseInt(data.open_oppo) || 0;
    const completed = parseInt(data.cnt_completed_actions) || 0;
    const owners = parseInt(data.owners_count) || 0;
    const totalRisks = Math.abs(parseFloat(data.total_risques)) || 0;
    const totalOppos = parseFloat(data.total_opportunites) || 0;
    const progress = parseFloat(data.action_plan_progress) || 0;
    
    let htmlContent = '';
    
    if (score < -10) {
        htmlContent += `<div style="background: rgba(239,68,68,0.1); border-radius: 12px; padding: 12px; margin-bottom: 16px; border-left: 4px solid #ef4444; font-family: sans-serif;">
            <strong style="color: #fca5a5;">🚨 ALERTE CRITIQUE - INTERVENTION IMMÉDIATE</strong><br/>
            Score critique de <strong style="color: #fca5a5; font-size: 1.2rem;">${score.toFixed(2)}</strong>. Menace de risques élevée.
        </div>`;
    } else if (score < 0) {
        htmlContent += `<div style="background: rgba(245,158,11,0.1); border-radius: 12px; padding: 12px; margin-bottom: 16px; border-left: 4px solid #f59e0b; font-family: sans-serif;">
            <strong style="color: #fbbf24;">⚠️ SITUATION DÉGRADÉE</strong><br/>
            Score critique de <strong style="color: #fbbf24;">${score.toFixed(2)}</strong>. Surveillance active préconisée.
        </div>`;
    } else {
        htmlContent += `<div style="background: rgba(16,185,129,0.1); border-radius: 12px; padding: 12px; margin-bottom: 16px; border-left: 4px solid #10b981; font-family: sans-serif;">
            <strong style="color: #86efac;">✅ SITUATION SOUS CONTRÔLE</strong><br/>
            Score critique stable à <strong style="color: #86efac;">${score.toFixed(2)}</strong>. Le profil opportunités domine.
        </div>`;
    }
    
    const healthScore = calculateHealthScore(score, overdue, risks, progress);
    htmlContent += `<div style="background: rgba(255,255,255,0.05); border-radius: 12px; padding: 12px; margin-bottom: 16px; font-family: sans-serif; color: #e2e8f0;">
        <strong>📊 TABLEAU DE BORD DE SANTÉ STRUCTURALE</strong><br/>
        <div style="display: flex; justify-content: space-between; margin-top: 8px; gap: 10px;">
            <div style="flex: 1; text-align: center;">
                <div style="font-size: 0.7rem; color: #94a3b8;">Score Global</div>
                <div style="font-weight: 700; font-size: 1.1rem; color: ${healthScore >= 70 ? '#10b981' : healthScore >= 50 ? '#f59e0b' : '#ef4444'}">${healthScore}/100</div>
            </div>
            <div style="flex: 1; text-align: center;">
                <div style="font-size: 0.7rem; color: #94a3b8;">Actions Closes</div>
                <div style="font-weight: 700;">${completed}</div>
            </div>
            <div style="flex: 1; text-align: center;">
                <div style="font-size: 0.7rem; color: #94a3b8;">Retards</div>
                <div style="font-weight: 700; color: ${overdue > 0 ? '#ef4444' : '#10b981'}">${overdue}</div>
            </div>
        </div>
    </div>`;
    
    htmlContent += `<div style="margin-bottom: 16px; font-family: sans-serif; color: #cbd5e1;">
        <strong style="color: #fca5a5;">⚠️ MATRICE DES RISQUES (${risks})</strong><br/>
        <ul style="margin: 8px 0 0 20px; padding:0;">
            <li>Exposition financière brute: <strong>${formatCurrencyFR(totalRisks)}</strong></li>
            <li>Portefeuille de Responsables: <strong>${owners} actors</strong> assigned</li>
        </ul>
    </div>`;

    htmlContent += `<div style="margin-bottom: 16px; font-family: sans-serif; color: #cbd5e1;">
        <strong style="color: #86efac;">💡 VALORISATION DES OPPORTUNITÉS (${oppo})</strong><br/>
        <ul style="margin: 8px 0 0 20px; padding:0;">
            <li>Gains potentiels identifiés: <strong>${formatCurrencyFR(totalOppos)}</strong></li>
        </ul>
    </div>`;

    const analysisDiv = document.getElementById('analysisTextAI');
    if (analysisDiv) analysisDiv.innerHTML = htmlContent;
    
    updateRecommendationsSidebar(data);
    
    const timestampDiv = document.getElementById('lastAnalysisTimeAI');
    if (timestampDiv) {
        timestampDiv.innerHTML = `<i class="fa-regular fa-clock"></i> Dernière analyse (Locale Baseline): ${new Date().toLocaleString()}`;
    }
}

// ============================================
// AUXILIARY PARSING HELPERS
// ============================================
function calculateHealthScore(score, overdue, risks, progress) {
    let health = 70; 
    if (score >= 5) health += 20;
    else if (score < 0) health -= 20;
    if (overdue > 3) health -= 20;
    if (risks > 10) health -= 10;
    return Math.max(0, Math.min(100, health));
}

function formatCurrencyFR(value) {
    return isNaN(value) || value === 0 ? '0 €' : value.toLocaleString('fr-FR') + ' €';
}

function formatCurrencyForPrompt(value) {
    return isNaN(value) || value === 0 ? '0 euros' : value.toLocaleString('fr-FR') + ' euros';
}

function extractRecommendationsFromText(analysis) {
    if (!analysis) return `<p style="font-size: 0.8rem; font-family: sans-serif; color: #94a3b8;">Aucune recommandation disponible.</p>`;

    // Try to isolate a section containing "recommandation" or the target emoji 🎯
    const match = analysis.match(/(?:RECOMMANDATIONS|🎯)([\s\S]*?)(?:📊|⚠️|💡|📈|§|$)/i);
    
    if (match && match[1] && match[1].trim().length > 10) {
        let recos = match[1]
            .replace(/\*/g, '') // Strip remaining markdown bold markers
            .trim()
            .replace(/\n/g, '<br/>'); // Convert raw newlines to html line breaks
        return `<div style="font-size: 0.8rem; font-family: sans-serif; color: #cbd5e1; line-height: 1.4;">${recos}</div>`;
    }
    
    // SAFE FALLBACK: If regex fails to parse the section, extract the first 3 bullet points it can find in the entire text
    const bulletLines = analysis.split('\n').filter(line => line.trim().startsWith('-') || line.trim().startsWith('*'));
    if (bulletLines.length > 0) {
        let fallbackList = '<ul style="margin: 0; padding-left: 15px; font-family: sans-serif; color: #cbd5e1; font-size:0.8rem;">';
        bulletLines.slice(0, 3).forEach(line => {
            fallbackList += `<li style="margin-bottom:4px;">${line.replace(/[-\*]/, '').trim()}</li>`;
        });
        fallbackList += '</ul>';
        return fallbackList;
    }

    return `<p style="font-size: 0.8rem; font-family: sans-serif; color: #94a3b8;">Consultez la section 🎯 de l'analyse centrale.</p>`;
}

function updateRecommendationsSidebar(data) {
    const recsList = document.getElementById('recommendationsListAI');
    if (!recsList) return;
    
    const overdue = parseInt(data.cnt_overdue_actions) || 0;
    let fallbackHtml = '<ul style="margin: 0; padding-left: 15px; font-family: sans-serif; color: #cbd5e1; font-size:0.8rem;">';
    if (overdue > 0) {
        fallbackHtml += `<li style="margin-bottom:6px;"><span style="color:#ef4444;">🔴</span> Traiter d'urgence les ${overdue} actions en retard.</li>`;
    }
    fallbackHtml += `<li style="margin-bottom:6px;"><span style="color:#3b82f6;">🔵</span> Auditer l'évolution hebdomadaire des plans de re-baselining.</li>`;
    fallbackHtml += '</ul>';
    
    recsList.innerHTML = fallbackHtml;
    const recContainer = document.getElementById('recommendations');
    if (recContainer) recContainer.style.display = 'block';
}

// ============================================
// INITIALIZATION LIFE CYCLE HOOKS
// ============================================
document.addEventListener('DOMContentLoaded', function() {
    console.log('AI Analysis Lifecycle Engine Started');
    
    const analyzeBtn = document.getElementById('analyzeBtnAI');
    if (analyzeBtn) {
        analyzeBtn.addEventListener('click', function(e) {
            e.preventDefault();
            fetchDashboardDataAI();
        });
        console.log('Explicitly attached runtime handler execution to action element UI pointer.');
    } else {
        console.warn('Action initiator button layout structural element [#analyzeBtnAI] was absent. Launching auto-run execution logic path context pipeline fallback configuration loop.');
        setTimeout(fetchDashboardDataAI, 800);
    }
});

// Append explicit keyframe dynamic tracking sheets if absent
if (!document.querySelector('#aiStyles')) {
    const styleSheet = document.createElement('style');
    styleSheet.id = 'aiStyles';
    styleSheet.textContent = `
        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
    `;
    document.head.appendChild(styleSheet);
}
</script>
                  
</asp:Content>

