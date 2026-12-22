<%@ Page Title="Projects KPI DATA" Language="C#" MasterPageFile="~/dpm_master_.Master" AutoEventWireup="true" CodeBehind="dpm_kpi_pmbok.aspx.cs" Inherits="TIM_App.dpm_kpi_pmbok" %>
<%@ Register Assembly="DevExpress.Web.ASPxPivotGrid.v15.2, Version=15.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.ASPxPivotGrid" TagPrefix="dx" %>

<%@ Register Assembly="DevExpress.Web.v15.2, Version=15.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<%@ Import Namespace="System.Drawing" %>
<%@ Import Namespace="System.Globalization" %>
<%@ Import Namespace="System.Windows" %>
<%@ Import Namespace="System.Linq" %>
<%@ Import Namespace="System.Data" %>

<%@ Import Namespace="System.Collections" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

      <!--     Fonts and icons     -->

        <style runat="server" id="styl">
     
        </style>

        <style>
             .grid {
    border-collapse: separate;
    border-spacing: 0 10px;           /* espace entre les lignes */
}

.grid tr {
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08);
    transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
}

.grid tr:hover {
    transform: translateY(-4px) scale(1.025);
    box-shadow: 0 12px 30px rgba(0,0,0,0.15);
    background: linear-gradient(145deg, #f8fbff, #ffffff);
}

/* Pour que les boutons restent bien visibles */
.grid .grid-button {
    transition: transform 0.2s;
}

.grid tr:hover .grid-button {
    transform: scale(1.1);
}
        </style>
<!-- Define and expose pageInfo object globally -->
    <script type="text/javascript">
        // This runs when content page is fully loaded
        window.addEventListener('load', function () {

            // Define your document/page info as a real JavaScript object
            window.pageInfo = {
                title: "02",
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
    <script runat="server">

        protected void Page_Init(object sender, EventArgs e)
        {
            System.Data.SqlClient.SqlConnection con = new System.Data.SqlClient.SqlConnection(ConfigurationManager.ConnectionStrings["depdb"].ToString());

            string query = "SELECT theme FROM [DB_A65362_qcdb].[dbo].[tblUsers] where UserName = '"+Session["User"].ToString()+"' order by Id desc";



            con.Open();
            System.Data.SqlClient.SqlCommand cmdsl = new System.Data.SqlClient.SqlCommand(query, con);
            System.Data.SqlClient.SqlDataReader slvvalue = cmdsl.ExecuteReader();

            if (slvvalue.Read())
            {


                Session["theme"] = slvvalue.GetValue(0).ToString();


            }
            con.Close();
            System.Data.SqlClient.SqlConnection con1 = new System.Data.SqlClient.SqlConnection(ConfigurationManager.ConnectionStrings["depdb"].ToString());


            string query1 = "select * from [dbo].[color_codes] where background_Code = '" + Session["theme"].ToString() + "' order by Id desc";

            con1.Open();
            System.Data.SqlClient.SqlCommand cmdsl1 = new System.Data.SqlClient.SqlCommand(query1, con1);
            System.Data.SqlClient.SqlDataReader slvvalue1 = cmdsl1.ExecuteReader();
            if (slvvalue1.Read())
            {
                Session["drpthm"] = slvvalue1.GetValue(0).ToString();
                //btnthm.InnerText = Session["drpthm"].ToString();
                Session["forecolor"] = slvvalue1.GetValue(3).ToString();
                Session["font"] = slvvalue1.GetValue(6).ToString();
            }
            //string myStyle = "<style>"; //START THE STYLE
            //if (USER == 1) //construct your styles as per the user from DB
            //{
            // 64 character precision or 256-bits
            DropDownList5.SelectedIndex = Convert.ToInt16(Session["drpthm"].ToString());
            //DropDownList5.BackColor = System.Drawing.Color.slvvalue1.GetValue(1).ToString();
            Random rdm = new Random();
            string hexValue = string.Empty;
            int num;

            for (int i = 1; i < 2; i++)
            {
                num = rdm.Next(0, int.MaxValue);
                hexValue += num.ToString("X8");
            }


            Session["rnd"] = Session["theme"].ToString().Substring(0,7);
            Session["invertcol"] = invertColor( Session["theme"].ToString());
            //testlbl.InnerText = Session["forecolor"].ToString();
            int TRed =  int.Parse(Session["theme"].ToString().Substring(1, 2), System.Globalization.NumberStyles.HexNumber) ;
            int TGreen = int.Parse(Session["theme"].ToString().Substring(3, 2), System.Globalization.NumberStyles.HexNumber) ;
            int TBlue =  int.Parse(Session["theme"].ToString().Substring(5, 2), System.Globalization.NumberStyles.HexNumber) ;
            int RedValue = Convert.ToInt16(TRed);
            int GreenValue = Convert.ToInt16(TGreen);
            int BlueValue = Convert.ToInt16(TBlue);
            //Session["forecolor"] = "#FFFFFF";// (Session["theme"].ToString()).Substring(3, 4) +  Session["theme"].ToString().Substring(0, 3);
            string myStyle = ". {    background:rgb("+  RedValue+","+GreenValue+","+BlueValue+") ;";
            myStyle += "  color:rgb("+(255 - RedValue)+","+ (255 - GreenValue)+","+ (255 - BlueValue)+")"+";    font-family: "+Session["font"]+";font-size:x-large;}";
            //}
            //myStyle += "</style>"; //You can put this style in session to avoid call to DB server each time
            //put it in your page
            myStyle += " .border-gradient { border-top  : 5px solid;  border-bottom  : 0px solid;border-image-slice: 5;border-width: 4px;}";
            myStyle += ".border-gradient-purple {  border-image-source: linear-gradient(to left, transparent,transparent,  red,red,  red,red,    red,  red,red,transparent,transparent);}";
            myStyle += ".border-gradient-gold {  border-image-source: linear-gradient(to left, transparent,transparent,  gold,gold,  gold,gold,    gold,  gold,gold,transparent,transparent);}";
            myStyle += ".border-gradient-right {   border-image-source: linear-gradient(to right, rgb("+(255 - RedValue)+","+ (255 - GreenValue)+","+ (255 - BlueValue)+"),rgb("+(255 - RedValue)+","+ (255 - GreenValue)+","+ (255 - BlueValue)+"),  rgb("+(255 - RedValue)+","+ (255 - GreenValue)+","+ (255 - BlueValue)+"),);}";
            myStyle += ".border-gradient-bottom {   border-image-source: linear-gradient(to bottom, rgb("+(255 - RedValue)+","+ (255 - GreenValue)+","+ (255 - BlueValue)+"),rgb("+(255 - RedValue)+","+ (255 - GreenValue)+","+ (255 - BlueValue)+"),  rgb("+(255 - RedValue)+","+ (255 - GreenValue)+","+ (255 - BlueValue)+"),transparent,transparent);}";
            myStyle += ".border-gradient-top {   border-image-source:linear-gradient(to top,transparent, rgb(" + (255 - RedValue) + "," + (255 - GreenValue) + "," + (255 - BlueValue) + "), ";
            myStyle += "rgb(" + (255 - RedValue) + "," + (255 - GreenValue) + "," + (255 - BlueValue) + "),rgb(" + (255 - RedValue) + "," + (255 - GreenValue) + "," + (255 - BlueValue) + "), ";
            myStyle += "rgb("+(255 - RedValue)+","+ (255 - GreenValue)+","+ (255 - BlueValue)+"),transparent,transparent);}";
            myStyle += ".backgroun-gradient-top {       background-color:linear-gradient(to top, gold,gold,  gold,gold,    gold,  gold, gold,gold,transparent,transparent);}";

            myStyle += ".progress.active .progress-bar {    -webkit-transition: none !important;    transition: none !important;}";
            this.styl.InnerText = myStyle;

            //btnthm.InnerText = Color.FromArgb(RedValue, GreenValue, BlueValue).ToString();

            //LabelColor.BackColor =         Color.FromArgb(RedValue,GreenValue,BlueValue);

            //LabelExplain.BackColor =       Color.FromArgb(255 - RedValue, 255 - GreenValue, 255 - BlueValue);

            //LabelExplain.ForeColor = Color.FromArgb(RedValue, GreenValue, BlueValue);
          
            //if(Session["entsmi1"].ToString() != "%%" && !Session["entsmi1"].ToString().Contains("Processus"))
            //{
            //    DropDownList30.SelectedItem.Text = Session["entsmi1"].ToString();
            //    DropDownList30.SelectedItem.Value = Session["entsmi1"].ToString();
            //}
            //else if(Session["entsmi1"].ToString().Contains("Processus"))
            //{
            //    DropDownList30.SelectedItem.Text = "All";
            //    DropDownList30.SelectedItem.Value = "%%";
            //    DropDownList6.SelectedItem.Text = Session["entsmi1"].ToString();
            //    DropDownList6.SelectedItem.Value = Session["entsmi1"].ToString().Replace("Processus ","");
            //}

        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) {
                DateTime lastM = Convert.ToDateTime(DateTime.Today.AddMonths(-1));
                //DateTime CurY = Convert.ToDateTime(DateTime.Today.AddYears(0).ToString("dd/MM/yyyy"));
                //DateTime PrevY = Convert.ToDateTime(DateTime.Today.AddYears(-1).ToString("dd/MM/yyyy"));
                //DateTime old = Convert.ToDateTime(DateTime.Today.AddYears(-2).ToString("dd/MM/yyyy"));
                Session["mdate"] = lastM;
            }

            List<WebControl> wcs = new List<WebControl>();
            GetControlList<WebControl>(Page.Controls, wcs);
            foreach (WebControl childControl in wcs)
            {
                if (childControl.CssClass.Contains("btn"))
                {
                    childControl.Font.Size = 16;

                }
            }




            //for (int i = 0; i < DropDownList30.Items.Count; i++)
            //{

            //    if (DropDownList30.Items[i].Selected)
            //    {

            //        Session["Ent2"] += DropDownList30.Items[i].Text + ",";

            //    }

            //}
            // for (int i = 0; i < DropDownList6.Items.Count; i++)
            //{

            //    if (DropDownList6.Items[i].Selected)
            //    {

            //        DropDownList30.Items[i].Text = ;

            //    }

            //}
            //testlbl.InnerText = DropDownList30.SelectedValue.ToString();


            for (int i = 0; i < DropDownList5.Items.Count; i++)
            {
                DropDownList5.Items[i].Attributes.Add("style",  "background-color: " +  DropDownList5.Items[i].Value+ " !important;");

            }

            string usr = Session["User"].ToString();

            string ents = Session["entsmi1"].ToString();
            string entsg = ents.Substring(1);

            //Session["Ent"] = DropDownList30.SelectedValue;
            //Session["rcrdm"] = "%%";
            //Session["entsmi"] = "%%";
            //Session["proc"] = DropDownList6.SelectedItem.Text;


            if (usr == "dqhse" || usr == "BOUTEMINE Sabrina")
            {
                //DropDownList6.SelectedItem.Text = Session["entsmi1"].ToString();

                Session["Ent"] = "%%";// DropDownList30.SelectedValue;// DropDownList30.SelectedValue;
                Session["rcrdm"] = "%%";
                Session["entsmi"] = "%%";// DropDownList30.SelectedValue;

                Session["proc"] = DropDownList6.SelectedValue.Replace("Processus: ","");//DropDownList6.SelectedItem.Text;
                DropDownList6.Enabled = true;
                res_rep.Visible = true;
            }
            else if (!Session["entsmi1"].ToString().Contains("Projet") && !Session["entsmi1"].ToString().Contains("UO"))
            {

                DropDownList6.SelectedItem.Text = Session["entsmi1"].ToString();

                Session["Ent"] = DropDownList30.SelectedValue;// DropDownList30.SelectedValue;
                Session["rcrdm"] = "%%";
                Session["entsmi"] = DropDownList30.SelectedValue;

                Session["proc"] = DropDownList6.SelectedItem.Text;
                DropDownList6.Enabled = false;


            }
            //else if (Session["entsmi1"].ToString() == "%%" )
            //{

            //    //else {
            //    //    Session["Ent"] = DropDownList30.SelectedValue;
            //    //    Session["rcrdm"] = "%%";
            //    //    Session["entsmi"] = "%%";
            //    //    Session["proc"] = "%%";// DropDownList6.SelectedValue.Replace("Processus: ","");
            //    //}

            //}
            else if (Session["entsmi1"].ToString().StartsWith("UO"))
            {
                Session["Ent"] = DropDownList30.SelectedValue;
                Session["rcrdm"] = Session["User"].ToString();
                Session["entsmi"] = DropDownList30.SelectedValue;
                Session["proc"] = DropDownList6.SelectedValue.Replace("Processus: ", "");
                DropDownList30.Visible = true;

            }
            else if (Session["entsmi1"].ToString().StartsWith("Proj"))
            {
                Session["Ent"] = Session["entsmi1"].ToString();
                Session["rcrdm"] = Session["User"].ToString();
                Session["entsmi"] = Session["entsmi1"].ToString();
                Session["proc"] = DropDownList6.SelectedValue.Replace("Processus: ", "");
                DropDownList30.SelectedItem.Text = Session["entsmi1"].ToString();
                DropDownList30.SelectedValue = Session["entsmi1"].ToString();
                DropDownList30.Enabled = false;
                ASPxGridView1.ExpandAll();
            }

            else
            {

                Session["Ent"] = "%%";// Session["entsmi1"].ToString();
                Session["rcrdm"] = "%%";// Session["User"].ToString();
                Session["entsmi"] = "%%";// Session["entsmi1"].ToString();
                Session["proc"] = Session["entsmi1"].ToString().Replace("Processus: ", "");
                //DropDownList30.SelectedItem.Text = Session["entsmi1"].ToString();
                //DropDownList30.SelectedValue = Session["entsmi1"].ToString();
                //DropDownList30.Enabled = false;
                //ASPxGridView1.ExpandAll();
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
protected void GridViewKPI_RowUpdated(object sender, GridViewUpdatedEventArgs e)
{
    if (e.Exception == null)
        ShowMessage("Modification enregistrée avec succès", true);
    else
        ShowMessage("Erreur lors de la modification : " + e.Exception.Message, false);
}

protected void GridViewKPI_RowDeleted(object sender, GridViewDeletedEventArgs e)
{
    if (e.Exception == null)
        ShowMessage("Objectif supprimé avec succès", true);
    else
        ShowMessage("Erreur lors de la suppression", false);
}

protected void btnAddNew_Click(object sender, EventArgs e)
{
    try
    {
        SqlDataSourceKPI.InsertParameters["CodeObjectif"].DefaultValue      = txtNewCode.Text.Trim();
        SqlDataSourceKPI.InsertParameters["ObjectifPrincipal"].DefaultValue = txtNewObjectif.Text.Trim();
        SqlDataSourceKPI.InsertParameters["IndicateurKPI"].DefaultValue     = txtNewKPI.Text.Trim();
        SqlDataSourceKPI.InsertParameters["Cible"].DefaultValue             = txtNewCible.Text.Trim();
        SqlDataSourceKPI.InsertParameters["Entite"].DefaultValue            = txtNewEntite.Text.Trim();

        SqlDataSourceKPI.Insert();
        
        ShowMessage("Nouvel objectif ajouté avec succès", true);
        
        // Réinitialisation des champs
        txtNewCode.Text = "";
        txtNewEntite.Text = "";
        txtNewObjectif.Text = "";
        txtNewKPI.Text = "";
        txtNewCible.Text = "";
    }
    catch (Exception ex)
    {
        ShowMessage("Erreur lors de l'ajout : " + ex.Message, false);
    }
}


private void ShowMessage(string message, bool isSuccess)
{
    lblMessage.Text = message;
    lblMessage.CssClass = "message " + (isSuccess ? "success" : "error");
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
        protected void DropDownListMode_SelectedIndexChanged(object sender, System.EventArgs e)
        {
            DropDownList btn = sender as DropDownList;
            //int ind = ((GridViewBaseRowTemplateContainer)btn.NamingContainer.NamingContainer).VisibleIndex;
            //SqlDataSource sql = ASPxGridView1.FindDetailRowTemplateControl(ind, "SqlDataSource1") as SqlDataSource;
            //sql.Update();
            //DropDownList dt_dv = (DropDownList)sender;
            if (btn.SelectedIndex == 0)
            {

                Session["Method"] = "Based on present CPI";
            }
            if(btn.SelectedIndex == 1)
            {
                //DateTime lastM = Convert.ToDateTime(DateTime.Today.AddMonths(0).ToString("01/01/yyyy"));
                Session["Method"] = "At budgeted rate";
            }
            if(btn.SelectedIndex == 2)
            {
                //DateTime lastM = Convert.ToDateTime(DateTime.Today.AddYears(-1).ToString("01/01/yyyy"));
                Session["Method"] = "Considering CPI and SPI";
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

            if (e.GetValue("Valeur") == DBNull.Value)
            {
                if (e.DataColumn.FieldName == "Valeur")
                {
                    //e.Cell.BackColor = System.Drawing.Color.DarkOrange;
                    e.Cell.Text = "Not Reported";
                    //string dgc = Convert.ToString(e.GetValue("Valeur"));
                    //if (dgc == null)
                    //{

                    //}
                }

            }
            string scl = Session["seclevel"].ToString();

        }
        //e.Cell.ToolTip = (e.DataColumn as GridViewDataComboBoxColumn).PropertiesComboBox.Items.FindByValue(e.CellValue).Text;
        protected void ASPxGridView2_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.GetValue("Name") == DBNull.Value)
            {
                if (e.DataColumn.FieldName == "Name")
                {
                    e.Cell.ToolTip = (e.DataColumn as GridViewDataComboBoxColumn).PropertiesComboBox.Items.FindByValue(e.CellValue).Text;
                }
            }
            //if (e.GetValue("Valeur") == DBNull.Value)
            //{
            //    if (e.DataColumn.FieldName == "Valeur")
            //    {
            //        //e.Cell.BackColor = System.Drawing.Color.DarkOrange;
            //        e.Cell.Text = "Not Reported";
            //        //string dgc = Convert.ToString(e.GetValue("Valeur"));
            //        //if (dgc == null)
            //        //{

            //        //}
            //    }

            //}
            //string scl = Session["seclevel"].ToString();

        }
        protected void ASPxGridView3_InitNewRow(object sender, DevExpress.Web.Data.ASPxDataInitNewRowEventArgs e)
        {
            ASPxGridView grid = (sender as ASPxGridView);
            //e.NewValues["DPM_KPI_Id"] = grid.GetMasterRowFieldValues("Id");
            //e.NewValues["PIP"] = grid.GetMasterRowFieldValues("PIP");
            e.NewValues["Entite"] = grid.GetMasterRowFieldValues("Entite").ToString();// +"_ItemId_"+Session["rcrd_id"]+"_KPI-Id_"+grid.GetMasterRowFieldValues("Id").ToString();
            e.NewValues["Ecart_Id"] =  Session["rcrd_id"];
            e.NewValues["echeance"] = DateTime.Today.AddDays(8);

            Session["CurrentDate1"] = (DateTime.UtcNow).AddHours(1);
            e.NewValues["Recorded_By"] = Session["User"].ToString()+"_dpm_kpi_"+grid.GetMasterRowFieldValues("Id").ToString();
            e.NewValues["Recorded_Date"] = Session["CurrentDate1"];
        }
 protected void kpigv_InitNewRow(object sender, DevExpress.Web.Data.ASPxDataInitNewRowEventArgs e)
        {
            ASPxGridView grid = (sender as ASPxGridView);
            //e.NewValues["DPM_KPI_Id"] = grid.GetMasterRowFieldValues("Id");
            //e.NewValues["PIP"] = grid.GetMasterRowFieldValues("PIP");
            e.NewValues["Entite"] = grid.GetMasterRowFieldValues("Entite").ToString();// +"_ItemId_"+Session["rcrd_id"]+"_KPI-Id_"+grid.GetMasterRowFieldValues("Id").ToString();
            e.NewValues["Ecart_Id"] =  (sender as ASPxGridView).GetMasterRowFieldValues("IdObjectif");
            e.NewValues["echeance"] = DateTime.Today.AddDays(60);

            Session["CurrentDate1"] = (DateTime.UtcNow).AddHours(1);
            e.NewValues["Recorded_By"] = Session["User"].ToString()+"_dpm_Master_kpi_"+grid.GetMasterRowFieldValues("IdObjectif").ToString();
            e.NewValues["Recorded_Date"] = Session["CurrentDate1"];
        }
        protected void ASPxGridView3_BeforePerformDataSelect(object sender, EventArgs e)
        {
            ASPxGridView grid = (sender as ASPxGridView);
            //string get_id = grid.GetRowValues(e."Id").ToString();
            //string kpi_id = string.Concat( ( Char.IsDigit(get_id,7 ) ));

            Session["kpi_id"] = (sender as ASPxGridView).GetMasterRowFieldValues("Id");
            Session["rcrd_id"] = (sender as ASPxGridView).GetMasterRowFieldValues("M_Id");
            Session["Ent"] = (sender as ASPxGridView).GetMasterRowFieldValues("Entite");
            //Session["Date"] = Convert.ToDateTime((sender as ASPxGridView).GetMasterRowFieldValues("Date").ToString());



        }
         protected void KPIgv_BeforePerformDataSelect(object sender, EventArgs e)
        {
            ASPxGridView grid = (sender as ASPxGridView);
            //string get_id = grid.GetRowValues(e."Id").ToString();
            //string kpi_id = string.Concat( ( Char.IsDigit(get_id,7 ) ));

            Session["kpi_id"] = (sender as ASPxGridView).GetMasterRowFieldValues("IdObjectif");
            // Session["rcrd_id"] = (sender as ASPxGridView).GetMasterRowFieldValues("IdObjectif");
          Session["Ent"] = (sender as ASPxGridView).GetMasterRowFieldValues("Entite");
            //Session["Date"] = Convert.ToDateTime((sender as ASPxGridView).GetMasterRowFieldValues("Date").ToString());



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
            //                e.CellStyle.CssClass = "alert btn-success  disabled border-gradient border-gradient-right  border-gradient-top";
            //            }
            //            else if (vc.Contains("%") && vc.Contains("≥") && Convert.ToDecimal(e.Value) >= i)
            //            {
            //                e.CellStyle.CssClass = "alert btn-success   disabled border-gradient border-gradient-right  border-gradient-top";
            //            }
            //            else if (vc.Contains("%") && vc.Contains("≥") && Convert.ToDecimal(e.Value) < i )
            //            {
            //                e.CellStyle.CssClass = "alert btn-danger   disabled border-gradient border-gradient-right  border-gradient-top";
            //            }
            //            else if (vc.Contains("<") && Convert.ToDecimal(e.Value) < i)
            //            {
            //                e.CellStyle.CssClass = "alert btn-success   disabled border-gradient border-gradient-right  border-gradient-top";
            //            }
            //            else if (vc.Contains(">") && Convert.ToDecimal(e.Value) > i)
            //            {
            //                e.CellStyle.CssClass = "alert btn-success   disabled border-gradient border-gradient-right  border-gradient-top";
            //            }
            //            else if (vc.Contains("≥") && Convert.ToDecimal(e.Value) >= i && !vc.Contains("%"))
            //            {
            //                e.CellStyle.CssClass = "alert btn-success   disabled border-gradient border-gradient-right  border-gradient-top";
            //            }
            //            else if ( Convert.ToDecimal(e.Value) == i)
            //            {
            //                e.CellStyle.CssClass = "alert btn-success   disabled border-gradient border-gradient-right  border-gradient-top";
            //            }
            //        }
            //    }

        }

        //if (value > 0.8 & value != 1)
        //    //e.CellStyle.BackColor = Color.Green;
        //    //e.CellStyle.ForeColor = Color.Wheat;
        //    e.CellStyle.CssClass = "alert alert-success ";

        //if (value < 0.5 && value > 0.00)
        //    e.CellStyle.BackColor = Color.Red;
        ////e.CellStyle.ForeColor = Color.White;
        //if (value > 0.5 & value < 0.8 )
        //    //e.CellStyle.BackColor = Color.DarkOrange;
        //    e.CellStyle.CssClass = " ";
        ////e.CellStyle.ForeColor = Color.White;
        //if (Convert.ToSingle(e.Value) == 1)
        //    //e.CellStyle.BackColor = Color.LawnGreen;
        //    //e.CellStyle.CssClass = "alert alert-progress-bar progress-bar-striped progress-bar-animated bg-success text-white";
        //    e.CellStyle.CssClass = "alert alert-progress-bar progress-bar-striped progress-bar-animated bg-success text-white";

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
            e.NewValues["Recorded_By"] = Session["User"]+"_dpm_kpi";
            e.NewValues["Recorded_Date"] = Session["CurrentDate1"];

            if (!Page.IsPostBack)
            {
                Session["CurrentDate1"] = (DateTime.UtcNow).AddHours(1);
                Session["CurrentDate2"] = (DateTime.Today);
                e.NewValues["Recorded_By"] = Session["User"]+"_dpm_kpi";
                e.NewValues["Recorded_Date"] = Session["CurrentDate1"];
            }


        }


        protected void ASPxGridView1_DataBound(object sender, EventArgs e)
        {

        }
        protected void ASPxGridView1_HtmlRowPrepared(object sender, ASPxGridViewTableRowEventArgs e)
        {
            //Session["rcrd"] = (sender as ASPxGridView).GetRowValues(e.VisibleIndex, "Recorded_By");
        }

        protected void ASPxGridView1_BeforePerformDataSelect(object sender, EventArgs e)
        {

            Session["Ent"] = (sender as ASPxGridView).GetMasterRowFieldValues("Entite");
            Session["Date"] = (sender as ASPxGridView).GetMasterRowFieldValues("Date");
            Session["rcrd_id1"] = (sender as ASPxGridView).GetMasterRowFieldValues("Id");
            Session["Method"] = DropDownList_Mode.SelectedValue.ToString();


        }


        protected void grid_DetailRowExpandedChanged(object sender, ASPxGridViewDetailRowEventArgs e)
        {
            //if (e.Expanded)
            //{
            //    DropDownList dt_dv = (DropDownList)ASPxGridView1.FindDetailRowTemplateControl(e.VisibleIndex, "DropDownList_Mode");

            //    Session["Method"] = dt_dv.SelectedValue.ToString();
            //}
        }

        protected void gvDetail_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e) {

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

        protected void txtName_Init(object sender, EventArgs e) {
            DropDownList dr = (DropDownList)sender;
            Session["Method"] = dr.SelectedValue;

        }

        protected void gvProducts_Init(object sender, EventArgs e) {
            ASPxGridView detail = sender as ASPxGridView;
            GridViewDetailRowTemplateContainer container = (GridViewDetailRowTemplateContainer)detail.NamingContainer;
            ASPxGridView master = container.Grid;

            detail.ClientInstanceName = "gvProducts" + container.KeyValue;

            if ((int)container.KeyValue == 2)
                detail.ClientSideEvents.EndCallback = "function(s, e) { alert('The first detail grid will be refreshed'); if (typeof gvProducts1 != 'undefined') gvProducts1.Refresh(); }";

        }

        protected void frmv_load(object sender, EventArgs e)
        {
            ASPxGridView btn = sender as ASPxGridView;
            int index = Convert.ToInt32(btn.ID.Split('_')[1]);

            Label pc = ASPxGridView1.FindDetailRowTemplateControl(btn.VisibleRowCount, "label12") as Label;
            DataView dview = (DataView) SqlDataSource1.Select(DataSourceSelectArguments.Empty);
            decimal value = (Decimal)dview.Table.Rows[0]["avg_ap"];

            pc.Text = value.ToString();


        }

        protected void ASPxGridView3_DataBound(object sender, EventArgs e) {
            ASPxGridView gridView = sender as ASPxGridView;
            gridView.JSProperties["cpSummary"] = gridView.GetTotalSummaryValue(gridView.TotalSummary["WP"]);
            gridView.JSProperties["cpWp_sum"] = gridView.GetTotalSummaryValue(gridView.TotalSummary["Action_Weight_"]);


        }
        protected void evm_rprt_DataBound(object sender, EventArgs e) {
            ASPxGridView gv = sender as ASPxGridView;
            gv.JSProperties["cpSummary"] = gv.GetTotalSummaryValue(gv.TotalSummary["avg_ap"]);

        }

        protected void act_pl_DataBound(object sender, EventArgs e) {
            ASPxGridView gv = sender as ASPxGridView;
            gv.JSProperties["cpSummary"] = gv.GetTotalSummaryValue(gv.TotalSummary["avg_ap"]);

        }

        protected void ASPxGridView1_HtmlRowCreated(object sender, ASPxGridViewTableRowEventArgs e) {
            //if(e.RowType == GridViewRowType.Detail) {
            //    Label pc = (sender as ASPxGridView).FindDetailRowTemplateControl(e.VisibleIndex, "label12") as Label;
            //    if(pc != null) {
            //        DataView dview = (DataView) SqlDataSource1.Select(DataSourceSelectArguments.Empty);
            //        //SqlDataSource1.SelectParameters.Add("Ent", Session["Ent"].ToString());
            //        //SqlDataSource1.SelectParameters.Add("Date", Session["Date"].ToString());
            //        //SqlDataSource1.SelectParameters.Add("Method", Session["Method"].ToString());
            //        decimal value = (Decimal)dview.Table.Rows[0]["avg_ap"];

            //        pc.Text = String.Format("{0:P2}", value);

            //    }
            //}
        }
</script>
       
       
<script type="text/javascript">
function Mosta_prj() {
    try {
        var grid = ASPxClientControl.GetControlCollection().GetByName('ASPxGridView1');
        
        if (!grid) {
            alert('Grid not found!');
            return;
        }
        
        console.log('Grid found, attempting to get data...');
        
        // METHOD 1: Try to get all data using GetVisibleRowValues
        if (typeof grid.GetVisibleRowValues === 'function') {
            console.log('Using GetVisibleRowValues...');
            grid.GetVisibleRowValues(['Date'], function(results) {
                if (results && results.length > 0) {
                    console.log('Got data via GetVisibleRowValues:', results);
                    processDateData(results);
                } else {
                    // Fallback to METHOD 2
                    fallbackMethod2(grid);
                }
            });
        } else {
            fallbackMethod2(grid);
        }
        
        function fallbackMethod2(grid) {
            console.log('Trying fallback method 2...');
            
            // METHOD 2: Try to iterate through rows individually with error handling
            var rowCount = grid.GetVisibleRowsOnPage();
            console.log('Visible rows count:', rowCount);
            
            if (rowCount === 0 || !rowCount) {
                alert('No visible rows in the grid');
                return;
            }
            
            var dates = [];
            var processedCount = 0;
            
            for (var i = 0; i < rowCount; i++) {
                (function(rowIndex) {
                    setTimeout(function() { // Add delay to avoid race conditions
                        try {
                            console.log('Getting row ' + rowIndex + ' values...');
                            
                            // Use callback to handle async result
                            grid.GetRowValues(rowIndex, 'Date', function(dateValue) {
                                processedCount++;
                                console.log('Row ' + rowIndex + ' date value:', dateValue);
                                
                                if (dateValue !== null && dateValue !== undefined) {
                                    try {
                                        var date = new Date(dateValue);
                                        if (!isNaN(date.getTime())) {
                                            dates.push(date);
                                            console.log('Valid date added:', date);
                                        }
                                    } catch (e) {
                                        console.log('Date parsing error for row ' + rowIndex + ':', e);
                                    }
                                }
                                
                                // Check if all rows processed
                                if (processedCount === rowCount) {
                                    if (dates.length > 0) {
                                        applyMaxDateFilter(dates, grid);
                                    } else {
                                        // METHOD 3: Try direct DOM access as last resort
                                        fallbackMethod3(grid);
                                    }
                                }
                            });
                        } catch (e) {
                            console.error('Error getting row ' + rowIndex + ':', e);
                            processedCount++;
                            
                            if (processedCount === rowCount && dates.length > 0) {
                                applyMaxDateFilter(dates, grid);
                            } else if (processedCount === rowCount) {
                                fallbackMethod3(grid);
                            }
                        }
                    }, 10 * rowIndex); // Stagger requests
                })(i);
            }
        }
        
        function fallbackMethod3(grid) {
            console.log('Trying fallback method 3 - DOM access...');
            
            // METHOD 3: Try to extract data from the rendered grid HTML
            try {
                var gridElement = grid.GetMainElement();
                if (!gridElement) {
                    alert('Could not access grid element');
                    return;
                }
                
                // Look for date cells - adjust selector based on your grid structure
                var dateCells = gridElement.querySelectorAll('td[data-dateformat], td[data-field*="Date"], td:contains("/")');
                var dates = [];
                
                console.log('Found ' + dateCells.length + ' potential date cells');
                
                for (var i = 0; i < dateCells.length; i++) {
                    var cellText = dateCells[i].textContent || dateCells[i].innerText;
                    if (cellText) {
                        try {
                            var date = new Date(cellText.trim());
                            if (!isNaN(date.getTime())) {
                                dates.push(date);
                            }
                        } catch (e) {
                            // Skip invalid dates
                        }
                    }
                }
                
                if (dates.length > 0) {
                    applyMaxDateFilter(dates, grid);
                } else {
                    // METHOD 4: Try to get data via callback
                    fallbackMethod4(grid);
                }
                
            } catch (e) {
                console.error('DOM access failed:', e);
                fallbackMethod4(grid);
            }
        }
        
        function fallbackMethod4(grid) {
            console.log('Trying fallback method 4 - Callback data...');
            
            // METHOD 4: Use callback data if available
            if (typeof grid.cpData !== 'undefined') {
                console.log('Found callback data:', grid.cpData);
                // Process cpData if it contains dates
                // This depends on your specific implementation
            }
            
            // Last resort: show current page's dates only
            alert('Cannot retrieve all data. Filtering current page only.');
            
            // Get dates from currently displayed rows via DOM
            var dates = [];
            var today = new Date();
            var gridElement = grid.GetMainElement();
            
            if (gridElement) {
                var rows = gridElement.querySelectorAll('tr.dxgvDataRow');
                for (var i = 0; i < rows.length; i++) {
                    var cells = rows[i].querySelectorAll('td');
                    // Assuming date is in a specific column - you may need to adjust
                    if (cells.length > 0) {
                        var cellText = cells[0].textContent || cells[0].innerText;
                        try {
                            var date = new Date(cellText);
                            if (!isNaN(date.getTime())) {
                                dates.push(date);
                            }
                        } catch (e) {
                            // Skip
                        }
                    }
                }
            }
            
            if (dates.length > 0) {
                applyMaxDateFilter(dates, grid);
            } else {
                alert('No date data could be found. Please ensure the grid has data and the Date column is visible.');
            }
        }
        
        function processDateData(results) {
            console.log('Processing date data:', results);
            
            var dates = [];
            
            for (var i = 0; i < results.length; i++) {
                try {
                    var dateValue = results[i];
                    
                    // Handle array format
                    if (Array.isArray(dateValue)) {
                        dateValue = dateValue[0];
                    }
                    
                    if (dateValue) {
                        var date = new Date(dateValue);
                        if (!isNaN(date.getTime())) {
                            dates.push(date);
                        }
                    }
                } catch (e) {
                    console.log('Error processing result ' + i + ':', e);
                }
            }
            
            if (dates.length > 0) {
                applyMaxDateFilter(dates, grid);
            } else {
                alert('No valid dates found in the retrieved data');
            }
        }
        
        function applyMaxDateFilter(dates, grid) {
            try {
                // Find max date
                var maxDate = dates[0];
                for (var i = 1; i < dates.length; i++) {
                    if (dates[i] > maxDate) {
                        maxDate = dates[i];
                    }
                }
                
                console.log('Max date found:', maxDate);
                
                // Format for filter
                var month = maxDate.getMonth() + 1;
                var day = maxDate.getDate();
                var year = maxDate.getFullYear();
                var filterExpression = "[Date] = #" + month + "/" + day + "/" + year + "#";
                
                console.log('Applying filter:', filterExpression);
                
                // Apply filter
                grid.ApplyFilter(filterExpression);
                
                alert('Filter applied: Showing records for ' + month + '/' + day + '/' + year);
                
            } catch (e) {
                console.error('Error applying filter:', e);
                alert('Error applying filter: ' + e.message);
            }
        }
        
    } catch (error) {
        console.error('Initialization error:', error);
        alert('Script error: ' + error.message);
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

       function checkChanges(s,e) {
           if (grid.batchEditApi.HasChanges(visibleIndex, focusedColumn)) {
               var array = hf.Get("cnangedColumns");
               if (array.indexOf(focusedColumn) == -1)
                   array.push(focusedColumn);
           }
       }

   
       //alert(`${'theme'}: ${localStorage.getItem('theme')}`);
       //document.getElementById('thmc').value = localStorage.getItem('bck');
       let keys = Object.keys(localStorage);
     
       for(let key of keys) {
           //alert(`${key}: ${localStorage.getItem(key)}`);
       }

    </script> 

    <script type="text/javascript">  
        function PrintDiv() {  
            var divContents = document.getElementById("printdivcontent").innerHTML;  
            var printWindow = window.open('', '', 'height=1000,width=1000');  
            printWindow.document.write('<html><head><title> Earned Value Analysis Report</title>');  
            printWindow.document.write('</head><body >');  
            printWindow.document.write(divContents);  
            printWindow.document.write('</body></html>');  
            printWindow.document.close();  
            printWindow.print();  
        }  
    </script>  

   

    <script>
        //var sum = grid.cpSummary;
        //var lb = document.getElementById("ap_prg");
        //lb.value = sum;
    </script>

    <script type="text/javascript">
        var command = "";
        function OnBeginCallback(s, e) {
            s.isError = false;
            command = e.command;
        }

        function OnEndCallback(s, e) {
            if ((command == "ADDNEWROW" || command == "UPDATEEDIT") && !s.isError) {
                gvProducts.Refresh();
            }
        }
        function OnCallbackError(s, e) {
            s.isError = true;
        }
    </script>
    <script type="text/javascript">
        function apap(s, e) { 
                           
            var lb1 = document.getElementById('ap_prg_1');
            var lb2 = document.getElementById('ap_prg_2');
                           
            lb1.innerHTML = (s.cpSummary * 100.00).toFixed(2) + '%';
            lb2.innerHTML = (s.cpSummary*100.00).toFixed(2) + '%';
        }
    </script>

    <script type="text/javascript">
        var lbn = document.getElementById('lblcpi1');
       
        //alert(lbn.Text());
       
        </script>


<style>
    .tabs {
      font-family: Arial, Helvetica, sans-serif;
      max-width: 100%;
      margin: 40px auto;
    }

    /* Hide radio buttons */
    input[type="radio"] {
      position: absolute;
      opacity: 0;
      pointer-events: none;
    }

    /* Tab buttons styling */
    .tab-label {
      display: inline-block;
      padding: 12px 28px;
      background: #f0f0f0;
      border: 1px solid #ccc;
      border-bottom: none;
      border-radius: 6px 6px 0 0;
      cursor: pointer;
      margin-right: 4px;
      transition: all 0.2s;
      user-select: none;
    }

    .tab-label:hover {
      background: #e0e0e0;
    }

    /* Active tab style */
    #tab1:checked ~ .tab-label[for="tab1"],
    #tab2:checked ~ .tab-label[for="tab2"] {
      background: #0066cc;
      color: white;
      border-color: #0066cc;
      z-index: 1;
      position: relative;
    }

    /* Content panels */
    .tab-content {
      display: none;
      padding: 25px;
      border: 1px solid #ccc;
      border-radius: 0 6px 6px 6px;
      background: white;
      margin-top: -1px; /* overlaps border of tabs */
    }

    /* Show content when corresponding radio is checked */
    #tab1:checked ~ .tab-content.tab1,
    #tab2:checked ~ .tab-content.tab2 {
      display: block;
    }
  </style>
      <dx:ASPxGridViewExporter ID="gridexpo" GridViewID="ASPxPivotGrid1" runat="server"></dx:ASPxGridViewExporter>
     
       <dx:ASPxGridViewExporter ID="ASPxGridViewExporter1"   GridViewID="ASPxGridView1" runat="server"></dx:ASPxGridViewExporter>
        <asp:UpdatePanel runat="server" ID="UpdatePanel4" UpdateMode="Conditional" >
            <ContentTemplate>
    <div id="maindiv" runat="server" class=" "></div>
    
 <div class="document-header d-none d-print-none">
        <div class="header-row">
          <div class="header-cell left-cell">
                <img src="img/output-onlinepngtools_1.png" alt="SARPI Logo" class="logo-img">
                
            </div>
            
            <div class="header-cell center-cell">
                <h2 class="title-text  fw-bold">DPM KPIs Data</h2>
                <h2 class="">  (EVM Analysis)</h2>
            </div>
            <div class="header-cell right-cell">
                <div class="meta-info">PRO-SMI-PR3-01</div>
                <div class="meta-info">Rév : 00</div>
                <div class="meta-info">Date : 17/01/2024</div>
                <div class="meta-info">Page  sur </div>
            </div>
        </div>
    </div>

   <div class=" " style="text-align:center"> 
      
               <strong id="page_header" runat="server" style="text-underline-position:below;margin:3px"></strong>

         <div class="border-gradient border-gradient-top  " id="hlp" style="display:none;width:99.99%;  text-align:center;align-items:center;"> 
                   <video  src="KPI_SMI_5.mp4"  style="text-align:center" poster="kpi_poster.jfif"  width="1320" height="940" controls>
                 
                     


</video>
             
            </div>
       </div> 
          
 
       

      
  <div class=""> 
       
                      
                       <%--   <i class="bi bi-radioactive" style="font-size:x-large"></i>--%>
                       <%--   <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" fill="currentColor" class="bi bi-radioactive btn-outline-warning disabled" viewBox="0 0 16 16">
  <path d="M8 1a7 7 0 1 0 0 14A7 7 0 0 0 8 1ZM0 8a8 8 0 1 1 16 0A8 8 0 0 1 0 8Z"/>
  <path d="M9.653 5.496A2.986 2.986 0 0 0 8 5c-.61 0-1.179.183-1.653.496L4.694 2.992A5.972 5.972 0 0 1 8 2c1.222 0 2.358.365 3.306.992L9.653 5.496Zm1.342 2.324a2.986 2.986 0 0 1-.884 2.312 3.01 3.01 0 0 1-.769.552l1.342 2.683c.57-.286 1.09-.66 1.538-1.103a5.986 5.986 0 0 0 1.767-4.624l-2.994.18Zm-5.679 5.548 1.342-2.684A3 3 0 0 1 5.005 7.82l-2.994-.18a6 6 0 0 0 3.306 5.728ZM10 8a2 2 0 1 1-4 0 2 2 0 0 1 4 0Z"/>
</svg>--%>
      <div class="col-xl-auto" style="display:none">
          <div class="" style="display:none">
  <i class="fa fa-moon-o fa-1x pull-left fnt_ex "></i>   Font &nbsp     &nbsp&nbsp

         
    
      

               <asp:DropDownList class="col-xl-auto  btn-sm  border-gradient border-gradient-bottom" 
            Font-Size="24px" ID="DropDownList5"
            AppendDataBoundItems="true" runat="server"  AutoPostBack="true" 
            DataSourceID="SqlDataSource8" OnPreRender="frmtdrop" 
             OnSelectedIndexChanged="applthm" Width="10%"
            DataTextField="Color_names" DataValueField="background_Code">
                   
                   
                                                            </asp:DropDownList> 
        
      &nbsp<button visible="true" id="btnthm" runat="server" type="button" class="btn  btn-sm   " onclick="refresh()" >Apply Theme</button>

              <asp:Button runat="server" Visible="false" CssClass="btn  btn-sm  " ID="btnappth" OnClick="applthm" Text="Apply Theme" />
      
      </div>
   <%-- <asp:ListBox Visible="false" ID="lstEmployee" CssClass="btn   dropdown fa-dropbox" DataSourceID="SqlDataSource2" DataTextField="Entite" DataValueField="Entite" runat="server" SelectionMode="Multiple">  
       
    </asp:ListBox>  --%>
 <%--   <asp:Button Text="Submit" Visible="false" CssClass="btn  " runat="server" OnClick="Submit" />  --%>
 
         <a class="btn  btn-sm " onclick="ASPxButton1_Click"> &nbsp<span class="material-icons fnt_ex" style="font-size:xx-large;vertical-align:central">
file_download
</span>
          <dx:ASPxButton ID="btn103" CssClass="  border border-0"  OnClick="ASPxButton1_Click" ToolTip="Export Detailed grid to Excel File"  runat="server" Text="Downlaod Data" ></dx:ASPxButton></a>  
       &nbsp<span style="display:none" class="material-icons fnt_ex">
file_download
</span>&nbsp<dx:ASPxButton ID="ASPxButton3" Visible="false" CssClass="btn  btn-sm  "  OnClick="ASPxButton2_Click" ToolTip="Export Data grid to Excel File"  runat="server" Text="Export resume" ></dx:ASPxButton>
                               
      </div>  
            <div class="col-md-0    border-success MyFont">
       
           
         </div>
                      
   
  </div>
          <label runat="server" visible="false" id="testlbl"></label>


          <div class="tabs">

  <!-- Radio buttons + labels (the tabs) -->
  <input type="radio" name="tabs" id="tab1" checked>
  <label class="tab-label" for="tab1">EVM Analysis</label>

  <input type="radio" name="tabs" id="tab2">
  <label class="tab-label" for="tab2">Projects Master KPIs</label>
        
           
  <div class="tab-content tab1">
      <div class="" >
          <div class="" style="display: none;">
              <div class="" style="display: block;">
  <span class="" > <span class="material-icons fnt_ex" style="font-size:xx-large;vertical-align:central">
class
</span>             Entity&nbsp</span>
    <asp:DropDownList class="nav-btn" Font-Size="24px" ID="DropDownList30" AppendDataBoundItems="true" runat="server"  AutoPostBack="True" 
      DataSourceID="SqlDataSource2" DataTextField="Entite" DataValueField="Entite" 
                                                               
                                                                >
                                                                <asp:ListItem style="background-color: darkred !important;" Text="ALL" Value="%%" Selected="true"></asp:ListItem>
      
                                                            </asp:DropDownList> 

</div>
         
           
                                  
     <div style="display:none" class="input-group mb-1 col-md-4">
        <span class="" > <span class="material-icons fnt_ex" style="font-size:xx-large;vertical-align:central">
widgets
</span>  &nbsp;Process&nbsp</span>
      
  <asp:DropDownList class="nav-btn" Font-Size="24px" ID="DropDownList6" AppendDataBoundItems="true" runat="server"  AutoPostBack="True" 
      DataSourceID="proc_ds" DataTextField="Entite" DataValueField="Entite" 
      
                                                               
                                                                >
                                                                <asp:ListItem style="background-color: darkred !important;" Text="Select ALL" Value="%%" Selected="true"></asp:ListItem>
      
                                                            </asp:DropDownList> 
    
     
     </div>
          
                           
     <div class="nav-btn" style="font-size: 1.5rem;">
        <span class="" style="font-size: 1.5rem; padding: 0.75rem;">
            <i class="fas fa-clock" style="margin-right: 0.5rem;"></i>
            Select Period
        </span>
        <asp:DropDownList CssClass="" AppendDataBoundItems="true" ID="DropDownList4" runat="server" AutoPostBack="True" 
                          OnSelectedIndexChanged="DropDownList4_SelectedIndexChanged" 
                          style="font-size: 1.5rem; padding: 0.75rem; height: auto;">
            <asp:ListItem Text="Last Month" Value="01/01/2020"></asp:ListItem>
            <asp:ListItem Text="Current Year" Value="01/02/2022"></asp:ListItem>
            <asp:ListItem Text="Previous Year" Value="01/03/2020"></asp:ListItem>
            <asp:ListItem Text="Older" Value="01/04/2020"></asp:ListItem>
        </asp:DropDownList>
    </div>
                                  
        </div>
  
                            
      
      
                                    <div class="nav-btn">
                                        <i class="fa fa-tasks fnt_ex" aria-hidden="true"></i>
                                               <i class="">  
                                                            <a id="nav_bar_icon"  style="font-size:x-large"   runat="server">DPM KPIs Data (EVM Analysis)</a>
                       
                                               </i>
                                          
                                    </div>
                                    <div class="nav-btn" >
                                        <span class="" id="basic-addon1" >
                                            
                                            Approache
                                        </span>
                                        <asp:DropDownList CssClass="dropdown-item" AppendDataBoundItems="true" ID="DropDownList_Mode" OnInit="txtName_Init" runat="server" AutoPostBack="True" 
                                                          OnSelectedIndexChanged="DropDownListMode_SelectedIndexChanged" 
                                                          style="font-weight: bold;">
                                            <asp:ListItem Text="Based on present CPI" Value="Based on present CPI"></asp:ListItem>
                                            <asp:ListItem Text="At budgeted rate" Value="At budgeted rate"></asp:ListItem>
                                            <asp:ListItem Text="Considering CPI and SPI" Value="Considering CPI and SPI"></asp:ListItem>
                                        </asp:DropDownList>
                                    </div>
                                    <div class="risk-scores">
                                        <asp:FormView ID="Formview6" runat="server" DataSourceID="ds_SP_Overall_DPM_KPIs_1">
                                            <ItemTemplate>
                                                <div class="nav-btn magnified-kpi">
                                                    <div class="kpi-icon">
                                                        <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" Width="35px" style="display: none" />
                                                    </div>
                                                    <span class="risk-score-label magnified-label">BAC</span>
                                                    <span class="kpi-value magnified-value">
                                                        <asp:Label ID="Label4" Font-Bold="true" runat="server" Text='<%# string.Format("{0:0 000.## MDA}", Convert.ToDecimal(Eval("BAC"))/1000000) %>' />
                                                    </span>
                                                </div>
                                            </ItemTemplate>
                                        </asp:FormView>
                                    
                                        <asp:FormView ID="Formview61" runat="server" DataSourceID="ds_SP_Overall_DPM_KPIs_1">
                                            <ItemTemplate>
                                                <div class="nav-btn magnified-kpi">
                                                    <div class="kpi-icon">
                                                        <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" Width="35px" style="display: none" />
                                                    </div>
                                                    <span class="risk-score-label magnified-label">PV</span>
                                                    <span class="kpi-value magnified-value">
                                                        <asp:Label ID="Label4" Font-Bold="true" runat="server" Text='<%# string.Format("{0:0 000.## MDA}", Convert.ToDecimal(Eval("PV"))/1000000) %>' />
                                                    </span>
                                                </div>
                                            </ItemTemplate>
                                        </asp:FormView>

                                        <asp:FormView ID="Formview62" runat="server" DataSourceID="ds_SP_Overall_DPM_KPIs_1">
                                            <ItemTemplate>
                                                <div class="nav-btn magnified-kpi">
                                                    <div class="kpi-icon">
                                                        <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" Width="35px" style="display: none" />
                                                    </div>
                                                    <span class="risk-score-label magnified-label">EV</span>
                                                    <span class="kpi-value magnified-value">
                                                        <asp:Label ID="Label4" Font-Bold="true" runat="server" Text='<%# string.Format("{0:0 000.## MDA}", Convert.ToDecimal(Eval("EV"))/1000000) %>' />
                                                    </span>
                                                </div>
                                            </ItemTemplate>
                                        </asp:FormView>

                                        <asp:FormView ID="Formview8" runat="server" DataSourceID="ds_SP_Overall_DPM_KPIs_1">
                                            <ItemTemplate>
                                                <div class="nav-btn magnified-kpi">
                                                    <div class="kpi-icon">
                                                        <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" Width="35px" style="display: none" />
                                                    </div>
                                                    <span class="risk-score-label magnified-label">AC</span>
                                                    <span class="kpi-value magnified-value">
                                                        <asp:Label ID="Label4" Font-Bold="true" runat="server" Text='<%# string.Format("{0:0 000.## MDA}", Convert.ToDecimal(Eval("AC"))/1000000) %>' />
                                                    </span>
                                                </div>
                                            </ItemTemplate>
                                        </asp:FormView>
                                    
                                        <asp:FormView ID="Formview1" runat="server" DataSourceID="ds_SP_Overall_DPM_KPIs_1">
                                            <ItemTemplate>
                                                <div class='nav-btn magnified-kpi <%# Convert.ToDouble(Eval("CPI")) >= 1 ? "risk-low border border-2 border-success" : Convert.ToDouble(Eval("CPI")) >= 0.8 ? "risk-medium border border-2 border-warning" : "risk-high border border-2 border-danger" %>'>
                                                    <div class="kpi-icon">
                                                        <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" Width="35px" style="display: none" />
                                                    </div>
                                                    <span class="risk-score-label magnified-label">CPI</span>
                                                    <span class='kpi-value magnified-value  <%# Convert.ToDouble(Eval("CPI")) >= 1 ? "risk-low text-success" : Convert.ToDouble(Eval("CPI")) >= 0.8 ? "risk-medium text-warning" : "risk-high text-danger" %>'>
                                                        <asp:Label ID="lblcpi1" Font-Bold="true" runat="server" Text='<%# Bind("CPI") %>'></asp:Label>
                                                        <input id="lblcpi" Font-Bold="true" runat="server" value='<%# Bind("CPI") %>' style="display:none;" />
                                                    </span>
                                                </div>
                                            </ItemTemplate>
                                        </asp:FormView>
                                        <asp:FormView ID="Formview11" runat="server" DataSourceID="ds_SP_Overall_DPM_KPIs_1">
                                            <ItemTemplate>
                                                <div class='nav-btn magnified-kpi <%# Convert.ToDouble(Eval("CV")) >= 0 ? "risk-low border border-2 border-success" : Convert.ToDouble(Eval("CV")) >= -0.1*Convert.ToDouble(Eval("BAC")) ? "risk-medium border border-2 border-warning" : "risk-high border border-2 border-danger" %>'>
                                                    <div class="kpi-icon">
                                                        <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" Width="35px" style="display: none" />
                                                    </div>
                                                    <span class="risk-score-label magnified-label">CV</span>
                                                    <span class='kpi-value magnified-value <%# Convert.ToDouble(Eval("CV")) >= 0 ? "risk-low text-success" : Convert.ToDouble(Eval("CV")) >= -0.1*Convert.ToDouble(Eval("BAC")) ? "risk-medium text-warning" : "risk-high text-danger" %>'>
                                                        <asp:Label ID="Label4" Font-Bold="true" runat="server" Text='<%# string.Format("{0:0 000.## MDA}", Convert.ToDecimal(Eval("CV"))/1000000) %>' />
                                                    </span>
                                                </div>
                                            </ItemTemplate>
                                        </asp:FormView>
                                        <asp:FormView ID="Formview4" runat="server" DataSourceID="ds_SP_Overall_DPM_KPIs_1">
                                            <ItemTemplate>
                                                <div class='nav-btn magnified-kpi <%# Convert.ToDouble(Eval("SPI")) >= 1 ? "risk-low border border-2 border-success" : Convert.ToDouble(Eval("SPI")) >= 0.8 ? "risk-medium border border-2 border-warning" : "risk-high border border-2 border-danger" %>'>
                                                    <div class="kpi-icon">
                                                        <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" Width="35px" style="display: none" />
                                                    </div>
                                                    <span class="risk-score-label magnified-label">SPI</span>
                                                    <span class='kpi-value magnified-value  <%# Convert.ToDouble(Eval("SPI")) >= 1 ? "risk-low text-success" : Convert.ToDouble(Eval("SPI")) >= 0.8 ? "risk-medium text-warning" : "risk-high text-danger" %>'>
                                                        <asp:Label ID="Label5" Font-Bold="true" runat="server" Text='<%# Bind("SPI") %>' />
                                                    </span>
                                                </div>
                                            </ItemTemplate>
                                        </asp:FormView>
 
<asp:FormView ID="Formview10" runat="server" DataSourceID="ds_SP_Overall_DPM_KPIs_1">
    <ItemTemplate>
        <div class='nav-btn magnified-kpi <%# Convert.ToDouble(Eval("SV")) >= 0 ? "risk-low border border-2 border-success" : Convert.ToDouble(Eval("SV")) >= -0.1*Convert.ToDouble(Eval("BAC")) ? "risk-medium border border-2 border-warning" : "risk-high border border-2 border-danger" %>'>
            <div class="kpi-icon">
                <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" Width="35px" style="display: none" />
            </div>
            <span class="risk-score-label magnified-label">SV</span>
            <span class='kpi-value magnified-value <%# Convert.ToDouble(Eval("SV")) >= 0 ? "risk-low text-success" : Convert.ToDouble(Eval("SV")) >= -0.1*Convert.ToDouble(Eval("BAC")) ? "risk-medium text-warning" : "risk-high text-danger" %>'>
                <asp:Label ID="Label4" Font-Bold="true" runat="server" Text='<%# string.Format("{0:0 000.## MDA}", Convert.ToDecimal(Eval("SV"))/1000000) %>' />
            </span>
        </div>
    </ItemTemplate>
</asp:FormView>

                                    
                                        <asp:FormView ID="Formview2" runat="server" DataSourceID="ds_SP_Overall_DPM_KPIs_1">
                                            <ItemTemplate>
                                                <div class='nav-btn magnified-kpi <%# Convert.ToDouble(Eval("VAC")) >= 0.1*Convert.ToDouble(Eval("BAC")) ? "risk-low border border-2 border-success" : Convert.ToDouble(Eval("VAC")) >= 0.03*Convert.ToDouble(Eval("BAC")) ? "risk-medium border border-2 border-warning" : "risk-high border border-2 border-danger" %>'>
                                                    <div class="kpi-icon">
                                                        <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" Width="35px" style="display: none" />
                                                    </div>
                                                    <span class="risk-score-label magnified-label">VAC</span>
                                                    <span class='kpi-value magnified-value  <%# Convert.ToDouble(Eval("VAC")) >= 0.1*Convert.ToDouble(Eval("BAC")) ? "risk-low text-success" : Convert.ToDouble(Eval("VAC")) >= 0.03*Convert.ToDouble(Eval("BAC")) ? "risk-medium text-warning" : "risk-high text-danger" %>'>
                                                        <asp:Label ID="Label4" Font-Bold="true" runat="server" Text='<%# string.Format("{0:0 000.## MDA}", Convert.ToDecimal(Eval("VAC"))/1000000) %>' />
                                                    </span>
                                                </div>
                                            </ItemTemplate>
                                        </asp:FormView>
                                    
                                        <asp:FormView ID="Formview3" runat="server" DataSourceID="ds_SP_Overall_DPM_KPIs_1">
                                            <ItemTemplate>
                                                <div class="nav-btn magnified-kpi">
                                                    <div class="kpi-icon">
                                                        <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" Width="35px" style="display: none" />
                                                    </div>
                                                    <span class="risk-score-label magnified-label">EAC</span>
                                                    <span class="kpi-value magnified-value">
                                                        <asp:Label ID="Label4" Font-Bold="true" runat="server" Text='<%# string.Format("{0:0 000.## MDA}", Convert.ToDecimal(Eval("EAC"))/1000000) %>' />
                                                    </span>
                                                </div>
                                            </ItemTemplate>
                                        </asp:FormView>
                                    
                                        <asp:FormView ID="Formview5" runat="server" DataSourceID="ds_SP_Overall_DPM_KPIs_1">
                                            <ItemTemplate>
                                                <div class="nav-btn magnified-kpi">
                                                    <div class="kpi-icon">
                                                        <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" Width="35px" style="display: none" />
                                                    </div>
                                                    <span class="risk-score-label magnified-label">ETC</span>
                                                    <span class="kpi-value magnified-value">
                                                        <asp:Label ID="Label4" Font-Bold="true" runat="server" Text='<%# string.Format("{0:0 000.## MDA}", Convert.ToDecimal(Eval("ETC"))/1000000) %>' />
                                                    </span>
                                                </div>
                                            </ItemTemplate>
                                        </asp:FormView>
                                    
                                        <asp:FormView ID="Formview7" runat="server" DataSourceID="ds_SP_Overall_DPM_KPIs_1">
                                            <ItemTemplate>
                                                <div class='nav-btn magnified-kpi <%# Convert.ToDouble(Eval("TCPI")) >= 1 ? "risk-low border border-2 border-success" : Convert.ToDouble(Eval("TCPI")) >= 0.8 ? "risk-medium border border-2 border-warning" : "risk-high border border-2 border-danger" %>'>
                                                    <div class="kpi-icon">
                                                        <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" Width="35px" style="display: none" />
                                                    </div>
                                                    <span class="risk-score-label magnified-label">
                                                        <abbr title="To Complete Performance Index">TCPI</abbr>
                                                    </span>
                                                    <span class='kpi-value magnified-value <%# Convert.ToDouble(Eval("TCPI")) >= 1 ? "risk-low  text-success" : Convert.ToDouble(Eval("TCPI")) >= 0.8 ? "risk-medium  text-warning" : "risk-high  text-danger" %>'>
                                                        <asp:Label ID="Label4" Font-Bold="true" runat="server" Text='<%# Bind("TCPI") %>' />
                                                    </span>
                                                </div>
                                            </ItemTemplate>
                                        </asp:FormView>
                                    
                                        <asp:FormView ID="Formview9" runat="server" DataSourceID="ds_SP_Overall_DPM_KPIs_1">
                                            <ItemTemplate>
                                                <div class="nav-btn magnified-kpi">
                                                    <div class="kpi-icon">
                                                        <asp:Image ID="Image1" runat="server" ImageUrl="~/img/output-onlinepngtools.png" Height="40px" Width="35px" style="display: none" />
                                                    </div>
                                                    <span class="risk-score-label magnified-label">
                                                        <abbr title="">Action Plan Progress</abbr>
                                                    </span>
                                                    <span class="kpi-value magnified-value">
                                                        <asp:Label ID="Label4" Font-Bold="true" runat="server" Text='<%# string.Format("{0:P2}", Eval("apap")) %>' />
                                                    </span>
                                                </div>
                                            </ItemTemplate>
                                        </asp:FormView>
                                    </div>
      <div class=" card-footer   border-success" style="display:none" > <strong>Note:</strong><br />
     <h6>En fonction des objectifs assignés à chaque processus (Cf. tableau des objectifs QSSE ), reprendre les résultats pour la période considérée. Dans le cas ou un objectif n'est pas atteint, il est nécessaire de définir les causes et les actions menées pour améliorer.
Aussi, il y-a lieu de décider de la pertinence de chaque indicateurs et de proposer d'autres s'il y-a lieu</h6>

      </div>
      </div>
           


    <div class="row alert   m-1 p-1" style="width:99.99%;display:none"> 
           
        <div class="col-sm-auto">
    <span class="material-icons fnt_ex">
pivot_table_chart
</span>&nbsp<button id="btn1" type="button" class="btn  btn-sm  " onclick="res()">Show Resume</button>
        <span class="material-icons fnt_ex">
grid_on
</span>&nbsp<button id="btn2" type="button" class="btn  btn-sm " onclick="myFunction1()">Hide Grid</button>
        <span class="material-icons fnt_ex">
announcement
</span>&nbsp<dx:ASPxButton ID="btnFilter" CssClass="btn  btn-sm " ClientInstanceName="btnFilter" runat="server" Text="Non-achieved KPIs" AutoPostBack="false"
            Style="display: inline-table">
            <ClientSideEvents Click="function(s, e) {
	            ASPxGridView1.AutoFilterByColumn('Obj_atteint', 'Non');
            }" />
        </dx:ASPxButton>
              <span class="material-icons fnt_ex">
security_update_warning
</span>&nbsp<dx:ASPxButton ID="ASPxButton2" CssClass="btn  btn-sm " OnClick="ButtonTest_Click" ClientInstanceName="btnFilter" runat="server" Text="Not reported KPIs" AutoPostBack="false"
            Style="display: inline-table">
          
        </dx:ASPxButton>

                 <span class="material-icons fnt_ex">
indeterminate_check_box
</span>&nbsp<dx:ASPxButton ID="ASPxButton4" CssClass="btn  btn-sm " ClientInstanceName="btnFilter" runat="server" Text="Non-applicable KPIs" AutoPostBack="false"
            Style="display: inline-table">
            <ClientSideEvents Click="function(s, e) {
	            ASPxGridView1.AutoFilterByColumn('Explication', 'NA');
            }" />
        </dx:ASPxButton>

      <span class="material-icons fnt_ex">
filter_none
</span>&nbsp<dx:ASPxButton ID="ASPxButton1" CssClass="btn  btn-sm " ClientInstanceName="btnFilter" runat="server" Text="Clear Filter" AutoPostBack="false"
            Style="display: inline-table">
            <ClientSideEvents Click="function(s, e) {
	           
                ASPxGridView1.ClearFilter();
            }" />
        </dx:ASPxButton>

              
        
      
       
            </div>
                  
                          </div>

    
              <div id="pivtdiv" style="display:none;text-align:center">
       <dx:ASPxPivotGrid ID="ASPxPivotGrid1" runat="server" ClientIDMode="AutoID" DataSourceID="SqlDataSource5" EnableTheming="False" Theme="Youthful" 
             OnFieldValueDisplayText="pivotGridControl1_FieldValueDisplayText"
           OnCustomCellDisplayText="CustomCellDisplayText"  
           oncustomcellstyle="ASPxPivotGrid1_CustomCellStyle"  CssClass="  border-gradient border-gradient-right  border-gradient-top">
           <Fields>
               <dx:PivotGridField ID="fieldIndicateur" Area="RowArea" AreaIndex="0" FieldName="Indicateur" Options-ShowCustomTotals="False" Options-ShowGrandTotal="False" Options-ShowTotals="False">
                 <HeaderStyle CssClass="  border-gradient border-gradient-right"  Font-Size="Large" />
                   <ValueStyle CssClass="  border-gradient border-gradient-right  border-gradient-top"  Font-Size="Large">
                   </ValueStyle>
               </dx:PivotGridField>
                <dx:PivotGridField ID="fieldIndicateur1" Area="RowArea" AreaIndex="1" FieldName="Frequence_de_calcul" Options-ShowCustomTotals="False" Options-ShowGrandTotal="False" Options-ShowTotals="False">
               
                  <HeaderStyle CssClass="  border-gradient border-gradient-right"  Font-Size="Large" />
                   <ValueStyle CssClass="  border-gradient border-gradient-right  border-gradient-top"  Font-Size="Large">
                   </ValueStyle>

                </dx:PivotGridField>
             
                <dx:PivotGridField ID="fieldIndicateur3" Area="RowArea" AreaIndex="2" FieldName="Valeur_cible" Options-ShowCustomTotals="False" Options-ShowGrandTotal="False" Options-ShowTotals="False">
                 <HeaderStyle CssClass="  border-gradient border-gradient-right"  Font-Size="Large" />
                   <ValueStyle CssClass="  border-gradient border-gradient-right  border-gradient-top"  Font-Size="Large">
                   </ValueStyle>
                </dx:PivotGridField>
               <dx:PivotGridField ID="fieldProcessus" AreaIndex="1" FieldName="Processus">
                 <HeaderStyle CssClass="  border-gradient border-gradient-right"  Font-Size="Large" />
                   <ValueStyle CssClass="  border-gradient border-gradient-right  border-gradient-top"  Font-Size="Large">
                   </ValueStyle>
               </dx:PivotGridField>
               <dx:PivotGridField ID="fieldMonth" Area="ColumnArea" AreaIndex="0" CellFormat-FormatString="MMM yyyy" CellFormat-FormatType="DateTime" ValueFormat-FormatString="MMM yyyy" ValueFormat-FormatType="DateTime" Options-ShowGrandTotal="False" Options-ShowTotals="False" Options-AllowSort="True" SortBySummaryInfo-FieldName="Date" Options-AllowSortBySummary="True" FieldName="Month" SortBySummaryInfo-CustomTotalSummaryType="Custom" SortByAttribute="fieldDate" SortBySummaryInfo-SummaryType="Average" Options-ShowCustomTotals="False">
                   <HeaderStyle CssClass="  border-gradient border-gradient-right"  Font-Size="Large" />
                   <ValueStyle CssClass="  border-gradient border-gradient-right  border-gradient-top"  Font-Size="Large">
                   </ValueStyle>
                   <ValueTotalStyle CssClass=""  Font-Size="Large">
                   </ValueTotalStyle>
               </dx:PivotGridField>
               <dx:PivotGridField ID="fieldValeur" Area="DataArea" AreaIndex="0" CellFormat-FormatString="# ##0.##" CellFormat-FormatType="Numeric" EmptyCellText="*" EmptyValueText="0" FieldName="Valeur" TotalCellFormat-FormatString="# ###.##" TotalCellFormat-FormatType="Numeric" TotalValueFormat-FormatString="# ###.##" TotalValueFormat-FormatType="Numeric" ValueFormat-FormatString="# ###.##" ValueFormat-FormatType="Numeric" SummaryType="Average" Options-ShowCustomTotals="False" Options-ShowGrandTotal="False" Options-ShowTotals="False">
                   <CellStyle CssClass="  border-gradient border-gradient-right  border-gradient-top" Font-Size="Large">
                   </CellStyle>
                   <CustomTotals>
                       <dx:PivotGridCustomTotal CellFormat-FormatString="# ##0.##" CellFormat-FormatType="Custom" Format-FormatString="# ##0.##" Format-FormatType="Custom" SummaryType="Average" />
                   </CustomTotals>
               </dx:PivotGridField>
               <dx:PivotGridField ID="fieldEntite" AreaIndex="0" FieldName="Entite">
                   <HeaderStyle CssClass="  border-gradient border-gradient-right"  Font-Size="Large" />
                   <ValueStyle CssClass="  border-gradient border-gradient-right  border-gradient-top"  Font-Size="Large">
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

                  <dx:ASPxGridView ID="res_rep" Visible="false" runat="server" CssClass="" AutoGenerateColumns="False"  DataSourceID="rep_res">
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
  
                
            </Styles>

            <Border BorderStyle="Double" />
                  </dx:ASPxGridView>
                     
   </div>

    
      
  
    <div id="gvdiv" style="margin-top:30px">

      
      
    <a class="nav-btn btn" title="" id="A100" runat="server" onclick="Mosta_prj()"><i class="fa fa-expand"></i> Latest Data</a>   
   <a class="nav-btn btn"><dx:ASPxButton ID="ASPxButton13" CssClass="" ClientInstanceName="btnFilter" runat="server" Text="Clear Filter" AutoPostBack="false"
           >
            <ClientSideEvents Click="function(s, e) {
	           
                ASPxGridView1.ClearFilter();
            }" />
        </dx:ASPxButton>          </a>                                          

      <div id="main_gridview" class="MainContent">
              <div class="">
                <div class="">
                 
                  <br />
                    <br />
                
                </div>
                    <div class="" style="margin:10px;padding:10px;border-radius:25px">
              
                  
                          <div class="" style="display: none;">
                            <div class="">
                                <asp:SqlDataSource ID="SqlDataSourcePMBOK" runat="server"
                                    ConnectionString="Data Source=10.16.100.150;Initial Catalog=DB_A65362_qcdb;User Id=dzaidi;Password=S@Rp12*24;"
                                    SelectCommand="WITH ta1 AS (
                                        SELECT Projet, Valeur AS _acquises, SUM(Valeur) / SUM(Valeur) OVER() AS Weight_
                                        FROM (SELECT Projet, SUM(Valeur) AS Valeur FROM KPI_DPM_BaseData 
                                              WHERE YEAR(Mois) = 2024 AND [Indicateur de performance] = 'Maitrise des coûts { Heures acquises  }'
                                              GROUP BY Projet, [Indicateur de performance]) AS t2 
                                        GROUP BY Projet, Valeur
                                    ), ta2 AS (
                                        SELECT Projet, Valeur AS _dépensées, SUM(Valeur) / SUM(Valeur) OVER() AS Weight_
                                        FROM (SELECT Projet, SUM(Valeur) AS Valeur FROM KPI_DPM_BaseData 
                                              WHERE YEAR(Mois) = 2024 AND [Indicateur de performance] = 'Maitrise des coûts {  Heures dépensées cumulées }'
                                              GROUP BY Projet, [Indicateur de performance]) AS t2 
                                        GROUP BY Projet, Valeur
                                    )
                                    SELECT ta1.Projet, _acquises AS Budget_Prévu, _dépensées AS Budget_Réalisé, FORMAT(ta1.Weight_, 'P2') AS Weight_,
                                           (_dépensées / _acquises) AS E_, (_dépensées / _acquises) * ta1.Weight_ AS Impact_Pondéré_IPE 
                                    FROM ta1 
                                    INNER JOIN ta2 ON ta1.Projet = ta2.Projet
                                    ORDER BY Impact_Pondéré_IPE DESC;">
                                </asp:SqlDataSource>
                                <asp:GridView ID="GridViewPMBOK" runat="server" CssClass="table table-hover table-bordered text-center wide-table"
                                    AutoGenerateColumns="False" Theme="" DataSourceID="SqlDataSourcePMBOK" AutoGenerateEditButton="false" AutoGenerateDeleteButton="false" AutoGenerateSelectButton="true"
                                    AllowPaging="true" PageSize="20">
                                    <Columns>
                                        <asp:BoundField DataField="Projet" HeaderText="Projet" />
                                        <asp:BoundField DataField="Budget_Prévu" HeaderText="Budget Prévu" />
                                        <asp:BoundField DataField="Budget_Réalisé" HeaderText="Budget Réalisé" />
                                        <asp:TemplateField HeaderText="Weight">
                                            <ItemTemplate>
                                                <div class="progress">
                                                    <div class="progress-bar exclude" role="progressbar" style="width: <%# Convert.ToDouble(Eval("Weight_").ToString().TrimEnd('%')) %>%" aria-valuenow="<%# Eval("Weight_") %>" aria-valuemin="0" aria-valuemax="100"><%# Eval("Weight_") %></div>
                                                </div>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="E_" HeaderText="Efficacité" />
                                        <asp:BoundField DataField="Impact_Pondéré_IPE" HeaderText="Impact Pondéré IPE" />
                                    </Columns>
                                </asp:GridView>
                            </div>
                          </div>

                        
             <div class="print-container">


    <dx:ASPxGridView ID="ASPxGridView1"  Theme="" SettingsBehavior-ColumnResizeMode="Control"   Settings-HorizontalScrollBarMode="Visible"
                        CssClass="creative-grid" EnableTheming="false" EnableCallBacks="false" runat="server" AutoGenerateColumns="False" ClientInstanceName="ASPxGridView1" 
                            DataSourceID="main_ds" KeyFieldName="Id" OnInitNewRow="ASPxGridView1_InitNewRow" 
                              OnDetailRowExpandedChanged="grid_DetailRowExpandedChanged" >
                                <ClientSideEvents BatchEditStartEditing="onBatchEditStartEditing"  BatchEditEndEditing="onBatchEditEndEditing"/>
                             <SettingsPager PageSize="20">
            </SettingsPager>
               <SettingsCommandButton>
                   <EditButton ButtonType="Link" ></EditButton>
                            <NewButton ButtonType="Image">
                                <Image Url="~/img/addnew.png" Width="30px">
                                </Image>
                            </NewButton>
                            <DeleteButton ButtonType="Image">
                                <Image Url="~/img/delete2.gif" Width="30px">
                                </Image>
                            </DeleteButton>
                        </SettingsCommandButton>
  <SettingsEditing Mode="Batch" >
            <BatchEditSettings EditMode="Cell" StartEditAction="DblClick" />
            </SettingsEditing>

            <Settings ShowFilterRow="False" ShowGroupPanel="True"  ShowFilterRowMenu="True" ShowHeaderFilterButton="True" />
            <SettingsBehavior ConfirmDelete="True" AllowFocusedRow="True" AllowSelectSingleRowOnly="True" ColumnResizeMode="Control" />
            <SettingsPopup>
                <EditForm Modal="True" HorizontalAlign="Center" ShowHeader="False"  VerticalAlign="Middle" />
                <HeaderFilter>
                    <CalendarProperties EnableMultiSelect="True">
                    </CalendarProperties>
                </HeaderFilter>
            </SettingsPopup>
            <SettingsSearchPanel Visible="False" />
            <SettingsDetail AllowOnlyOneMasterRowExpanded="True" ShowDetailRow="True" />
            <SettingsContextMenu EnableColumnMenu="True" Enabled="True" EnableRowMenu="True">
            </SettingsContextMenu>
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
                 <dx:GridViewBandColumn VisibleIndex="0" Caption=""  AllowDragDrop="True">
                     <Columns>
                            <dx:GridViewBandColumn VisibleIndex="0" Caption=""  AllowDragDrop="True">
                    <Columns>
                         <dx:GridViewCommandColumn ShowEditButton="False" VisibleIndex="0" ShowNewButtonInHeader="True" ShowDeleteButton="True">
                            <HeaderStyle CssClass="d-print-none" />
    <CellStyle CssClass="d-print-none" />
                         </dx:GridViewCommandColumn>
                                             <dx:GridViewDataTextColumn FieldName="Id" ReadOnly="True" VisibleIndex="1">
                                                 <EditFormSettings Visible="False"></EditFormSettings>
                                             </dx:GridViewDataTextColumn>
                                             <dx:GridViewDataComboBoxColumn FieldName="Entite" width="30%"  VisibleIndex="2" >
                                                  <PropertiesComboBox DataSourceID="SqlDataSource2" ValueField="Entite" TextField="Entite">
                      
                </PropertiesComboBox>
                                             </dx:GridViewDataComboBoxColumn>
                                             <dx:GridViewDataTextColumn FieldName="DPM_KPI_Id" Visible="false" VisibleIndex="3" ></dx:GridViewDataTextColumn>
                                       <dx:GridViewDataDateColumn 
    FieldName="Date" 
    VisibleIndex="4" 
    PropertiesDateEdit-DisplayFormatString="dd MMM yyyy" 
    PropertiesDateEdit-EditFormatString="dd MMM yyyy">
</dx:GridViewDataDateColumn>
                    </Columns>
                </dx:GridViewBandColumn>
                                            

                <dx:GridViewBandColumn VisibleIndex="2" Caption="ACTUAL VALUES"   AllowDragDrop="True">
                    <Columns>
                         <dx:GridViewDataMemoColumn FieldName="Scheduled_Progress_PV" Caption="Scheduled Progress (%)" VisibleIndex="5" width="150">
                                                  <PropertiesMemoEdit DisplayFormatString="###.##%" />
                                 <CellStyle HorizontalAlign="Left"></CellStyle>
                                             </dx:GridViewDataMemoColumn>
                                             <dx:GridViewDataMemoColumn FieldName="Actual_Progress_EV" Caption="Actual Progress (%)" VisibleIndex="6"  width="150">
                                                  <PropertiesMemoEdit DisplayFormatString="###.##%" />
                                 <CellStyle HorizontalAlign="Left"></CellStyle>
                                             </dx:GridViewDataMemoColumn>
                                             <dx:GridViewDataMemoColumn FieldName="Budget_BAC" Caption="Budget (BAC)"  width="17%" VisibleIndex="7">
                                                  <PropertiesMemoEdit DisplayFormatString="### ### ### ### ###.## DZD" />
                                 <CellStyle HorizontalAlign="Left"></CellStyle>
                                             </dx:GridViewDataMemoColumn>
                                             <dx:GridViewDataMemoColumn FieldName="Costs_AC" Caption="Costs (AC)" width="17%" VisibleIndex="8">
                                                  <PropertiesMemoEdit DisplayFormatString="### ### ### ###.## DZD" />
                                 <CellStyle HorizontalAlign="Left"></CellStyle>
                                             </dx:GridViewDataMemoColumn>
                         <dx:GridViewDataMemoColumn FieldName="acp_" Caption="AP Progress (%)" VisibleIndex="9">
                                                  <PropertiesMemoEdit DisplayFormatString="###.##%" />
                                 <CellStyle HorizontalAlign="Left"></CellStyle>
                                             </dx:GridViewDataMemoColumn>
                    </Columns>
                    
                </dx:GridViewBandColumn>
                      <dx:GridViewBandColumn  VisibleIndex="4" Caption="Recorded " AllowDragDrop="True" >
                          <Columns>
                              <dx:GridViewDataTextColumn FieldName="Recorded_By"  width="7%" ReadOnly="true" Caption=" By" VisibleIndex="9">
                                <HeaderStyle CssClass="d-print-none" />
    <CellStyle CssClass="d-print-none" />
                              </dx:GridViewDataTextColumn>
                                             <dx:GridViewDataDateColumn FieldName="Recorded_Date" ReadOnly="true" Caption=" Date" VisibleIndex="10">
                                                <HeaderStyle CssClass="d-print-none" />
    <CellStyle CssClass="d-print-none" />
                                             </dx:GridViewDataDateColumn>
                          </Columns>
                         
                                                       <HeaderStyle CssClass="d-print-none" />
   
                      </dx:GridViewBandColumn>    
                     </Columns>
                 </dx:GridViewBandColumn>
                                
                                             
            </Columns>

                            <Templates>
                                    <StatusBar>
                      <dx:ASPxHyperLink ID="hlSave" runat="server" CssClass="btn btn-success text-white  " Text="Save changes">
                            <ClientSideEvents Click="function(s, e){ ASPxGridView1.UpdateEdit();}" />
                        </dx:ASPxHyperLink>
                        <dx:ASPxHyperLink ID="hlCancel" runat="server" CssClass="btn btn-primary  text-white  " Text="Cancel changes">
                            <ClientSideEvents Click="function(s, e){ ASPxGridView1.CancelEdit(); hf.Set('cnangedColumns', []); }" />
                        </dx:ASPxHyperLink>
                </StatusBar>
                                <DetailRow>
                                      
                                   
                                      
                                   
                                       <div class="">
              <div class="">
                
                <div class="">
                  <div class="  ">
                
                        <i class="">  
                                    <a id="nav_bar_icon" class="" style="font-size:x-large"   runat="server">Earned Value Analysis Report</a>

                                 </i>

                  </div>
            
                  
                   <div id="printdivcontent">
                <div class="">
<h3 class="">Entité: <asp:label  id="ent_lbl" Font-Bold="true" runat="server" Text='<%# Eval("Entite") %>' ></asp:label> &nbsp;&nbsp; As of: <asp:label id="Label3" Font-Bold="true" runat="server" Text='<%# Eval("Date", "{0:d MMM yyyy}") %>' ></asp:label> &nbsp;&nbsp;
     <strong>Approache:</strong> <asp:label id="Label10" Font-Bold="true" runat="server" Text='<%# DropDownList_Mode.SelectedValue %>' ></asp:label>  
     <br /> <strong>Budget at Completion (DZD):</strong> <asp:label id="Label8" Font-Bold="true" runat="server" Text='<%# string.Format("{0:### ### ### ###.###}", Eval("Budget_BAC")) %>' ></asp:label> &nbsp;&nbsp;             
      <strong>Actual Costs (DZD):</strong> <asp:label id="Label9" Font-Bold="true" runat="server" Text='<%# 
    string.Format("{0:### ### ### ###.###}", Eval("Costs_AC"))
  %>' ></asp:label> &nbsp;&nbsp;

    <strong>Shceduled Progress (%):</strong> <asp:label id="Label6" Font-Bold="true" runat="server" Text='<%# string.Format("{0:0.### %}", Eval("Scheduled_Progress_PV")) %>' >
 </asp:label> &nbsp;&nbsp;<strong>Actual Progress (%):</strong> <asp:label id="Label7" Font-Bold="true" runat="server" Text='<%# string.Format("{0:0.### %}", Eval("Actual_Progress_EV")) %>' ></asp:label> &nbsp;&nbsp;
<strong>Action Plan Average Progress (%):</strong><label  id="ap_prg_2"   style="font-weight:bold;font-size:x-large" ></label> 
  <%--  <asp:label id="Label12" Font-Bold="true" runat="server" ></asp:label>--%>
     &nbsp;&nbsp;
      

</h3>
        </div>  
                       
                    <div  style="margin:10px;padding:10px;border-radius:25px;width:100%">
                        
           
                        <dx:ASPxGridView ID="evm_report" runat="server" ClientInstanceName="gvProducts" AutoGenerateColumns="false" SettingsBehavior-ColumnResizeMode="Control" 
                           DataSourceID="SqlDataSource1" Settings-HorizontalScrollBarMode="Visible" width="100%"
                            EnableCallBacks="false" KeyFieldName="Id"  Theme="" OnDataBound="evm_rprt_DataBound" CssClass="aura-grid"
                             OnBeforePerformDataSelect="ASPxGridView1_BeforePerformDataSelect" OnInit="gvProducts_Init" OnHtmlDataCellPrepared="ASPxGridView2_HtmlDataCellPrepared" 
                            
                            >
                            <Settings ShowFilterRow="False" ShowFooter="false" ShowTitlePanel="true" />
                           <SettingsDetail ShowDetailButtons="true" ShowDetailRow="true" AllowOnlyOneMasterRowExpanded="true" />
                            <ClientSideEvents Init="function(s, e) { document.getElementById('ap_prg_2').innerHTML = (s.cpSummary*100.00).toFixed(2) + '%';}" />
                            <SettingsPager PageSize="40"></SettingsPager>
                                     <SettingsDataSecurity AllowEdit="False" AllowInsert="False" AllowDelete="False"></SettingsDataSecurity>
                                         <Columns>
                                             <dx:GridViewBandColumn VisibleIndex="0" Caption=""  AllowDragDrop="True">
                                                 <HeaderCaptionTemplate>
                                                     <div>
                                                                                            
                                                         <%--<asp:label id="Label7" Font-Bold="true" runat="server" Text='<%# string.Format("{0:0.### %}", Eval("avg_ap")) %>' ></asp:label>--%>
                                                     </div>
                                                 </HeaderCaptionTemplate>
                                                 <Columns>
                                                     
                                                        <dx:GridViewDataTextColumn FieldName="M_Id" VisibleIndex="3">
                                                
                                             </dx:GridViewDataTextColumn>
                                           <dx:GridViewDataTextColumn FieldName="Id" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                             <dx:GridViewDataTextColumn FieldName="Abbreviation" width="100" VisibleIndex="3"></dx:GridViewDataTextColumn>
                                             <dx:GridViewDataTextColumn FieldName="Name" width="500" VisibleIndex="3">
                                                 <DataItemTemplate>
                                                   <div >
                                                    <asp:Label ID="fm" runat="server" Style="width:100%" ToolTip='<%# Eval("Lexicon Deinition") %>' Text='<%# Eval("Name") %>' />

                                                   </div>
                                                 </DataItemTemplate>
                                             </dx:GridViewDataTextColumn>
                                            
                                             <dx:GridViewDataMemoColumn FieldName="Equation" width="500"  VisibleIndex="5">
                                                  <DataItemTemplate>
                                                      <div >
                                                        <asp:Label ID="floatingTextarea" runat="server" ToolTip='<%# Eval("How Used") %>' Text='<%# Eval("Equation") %>' />
  <%--<label for="floatingTextarea">Comments</label>--%>
</div>
                                                     <%--<textarea type="text" style="width:100%"  id="fm" readonly="readonly" aria-multiline="true" wrap="hard"  TextMode="MultiLine"  runat="server" title='<%# Eval("How Used") %>' value='<%# Eval("Equation") %>' />--%>
                                                 </DataItemTemplate>
                                                 
                                 <CellStyle HorizontalAlign="Left"></CellStyle>
                                             </dx:GridViewDataMemoColumn>
                                             <dx:GridViewDataMemoColumn FieldName="Value" width="300"  VisibleIndex="5">
                                                  <DataItemTemplate>
                                                      <div >
                                                        <asp:Label ID="fm" runat="server" Style="width:100%" ToolTip='<%# Eval("Value") %>' Text='<%# string.Format("{0:### ###.### MDA}", Eval("Value")) %>' />

                                                      </div>
                                                     
                                                 </DataItemTemplate>
 <PropertiesMemoEdit DisplayFormatString="### ### ### ### ##0.##" />
                                 <CellStyle HorizontalAlign="Left"></CellStyle>
                                             </dx:GridViewDataMemoColumn>
                                          <dx:GridViewDataMemoColumn FieldName="apap" HeaderStyle-Wrap="True" width="300" Caption="Action Plan Progress" VisibleIndex="6">
                                        
                                              <PropertiesMemoEdit DisplayFormatString="###.##%" />
                                          </dx:GridViewDataMemoColumn>
                                             
                                                 </Columns>
                                             </dx:GridViewBandColumn>
                                           
                                            
                                            
                                         </Columns>
                               <TotalSummary>
                <dx:ASPxSummaryItem FieldName="avg_ap"  ShowInColumn="Action Plan Progress" DisplayFormat="Average Action Plan Progress : {0:P2}" SummaryType="Average" />
                                            

            </TotalSummary>
                            <Templates>
                              
                                <DetailRow>
                                          <div class="col-lg-12">
              <div class="card card-stats card-avatar ">
                <div class=" -icon  ">
                  <div class="  ">
                 <i class="fa fa-tasks fnt_ex" aria-hidden="true"></i>
                        <i class="">  
                                     <a id="nav_bar_icon" class="" style="font-size:x-large"   runat="server">Catch up Plan</a>
                             
                                 </i>
                   
                  </div>
                
                 
                                       <h4 class="  " >Average Action Plan Progress:&nbsp;
                                    <label  id="ap_prg_1"   style="font-weight:bold;font-size:large" ></label>
                                           
                                           to recover the KPI -&nbsp; <asp:label id="ent_lbl" Font-Bold="true" runat="server" Text='<%# Eval("Name") %>' ></asp:label>
                                           (<asp:label id="Label11" Font-Bold="true" runat="server" Text='<%# Eval("Abbreviation") %>' ></asp:label>)
                                       </h4>
             
               
                </div>
                  
                   
                    
                      <dx:ASPxGridView ID="ASPxGridView3" runat="server" AutoGenerateColumns="False" EnableTheming="False"    SettingsBehavior-ColumnResizeMode="Control"  CssClass="id" Theme=""
                                               SettingsDetail-ShowDetailRow="False" OnBeforePerformDataSelect="ASPxGridView3_BeforePerformDataSelect" OnInitNewRow="ASPxGridView3_InitNewRow"
                                               ClientInstanceName="griddt" EnableCallBacks="false"  Settings-HorizontalScrollBarMode="Visible" 
                                               OnDataBound="ASPxGridView3_DataBound" DataSourceID="detailgv" KeyFieldName="Id">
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
                                                           <dx:ASPxHyperLink ID="hlSave" runat="server" CssClass="btn btn-danger text-white " Text="Save changes">
                                                               <ClientSideEvents Click="function(s, e){ griddt.UpdateEdit(); }" />
                                                           </dx:ASPxHyperLink>
                                                           <dx:ASPxHyperLink ID="hlCancel" runat="server" CssClass="btn btn-primary  text-white " Text="Cancel changes">
                                                               <ClientSideEvents Click="function(s, e){ griddt.CancelEdit(); hf.Set('cnangedColumns', []); }" />
                                                           </dx:ASPxHyperLink>
                                                       </div>
                                                   </StatusBar>
                                                 
                                                   <DetailRow>
                                                       <div class="   btn-watning !important">
                                                           <i class="fa fa-exclamation fnt_ex" aria-hidden="true"></i>
                                                           <i class="">
                                                               <a id="nav_bar_icon" class="" style="font-size: x-large" runat="server">Will be Developped for further required analysis regarding the above action</a>

                                                           </i>

                                                       </div>
                                                   </DetailRow>
                                                
                                               </Templates>
                                               <ClientSideEvents EndCallback="OnEndCallback" BeginCallback="OnBeginCallback" CallbackError="OnCallbackError" BatchEditStartEditing="onBatchEditStartEditing" BatchEditEndEditing="onBatchEditEndEditing
                            "
                                                   Init="function(s, e) { 
                           
                            var lb1 = document.getElementById('ap_prg_1');
                            
                           var act_w = s.cpSummary;
                            var w2 = s.cpWp_sum;
                        
       
                            lb1.innerHTML = (s.cpSummary*100.00).toFixed(2) + '%';
                          
                             }" />

                                               <SettingsDetail AllowOnlyOneMasterRowExpanded="True" ShowDetailRow="true" ShowDetailButtons="true" />


                                               <SettingsEditing Mode="Batch">
                                                   <BatchEditSettings EditMode="Cell" StartEditAction="DblClick" />
                                                   
                                               </SettingsEditing>
                                               <Settings ShowFilterRow="False" ShowTitlePanel="true" />
                                               <SettingsBehavior ConfirmDelete="True" ColumnResizeMode="Control" AllowFocusedRow="True"></SettingsBehavior>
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
                                             <Columns>
    <dx:GridViewCommandColumn ShowNewButtonInHeader="True" VisibleIndex="0" ShowDeleteButton="True">
        <HeaderStyle BackColor="#E0E0E0" />
    </dx:GridViewCommandColumn>
    

    <dx:GridViewDataTextColumn FieldName="Id" ReadOnly="True" VisibleIndex="1">
        <EditFormSettings Visible="False"></EditFormSettings>
        <CellStyle BackColor="#F5F5F5"></CellStyle>
        <HeaderStyle BackColor="#B0B0B0" ForeColor="White"></HeaderStyle>
    </dx:GridViewDataTextColumn>
    <dx:GridViewDataTextColumn FieldName="Ecart_Id" VisibleIndex="2">
        <CellStyle BackColor="#F5F5F5"></CellStyle>
        <HeaderStyle BackColor="#B0B0B0" ForeColor="White"></HeaderStyle>
    </dx:GridViewDataTextColumn>
    
    <dx:GridViewDataTextColumn FieldName="Entite" VisibleIndex="3" width="250" readonly="true">
      
        <CellStyle BackColor="#E6F3FF"></CellStyle>
        <HeaderStyle BackColor="#2E86C1" ForeColor="White"></HeaderStyle>
    </dx:GridViewDataTextColumn>
    
 
    <dx:GridViewDataMemoColumn FieldName="Causes" VisibleIndex="4" width="250">
        <CellStyle BackColor="#E8F5E9"></CellStyle>
        <HeaderStyle BackColor="#27AE60" ForeColor="White"></HeaderStyle>
    </dx:GridViewDataMemoColumn>
    <dx:GridViewDataMemoColumn FieldName="Actions" VisibleIndex="5" width="250">
        <CellStyle BackColor="#E8F5E9"></CellStyle>
        <HeaderStyle BackColor="#27AE60" ForeColor="White"></HeaderStyle>
    </dx:GridViewDataMemoColumn>
    <dx:GridViewDataTextColumn FieldName="Responsable" VisibleIndex="6">
        <CellStyle BackColor="#E8F5E9"></CellStyle>
        <HeaderStyle BackColor="#27AE60" ForeColor="White"></HeaderStyle>
    </dx:GridViewDataTextColumn>
    
    <dx:GridViewDataDateColumn FieldName="echeance" Settings-AllowHeaderFilter="true" VisibleIndex="7">
        <CellStyle BackColor="#FFF9C4"></CellStyle>
        <HeaderStyle BackColor="#F39C12" ForeColor="White"></HeaderStyle>
    </dx:GridViewDataDateColumn>
    <dx:GridViewDataTextColumn FieldName="Taux_d_avancement" VisibleIndex="8">
        <PropertiesTextEdit DisplayFormatString="###.##%" />
        <CellStyle HorizontalAlign="Center" BackColor="#FFF9C4"></CellStyle>
        <HeaderStyle BackColor="#F39C12" ForeColor="White"></HeaderStyle>
    </dx:GridViewDataTextColumn>
    <dx:GridViewDataTextColumn FieldName="Action_Weight_" VisibleIndex="9">
        <PropertiesTextEdit DisplayFormatString="###.##%" />
        <CellStyle HorizontalAlign="Center" BackColor="#FFF9C4"></CellStyle>
        <HeaderStyle BackColor="#F39C12" ForeColor="White"></HeaderStyle>
    </dx:GridViewDataTextColumn>
    <dx:GridViewDataTextColumn FieldName="Progress_Weight_Wise" ReadOnly="True" VisibleIndex="10">
        <PropertiesTextEdit DisplayFormatString="###.##%" />
        <CellStyle HorizontalAlign="Center" BackColor="#FFF9C4"></CellStyle>
        <HeaderStyle BackColor="#F39C12" ForeColor="White"></HeaderStyle>
    </dx:GridViewDataTextColumn>
   
    <dx:GridViewDataDateColumn FieldName="Completion_date" Settings-AllowHeaderFilter="true" VisibleIndex="11">
        <CellStyle BackColor="#F3E5F5"></CellStyle>
        <HeaderStyle BackColor="#8E44AD" ForeColor="White"></HeaderStyle>
    </dx:GridViewDataDateColumn>
    <dx:GridViewDataMemoColumn FieldName="Commentaires" VisibleIndex="12" width="250">
        <CellStyle BackColor="#F3E5F5"></CellStyle>
        <HeaderStyle BackColor="#8E44AD" ForeColor="White"></HeaderStyle>
    </dx:GridViewDataMemoColumn>
    <dx:GridViewDataMemoColumn FieldName="Revue" VisibleIndex="13">
        <CellStyle BackColor="#F3E5F5"></CellStyle>
        <HeaderStyle BackColor="#8E44AD" ForeColor="White"></HeaderStyle>
    </dx:GridViewDataMemoColumn>
    <dx:GridViewDataTextColumn FieldName="Fondee" VisibleIndex="14">
        <CellStyle BackColor="#F3E5F5"></CellStyle>
        <HeaderStyle BackColor="#8E44AD" ForeColor="White"></HeaderStyle>
    </dx:GridViewDataTextColumn>
    <dx:GridViewDataMemoColumn FieldName="Criteres_Effectivite" VisibleIndex="15" width="250">
        <CellStyle BackColor="#F3E5F5"></CellStyle>
        <HeaderStyle BackColor="#8E44AD" ForeColor="White"></HeaderStyle>
    </dx:GridViewDataMemoColumn>
    <dx:GridViewDataMemoColumn FieldName="Criteres_Effecacite" VisibleIndex="16" width="250">
        <CellStyle BackColor="#F3E5F5"></CellStyle>
        <HeaderStyle BackColor="#8E44AD" ForeColor="White"></HeaderStyle>
    </dx:GridViewDataMemoColumn>
    

    <dx:GridViewDataTextColumn FieldName="Recorded_By" VisibleIndex="17" width="150">
        <CellStyle BackColor="#FFF3E0"></CellStyle>
        <HeaderStyle BackColor="#E67E22" ForeColor="White"></HeaderStyle>
    </dx:GridViewDataTextColumn>
    <dx:GridViewDataDateColumn FieldName="Recorded_Date" Settings-AllowHeaderFilter="true" VisibleIndex="18">
        <CellStyle BackColor="#FFF3E0"></CellStyle>
        <HeaderStyle BackColor="#E67E22" ForeColor="White"></HeaderStyle>
    </dx:GridViewDataDateColumn>
</Columns>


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
                          <TotalSummary>
                <dx:ASPxSummaryItem FieldName="WP" ShowInColumn="WP" SummaryType="Sum" />
                               <dx:ASPxSummaryItem FieldName="Action_Weight_" ShowInColumn="Action Weight" SummaryType="Sum" />
                          

            </TotalSummary>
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
                            <DetailButton CssClass="d-print-none"></DetailButton>
                       
                        </Styles>

                      

                    </dx:ASPxGridView>
                                           <asp:SqlDataSource ID="detailgv" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:tim17 %>' 
                                               DeleteCommand="DELETE FROM [Action_Plan_RDD_Resultats_des_audits] WHERE [Id] = @original_Id AND [Entite] = @original_Entite AND (([Ecart_Id] = @original_Ecart_Id) OR ([Ecart_Id] IS NULL AND @original_Ecart_Id IS NULL)) AND (([Causes] = @original_Causes) OR ([Causes] IS NULL AND @original_Causes IS NULL)) AND (([Actions] = @original_Actions) OR ([Actions] IS NULL AND @original_Actions IS NULL)) AND (([echeance] = @original_echeance) OR ([echeance] IS NULL AND @original_echeance IS NULL)) AND (([Taux_d_avancement] = @original_Taux_d_avancement) OR ([Taux_d_avancement] IS NULL AND @original_Taux_d_avancement IS NULL)) AND (([Commentaires] = @original_Commentaires) OR ([Commentaires] IS NULL AND @original_Commentaires IS NULL)) AND (([Recorded_By] = @original_Recorded_By) OR ([Recorded_By] IS NULL AND @original_Recorded_By IS NULL)) AND (([Recorded_Date] = @original_Recorded_Date) OR ([Recorded_Date] IS NULL AND @original_Recorded_Date IS NULL)) AND (([Responsable] = @original_Responsable) OR ([Responsable] IS NULL AND @original_Responsable IS NULL)) AND (([Action_Weight_] = @original_Action_Weight_) OR ([Action_Weight_] IS NULL AND @original_Action_Weight_ IS NULL)) AND (([Completion_date] = @original_Completion_date) OR ([Completion_date] IS NULL AND @original_Completion_date IS NULL)) AND (([Revue] = @original_Revue) OR ([Revue] IS NULL AND @original_Revue IS NULL)) AND (([Fondee] = @original_Fondee) OR ([Fondee] IS NULL AND @original_Fondee IS NULL)) AND (([Criteres_Effectivite] = @original_Criteres_Effectivite) OR ([Criteres_Effectivite] IS NULL AND @original_Criteres_Effectivite IS NULL)) AND (([Criteres_Effecacite] = @original_Criteres_Effecacite) OR ([Criteres_Effecacite] IS NULL AND @original_Criteres_Effecacite IS NULL))" 
                                               InsertCommand="INSERT INTO [Action_Plan_RDD_Resultats_des_audits] ([Entite], [Ecart_Id], [Causes], [Actions], [echeance], [Taux_d_avancement], [Commentaires], [Recorded_By], [Recorded_Date], [Responsable], [Action_Weight_], [Completion_date], [Revue], [Fondee], [Criteres_Effectivite], [Criteres_Effecacite]) VALUES (@Entite, @Ecart_Id, @Causes, @Actions, @echeance, @Taux_d_avancement, @Commentaires, @Recorded_By, @Recorded_Date, @Responsable, @Action_Weight_, @Completion_date, @Revue, @Fondee, @Criteres_Effectivite, @Criteres_Effecacite)" OldValuesParameterFormatString="original_{0}"
                                              SelectCommand="select *,[dbo].[udf_GetNumeric](Recorded_By) kpi_id,Action_Weight_*[Taux_d_avancement] WP from [dbo].[Action_Plan_RDD_Resultats_des_audits]
where Recorded_By like '%dpm_kpi%' and ([Entite] = @Ent )  and [dbo].[udf_GetNumeric](Recorded_By) = @kpi_id
 ORDER BY [Id] DESC"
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
                                <asp:SessionParameter SessionField="kpi_id" Name="kpi_id" Type="Int16"></asp:SessionParameter>
                                <asp:SessionParameter SessionField="rcrd_id" Name="rcrd_id" Type="String"></asp:SessionParameter>
                            <asp:SessionParameter SessionField="Ent" Name="Ent" Type="String"></asp:SessionParameter>
                            <asp:SessionParameter SessionField="Date" Name="Date" Type="DateTime"></asp:SessionParameter>
                     </SelectParameters>
                    </asp:SqlDataSource>

               
                <div class="card-footer">
                 
                </div>
              </div>
            </div>

                                </DetailRow>
                            </Templates>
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
                         <Cell wrap="true"></Cell>
                        </Styles>
                                 </dx:ASPxGridView>
                 

                                                   


                  </div>

                </div>                            
</div>
                <div class="card-footer">
              
                    <a>
                    <span class="material-icons fnt_ex">
print
</span><input type="button" style="border:none"  value="Print" onclick="PrintDiv();"/> </a>
                </div>
              </div>
            </div>
                                                    
                                </DetailRow>
                            </Templates>

                                 <Images>
                     <DetailCollapsedButton Url="~/img/800px-Arrow-right-small.svg.png" Width="20px"  >
                    
 
                     </DetailCollapsedButton>
                     <DetailExpandedButton Url="~/img/arrowup.gif" ToolTip="Fermer le plan d'action" Width="50px" >
                     
                     </DetailExpandedButton>
                     <FilterRowButton Url="~/img/stteing.png" Width="15px">
                     </FilterRowButton>
                <ParentGroupRows Url="~/img/add+photo+plus+upload+icon-1320184041118793911.png" Width="20px"></ParentGroupRows>
                <ExpandedButton  Url="~/img/120px-Eo_circle_purple_arrow-up.svg.png" Width="32px"></ExpandedButton>
                <CollapsedButton  Url="~/img/120px-Eo_circle_purple_arrow-right.svg.png" Width="32px"></CollapsedButton>
                 </Images>
              <Styles AdaptiveDetailButtonWidth="22">
                <GroupRow  Font-Names="Arial"  CssClass="nav-btn" Font-Size="12pt"></GroupRow>
                <GroupPanel CssClass="card card-body"/>
                <PagerBottomPanel CssClass="card card-body">
              </PagerBottomPanel>
              <header wrap="true"></header>
            <Cell CssClass="divider"></Cell>
                        </Styles>


                                     </dx:ASPxGridView>
</div>
                        <asp:SqlDataSource ID="main_ds" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:tim17 %>'
                                         DeleteCommand="DELETE FROM [DPM_KPI_Details] WHERE [Id] = @original_Id AND [Entite] = @original_Entite AND (([DPM_KPI_Id] = @original_DPM_KPI_Id) OR ([DPM_KPI_Id] IS NULL AND @original_DPM_KPI_Id IS NULL)) AND [Date] = @original_Date AND (([Scheduled_Progress_PV] = @original_Scheduled_Progress_PV) OR ([Scheduled_Progress_PV] IS NULL AND @original_Scheduled_Progress_PV IS NULL)) AND (([Actual_Progress_EV] = @original_Actual_Progress_EV) OR ([Actual_Progress_EV] IS NULL AND @original_Actual_Progress_EV IS NULL)) AND (([Budget_BAC] = @original_Budget_BAC) OR ([Budget_BAC] IS NULL AND @original_Budget_BAC IS NULL)) AND (([Costs_AC] = @original_Costs_AC) OR ([Costs_AC] IS NULL AND @original_Costs_AC IS NULL)) AND (([Recorded_By] = @original_Recorded_By) OR ([Recorded_By] IS NULL AND @original_Recorded_By IS NULL)) AND (([Recorded_Date] = @original_Recorded_Date) OR ([Recorded_Date] IS NULL AND @original_Recorded_Date IS NULL))"
                                         InsertCommand="INSERT INTO [DPM_KPI_Details] ([Entite], [DPM_KPI_Id], [Date], [Scheduled_Progress_PV], [Actual_Progress_EV], [Budget_BAC], [Costs_AC], [Recorded_By], [Recorded_Date]) VALUES (@Entite, @DPM_KPI_Id, @Date, @Scheduled_Progress_PV, @Actual_Progress_EV, @Budget_BAC, @Costs_AC, @Recorded_By, @Recorded_Date)"
                                         OldValuesParameterFormatString="original_{0}"
                                         SelectCommand="select t1.*, pr acp_,acp_oall from (
                                            select Entite,pr,avg(pr) over() acp_oall from (
                                            select Entite,avg(pr) over(partition by Entite)  pr from (select *,DB_A65362_qcdb.[dbo].[udf_GetNumeric]([Recorded_By]) kpi_id,SUM([Taux_d_avancement]*[Action_Weight_]) Over(partition by Entite, DB_A65362_qcdb.[dbo].[udf_GetNumeric]([Recorded_By])) pr from [DB_A65362_qcdb].[dbo].[Action_Plan_RDD_Resultats_des_audits] where [Recorded_By] like '%dpm_kpi%' )t1
                                            
                                            group by Entite,pr) t0 group by Entite,pr)t2 right join DB_A65362_qcdb.[dbo].[DPM_KPI_Details] t1 on t1.Entite = t2.Entite
                                            
                                            order by Entite, id desc"
                                         UpdateCommand="UPDATE [DPM_KPI_Details] SET [Entite] = @Entite, [DPM_KPI_Id] = @DPM_KPI_Id, [Date] = @Date, [Scheduled_Progress_PV] = @Scheduled_Progress_PV, [Actual_Progress_EV] = @Actual_Progress_EV, [Budget_BAC] = @Budget_BAC, [Costs_AC] = @Costs_AC, [Recorded_By] = @Recorded_By, [Recorded_Date] = @Recorded_Date WHERE [Id] = @original_Id AND [Entite] = @original_Entite AND (([DPM_KPI_Id] = @original_DPM_KPI_Id) OR ([DPM_KPI_Id] IS NULL AND @original_DPM_KPI_Id IS NULL)) AND [Date] = @original_Date AND (([Scheduled_Progress_PV] = @original_Scheduled_Progress_PV) OR ([Scheduled_Progress_PV] IS NULL AND @original_Scheduled_Progress_PV IS NULL)) AND (([Actual_Progress_EV] = @original_Actual_Progress_EV) OR ([Actual_Progress_EV] IS NULL AND @original_Actual_Progress_EV IS NULL)) AND (([Budget_BAC] = @original_Budget_BAC) OR ([Budget_BAC] IS NULL AND @original_Budget_BAC IS NULL)) AND (([Costs_AC] = @original_Costs_AC) OR ([Costs_AC] IS NULL AND @original_Costs_AC IS NULL)) AND (([Recorded_By] = @original_Recorded_By) OR ([Recorded_By] IS NULL AND @original_Recorded_By IS NULL)) AND (([Recorded_Date] = @original_Recorded_Date) OR ([Recorded_Date] IS NULL AND @original_Recorded_Date IS NULL))">

                                         <DeleteParameters>
                                             <asp:Parameter Name="original_Id" Type="Int32"></asp:Parameter>
                                             <asp:Parameter Name="original_Entite" Type="String"></asp:Parameter>
                                             <asp:Parameter Name="original_DPM_KPI_Id" Type="String"></asp:Parameter>
                                             <asp:Parameter DbType="Date" Name="original_Date"></asp:Parameter>
                                             <asp:Parameter Name="original_Scheduled_Progress_PV" Type="Decimal"></asp:Parameter>
                                             <asp:Parameter Name="original_Actual_Progress_EV" Type="Decimal"></asp:Parameter>
                                             <asp:Parameter Name="original_Budget_BAC" Type="Decimal"></asp:Parameter>
                                             <asp:Parameter Name="original_Costs_AC" Type="Decimal"></asp:Parameter>
                                             <asp:Parameter Name="original_Recorded_By" Type="String"></asp:Parameter>
                                             <asp:Parameter Name="original_Recorded_Date" Type="DateTime"></asp:Parameter>
                                         </DeleteParameters>
                                         <InsertParameters>
                                             <asp:Parameter Name="Entite" Type="String"></asp:Parameter>
                                             <asp:Parameter Name="DPM_KPI_Id" Type="String"></asp:Parameter>
                                             <asp:Parameter DbType="Date" Name="Date"></asp:Parameter>
                                             <asp:Parameter Name="Scheduled_Progress_PV" Type="Decimal"></asp:Parameter>
                                             <asp:Parameter Name="Actual_Progress_EV" Type="Decimal"></asp:Parameter>
                                             <asp:Parameter Name="Budget_BAC" Type="Decimal"></asp:Parameter>
                                             <asp:Parameter Name="Costs_AC" Type="Decimal"></asp:Parameter>
                                             <asp:Parameter Name="Recorded_By" Type="String"></asp:Parameter>
                                             <asp:Parameter Name="Recorded_Date" Type="DateTime"></asp:Parameter>
                                         </InsertParameters>
                                         <UpdateParameters>
                                             <asp:Parameter Name="Entite" Type="String"></asp:Parameter>
                                             <asp:Parameter Name="DPM_KPI_Id" Type="String"></asp:Parameter>
                                             <asp:Parameter DbType="Date" Name="Date"></asp:Parameter>
                                             <asp:Parameter Name="Scheduled_Progress_PV" Type="Decimal"></asp:Parameter>
                                             <asp:Parameter Name="Actual_Progress_EV" Type="Decimal"></asp:Parameter>
                                             <asp:Parameter Name="Budget_BAC" Type="Decimal"></asp:Parameter>
                                             <asp:Parameter Name="Costs_AC" Type="Decimal"></asp:Parameter>
                                             <asp:Parameter Name="Recorded_By" Type="String"></asp:Parameter>
                                             <asp:Parameter Name="Recorded_Date" Type="DateTime"></asp:Parameter>
                                             <asp:Parameter Name="original_Id" Type="Int32"></asp:Parameter>
                                             <asp:Parameter Name="original_Entite" Type="String"></asp:Parameter>
                                             <asp:Parameter Name="original_DPM_KPI_Id" Type="String"></asp:Parameter>
                                             <asp:Parameter DbType="Date" Name="original_Date"></asp:Parameter>
                                             <asp:Parameter Name="original_Scheduled_Progress_PV" Type="Decimal"></asp:Parameter>
                                             <asp:Parameter Name="original_Actual_Progress_EV" Type="Decimal"></asp:Parameter>
                                             <asp:Parameter Name="original_Budget_BAC" Type="Decimal"></asp:Parameter>
                                             <asp:Parameter Name="original_Costs_AC" Type="Decimal"></asp:Parameter>
                                             <asp:Parameter Name="original_Recorded_By" Type="String"></asp:Parameter>
                                             <asp:Parameter Name="original_Recorded_Date" Type="DateTime"></asp:Parameter>
                                         </UpdateParameters>
                             <SelectParameters>
                  <asp:SessionParameter Name="Ent" SessionField="Ent" Type="String" />
                                 </SelectParameters>
                                     </asp:SqlDataSource>
                       
             
                  </div>
                <div class="">
               
                </div>
              </div>
            </div>

                                                  



                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:depdb %>" SelectCommand="SELECT *     FROM           dbo.Entite_List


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
                                <asp:SqlDataSource ID="ds_SP_Overall_DPM_KPIs_1" runat="server" ConnectionString="<%$ ConnectionStrings:tim17 %>" 
                                   SelectCommandType="StoredProcedure"
                                  SelectCommand="SP_Overall_DPM_KPIs_1">
                    <SelectParameters>
                  
                        <%--<asp:SessionParameter Name="Date" SessionField="Date" Type="String" />--%>
                        <asp:SessionParameter Name="Method" SessionField="Method" Type="String" />
                        
            </SelectParameters>

                </asp:SqlDataSource>
                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:tim17 %>" 
                                   SelectCommandType="StoredProcedure"
                                  SelectCommand="SP_EVM_Report_1">
                    <SelectParameters>
                  <asp:SessionParameter Name="Ent" SessionField="Ent" Type="String" />
                        <asp:SessionParameter Name="Date" SessionField="Date" Type="String" />
                        <asp:SessionParameter Name="Method" SessionField="Method" Type="String" />
                        <asp:SessionParameter Name="rcrd_id1" SessionField="rcrd_id1" Type="Int16" />
                        
            </SelectParameters>

                </asp:SqlDataSource>
</div>
           
          
  
  
  <br><br>
<div class="tab-content tab2">
<div class="creative-grid">
            <h2>Suivi des Objectifs et KPI Master des Projets</h2><strong>&nbsp  <h4>(Issue de la charte du projet)</h4></strong>
</div>
<asp:SqlDataSource ID="SqlDataSourceKPI" runat="server"
    ConnectionString="<%$ ConnectionStrings:tim17 %>"
    SelectCommand="SELECT IdObjectif, CodeObjectif, ObjectifPrincipal, IndicateurKPI, Cible, Entite 
,(select sum([Progress_Weight_Wise])    from [DB_A65362_qcdb].[dbo].[Action_Plan_RDD_Resultats_des_audits] 
where Recorded_By like '%Master_Kpi%' and Objectifs_KPI_Projet.IdObjectif = Ecart_Id )  as ActionPlanProgress

                   FROM Objectifs_KPI_Projet 
                   ORDER BY CodeObjectif"
    InsertCommand="INSERT INTO Objectifs_KPI_Projet 
                   (CodeObjectif, ObjectifPrincipal, IndicateurKPI, Cible, Entite) 
                   VALUES (@CodeObjectif, @ObjectifPrincipal, @IndicateurKPI, @Cible, @Entite)"
    UpdateCommand="UPDATE Objectifs_KPI_Projet 
                   SET CodeObjectif = @CodeObjectif, 
                       ObjectifPrincipal = @ObjectifPrincipal, 
                       IndicateurKPI = @IndicateurKPI, 
                       Cible = @Cible,
                       Entite = @Entite
                   WHERE IdObjectif = @IdObjectif"
    DeleteCommand="DELETE FROM Objectifs_KPI_Projet 
                   WHERE IdObjectif = @IdObjectif">

    <InsertParameters>
        <asp:Parameter Name="CodeObjectif"      Type="String" />
        <asp:Parameter Name="ObjectifPrincipal" Type="String" />
        <asp:Parameter Name="IndicateurKPI"     Type="String" />
        <asp:Parameter Name="Cible"             Type="String" />
        <asp:Parameter Name="Entite"            Type="String" />
    </InsertParameters>
    <UpdateParameters>
        <asp:Parameter Name="IdObjectif"        Type="Int32" />
        <asp:Parameter Name="CodeObjectif"      Type="String" />
        <asp:Parameter Name="ObjectifPrincipal" Type="String" />
        <asp:Parameter Name="IndicateurKPI"     Type="String" />
        <asp:Parameter Name="Cible"             Type="String" />
        <asp:Parameter Name="Entite"            Type="String" />
    </UpdateParameters>
    <DeleteParameters>
        <asp:Parameter Name="IdObjectif" Type="Int32" />
    </DeleteParameters>
</asp:SqlDataSource>

<dx:ASPxGridView ID="gridKPI" runat="server"
                DataSourceID="SqlDataSourceKPI"
                KeyFieldName="IdObjectif"
                Width="100%"
                EnableTheming="true"
                Theme=""
                ClientInstanceName="griddt"
                SettingsBehavior-ConfirmDelete="true"
                SettingsBehavior-ColumnResizeMode="Control"
                SettingsBehavior-EnableCustomizationWindow="false"
                SettingsPager-PageSize="15"
                Settings-ShowFilterRow="false"
                Settings-ShowGroupPanel="false"
                Settings-ShowFilterBar="Auto"
                SettingsEditing-Mode="Inline"
                CssClass="creative-grid"
               EnableCallBacks="true"
                SettingsText-ConfirmDelete="Confirmez-vous la suppression de cet objectif ?">
<SettingsDetail AllowOnlyOneMasterRowExpanded="True" ShowDetailRow="True" />
                <SettingsSearchPanel Visible="false" />
  <Images>
                            <DetailCollapsedButton Url="~/img/800px-Arrow-right-small.svg.png" Width="20px">
                            </DetailCollapsedButton>
                            <DetailExpandedButton Url="~/img/arrowup.gif" ToolTip="Fermer le plan d'action" Width="50px">
                            </DetailExpandedButton>
                            <FilterRowButton Url="~/img/stteing.png" Width="15px">
                            </FilterRowButton>
                            <ParentGroupRows Url="~/img/add+photo+plus+upload+icon-1320184041118793911.png" Width="20px"></ParentGroupRows>
                        </Images>
                <Columns>
                    <dx:GridViewCommandColumn ShowEditButton="true" ShowDeleteButton="true"  ShowNewButtonInHeader="true" Width="120px">
                        <HeaderStyle CssClass="d-print-none" />
    <CellStyle CssClass="d-print-none" />
                    </dx:GridViewCommandColumn>

                    <dx:GridViewDataTextColumn FieldName="CodeObjectif" Caption="Code" Width="90px" />
                    <dx:GridViewDataComboBoxColumn FieldName="Entite" width="17%" VisibleIndex="2" >
                                                  <PropertiesComboBox DataSourceID="SqlDataSource2" ValueField="Entite" TextField="Entite">
                      
                </PropertiesComboBox>
                                             </dx:GridViewDataComboBoxColumn>

                    <dx:GridViewDataTextColumn FieldName="ObjectifPrincipal" Caption="Objectif Principal" />
                    <dx:GridViewDataTextColumn FieldName="IndicateurKPI" Caption="Indicateur KPI" />
                    <dx:GridViewDataTextColumn FieldName="Cible" Caption="Cible" />
                    <dx:GridViewDataTextColumn FieldName="ActionPlanProgress" Caption="Taux d'avancement % Plan d'action" >
                        <DataItemTemplate>
        <div style="position:relative; height:26px; line-height:26px; font-weight:bold; font-size: xx-large;">
            
            <div style="position:absolute; top:0; left:0; width:100%; height:100%; background:#eee; border-radius:4px; overflow:hidden;">
               
                <div class="criticity-bar" 
                     style="width:0%; height:100%; transition:width 0.6s ease;"
                     data-score='<%# Eval("ActionPlanProgress") %>'>
                </div>
            </div>
         
            <span style="position:relative; z-index:2; padding:0 8px; color:#333;">
                <%# Eval("ActionPlanProgress", "{0:P2}") %>
            </span>
        </div>
    </DataItemTemplate>
                    </dx:GridViewDataTextColumn>

                 
                   
                </Columns>

 
                <Templates>
                    <DetailRow>
                                  <div class="col-lg-12">
              <div class="card card-stats card-avatar ">
                
                  
                 
                    
                      <dx:ASPxGridView ID="ASPxGridView3" runat="server" AutoGenerateColumns="False" EnableTheming="False" CssClass="aura-grid"  SettingsBehavior-ColumnResizeMode="Control"
                                               Theme="" SettingsDetail-ShowDetailRow="False" Settings-HorizontalScrollBarMode="Visible"
                                               OnInitNewRow="kpigv_InitNewRow" OnBeforePerformDataSelect="KPIgv_BeforePerformDataSelect" OnDataBound="ASPxGridView3_DataBound"
                                               ClientInstanceName="grid" EnableCallBacks="true"
                                                DataSourceID="detailgv1" KeyFieldName="Id">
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
                                                   <TitlePanel>
                                                       <div style="text-align: right">
                                                           <dx:ASPxHyperLink ID="hlSave" runat="server" CssClass="btn btn-danger text-white" Text="Save changes">
                                                               <ClientSideEvents Click="function(s, e){ griddt.UpdateEdit(); }" />
                                                           </dx:ASPxHyperLink>
                                                           <dx:ASPxHyperLink ID="hlCancel" runat="server" CssClass="btn btn-primary text-white " Text="Cancel changes">
                                                               <ClientSideEvents Click="function(s, e){ griddt.CancelEdit(); hf.Set('cnangedColumns', []); }" />
                                                           </dx:ASPxHyperLink>
                                                       </div>
                                                   </TitlePanel>
                                                   <%-- Risque Opprtunity --%>
                                                   <DetailRow>
                                                       <div class="   btn-watning !important">
                                                           <i class="fa fa-exclamation fnt_ex" aria-hidden="true"></i>
                                                           <i class="">
                                                               <a id="nav_bar_icon" class="" style="font-size: x-large" runat="server">Will be Developped for further required analysis regarding the above action</a>

                                                           </i>

                                                       </div>
                                                   </DetailRow>
                                                   <%--Risque Opportunity --%>
                                               </Templates>
                                               <ClientSideEvents EndCallback="OnEndCallback" BeginCallback="OnBeginCallback" CallbackError="OnCallbackError" BatchEditStartEditing="onBatchEditStartEditing" BatchEditEndEditing="onBatchEditEndEditing
                            "
                                                   />

                                               <SettingsDetail AllowOnlyOneMasterRowExpanded="True" ShowDetailRow="true" ShowDetailButtons="true" />
                                               

                                               <SettingsEditing Mode="Batch">
                                                   <BatchEditSettings EditMode="Cell" StartEditAction="DblClick" />
                                               </SettingsEditing>
                                               <Settings ShowFilterRow="False" ShowTitlePanel="true" />
                                               <SettingsBehavior ConfirmDelete="True" ColumnResizeMode="Control" AllowFocusedRow="True"></SettingsBehavior>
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
                                                                                         <Columns>
    <%-- 1. COMMANDES & IDENTIFICATION --%>
    <dx:GridViewCommandColumn ShowNewButtonInHeader="True" VisibleIndex="0" ShowDeleteButton="True" Width="80px" />
    
    <dx:GridViewDataTextColumn FieldName="Ecart_Id" Caption="Réf. Écart" VisibleIndex="1" Width="100px" />
    


    <%-- 2. CŒUR DU DOSSIER (PROBLÈME & ACTION) --%>
    <dx:GridViewDataMemoColumn FieldName="Causes" Caption="Analyse des Causes" VisibleIndex="3" Width="300px" />
    
    <dx:GridViewDataMemoColumn FieldName="Actions" Caption="Actions Correctives" VisibleIndex="4" Width="400px" />
    
    <dx:GridViewDataTextColumn FieldName="Responsable" Caption="Responsable" VisibleIndex="5" Width="150px" />

    <%-- 3. SUIVI TEMPOREL ET PERFORMANCE --%>
    <dx:GridViewDataDateColumn FieldName="echeance" Caption="Échéance" VisibleIndex="6" Width="100px" />
    
    <dx:GridViewDataTextColumn FieldName="Taux_d_avancement" Caption="% Avancement" VisibleIndex="7" Width="100px">
        <PropertiesTextEdit DisplayFormatString="{0:P0}" /> <%-- Formatage 100% --%>
        <CellStyle HorizontalAlign="Center" />
    </dx:GridViewDataTextColumn>

    <dx:GridViewDataTextColumn FieldName="Action_Weight_" Caption="Poids" VisibleIndex="8" Width="80px">
        <PropertiesTextEdit DisplayFormatString="{0:P0}" />
        <CellStyle HorizontalAlign="Center" />
    </dx:GridViewDataTextColumn>

    <dx:GridViewDataTextColumn FieldName="Progress_Weight_Wise" Caption="Avancement Pondéré" VisibleIndex="9" Width="120px">
        <PropertiesTextEdit DisplayFormatString="{0:P0}" />
        <CellStyle HorizontalAlign="Center" />
    </dx:GridViewDataTextColumn>

    <dx:GridViewDataDateColumn FieldName="Completion_date" Caption="Date Réalisation" VisibleIndex="10" Width="120px" />

    <%-- 4. ÉVALUATION ET QUALITÉ --%>
    <dx:GridViewDataMemoColumn FieldName="Revue" Caption="Revue / Examen" VisibleIndex="11" Width="250px" />
    
    <dx:GridViewDataTextColumn FieldName="Fondee" Caption="Fondée (O/N)" VisibleIndex="12" Width="80px" />
    
    <dx:GridViewDataMemoColumn FieldName="Criteres_Effectivite" Caption="Efficacité" VisibleIndex="13" Width="250px" />
    
    <dx:GridViewDataMemoColumn FieldName="Criteres_Effecacite" Caption="Effectivité" VisibleIndex="14" Width="250px" />
    
    <dx:GridViewDataMemoColumn FieldName="Commentaires" Caption="Observations" VisibleIndex="15" Width="250px" />

    <%-- 5. TRACABILITÉ (AUDIT) --%>
    <dx:GridViewDataTextColumn FieldName="Recorded_By" Caption="Enregistré par" ReadOnly="true" VisibleIndex="16" Width="150px" />
    
    <dx:GridViewDataDateColumn FieldName="Recorded_Date" Caption="Date Enreg." ReadOnly="true" VisibleIndex="17" Width="120px" />

    <%-- 6. TECHNIQUE (CACHÉ) --%>
    <dx:GridViewDataTextColumn FieldName="Id" ReadOnly="True" VisibleIndex="18">
        <EditFormSettings Visible="False" />
    </dx:GridViewDataTextColumn>
        <dx:GridViewDataComboBoxColumn FieldName="Entite" Caption="Entité" ReadOnly="true" Width="150px">
        <PropertiesComboBox DataSourceID="SqlDataSource2" ValueField="Entite" TextField="Entite" />
    </dx:GridViewDataComboBoxColumn>
</Columns>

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
                          <TotalSummary>
                <dx:ASPxSummaryItem FieldName="WP" ShowInColumn="WP" SummaryType="Sum" />
                               <dx:ASPxSummaryItem FieldName="Action_Weight_" ShowInColumn="Action Weight" SummaryType="Sum" />
                          

            </TotalSummary>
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
                            <DetailButton CssClass="d-print-none"></DetailButton>
                        </Styles>

                      

                    </dx:ASPxGridView>
                    <asp:SqlDataSource ID="detailgv1" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:tim17 %>' 
                                               DeleteCommand="DELETE FROM [Action_Plan_RDD_Resultats_des_audits] WHERE [Id] = @original_Id AND [Entite] = @original_Entite AND (([Ecart_Id] = @original_Ecart_Id) OR ([Ecart_Id] IS NULL AND @original_Ecart_Id IS NULL)) AND (([Causes] = @original_Causes) OR ([Causes] IS NULL AND @original_Causes IS NULL)) AND (([Actions] = @original_Actions) OR ([Actions] IS NULL AND @original_Actions IS NULL)) AND (([echeance] = @original_echeance) OR ([echeance] IS NULL AND @original_echeance IS NULL)) AND (([Taux_d_avancement] = @original_Taux_d_avancement) OR ([Taux_d_avancement] IS NULL AND @original_Taux_d_avancement IS NULL)) AND (([Commentaires] = @original_Commentaires) OR ([Commentaires] IS NULL AND @original_Commentaires IS NULL)) AND (([Recorded_By] = @original_Recorded_By) OR ([Recorded_By] IS NULL AND @original_Recorded_By IS NULL)) AND (([Recorded_Date] = @original_Recorded_Date) OR ([Recorded_Date] IS NULL AND @original_Recorded_Date IS NULL)) AND (([Responsable] = @original_Responsable) OR ([Responsable] IS NULL AND @original_Responsable IS NULL)) AND (([Action_Weight_] = @original_Action_Weight_) OR ([Action_Weight_] IS NULL AND @original_Action_Weight_ IS NULL)) AND (([Completion_date] = @original_Completion_date) OR ([Completion_date] IS NULL AND @original_Completion_date IS NULL)) AND (([Revue] = @original_Revue) OR ([Revue] IS NULL AND @original_Revue IS NULL)) AND (([Fondee] = @original_Fondee) OR ([Fondee] IS NULL AND @original_Fondee IS NULL)) AND (([Criteres_Effectivite] = @original_Criteres_Effectivite) OR ([Criteres_Effectivite] IS NULL AND @original_Criteres_Effectivite IS NULL)) AND (([Criteres_Effecacite] = @original_Criteres_Effecacite) OR ([Criteres_Effecacite] IS NULL AND @original_Criteres_Effecacite IS NULL))" 
                                               InsertCommand="INSERT INTO [Action_Plan_RDD_Resultats_des_audits] ([Entite], [Ecart_Id], [Causes], [Actions], [echeance], [Taux_d_avancement], [Commentaires], [Recorded_By], [Recorded_Date], [Responsable], [Action_Weight_], [Completion_date], [Revue], [Fondee], [Criteres_Effectivite], [Criteres_Effecacite]) VALUES (@Entite, @Ecart_Id, @Causes, @Actions, @echeance, @Taux_d_avancement, @Commentaires, @Recorded_By, @Recorded_Date, @Responsable, @Action_Weight_, @Completion_date, @Revue, @Fondee, @Criteres_Effectivite, @Criteres_Effecacite)" OldValuesParameterFormatString="original_{0}"
                                              SelectCommand="select *,[dbo].[udf_GetNumeric](Recorded_By) kpi_id,Action_Weight_*[Taux_d_avancement] WP from [dbo].[Action_Plan_RDD_Resultats_des_audits]
where Recorded_By like '%dpm_master_kpi%'  and Ecart_Id = @kpi_id
 ORDER BY [Id] DESC"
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
                                <asp:SessionParameter SessionField="kpi_id" Name="kpi_id" Type="Int16"></asp:SessionParameter>
                               
                            <asp:SessionParameter SessionField="Ent" Name="Ent" Type="String"></asp:SessionParameter>
                            
                     </SelectParameters>
                    </asp:SqlDataSource>

              
                <div class="card-footer">
                 
                </div>
              </div>
            </div>
                    </DetailRow>
                </Templates>

              

        
            </dx:ASPxGridView>

<br /><br />

<!-- Formulaire d'ajout rapide avec la nouvelle colonne Entité -->
<fieldset style="padding:15px; border:1px solid #ccc; border-radius:6px; max-width:900px;display: none;visibility: hidden;">
    <legend>Ajouter un nouvel objectif</legend>
    
    <table style="width:100%;">
        <tr>
            <td>Code :</td>
            <td><asp:TextBox ID="txtNewCode" runat="server" Width="80px" /></td>
            
            <td>Entité :</td>
            <td>
                <asp:TextBox ID="txtNewEntite" runat="server" Width="180px" 
                             placeholder="ex: Direction Projet, Exploitation..." />
            </td>
        </tr>
        <tr>
            <td>Objectif :</td>
            <td colspan="3">
                <asp:TextBox ID="txtNewObjectif" runat="server" Width="460px" />
            </td>
        </tr>
        <tr>
            <td>KPI :</td>
            <td colspan="3">
                <asp:TextBox ID="txtNewKPI" runat="server" Width="460px" />
            </td>
        </tr>
        <tr>
            <td>Cible :</td>
            <td colspan="3">
                <asp:TextBox ID="txtNewCible" runat="server" Width="460px" />
            </td>
        </tr>
        <tr>
            <td colspan="4" style="text-align:right; padding-top:10px;">
                <asp:Button ID="btnAddNew" runat="server" Text="Ajouter" 
                            OnClick="btnAddNew_Click" CssClass="grid-button add-button" />
            </td>
        </tr>
    </table>
</fieldset>

<asp:Label ID="lblMessage" runat="server" CssClass="message" EnableViewState="false" />

        </div>


              </ContentTemplate>

       </asp:UpdatePanel>  
<script>
    function toggleDiv(divId) {
        const div = document.getElementById(divId);
        const btn = document.getElementById('btn' + divId.slice(-1)); // btn1 ou btn2
        
        if (div.classList.contains('hidden')) {
            div.classList.remove('hidden');
            btn.textContent = btn.textContent.replace('Afficher', 'Masquer').replace('▼', '▲');
        } else {
            div.classList.add('hidden');
            btn.textContent = btn.textContent.replace('Masquer', 'Afficher').replace('▲', '▼');
        }
    }
</script>

</div>

</asp:Content>

