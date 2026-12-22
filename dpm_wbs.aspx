<%@ Page Title="" Language="C#" MasterPageFile="~/dpm_master_.Master" AutoEventWireup="true" CodeBehind="dpm_wbs.aspx.cs" Inherits="TIM_App.dpm_wbs" %>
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
  <%--<link rel="stylesheet" type="text/css" href="https://fonts.googleapis.com/css?family=Roboto:300,400,500,700|Roboto+Slab:400,700|Material+Icons" />--%>
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/latest/css/font-awesome.min.css">
  <!-- CSS Files -->
  <!--<link href="../assets/css/material-dashboard.css?v=2.1.2" rel="stylesheet" />-->
  <!-- CSS Just for demo purpose, don't include it in your project -->
  <%--<link href="../assets/demo/demo.css" rel="stylesheet" />--%>
  
<%--    <link href="http://cdn.rawgit.com/davidstutz/bootstrap-multiselect/master/dist/css/bootstrap-multiselect.css"  
        rel="stylesheet" type="text/css" />  
    <script src="http://cdn.rawgit.com/davidstutz/bootstrap-multiselect/master/dist/js/bootstrap-multiselect.js"  
        type="text/javascript"></script> --%>
    
<%--<script src="//cdn.jsdelivr.net/chartist.js/latest/chartist.min.js"></script>
<link href="//cdn.jsdelivr.net/chartist.js/latest/chartist.min.css" rel="stylesheet" type="text/css" />--%>

      <%--<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>--%>
      <%--<script src="https://cdn3.devexpress.com/jslib/22.1.3/js/dx.all.js"></script>--%>

    <script src="https://cdn3.devexpress.com/jslib/22.1.3/css/dx.common.css"></script>
     <%--<script src="data.js"></script>--%>
    <%--<script src="https://cdn3.devexpress.com/jslib/22.1.3/css/dx.light.css"></script>--%>
    <%--<script id="md_" src="../assets/js/material-dashboard.js?v=2.1.2" type="text/javascript"></script>--%>
    <%--<script src="/assets/js/plugins/chartist.min.js"></script>--%>
    <!-- Load plotly.js into the DOM -->
	<script src='https://cdn.plot.ly/plotly-2.14.0.min.js'></script>
    <script src="https://cdn.jsdelivr.net/npm/apexcharts"></script>
        <style runat="server" id="styl">
    [data-tip] {
	position:relative;

}
[data-tip]:before {
	content:'';
	/* hides the tooltip when not hovered */
	display:none;
	content:'';
	border-left: 5px solid transparent;
	border-right: 5px solid transparent;
	border-bottom: 5px solid #1a1a1a;	
	position:absolute;
	top:30px;
	left:35px;
	z-index:8;
	font-size:0;
	line-height:0;
	width:0;
	height:0;
}
[data-tip]:after {
	display:none;
	content:attr(data-tip);
	position:absolute;
	top:35px;
	left:0px;
	padding:5px 8px;
	background:#1a1a1a;
	color:#fff;
	z-index:9;
	font-size: 1.00em;
	height:26px;
	line-height:18px;
	-webkit-border-radius: 3px;
	-moz-border-radius: 3px;
	border-radius: 3px;
	white-space:nowrap;
	word-wrap:normal;
}
[data-tip]:hover:before,
[data-tip]:hover:after {
	display:block;
}
  .MyFont {
        font-size:large;
        font-style:italic;
        font-family:Arial, Helvetica, sans-serif;
        text-align:left;
    }

   .border-gradient {
       border-top  : 5px solid;
       border-bottom  : 0px solid;
  /*border-bottom: 10px solid;*/
  border-image-slice: 5;
  border-width: 4px;
}
.border-gradient-purple {
  border-image-source: linear-gradient(to left, transparent,transparent,  red,red,  red,red,    red,  red,red,transparent,transparent);
}
.border-gradient-gold {
  border-image-source: linear-gradient(to left, transparent,transparent,  gold,gold,  gold,gold,    gold,  gold,gold,transparent,transparent);
}
.border-gradient-right {
   border-image-source: linear-gradient(to right, gold,gold,  gold,gold,    gold,  gold,gold,  gold,gold,    gold,  gold,gold,transparent,transparent);

}
.border-gradient-top {
   border-image-source: linear-gradient(to top, gold,gold,  gold,gold,    gold,  gold, gold,gold,transparent,transparent);

}
.backgroun-gradient-top {
      
 background-color:linear-gradient(to top, gold,gold,  gold,gold,    gold,  gold, gold,gold,transparent,transparent);

}

.progress.active .progress-bar {
    -webkit-transition: none !important;
    transition: none !important;
}

/*.blue_orangethm{
 /*background-color:linear-gradient(to top, #330000,#330000,  #330000,#330000,    #330000,  #330000, #330000,#330000,transparent,transparent);*/
    /*background-color:#254117;
    color:honeydew;
    padding:0px;
    margin:0px;
    font-size:18px;
    font-family:Arial, Helvetica, sans-serif;
    
    
}*/
blue_orangethm:hover{
 /*background-color:linear-gradient(to top, #330000,#330000,  #330000,#330000,    #330000,  #330000, #330000,#330000,transparent,transparent);*/
    background-color:#B666D2;
    color:orange;
    padding:0px;
    margin:1px;
    font-size:18px;
    
}
        </style>
        <style>
        .expandedFirstLevel > img {
            background-image: url(/img/1200px-Eo_circle_red_arrow-down.svg.png) !important;
            background-position: 0px 0px !important;
            width: 48px;
            height: 48px;
        }

        .collapsedFirstLevel > img {
            background-image: url(/img/120px-Eo_circle_purple_arrow-up.svg.png) !important;
            background-position: 0px 0px !important;
            width: 48px;
            height: 48px;
        }

        .expandedSecondLevel > img {
            background-image: url(/img/120px-Eo_circle_purple_arrow-right.svg.png) !important;
            background-position: 0px 0px !important;
            width: 32px;
            height: 32px;
        }

        .collapsedSecondLevel > img {
            background-image: url(/img/120px-Eo_circle_purple_arrow-up.svg.png) !important;
            background-position: 0px 0px !important;
            width: 32px;
            height: 32px;
        }

        .hideHeader {  
          display: none;  
      } 
    </style>
<%--  <dx:ASPxGlobalEvents ID="ASPxGlobalEvents1" runat="server" >
    <ClientSideEvents CallbackError="function(s, e) {
        alert('A DevExpress control throws the following exception: ' + e.message)
    }" />
</dx:ASPxGlobalEvents>--%>
    <script runat="server">
        protected override void OnPreInit(EventArgs e)
        {
            base.OnPreInit(e);
            string scl2 = Session["seclevel"].ToString();
            if (scl2.Contains("dps"))
            {
                Page.MasterPageFile = "~/Headquarter/DPS/DPS_Master.Master";
            }
            if (scl2.Contains("SDEM"))
            {
                Page.MasterPageFile = "~/DCS_El_Tarf/engineering/engineering_master.Master";
            }
        }

        protected void Page_Init(object sender, EventArgs e)
        {

            Session["entsmi1"] = "%%";
            //// Session["User"] = "a";
            // Session["seclevel"] = "admin";
            System.Data.SqlClient.SqlConnection con = new System.Data.SqlClient.SqlConnection(ConfigurationManager.ConnectionStrings["depdb"].ToString());

            string query = "SELECT theme FROM [DB_A65362_qcdb].[dbo].[tblUsers] where UserName = '" + Session["User"].ToString() + "' order by Id desc";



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


            Session["rnd"] = Session["theme"].ToString().Substring(0, 7);
            Session["invertcol"] = invertColor(Session["theme"].ToString());
            //testlbl.InnerText = Session["forecolor"].ToString();
            int TRed = int.Parse(Session["theme"].ToString().Substring(1, 2), System.Globalization.NumberStyles.HexNumber);
            int TGreen = int.Parse(Session["theme"].ToString().Substring(3, 2), System.Globalization.NumberStyles.HexNumber);
            int TBlue = int.Parse(Session["theme"].ToString().Substring(5, 2), System.Globalization.NumberStyles.HexNumber);
            int RedValue = Convert.ToInt16(TRed);
            int GreenValue = Convert.ToInt16(TGreen);
            int BlueValue = Convert.ToInt16(TBlue);
            //Session["forecolor"] = "#FFFFFF";// (Session["theme"].ToString()).Substring(3, 4) +  Session["theme"].ToString().Substring(0, 3);
            string myStyle = ".blue_orangethm {    background:rgb(" + RedValue + "," + GreenValue + "," + BlueValue + ") ;";
            myStyle += "  color:rgb(" + (255 - RedValue) + "," + (255 - GreenValue) + "," + (255 - BlueValue) + ")" + ";    font-family: " + Session["font"] + ";font-size:x-large;}";
            //}
            //myStyle += "</style>"; //You can put this style in session to avoid call to DB server each time
            //put it in your page
            myStyle += " .border-gradient { border-top  : 5px solid;  border-bottom  : 0px solid;border-image-slice: 5;border-width: 4px;}";
            myStyle += ".border-gradient-purple {  border-image-source: linear-gradient(to left, transparent,transparent,  red,red,  red,red,    red,  red,red,transparent,transparent);}";
            myStyle += ".border-gradient-gold {  border-image-source: linear-gradient(to left, transparent,transparent,  gold,gold,  gold,gold,    gold,  gold,gold,transparent,transparent);}";
            myStyle += ".border-gradient-right {   border-image-source: linear-gradient(to right, rgb(" + (255 - RedValue) + "," + (255 - GreenValue) + "," + (255 - BlueValue) + "),rgb(" + (255 - RedValue) + "," + (255 - GreenValue) + "," + (255 - BlueValue) + "),  rgb(" + (255 - RedValue) + "," + (255 - GreenValue) + "," + (255 - BlueValue) + "),);}";
            myStyle += ".border-gradient-bottom {   border-image-source: linear-gradient(to bottom, rgb(" + (255 - RedValue) + "," + (255 - GreenValue) + "," + (255 - BlueValue) + "),rgb(" + (255 - RedValue) + "," + (255 - GreenValue) + "," + (255 - BlueValue) + "),  rgb(" + (255 - RedValue) + "," + (255 - GreenValue) + "," + (255 - BlueValue) + "),transparent,transparent);}";
            myStyle += ".border-gradient-top {   border-image-source:linear-gradient(to top,transparent, rgb(" + (255 - RedValue) + "," + (255 - GreenValue) + "," + (255 - BlueValue) + "), ";
            myStyle += "rgb(" + (255 - RedValue) + "," + (255 - GreenValue) + "," + (255 - BlueValue) + "),rgb(" + (255 - RedValue) + "," + (255 - GreenValue) + "," + (255 - BlueValue) + "), ";
            myStyle += "rgb(" + (255 - RedValue) + "," + (255 - GreenValue) + "," + (255 - BlueValue) + "),transparent,transparent);}";
            myStyle += ".backgroun-gradient-top {       background-color:linear-gradient(to top, gold,gold,  gold,gold,    gold,  gold, gold,gold,transparent,transparent);}";

            myStyle += ".progress.active .progress-bar {    -webkit-transition: none !important;    transition: none !important;}";
            this.styl.InnerText = myStyle;

            //btnthm.InnerText = Color.FromArgb(RedValue, GreenValue, BlueValue).ToString();

            //LabelColor.BackColor =         Color.FromArgb(RedValue,GreenValue,BlueValue);

            //LabelExplain.BackColor =       Color.FromArgb(255 - RedValue, 255 - GreenValue, 255 - BlueValue);

            //LabelExplain.ForeColor = Color.FromArgb(RedValue, GreenValue, BlueValue);
          
            //ico1.Attributes.Clear();
         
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
            //ASPxGridView1.SummaryDisplayText += delegate (object sender1, ASPxGridViewSummaryDisplayTextEventArgs e1) {
            //    ASPxGridView1_DataBound_1(sender, e);

            //};



            ASPxGridView1.CustomGroupDisplayText += delegate (object sender1, DevExpress.Web.ASPxGridViewColumnDisplayTextEventArgs e1)
            {
                //ASPxGridView Grid = (ASPxGridView)sender;
                //string Column = e1.Column.Name;
                //string Count = Grid.GetGroupRowSummaryText(e1.VisibleRowIndex).Replace("(Count=", "").Replace(")", "");
                //e1.DisplayText = string.Format("{0} - {1} - {2}", Column, e1.Value, Count);



                //if (e1.Column.FieldName == "Task_Lev_1")
                //{
                //    //string dt1 = Convert.ToString(e1.Value);
                //    //string displayText = string.Format("{0}", dt1);
                //    //if (d > 9) displayText = string.Format(">= {0:c} ", 100);
                //    e1.Column.GroupIndex = 0;
                //    //(ASPxGridView1.Columns["Process_Group"] as GridViewDataColumn).GroupIndex = 1;
                //    //e1.DisplayText = displayText;
                //}
                //if (e1.Column.FieldName == "Process_Group")
                //{
                //    //string dt1 = Convert.ToString(e1.Value);
                //    //string displayText = string.Format("{0}", dt1);
                //    //if (d > 9) displayText = string.Format(">= {0:c} ", 100);
                //    e1.Column.GroupIndex = 0;
                //    //(ASPxGridView1.Columns["Task_Lev_1"] as GridViewDataColumn).GroupIndex = 1 ;
                //}




            };


        }
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                DateTime lastM = Convert.ToDateTime(DateTime.Today.AddMonths(-1));
                //DateTime CurY = Convert.ToDateTime(DateTime.Today.AddYears(0).ToString("dd/MM/yyyy"));
                //DateTime PrevY = Convert.ToDateTime(DateTime.Today.AddYears(-1).ToString("dd/MM/yyyy"));
                //DateTime old = Convert.ToDateTime(DateTime.Today.AddYears(-2).ToString("dd/MM/yyyy"));
                Session["mdate"] = lastM;
                if (ASPxGridView1.DataSourceID == "ds_5dpm")
                {
                    (ASPxGridView1.Columns[0] as GridViewDataColumn).GroupIndex = 0;
                    (ASPxGridView1.Columns[1] as GridViewDataColumn).GroupIndex = 1;
                    (ASPxGridView1.Columns[2] as GridViewDataColumn).GroupIndex = 2;
                }
                else
                {
                    (ASPxGridView1.Columns["Entite"] as GridViewDataColumn).GroupIndex = 0;
                    (ASPxGridView1.Columns["Ecart_Id"] as GridViewDataColumn).GroupIndex = 1;

                    //(ASPxGridView1.Columns["Process"] as GridViewDataColumn).GroupIndex = 2;
                }
                //ASPxGridView1.Init += delegate (object sender2, EventArgs e2)
                //{

                //    ASPxGridView1_DataBound_1(sender2, e2);
                //    if ((ASPxGridView1.Columns["Process_Group"] as GridViewDataColumn).GroupIndex == 0)
                //    {
                //        (ASPxGridView1.Columns["Task_Lev_1"] as GridViewDataColumn).GroupIndex = 1;

                //    }
                //    else if ((ASPxGridView1.Columns["Task_Lev_1"] as GridViewDataColumn).GroupIndex == 0)
                //    {
                //        (ASPxGridView1.Columns["Process_Group"] as GridViewDataColumn).GroupIndex = 1;

                //    }


                //};

                //ASPxGridView1_DataBound_1(sender, e);
                //string myScript = "\n<script type="+"\u0022"+"text/javascript" +"\u0022"+" language="+"\u0022"+"Javascript"+"\u0022"+" id="+"\u0022"+"EventScriptBlock"+"\u0022"+">\n";
                //string recall_scrpt = "alert('hi');\n";
                //recall_scrpt +="   function pageLoad(sender, args) { ";
                //recall_scrpt +="                         //myChart.destroy(); ";
                //recall_scrpt +="                         localStorage.setItem('cpvar',"+ Page.Master.FindControl("clb_1")+".cpvar); ";
                //recall_scrpt +="                         localStorage.setItem('cp_pa', clb_1.cp_pa); ";
                //recall_scrpt +="                         localStorage.setItem('cpvar1', clb_1.cpvar1); ";
                //recall_scrpt +="                         localStorage.setItem('cpSummary', (clb_1.cpSummary * 100).toFixed(2) + '%'); ";

                //recall_scrpt +="                         eval(document.getElementById('myChart_js').innerHTML); ";
                //recall_scrpt +="                         eval(document.getElementById('bar_chart').innerHTML); ";
                //recall_scrpt +="                         eval(document.getElementById('dailySalesChart').innerHTML); ";
                //recall_scrpt +="                         eval(document.getElementById('plotly_chart').innerHTML); ";
                //recall_scrpt +="                         eval(document.getElementById('sparklines_chrt').innerHTML); ";
                //recall_scrpt +="                         eval(document.getElementById('line_chrt').innerHTML); ";

                //recall_scrpt +="                         eval(document.getElementById('amchart').innerHTML); "; 
                //recall_scrpt +="                         eval(document.getElementById('columnchrt').innerHTML); ";
                //recall_scrpt +="                         //eval(document.getElementById('adpex_charts_1').innerHTML); ";
                //recall_scrpt +="                         localStorage.setItem('cp_mnth_chrt', clb_1.cp_mnth_chrt); ";
                //recall_scrpt +="                         localStorage.setItem('cp_avg_chrt', clb_1.cp_avg_chrt); console.log(clb_1.cp_ag_chrt); ";
                //recall_scrpt +="                         localStorage.setItem('cp_ag_chrt', clb_1.cp_ag_chrt); ";
                //recall_scrpt +="                         localStorage.setItem('cpvar', clb_1.cpvar); ";
                //recall_scrpt +="                         localStorage.setItem('cp_pa', clb_1.cp_pa); ";
                //recall_scrpt +="                         localStorage.setItem('cpvar1', clb_1.cpvar1); ";
                //recall_scrpt +="                         localStorage.setItem('cp_comp', clb_1.cp_comp); ";
                //recall_scrpt +="                         localStorage.setItem('cp_outputs', clb_1.cp_outputs); ";
                //recall_scrpt +="                         localStorage.setItem('cpSummary', (clb_1.cpSummary * 100).toFixed(2) + '%'); ";
                //recall_scrpt +="                      ";

                //string myScript = @"alert('DONE');";
                // Page.ClientScript.RegisterStartupScript(this.GetType(), "myKey", myScript, true);

            }

            List<WebControl> wcs = new List<WebControl>();
            List<Control> wcs_m = new List<Control>();
            GetControlList<WebControl>(Page.Controls, wcs);
            GetControlList<Control>(this.Master.Controls, wcs_m);
            foreach (WebControl childControl in wcs)
            {
                if (childControl.CssClass.Contains("btn"))
                {

                    childControl.Font.Size = 16;
                }
            }

            //complexity_map();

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

                //DropDownList6.SelectedItem.Text = Session["entsmi1"].ToString();

                Session["Ent"] = DropDownList30.SelectedValue;// DropDownList30.SelectedValue;
                Session["rcrdm"] = "%%";
                Session["entsmi"] = DropDownList30.SelectedValue;

                Session["proc"] = DropDownList6.SelectedItem.Text;
                DropDownList6.Enabled = true;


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
        protected void txtCountItem_Init(object sender, EventArgs e)
        {
            ASPxTextBox textBox = sender as ASPxTextBox;
            GridViewDataItemTemplateContainer container = textBox.NamingContainer as GridViewDataItemTemplateContainer;

            textBox.JSProperties["cpHFKey"] = String.Format("{0}_txtCountItem_{1}", container.Grid.ClientID, container.KeyValue);

            textBox.ClientIDMode = ClientIDMode.Static;

            // other stuff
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
            string myStyle = ".blue_orangethm {    background:"+ DropDownList5.SelectedValue +";    ";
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
            DropDownList30.ToolTip = DropDownList30.SelectedItem.ToString();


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
            e.NewValues["Entite"] = DropDownList30.SelectedItem.ToString();// grid.GetMasterRowFieldValues("Entite");
            //e.NewValues["KPI_Id"] = grid.GetMasterRowFieldValues("Id");
            e.NewValues["echeance"] = DateTime.Today.AddDays(8);

            Session["CurrentDate1"] = (DateTime.UtcNow).AddHours(1);
            e.NewValues["Recorded_By"] =  Page.AppRelativeVirtualPath.Replace("DCS_El_Tarf/engineering/", "").Replace(".aspx", "").Replace("~/", " ") +Session["User"];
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
                    pb.IndicatorStyle.CssClass ="blue_orangethm progress-bar progress-bar-striped progress-bar-animated active";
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
                    pb.IndicatorStyle.CssClass ="blue_orangethm progress-bar progress-bar-striped progress-bar-animated bg-warning active";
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
                    pb.IndicatorStyle.CssClass = "blue_orangethm progress-bar progress-bar-striped progress-bar-animated bg-danger border-gradient border-gradient-purple active";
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
            string myStyle = ".blue_orangethm {    background:"+ Session["drpthm"].ToString()+";    ";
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
        //    e.CellStyle.CssClass = "blue_orangethm bg-gradient";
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


        protected void ASPxGridView_CustomCallback(object sender, ASPxGridViewCustomCallbackEventArgs e)
        {
            ASPxGridView gv = new ASPxGridView();
            string[] parameters = e.Parameters.Split('-');

            gv.Columns[parameters[0]].Visible = parameters[1].Equals("Show") ? false : true;
        }

        protected void ASPxGridView_FillContextMenuItems(object sender, ASPxGridViewContextMenuEventArgs e)
        {
            e.Items.Clear();
            ASPxGridView gv = new ASPxGridView();
            GridViewDataColumn gridViewDataColumn;
            string itemText;

            for (int i = 0; i < gv.Columns.Count; i++)
            {
                gridViewDataColumn = gv.Columns[i] as GridViewDataColumn;
                itemText = gridViewDataColumn.Visible ? "Hide" : "Show";
                e.Items.Add(new GridViewContextMenuItem(String.Join("-", new object[] { gridViewDataColumn.FieldName, itemText }), gridViewDataColumn.FieldName));
            }
        }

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
                clm1 = "Task_Lev_1";
                clm2 = "Task_Lev_2";

            }
            else
            {
                clm = "Taux_d_avancement";
                clm1 = "Task_Lev_1";
            }
            Label lb3 = sender as Label;
            ASPxGridView ASPxGridView1_Client = sender as ASPxGridView;

            //<dx:ASPxSummaryItem FieldName="ac_count" ShowInColumn="Task_Lev_1" DisplayFormat="{0:p2}" SummaryType="Average" />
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
                if ( (ASPxGridView1.Columns[0] as GridViewDataColumn).GroupIndex == 0) {
                    (ASPxGridView1.Columns[0] as GridViewDataColumn).GroupIndex = 1;
                    (ASPxGridView1.Columns[1] as GridViewDataColumn).GroupIndex = 0;
                    (ASPxGridView1.Columns[2] as GridViewDataColumn).GroupIndex = 2;
                    grp_.InnerHtml = "Show Knowledge Area MAP";
                }
                else if ( (ASPxGridView1.Columns[2] as GridViewDataColumn).GroupIndex == 0) {
                    (ASPxGridView1.Columns[0] as GridViewDataColumn).GroupIndex = 0;
                    (ASPxGridView1.Columns[2] as GridViewDataColumn).GroupIndex = 1;
                    (ASPxGridView1.Columns[1] as GridViewDataColumn).GroupIndex = 2;
                    grp_.InnerHtml = "Show Process Group MAP";
                }
                else {
                    (ASPxGridView1.Columns[0] as GridViewDataColumn).GroupIndex = 0;
                    (ASPxGridView1.Columns[2] as GridViewDataColumn).GroupIndex = 1;
                    (ASPxGridView1.Columns[1] as GridViewDataColumn).GroupIndex = 2;
                    grp_.InnerHtml = "Show Process Group MAP";
                }


            }
            if (e.Parameters == "expall") {

                ASPxGridView1.ExpandAll();
                div_charts.Style.Add("display","none");
                div_grids.Attributes.Add("class", "col-md-12");

            }
            if (e.Parameters == "collapseall") {

                ASPxGridView1.CollapseAll();
                div_charts.Style.Add("display","block");
                div_grids.Attributes.Add("class", "col-md-8 scene shadow");
            }
            
        }


        public void switch_ds()
        {







        }

        private String sqlDatoToJson(System.Data.SqlClient.SqlDataReader dataReader)
        {
            var dataTable = new DataTable();
            dataTable.Load(dataReader);
            string JSONString = string.Empty;
            JSONString =  Newtonsoft.Json.JsonConvert.SerializeObject(dataTable);
            return JSONString;
        }
</script>
    <script></script>

   <script type="text/javascript">  
       $("#text_bx_actions").value = "edit";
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
               var desc = $('#desc_actions').val();
               var actions_tag = $('#actions_tag').find(":selected").val();
               var conceptName = $('#cbSupplier').find(":selected").val();
               grid.batchEditApi.SetCellValue(0, "Actions", conceptName + " of; " + actions_tag + ";\nComments: " + desc);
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
            var res = grid.batchEditApi.GetCellValue(visibleIndex, "Actions", false);
            $("#_actions").val("Recorded Data:\n"+res);
            //var act_task = res.substring(0, res.indexOf('of;'));
            //$("#cbSupplier option[value='"+act_task+"']").prop('selected', true);
           
            //console.log(act_task);
           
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
    
   <script>
                var windowObjectReference;

                function openRequestedPopup() {
                    windowObjectReference = window.open("~/PMBOK_6th_Edition.pdf",
                              "DescriptiveWindowName",
                              "menubar=yes,location=yes,resizable=yes,scrollbars=yes,status=yes");
                }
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

                //function export_() { }
                function sw_ds(s,e) {


                    ASPxGridView1_Client.PerformCallback("sw_ds");
                    myChart.PerformCallback();
                   
                }
                function expall(s, e) {
                    var isrowexpanded;
                    
                   
                    //$('#myChart').css("display", "none");
                  

                    $("#div_grids").removeClass("col-md-8");
                    $("#div_grids").addClass("col-md-12");
                    $("#div_charts").removeClass("col-md-4");
                    $("#div_charts").addClass("col-md-0");
                    //$('#myChart').hide();
                    ASPxGridView1_Client.PerformCallback("expall");
                   
                
                    //if (isrowexpanded == true) {
                    //    ASPxGridView1_Client.CollapseAll();
                    //    isrowexpanded = false;
                        
                       
                    //}
                }
                function collapseall(s, e) {
                    var isrowexpanded;
                    $('#div_grids').removeClass("col-md-12");
                    $('#div_grids').addClass("col-md-8");
                    
                
                   
                    ASPxGridView1_Client.PerformCallback("collapseall");
                    

                }

                $("#A3").on("click", function () {
                    $("#div_charts").dialog();
                    //$("#div_charts").dialog("open");
                });
              
                var isrowexpanded;

                function onExpCollClick(s, e) {

                    if (isrowexpanded == true) {
                        ASPxGridView1_Client.CollapseAll();
                        isrowexpanded = false;
                        A1.innerText("Expand All");
                    }
                
                }

                //function OnInit(s, e) {
                ////    ASPxGridView1_Client.ExpandAll();
                ////    isrowexpanded = true;
                ////    A1.innerText("Collapse All");
                //}
                </script>


     


    <div style="margin-top:180px">
            <asp:UpdatePanel ID="UpdatePanel2" UpdateMode="Conditional"    runat="server">
    <ContentTemplate>

      <dx:ASPxGridViewExporter ID="gridexpo" GridViewID="ASPxPivotGrid1" runat="server"></dx:ASPxGridViewExporter>
     
       <dx:ASPxGridViewExporter ID="ASPxGridViewExporter1"    GridViewID="ASPxGridView1" runat="server"></dx:ASPxGridViewExporter>
    
    <div id="maindiv"  runat="server"  class="blue_orangethm bg-gradient">

     
    <div class="alert bg-gradient blue_orangethm mt-3" style="width:99.99%; text-align:center;display:block"> 
       <%--<strong>LES INFORMATIONS SUR LA PERFORMANCE ET L’EFFICACITE DU SMI Y COMPRIS LES TENDANCES</strong>--%>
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
   


            <div class="col-md-0  card-header bg-transparent border-success MyFont">
       
           
         </div>
                      
   
  </div>
          <label runat="server" visible="false" id="testlbl"></label>
 
  <div class="card-body">
      <div class="card-header" style="font-size:large">
                                  <span class="material-icons fnt_ex fnt_ex" style="font-size:xx-large;vertical-align:central">
class
</span>  &nbsp; <abbr title="">Select </abbr>&nbsp 
            Entity&nbsp

  <asp:DropDownList ClientInstanceName="lbl" class="btn btn-outline-primary bg-gradient border-gradient border-gradient-bottom col-md-2" Font-Size="24px" ID="DropDownList30" AppendDataBoundItems="true" runat="server"  AutoPostBack="True" 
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

                   

                 
                    window.myChart.update();
                   
                }

      function onClientSelectedIndexChanged_PG() {
          //Get the dropdownlist object here

        
          var objddl6 = document.getElementById("<%= DropDownList6.ClientID%>");
          var drp_6 = objddl6.options[objddl6.selectedIndex].value;
             
          if (drp_6 == 'All') {
              ASPxGridView1_Client.ClearFilter();
          }
          else {
              ASPxGridView1_Client.AutoFilterByColumn('Process_Group', objddl6.options[objddl6.selectedIndex].value);

          }
                    localStorage.setItem('cpvar1', ASPxGridView1_Client.cpvar1);
                    localStorage.setItem('cpvar', ASPxGridView1_Client.cpvar);

                   

               
               
                    window.myChart.update();
                   
                }

     
            
                     
             
              
          
            </script>
        
          <span class="material-icons fnt_ex fnt_ex" style="font-size:xx-large;vertical-align:central">
widgets
</span>  &nbsp;Process Group&nbsp
      
  <asp:DropDownList class="btn btn-outline-primary blue_orangethm bg-gradient border-gradient border-gradient-bottom"  Font-Size="24px" ID="DropDownList6"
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
                                                    &nbsp    <asp:label id="Label2" Width="80%" style="font-size:30px;text-align:left" runat="server" class=" blue_orangethm border-gradient border-gradient-top border-gradient-right" Text='<%# Bind("[Month]") %>' />
                                 <span runat="server" visible="false" style="color:lawngreen" id="done" class="material-icons fnt_ex btn-outline-success disabled">
done_all
</span>                 
                                                    
                                                    </div>
                                               
                                   
                                            </div>

                                                 <div class="row">
                        
                                       
                                                      <div class="row m-0 p-0">
                                         
                                           <div class="col-md-12 m-0 p-0">
                                                <div class="row hovmov m-0 p-0">
                                                  
                                            <abbr title="Total KPI Required"  >   <asp:label id="Label1" visible="true"  runat="server" Width="100%" style="font-size:38px;text-align:center;font-weight:bold" class="blue_orangethm bg-gradient m-0 p-0" Text='<%# Bind("KPI_Rqrd") %>' /></abbr> 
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
                            IndicatorStyle-CssClass="blue_orangethm progress-bar progress-bar-striped progress-bar-animated bg-warning active"  Border-BorderStyle="Solid"> 
                           
                        </dx:ASPxProgressBar>
                                          
                                        </div>

                                                      
                                        </div>
                                            </div>
                                        </ItemTemplate>


                                      <ItemStyle Paddings-Padding="0px" CssClass =" blue_orangethm bg-gradient border-gradient border-gradient-top" Height="100%" Border-BorderColor="Transparent"    />
            
                                    </dx:ASPxDataView>




         <div id="div1" style="display:none;font-size:x-large;visibility:hidden" >
                     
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


      <div class="row card-footer blue_orangethm  border-success" style="display:none" ><h2><strong>Abstract:</strong></h2> <br />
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
           


<%--    <div class="row alert blue_orangethm bg-gradient m-1 p-1" style="width:99.99%;border-radius:10px;font-size:x-large"> --%>
           
        <div class="alert btn-outline-dark blue_orangethm bg-gradient m-1 p-1" style="border-radius:10px;display:flex;font-size:x-large">
               <div class="col-xl-auto" style="display:flex">
          <div class="" style="display:none">
  <i class="fa fa-moon-o fa-1x pull-left "></i>   Theme &nbsp     &nbsp&nbsp
    
      
          <label for="colorWell">Text Color:</label>&nbsp     &nbsp&nbsp
<input type="color" value="#ff0000" id="colorWell">&nbsp     &nbsp&nbsp
           <label for="bckcolor">BackColor:</label>&nbsp     &nbsp&nbsp
<input type="color"  value="#FFFFFF" id="bckcolor">&nbsp     &nbsp&nbsp
       


               <asp:DropDownList class="col-xl-auto blue_orangethm btn-sm bg-gradient border-gradient border-gradient-bottom" 
            Font-Size="24px" ID="DropDownList5"
            AppendDataBoundItems="true" runat="server"  AutoPostBack="true" 
            DataSourceID="SqlDataSource8" OnPreRender="frmtdrop" 
             OnSelectedIndexChanged="applthm" Width="10%"
            DataTextField="Color_names" DataValueField="background_Code">
                   
                   
                                                            </asp:DropDownList> 
        
      &nbsp<button visible="true" id="btnthm" runat="server" type="button" class="btn blue_orangethm btn-sm bg-gradient  " onclick="refresh()" >Apply Theme</button>

              <asp:Button runat="server" Visible="false" CssClass="btn blue_orangethm btn-sm bg-gradient " ID="btnappth" OnClick="applthm" Text="Apply Theme" />
      
       </div>

   <%-- <asp:ListBox Visible="false" ID="lstEmployee" CssClass="btn blue_orangethm bg-gradient dropdown fa-dropbox" DataSourceID="SqlDataSource2" DataTextField="Entite" DataValueField="Entite" runat="server" SelectionMode="Multiple">  
       
    </asp:ListBox>  --%>
 <%--   <asp:Button Text="Submit" Visible="false" CssClass="btn blue_orangethm bg-gradient" runat="server" OnClick="Submit" />  --%>
 <div  >
       <a class="btn blue_orangethm btn-sm bg-gradient" style="visibility:hidden"  > &nbsp
     <%--<script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/1.8.3/jquery.min.js"></script>--%>
<%--<script src="table2excel.js" type="text/javascript"></script>--%>     
           <script type="text/javascript">




           </script>
     <button runat="server" visible="false" class="btn blue_orangethm bg-gradient border border-0" style="border:none;background-color:transparent;width:100%;display:flex" type="button" onclick="javascript:return openRequestedPopup();" id="btpdf">
        </button>
        

   
     
             </a>

     </div>  
     &nbsp<span style="display:none" class="material-icons fnt_ex fnt_ex">
file_download
</span>&nbsp<dx:ASPxButton ID="ASPxButton3" Visible="false" CssClass="btn blue_orangethm btn-sm bg-gradient "  OnClick="ASPxButton2_Click" ToolTip="Export Data grid to Excel File"  runat="server" Text="Export resume" ></dx:ASPxButton>
                               
      </div>  
<button id="bt" type="button" class="btn blue_orangethm btn-sm bg-gradient " style="display:none" onclick="res()">SPARE</button>
            <dx:ASPxButton ID="btn1" Visible="false"  runat="server" AutoPostBack="false"  CssClass="btn blue_orangethm btn-lg bg-gradient m-0 p-0" ClientSideEvents-Click="function(s, e) {
               
	            ASPxGridView1_Client.AutoFilterByColumn('ac_count', '1');
            }"  Text="List Completed Actions">
               
               
            </dx:ASPxButton>
<button id="bt23" type="button" class="btn blue_orangethm btn-sm bg-gradient " style="display:none" onclick="res()">SPARE</button>
      

            <dx:ASPxLoadingPanel ID="LoadingPanel" ClientInstanceName="loadingPanel" runat="server" Modal="true">
    <Image Url="img/arrow.gif" Height="150px" Width="150px"></Image>
</dx:ASPxLoadingPanel>
               <script src="https://cdn.jsdelivr.net/npm/zeu"></script>
                <%--<canvas id="text-meter" width="10" height="200"></canvas>--%>
<%--<script>
  // Create a Zeu TextMeter.
  var textMeter = new zeu.TextMeter('text-meter');
  // Update display and percentage value.
  textMeter.displayValue = 'ZEU';
  textMeter.value = localStorage.getItem('cp_comp');
</script>--%>
                    <a class="btn btn-primary blue_orangethm btn-sm bg-gradient"  onclick="cpl_outputs()"><span class="material-icons fnt_ex">announcement</span>&nbsp; List COMPLETED OUTPUTS</a>
                    <a class="btn btn-primary blue_orangethm btn-sm bg-gradient"  onclick="updateGrid()"><span class="material-icons fnt_ex">security_update_warning</span>&nbsp;List Ongoing Outputs</a>
                    <a class="btn btn-primary blue_orangethm btn-sm bg-gradient"  onclick="pnd_outputs()"><span class="material-icons fnt_ex">pending</span>&nbsp;List Pending Outputs</a>
                    <a class="btn btn-primary blue_orangethm btn-sm bg-gradient"  onclick="clr_fltr()"><span class="material-icons fnt_ex">filter_none</span>&nbsp;Clear Filters</a>
                    <a class="btn btn-primary blue_orangethm btn-sm bg-gradient" id="exp_btn" title="Export Current Table to Excel" ><i class="fa fa-duotone fa-file-export"></i></i>&nbsp;Export</a>
                    <a class="btn btn-primary blue_orangethm btn-sm bg-gradient" title="" id="grp_" runat="server" onclick="sw_ds(); " ><i class="bi bi-arrow-left-right"></i>&nbsp;Show Process Group MAP</a>
                    <a class="btn btn-primary blue_orangethm btn-sm bg-gradient" title="" id="A1" runat="server" onclick="expall()" ><i class="bi bi-arrow-left-right"></i>&nbsp;Expand All</a>
                         <a class="btn btn-primary blue_orangethm btn-sm bg-gradient" title="" id="A2" runat="server" onclick="collapseall()" ><i class="bi bi-arrow-left-right"></i>&nbsp;Collapse All</a>
                                     <a class="btn btn-primary blue_orangethm btn-sm bg-gradient" title="" id="A3" runat="server"  ><i class="bi bi-arrow-left-right"></i>&nbsp;Enlarge Chart</a>

               <%--   <dx:ASPxButton ID="ASPxButton1" ClientInstanceName="ASPxButton1" AutoPostBack="false" runat="server" Text="">  
                <ClientSideEvents Click="onExpCollClick" />  enlarge_chart
            </dx:ASPxButton>  --%>
<dx:ASPxButton ID="btn103" ClientInstanceName="btn_" Visible="false" AutoPostBack="false" CssClass="btn btn-primary blue_orangethm btn-sm bg-gradient" OnClick="ASPxButton1_Click"   ToolTip="Export Detailed grid to Excel File"  runat="server" Text="Export" >
    
</dx:ASPxButton>


              
        
      
       
            </div>
                  
    <%--</div>--%>

    
    
    
             <div id="wrapper">
      <div class="">
        <div class="container-fluid">
          <div class="text-right mt-3 mb-3 d-fixed">
        
          </div>
          <div class="main">
            <div class="row sparkboxes mt-4">

             <div class="col-md-2">
                <div class="box_sprk title subtitle">
                  
                  <div id="spark1" >
                      
           
                  </div>
                </div>
              </div>
              <div class="col-md-2">
                <div class="box_sprk  title subtitle">
                 
                  <div id="spark2"  class="box_sprk title subtitle"></div>
                </div>
              </div>
              <div class="col-md-2">
                <div class="box_sprk">
                
                  <div id="spark3"  class="box_sprk title subtitle"></div>
                </div>
              </div>
              <div class="col-md-2">
                <div class="box_sprk">
                 
                  <div id="spark4"  class="box_sprk title subtitle"></div>
                </div>
              </div>
              <div class="col-md-2">
                <div class="box_sprk">
               
                  <div id="spark11"  class="box_sprk title subtitle"> </div>
                </div>
              </div>
              <div class="col-md-2">
                <div class="box_sprk" >
                
                  <div id="spark21"  class="box_sprk title subtitle"></div>
                </div>
              </div>
         
            </div>
                  <script id="sparklines_chrt" type="text/javascript">

        var chartColors = {
            red: function (context) {
                var value = context.dataset.data[context.dataIndex];
                return value < 20 ? '#ff2020'
                  : value < 70 ? '#223388'
                  : '#22cc22'
            },
            orange: 'rgb(255, 159, 64)',
            yellow: 'rgb(255, 205, 86)',
            green: 'rgb(75, 192, 192)',
            blue: 'rgb(54, 162, 235)',
            purple: 'rgb(153, 102, 255)',
            grey: 'rgb(201, 203, 207)'

        };
        var effectColors = {
            highlight: 'rgba(255, 255, 255, 0.75)',
            shadow: 'rgba(0, 0, 0, 0.5)',
            innerglow: 'rgba(255, 255, 0, 0.5)',
            outerglow: 'rgb(255, 255, 0)'
        };
        function cp(s, e) {
            return s.cpvar * 100;
        }
        function randomScalingFactor() {
            return Math.round(Math.random() * 100);
        }


       
        var lb = '';
        var lb1 = '';
        if (localStorage.getItem('cpvar1') == 'undefined' || localStorage.getItem('cpvar1').includes(',,')) {
            lb = null;
        }
        else {
            lb = localStorage.getItem('cpvar1').replace(',,', ',');

        }
        var dt = '';
        if (localStorage.getItem('cpvar') == 'undefined' || localStorage.getItem('cpvar').includes(',,')) {
            dt = null;
        }
        else {
            dt = localStorage.getItem('cpvar').replace(',,', ',');

        }
        var color = Chart.helpers.color;
        var labels1 = JSON.parse("[" + lb + "]");
        var data1 = JSON.parse("[" + dt + "]");

        var avgcomp = cpSummary;
        var ac_cnt = cp_pa;
        var ac_comp = cp_comp;
        var comp_r = (ac_comp / ac_cnt * 100).toFixed(2) + '%';
        var outputs_lbl = cp_outputs;
        //console.write(JSON.parse("[" + window.cpmnthchrt + "]"));
        cp_mnth_chrt1 = JSON.parse("[" + cp_mnth_chrt + "]");
        cp_avg_chrt1 = JSON.parse("[" + cp_avg_chrt + "]");

        var randomizeArray = function (arg) {
            var array = arg.slice();
            var currentIndex = array.length, temporaryValue, randomIndex;

            while (0 !== currentIndex) {

                randomIndex = Math.floor(Math.random() * currentIndex);
                currentIndex -= 1;

                temporaryValue = array[currentIndex];
                array[currentIndex] = array[randomIndex];
                array[randomIndex] = temporaryValue;
            }

            return array;
        }

        // data for the sparklines that appear below header area
        var sparklineData = [47, 45, 54, 38, 56, 24, 65, 31, 37, 39, 62, 51, 35, 41, 35, 27, 0, 53, 61, 27, 54, 43, 19, 46];

        // the default colorPalette for this dashboard
        //var colorPalette = ['#01BFD6', '#5564BE', '#F7A600', '#EDCD24', '#F74F58'];
        var colorPalette = ['#00D8B6', '#008FFB', '#FEB019', '#FF4560', '#775DD0']

        var tltp = {
            enabled: true,
            enabledOnSeries: undefined,
            shared: true,
            followCursor: false,
            intersect: false,
            inverseOrder: false,
            custom: undefined,
            fillSeriesColor: true,
            theme: true,
            style: {
                fontSize: '22px',
                fontFamily: localStorage.getItem('fnt'),

            }
        }

        var xax = {
            type: 'category',
            categories: [],
            tickAmount: undefined,
            tickPlacement: 'between',
            min: undefined,
            max: undefined,
            range: undefined,
            floating: false,
            decimalsInFloat: undefined,
            overwriteCategories: undefined,
            position: 'bottom',
            labels: {
                show: true,
                rotate: -45,
                rotateAlways: false,
                hideOverlappingLabels: true,
                showDuplicates: false,
                trim: false,
                minHeight: undefined,
                maxHeight: 120,
                style: {
                    colors: [],
                    fontSize: '12px',
                    fontFamily: 'Helvetica, Arial, sans-serif',
                    fontWeight: 400,
                    cssClass: 'apexcharts-xaxis-label',
                },
                offsetX: 0,
                offsetY: 0,
                format: undefined,
                formatter: undefined,
                datetimeUTC: true,
                datetimeFormatter: {
                    year: 'yyyy',
                    month: "MMM 'yy",
                    day: 'dd MMM',
                    hour: 'HH:mm',
                },
            },
            group: {
                groups: [],
                style: {
                    colors: [],
                    fontSize: '12px',
                    fontWeight: 400,
                    fontFamily: undefined,
                    cssClass: ''
                }
            },
            axisBorder: {
                show: true,
                color: '#78909C',
                height: 1,
                width: '100%',
                offsetX: 0,
                offsetY: 0
            },
            axisTicks: {
                show: true,
                borderType: 'solid',
                color: '#78909C',
                height: 6,
                offsetX: 0,
                offsetY: 0
            },

            title: {
                text: undefined,
                offsetX: 0,
                offsetY: 0,
                style: {
                    color: undefined,
                    fontSize: '12px',
                    fontFamily: 'Helvetica, Arial, sans-serif',
                    fontWeight: 600,
                    cssClass: 'apexcharts-xaxis-title',
                },
            },
            crosshairs: {
                show: true,
                width: 1,
                position: 'back',
                opacity: 0.9,
                stroke: {
                    color: '#b6b6b6',
                    width: 0,
                    dashArray: 0,
                },
                fill: {
                    type: 'solid',
                    color: '#B1B9C4',
                    gradient: {
                        colorFrom: '#D8E3F0',
                        colorTo: '#BED1E6',
                        stops: [0, 100],
                        opacityFrom: 0.4,
                        opacityTo: 0.5,
                    },
                },
                dropShadow: {
                    enabled: false,
                    top: 0,
                    left: 0,
                    blur: 1,
                    opacity: 0.4,
                },
            },
            tooltip: {
                enabled: true,
                formatter: undefined,
                offsetY: 0,
                style: {
                    fontSize: 0,
                    fontFamily: 0,
                },
            },
        }
        var strk = {
            show: true,
            curve: 'smooth',
            lineCap: 'butt',
            colors: ['#00cc25', '#FFcc25'],
            width: 2,
            dashArray: 0,
        }
        var spark1 = {
            chart: {
                id: 'spark1',
                group: 'sparklines',
                type: 'area',
                height: 120,
                sparkline: {
                    enabled: true
                },
            },
            stroke: strk,
            fill: {
                opacity: 1,
            },
            series: [{
                name: 'Planned Action',
                data: cp_avg_chrt1
            }],
            labels: cp_mnth_chrt1,// [...Array(4).keys()].map(n => `2022-09-${n +1}`),//cp_mnth_chrt,//cp_mnth_chrt,
            yaxis: {
                min: 0
            },
            xaxis: {
                type: 'category',
            },

            title: {
                text: cp_pa,
                offsetX: 30,
                style: {
                    fontSize: '28px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            subtitle: {
                text: 'Planned Action',
                offsetX: 30,
                style: {
                    fontSize: '22px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            colors: ['#008FFB'],

            tooltip: tltp,
            dataLabels: {
                enabled: true,
                enabledOnSeries: undefined,
                formatter: function (val, opts) {
                    return val
                },
                textAnchor: 'middle',
                distributed: false,
                offsetX: 0,
                offsetY: 0,
                style: {
                    fontSize: '14px',
                    fontFamily: 'Helvetica, Arial, sans-serif',
                    fontWeight: 'bold',
                    colors: undefined
                },
                background: {
                    enabled: false,
                    foreColor: '#fff',
                    padding: 4,
                    borderRadius: 2,
                    borderWidth: 1,
                    borderColor: '#fff',
                    opacity: 0.9,
                    dropShadow: {
                        enabled: false,
                        top: 1,
                        left: 1,
                        blur: 1,
                        color: '#000',
                        opacity: 0.45
                    }
                },
                dropShadow: {
                    enabled: false,
                    top: 1,
                    left: 1,
                    blur: 1,
                    color: '#000',
                    opacity: 0.45
                }
            }
        }
       
        var spark2 = {
            chart: {
                id: 'spark2',
                group: 'sparklines',
                type: 'area',
                height: 120,
                sparkline: {
                    enabled: true
                },
            },
            stroke: strk,
            fill: {
                opacity: 1,
            },
            series: [{
                name: 'Action Completed (Nos.)',
                data: JSON.parse("[" + cp_cnt_cmp + "]")
            }],
            labels: cp_mnth_chrt1,//[...Array(4).keys()].map(n => `2018-09-0${n + 1}`),//cp_mnth_chrt,
            yaxis: {
                min: 0
            },
            xaxis: {
                type: 'category',
            },
            colors: ['#008FFB'],
            title: {
                text: ac_comp,
                offsetX: 30,
                style: {
                    fontSize: '28px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            subtitle: {
                text: 'Action Completed (Nos.)',
                offsetX: 30,
                style: {
                    fontSize: '22px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            tooltip: tltp,
            dataLabels: {
                enabled: true,
                enabledOnSeries: undefined,
                formatter: function (val, opts) {
                    return val
                },
                textAnchor: 'middle',
                distributed: false,
                offsetX: 0,
                offsetY: 0,
                style: {
                    fontSize: '14px',
                    fontFamily: 'Helvetica, Arial, sans-serif',
                    fontWeight: 'bold',
                    colors: undefined
                },
                background: {
                    enabled: false,
                    foreColor: '#fff',
                    padding: 4,
                    borderRadius: 2,
                    borderWidth: 1,
                    borderColor: '#fff',
                    opacity: 0.9,
                    dropShadow: {
                        enabled: false,
                        top: 1,
                        left: 1,
                        blur: 1,
                        color: '#000',
                        opacity: 0.45
                    }
                },
                dropShadow: {
                    enabled: false,
                    top: 1,
                    left: 1,
                    blur: 1,
                    color: '#000',
                    opacity: 0.45
                }
            }
        }

        var spark3 = {
            chart: {
                id: 'sparkline3',
                group: 'sparklines',
                type: 'area',
                height: 120,
                sparkline: {
                    enabled: true
                },
            },
            stroke: strk,
            fill: {
                opacity: 1,
            },
            series: [{
                name: 'Outputs (Nos.) ',
                data: randomizeArray(cp_avg_chrt1)
            }],
            labels: cp_mnth_chrt1,//[...Array(4).keys()].map(n => `2018-09-0${n + 1}`),//cp_mnth_chrt,
            xaxis: {
                type: 'category',
            },
            yaxis: {
                min: 0
            },
            colors: ['#008FFB'],
            //colors: ['#5564BE'],
            title: {
                text: outputs_lbl,
                offsetX: 30,
                style: {
                    fontSize: '28px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            subtitle: {
                text: 'Outputs (Nos.) ',
                offsetX: 30,
                style: {
                    fontSize: '22px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            tooltip: tltp,
            dataLabels: {
                enabled: true,
                enabledOnSeries: undefined,
                formatter: function (val, opts) {
                    return val
                },
                textAnchor: 'middle',
                distributed: false,
                offsetX: 0,
                offsetY: 0,
                style: {
                    fontSize: '14px',
                    fontFamily: 'Helvetica, Arial, sans-serif',
                    fontWeight: 'bold',
                    colors: undefined
                },
                background: {
                    enabled: false,
                    foreColor: '#fff',
                    padding: 4,
                    borderRadius: 2,
                    borderWidth: 1,
                    borderColor: '#fff',
                    opacity: 0.9,
                    dropShadow: {
                        enabled: false,
                        top: 1,
                        left: 1,
                        blur: 1,
                        color: '#000',
                        opacity: 0.45
                    }
                },
                dropShadow: {
                    enabled: false,
                    top: 1,
                    left: 1,
                    blur: 1,
                    color: '#000',
                    opacity: 0.45
                }
            }
        }

        var spark4 = {
            chart: {
                id: 'sparkline4',
                group: 'sparklines',
                type: 'area',
                height: 120,
                sparkline: {
                    enabled: true
                },
            },
            stroke: strk,
            fill: {
                opacity: 1,
            },
            series: [{
                name: 'Actions Achieved (%)',
                data: JSON.parse("[" + cp_act_comp_rate + "]")
            }],
            labels: cp_mnth_chrt1,//[...Array(4).keys()].map(n => `2018-09-0${n + 1}`),//cp_mnth_chrt,
            xaxis: {
                type: 'category',
            },
            yaxis: {
                min: 0
            },
            colors: ['#008FFB'],
            //colors: ['#5564BE'],
            title: {
                text: comp_r,
                offsetX: 30,
                style: {
                    fontSize: '28px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            
            },
            subtitle: {
                text: 'Actions Achieved (%)',
                offsetX: 30,
                style: {
                    fontSize: '22px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            tooltip: tltp,
            dataLabels: {
                enabled: true,
                enabledOnSeries: undefined,
                formatter: function (val, opts) {
                    return val +'%'
                },
                textAnchor: 'middle',
                distributed: false,
                offsetX: 0,
                offsetY: 0,
                style: {
                    fontSize: '14px',
                    fontFamily: 'Helvetica, Arial, sans-serif',
                    fontWeight: 'bold',
                    colors: undefined
                },
                background: {
                    enabled: false,
                    foreColor: '#fff',
                    padding: 4,
                    borderRadius: 2,
                    borderWidth: 1,
                    borderColor: '#fff',
                    opacity: 0.9,
                    dropShadow: {
                        enabled: false,
                        top: 1,
                        left: 1,
                        blur: 1,
                        color: '#000',
                        opacity: 0.45
                    }
                },
                dropShadow: {
                    enabled: false,
                    top: 1,
                    left: 1,
                    blur: 1,
                    color: '#000',
                    opacity: 0.45
                }
            }
        }

        var spark5 = {
            chart: {
                id: 'sparkline5',
                group: 'sparklines',
                type: 'area',
                height: 120,
                sparkline: {
                    enabled: true
                },
            },
            stroke: strk,
            fill: {
                opacity: 1,
            },
            series: [{
                name: 'Average Compliance ',
                data: randomizeArray(cp_avg_chrt1)
            }],
            labels: cp_mnth_chrt1,//[...Array(4).keys()].map(n => `2018-09-0${n + 1}`),//cp_mnth_chrt,
            xaxis: {
                type: 'category',
            },
            yaxis: {
                min: 0
            },
            colors: ['#008FFB'],
            //colors: ['#5564BE'],
            title: {
                text: '$135,965',
                offsetX: 30,
                style: {
                    fontSize: '28px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            subtitle: {
                text: 'Average Compliance ',
                offsetX: 30,
                style: {
                    fontSize: '22px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            tooltip: tltp
        }

        var spark6 = {
            chart: {
                id: 'sparkline6',
                group: 'sparklines',
                type: 'area',
                height: 120,
                sparkline: {
                    enabled: true
                },
            },
            stroke: strk,
            fill: {
                opacity: 1,
            },
            series: [{
                name: 'Actions Achieved (%)',
                data: randomizeArray(cp_avg_chrt1)
            }],
            labels: cp_mnth_chrt1,//[...Array(4).keys()].map(n => `2018-09-0${n + 1}`),//cp_mnth_chrt,
            xaxis: {
                type: 'category',
            },
            yaxis: {
                min: 0
            },
            colors: ['#008FFB'],
            //colors: ['#5564BE'],
            title: {
                text: comp_r,
                offsetX: 30,
                style: {
                    fontSize: '28px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            subtitle: {
                text: 'Actions Completed (%)',
                offsetX: 30,
                style: {
                    fontSize: '22px',
                    cssClass: 'apexcharts-yaxis-title'
                }
            },
            tooltip: tltp
        }


        var chrt1 = new ApexCharts(document.querySelector("#spark1"), spark1);
        chrt1.render();
        var chrt2 = new ApexCharts(document.querySelector("#spark2"), spark2);
        chrt2.render();
        var chrt3 = new ApexCharts(document.querySelector("#spark3"), spark3);
        chrt3.render();
        var chrt4 = new ApexCharts(document.querySelector("#spark4"), spark4);
        chrt4.render();
        var chrt5 = new ApexCharts(document.querySelector("#spark11"), spark5);
        chrt5.render();
        var chrt6 = new ApexCharts(document.querySelector("#spark21"), spark6);
        chrt6.render();
        window.dispatchEvent(new Event('resize'))

        function updateChartSeries() {
            //var data = randData();
            // Replace data to existing Chart
            chrt1.updateSeries([
              {

                  data: [100, 20, 23, 53, 56, 15]
              }
            ]);
        }
    
    </script>
          
          
               <dx:ASPxCallback runat="server" ID="clb_2" ClientInstanceName="clb_contr" ClientSideEvents-Init="function(s,e){eval(document.getElementById('myChart_js').innerHTML);}">
                   
               </dx:ASPxCallback>
            <div class="row mt-4">
              <div class="col-md-4 dvchrts" runat="server" id="div_charts">
                <div class="box shadow mt-4">
                  <%--<div id="barchart"></div>--%>
                    <div id="areachart"></div>
                     
                   <canvas id="myChart" class="shadow"></canvas>
                </div>
              </div>
              <div class="col-md-8" runat="server" id="div_grids">
                                   

                                    
    
                <div class="box shadow mt-4">
                    <div class="card-header card-header-success exclude">
                     <a class="btn btn-primary" style="display:block;font-size:xx-large;text-align:left">
  <i class="fa fa-book fa-lg fnt_ex" style="font-size:xx-large"></i>  <b>DATA</b>GRID</a>    
                  <dx:ASPxGridView ID="ASPxGridView1" runat="server" Width="100%" AutoGenerateColumns="False" ClientInstanceName="ASPxGridView1_Client" Theme="DevEx" EnableCallBacks="false" SettingsLoadingPanel-Mode="Disabled"
            SettingsBehavior-AllowFocusedRow="True" SettingsBehavior-ColumnResizeMode="Control" SettingsBehavior-ConfirmDelete="True" OnDataBound="ASPxGridView1_DataBound_1" OnCustomCallback="ASPxGridView1_CustomCallback" 
             EnableCallbackCompression="False"   OnCustomDataCallback="ASPxGridView1_CustomDataCallback" SettingsPager-PageSize="20" ViewStateMode="Enabled" SettingsEditing-Mode="Batch" DataSourceID="ds_5dpm" KeyFieldName="Id">

            <ClientSideEvents CallbackError="function(s, e) {
        alert('A DevExpress control throws the following exception: ' + e.message)
    }"
          
    
                Init="function(s,e){ 
               
 localStorage.setItem('cpvar',ASPxGridView1_Client.cpvar);
                localStorage.setItem('cp_pa',ASPxGridView1_Client.cp_pa);
           
                localStorage.setItem('cpvar1',ASPxGridView1_Client.cpvar1);
               localStorage.setItem('cp_comp',ASPxGridView1_Client.cp_comp);
                localStorage.setItem('cp_outputs',ASPxGridView1_Client.cp_outputs);
                localStorage.setItem('cpSummary',(ASPxGridView1_Client.cpSummary*100).toFixed(2) + '%');
              
      
             
                 
           
                 } "  BatchEditStartEditing="onBatchEditStartEditing" BatchEditEndEditing="onBatchEditEndEditing" 
           

                
/>
            <SettingsPager PageSize="20">
            </SettingsPager>

            <SettingsEditing Mode="Batch">
                <BatchEditSettings EditMode="Row" StartEditAction="DblClick" />
            </SettingsEditing>

            <Settings  GroupSummaryTextSeparator=" | " GroupFormat="~"  ShowFilterRow="False" ShowTitlePanel="true" ShowGroupPanel="True" ShowFilterRowMenu="True" ShowHeaderFilterButton="True" />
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
                      
                    <table>
                        <tr>
                                <td>
                                 <%--<span class="material-icons fnt_ex" style="font-size:xx-large;vertical-align:central">widgets</span>--%>
                                <dx:ASPxCheckBox Visible="false" ID="checkBox" runat="server" ClientInstanceName='<%# string.Format("cb_{0}", Container.VisibleIndex) %>' />
                            </td>
                            <%--<div class="btn btn-lg btn-primary">--%>
                     <a id="dj" runat="server" class="btn btn-lg p-2 m-0"  >
                       <h4> <asp:Label Visible="false" ID="grptxt"  runat="server" Text='<%# Container.GroupText %>'></asp:Label>&nbsp;  <%# GetCaptionText(Container) %></h4>
                     <input  ID="b1" style="display:none" visible="true"   <%# lst += "["+ "\u0022" + Container.GroupText + "\u0022"+","+ "\u0022"+Container.SummaryText+ "\u0022"+"]"+"," %>></input>
                       <%--   <%# Container.GroupText + ", Summary value: " + GetSummaryValue(Container) %>--%>
                     </a>
                                <%--<dx:ASPxLabel Font-Size="X-Large" ID="CaptionText" CssClass="btn btn-lg btn-primary" runat="server" Text='<%# GetCaptionText(Container) %>' />--%>
                            <%--</div>--%>
                        </tr>
                    </table>
                </GroupRowContent>
                <StatusBar>
                      <dx:ASPxHyperLink ID="hlSave" runat="server" CssClass="btn btn-success  " Text="Save changes">
                            <ClientSideEvents Click="function(s, e){ ASPxGridView1_Client.UpdateEdit();}" />
                        </dx:ASPxHyperLink>
                        <dx:ASPxHyperLink ID="hlCancel" runat="server" CssClass="btn btn-primary  " Text="Cancel changes">
                            <ClientSideEvents Click="function(s, e){ ASPxGridView1_Client.CancelEdit(); hf.Set('cnangedColumns', []); }" />
                        </dx:ASPxHyperLink>
                </StatusBar>
                <DetailRow>

                 

                         <div id="detailed_row" class="col-lg-12">
              <div class="card card-stats bg-gradient">
                <div class="card-header card-header-icon  bg-gradient">
                  <div class="card-icon  bg-gradient">
                 <i class="fa fa-tasks fnt_ex" aria-hidden="true"></i>
                        <i class="card-category">  
                                     <a id="nav_bar_icon" class="bg-transparent" style="font-size:x-large"   runat="server">Action Plan to COMPLY with above Requirement</a>

                                 </i>
                   
                  </div>
                  <br />
                    <br />
                
                </div>
             
                    <div class="card-title" style="margin:10px;padding:10px;border-radius:25px">
                         
                      <dx:ASPxGridView ID="ASPxGridView3" runat="server" AutoGenerateColumns="False" EnableTheming="False" EnableCallBacks="false" CssClass="blue_o" Width="100%" 
                        Theme="Metropolis" SettingsDetail-ShowDetailRow="False"  ClientInstanceName="grid" DataSourceID="detailgv" KeyFieldName="Id" 
                          OnBeforePerformDataSelect="ASPxGridView3_BeforePerformDataSelect" OnInitNewRow="ASPxGridView3_InitNewRow" OnCustomCallback="ASPxGridView_CustomCallback" OnFillContextMenuItems="ASPxGridView_FillContextMenuItems">
                        <SettingsSearchPanel Visible="False" />
                             <ClientSideEvents Init="function(s,e){
                                   var index = e.visibleIndex;
            var col = grid.GetColumnByField('Taux_d_avancement');
            var tav = grid.batchEditApi.GetCellValue(index, 'Taux_d_avancement', false);
            var awt = grid.batchEditApi.GetCellValue(index, 'Action_Weight_', false);
          
                                  grid.batchEditApi.SetCellValue(index, 'WP', 0.4);
                                 selector_();
                                 
                                  var conceptName = $('#cbSupplier').find(':selected').val();

           

           if (conceptName == 'Reception Sur Site') {

             

               grid.batchEditApi.SetCellValue(index, 'Action_Weight_', 0.4);

           }
           else if (conceptName == 'Installation') {
               grid.batchEditApi.SetCellValue(index, 'Action_Weight_', 0.5);
              
           }
           else if (conceptName == 'QC Inspection') {
               grid.batchEditApi.SetCellValue(index, 'Action_Weight_', 0.1);

           }
                                 }"
             ContextMenuItemClick="onContextMenuItemClick" 
                BatchEditStartEditing="onBatchEditStartEditing" BatchEditEndEditing="onBatchEditEndEditing" 
SelectionChanged="function(s, e) {
    if (e.isSelected) {
        var key = s.GetRowKey(e.visibleIndex);
        alert('Last Key = ' + key);
    }
}"
                
/>

                        <StylesEditors>
                            <ListBox Wrap="True">
                            </ListBox>
                            <ListBoxItem Wrap="True">
                            </ListBoxItem>
                            <DropDownWindow BackColor="White" ForeColor="#000066" Wrap="True">
                            </DropDownWindow>
                        </StylesEditors>
                        <Templates>
                                             <GroupRowContent>
                      
                    <table>
                        <tr>
                                <td>
                                 <%--<span class="material-icons fnt_ex" style="font-size:xx-large;vertical-align:central">widgets</span>--%>
                                <dx:ASPxCheckBox Visible="false" ID="checkBox" runat="server" ClientInstanceName='<%# string.Format("cb_{0}", Container.VisibleIndex) %>' />
                            </td>
                            <%--<div class="btn btn-lg btn-primary">--%>
                     <a id="dj" runat="server" class="btn btn-lg p-2 m-0"  >
                       <h4> <asp:Label Visible="false" ID="grptxt"  runat="server" Text='<%# Container.GroupText %>'></asp:Label>&nbsp;  <%# GetCaptionText(Container) %></h4>
                     <input  ID="b1" style="display:none" visible="true"   <%# lst += "["+ "\u0022" + Container.GroupText + "\u0022"+","+ "\u0022"+Container.SummaryText+ "\u0022"+"]"+"," %>></input>
                       <%--   <%# Container.GroupText + ", Summary value: " + GetSummaryValue(Container) %>--%>
                     </a>
                                <%--<dx:ASPxLabel Font-Size="X-Large" ID="CaptionText" CssClass="btn btn-lg btn-primary" runat="server" Text='<%# GetCaptionText(Container) %>' />--%>
                            <%--</div>--%>
                        </tr>
                    </table>
                </GroupRowContent>

                            <StatusBar>
                             
                              
                                <div style="text-align: left">
                                    <dx:ASPxHyperLink ID="hlSave" runat="server" CssClass="btn btn-danger " Text="Save changes">
                                        <ClientSideEvents Click="function(s, e){ grid.UpdateEdit();  }" />
                                    </dx:ASPxHyperLink>
                                    <dx:ASPxHyperLink ID="hlCancel" runat="server" CssClass="btn btn-primary " Text="Cancel changes">
                                        <ClientSideEvents Click="function(s, e){ grid.CancelEdit(); hf.Set('cnangedColumns', []); }" />
                                    </dx:ASPxHyperLink>
                                </div>
                                   
                                       
                                 
                            </StatusBar>
                            <%-- Risque Opprtunity --%>

                            <%--Risque Opportunity --%>
                        </Templates>
                        <SettingsDetail AllowOnlyOneMasterRowExpanded="True" ShowDetailRow="true" ShowDetailButtons="true" />
                            <SettingsContextMenu EnableColumnMenu="True" Enabled="True" EnableRowMenu="True">            </SettingsContextMenu>

                        <SettingsEditing Mode="Batch">
                            <BatchEditSettings EditMode="Row" StartEditAction="DblClick" />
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
                            <dx:GridViewCommandColumn ShowEditButton="False" VisibleIndex="0" ShowNewButtonInHeader="True" ShowDeleteButton="True"></dx:GridViewCommandColumn>
                            <dx:GridViewDataTextColumn FieldName="Id" ReadOnly="True" VisibleIndex="1">
                                <EditFormSettings Visible="False"></EditFormSettings>
                            </dx:GridViewDataTextColumn>
                            <dx:GridViewDataComboBoxColumn  FieldName="Entite"   Width="20%"  VisibleIndex="2">
                                 <PropertiesComboBox  DataSourceID="SqlDataSource2" ValueField="Entite" TextField="Entite">
                      <ListBoxStyle CssClass="form-select"></ListBoxStyle>
                                     <Style CssClass="form-select"></Style>
                </PropertiesComboBox>
                            </dx:GridViewDataComboBoxColumn>
                            <dx:GridViewDataTextColumn FieldName="Ecart_Id" ReadOnly="true" Caption="Task Id" VisibleIndex="3"></dx:GridViewDataTextColumn>
                            <dx:GridViewDataMemoColumn FieldName="Causes" Visible="false" VisibleIndex="4"></dx:GridViewDataMemoColumn>
                            <dx:GridViewDataMemoColumn FieldName="Actions" Width="20%" VisibleIndex="5" CellStyle-Wrap="True">
                           
                                 <HeaderStyle CssClass="columntbshow" />
                    <EditCellStyle CssClass="columntbshow" />
                    <CellStyle CssClass="columntbshow" />
                    <FilterCellStyle CssClass="columntbshow" />
                    <FooterCellStyle CssClass="columntbshow" />
                    <GroupFooterCellStyle CssClass="columntbshow" />
                                <EditItemTemplate>
                                           
                                    <div id="Acion_dialog" class="row">
                                       
                                      <div class="scene col-md-12 shadow" style="height:200px">
                                            <textarea rows="8"  class="card disabled" style="" id="_actions"  disabled="disabled"></textarea>

                                      </div>
                    
                                            <div class="col-md-12">
                                        <div class="input-group mb-3">
  <span class="input-group-text" id="tag_n2">Select Task:</span>
     <select id="cbSupplier"   class="form-select" aria-label="Default select example">

 <option>Reception sur site</option>
    <option>Installation</option>
    <option>QC Inspection</option>

</select>
             <script type="text/javascript">
                 $(function () {
                     $('#cbSupplier').change(function () {
                         alert($(this).val());
                         //$('#ancestor').val($(this).val());
                     }).change(); // Trigger the event
                 });
             </script>                           
</div>
                                    </div>
                                  
                                            <div class="col-md-12">
                                        <div class="input-group mb-3">
  <span class="input-group-text" id="tag_n">Equipement TAG N°:</span>
     <select id="actions_tag"  class="form-select" aria-label="Default select example"  >

  <option selected>Select Equipement</option>
         <option selected>TAG-001</option>
          <option selected>TAG-002</option>
          <option selected>TAG-003</option>
          <option selected>TAG-004</option>

</select>
</div>
                                    </div>
                                  
                                           <div class="col-md-12">
                                        <div class="input-group mb-3">
                                           
  <span class="input-group-text" id="basic-addon1">Description:</span>
  <textarea class="form-control" id="desc_actions"  placeholder='<%# Session["User"].ToString() %>' aria-label="Username" aria-describedby="basic-addon1"></textarea>
</div>
                                    </div>
                            
                                         <dx:ASPxButton ID="ASPxButton2" runat="server" Text="Set Value" AutoPostBack="false">
            <ClientSideEvents Click="action_onClick" />
        </dx:ASPxButton>

            <select class="form-select" name="select1" id="select1">
  <option value="1">Fruit</option>
  <option value="2">Animal</option>
  <option value="3">Bird</option>
  <option value="4">Car</option>
</select>

                                        <select name="select2" class="form-select" id="select2">
  <option value="1">Banana</option>
  <option value="1">Apple</option>
  <option value="1">Orange</option>
  <option value="2">Wolf</option>
  <option value="2">Fox</option>
  <option value="2">Bear</option>
  <option value="3">Eagle</option>
  <option value="3">Hawk</option>
  <option value="4">BWM<option>
</select>
              
                  
                                        </div>
                      
                                </EditItemTemplate>
                     <%--    <DataItemTemplate>
                               <input type="text" id="actions_data" class="form-control" runat="server" value='<%# Bind("Actions") %>' aria-label="Username" aria-describedby="basic-addon1">
                            
                         </DataItemTemplate>--%>
                              
                            </dx:GridViewDataMemoColumn>
                            <dx:GridViewDataDateColumn FieldName="echeance" Caption="Echéance" VisibleIndex="6">
                                   <HeaderStyle CssClass="columntbhide" />
                    <EditCellStyle CssClass="columntbhide" />
                    <CellStyle CssClass="columntbhide" />
                    <FilterCellStyle CssClass="columntbhide" />
                    <FooterCellStyle CssClass="columntbhide" />
                    <GroupFooterCellStyle CssClass="columntbhide" />
                            </dx:GridViewDataDateColumn>
                            <dx:GridViewDataMemoColumn FieldName="Taux_d_avancement" Caption="Action Progress" VisibleIndex="7">
                                   <HeaderStyle CssClass="columntbhide" />
                    <EditCellStyle CssClass="columntbhide" />
                    <CellStyle CssClass="columntbhide" />
                    <FilterCellStyle CssClass="columntbhide" />
                    <FooterCellStyle CssClass="columntbhide" />
                    <GroupFooterCellStyle CssClass="columntbhide" />
                                <PropertiesMemoEdit  DisplayFormatString="###.##%">
                                       <ClientSideEvents ValueChanged="OnEditorValueChanged" />
                                   </PropertiesMemoEdit>
                                 <CellStyle HorizontalAlign="Left"></CellStyle>
               <%--     <DataItemTemplate>
                       <dx:ASPxProgressBar ID="ASPxProgressBar2" runat="server" Minimum="0" Maximum="1"  DisplayMode="Percentage"  Width="100%" Position='<%# Eval("Taux_d_avancement") %>' Height="100%" 
                           CaptionSettings-ShowColon="True" Cursor="help"  Font-Size="12" Font-Names="arial"
                            IndicatorStyle-CssClass="progress-bar progress-bar-striped progress-bar-animated bg-info" Border-BorderStyle="None"> 
                           
                        </dx:ASPxProgressBar>
                    </DataItemTemplate>
                                 <EditItemTemplate>
                         
                         <div style="font-size:12px" data-tip="Pour les valeurs en pourcentage, entrer de 0 à 1"> 
                   <input type="text"  placeholder="" class="form-control btn-outline-primary" id="Text1" runat="server" value='<%# Bind("Taux_d_avancement") %>'/>
                             </div>
   
                    </EditItemTemplate>--%>
                            </dx:GridViewDataMemoColumn>
                            <dx:GridViewDataMemoColumn FieldName="Commentaires" VisibleIndex="8">
                                   <HeaderStyle CssClass="columntbhide" />
                    <EditCellStyle CssClass="columntbhide" />
                    <CellStyle CssClass="columntbhide" />
                    <FilterCellStyle CssClass="columntbhide" />
                    <FooterCellStyle CssClass="columntbhide" />
                    <GroupFooterCellStyle CssClass="columntbhide" />
                            </dx:GridViewDataMemoColumn>
                            <dx:GridViewDataTextColumn FieldName="Recorded_By" ReadOnly="true" VisibleIndex="9">
                                   <HeaderStyle CssClass="columntbhide" />
                    <EditCellStyle CssClass="columntbhide" />
                    <CellStyle CssClass="columntbhide" />
                    <FilterCellStyle CssClass="columntbhide" />
                    <FooterCellStyle CssClass="columntbhide" />
                    <GroupFooterCellStyle CssClass="columntbhide" />
                                <DataItemTemplate>
                                    <input type="text" value='<%# Session["User"].ToString() %>' />
                                </DataItemTemplate>
                                
                            </dx:GridViewDataTextColumn>
                            <dx:GridViewDataDateColumn FieldName="Recorded_Date" ReadOnly="true" VisibleIndex="10">
                                   <HeaderStyle CssClass="columntbhide" />
                    <EditCellStyle CssClass="columntbhide" />
                    <CellStyle CssClass="columntbhide" />
                    <FilterCellStyle CssClass="columntbhide" />
                    <FooterCellStyle CssClass="columntbhide" />
                    <GroupFooterCellStyle CssClass="columntbhide" />
                            </dx:GridViewDataDateColumn>
                            <dx:GridViewDataMemoColumn FieldName="Responsable" VisibleIndex="6">
                                   <HeaderStyle CssClass="columntbhide" />
                    <EditCellStyle CssClass="columntbhide" />
                    <CellStyle CssClass="columntbhide" />
                    <FilterCellStyle CssClass="columntbhide" />
                    <FooterCellStyle CssClass="columntbhide" />
                    <GroupFooterCellStyle CssClass="columntbhide" />
                            </dx:GridViewDataMemoColumn>
                               <dx:GridViewDataMemoColumn FieldName="Action_Weight_" HeaderStyle-Wrap="True" Caption="Action Weight" VisibleIndex="7">
                                   
                                   <PropertiesMemoEdit  DisplayFormatString="###.##%">
                                       <ClientSideEvents ValueChanged="OnEditorValueChanged" />
                                   </PropertiesMemoEdit>
                                      <HeaderStyle CssClass="columntbhide" />
                    <EditCellStyle CssClass="columntbhide" />
                    <CellStyle CssClass="columntbhide" />
                    <FilterCellStyle CssClass="columntbhide" />
                    <FooterCellStyle CssClass="columntbhide" />
                    <GroupFooterCellStyle CssClass="columntbhide" />
                             <%--   <PropertiesMemoEdit>
                                    <ClientSideEvents ValueChanged="OnEditorValueChanged" />
                                </PropertiesMemoEdit>--%>
                                 <CellStyle HorizontalAlign="Center"></CellStyle>
                 
                            </dx:GridViewDataMemoColumn>
                                      <dx:GridViewDataMemoColumn FieldName="WP"  HeaderStyle-Wrap="True" Caption="Progress (Weight Wise)" VisibleIndex="7" ReadOnly="true" UnboundType="Decimal" UnboundExpression="Taux_d_avancement * Action_Weight_">
                                             <HeaderStyle CssClass="columntbhide" />
                    <EditCellStyle CssClass="columntbhide" />
                    <CellStyle CssClass="columntbhide" />
                    <FilterCellStyle CssClass="columntbhide" />
                    <FooterCellStyle CssClass="columntbhide" />
                    <GroupFooterCellStyle CssClass="columntbhide" />
                                <PropertiesMemoEdit DisplayFormatString="###.##%" />
                                 <CellStyle HorizontalAlign="Left"></CellStyle>
                 
                            </dx:GridViewDataMemoColumn>
                                                        <dx:GridViewDataDateColumn FieldName="Completion_date" VisibleIndex="7">
                                                               <HeaderStyle CssClass="columntbhide" />
                    <EditCellStyle CssClass="columntbhide" />
                    <CellStyle CssClass="columntbhide" />
                    <FilterCellStyle CssClass="columntbhide" />
                    <FooterCellStyle CssClass="columntbhide" />
                    <GroupFooterCellStyle CssClass="columntbhide" />
                                                        </dx:GridViewDataDateColumn>
                        </Columns>
                          <GroupSummary>
                              <dx:ASPxSummaryItem FieldName="Taux_d_avancement" DisplayFormat="{0:p2}" ShowInColumn="Entite" SummaryType="Average" />
                               <dx:ASPxSummaryItem FieldName="Taux_d_avancement" DisplayFormat="{0:p2}" ShowInColumn="Ecart_Id" SummaryType="Average" />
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
                           <%-- <DetailRow CssClass="table table-active"></DetailRow>--%>
                            
                         
                            <Header Font-Names="Arial" Font-Size="12pt">
                            </Header>
                              
                            <FocusedRow>
                            </FocusedRow>
                           <Cell  Font-Names="Arial" CssClass="bg-gradient" Font-Size="12pt">

    </Cell>
                            <GroupRow ></GroupRow>
                            <Footer CssClass="alert btn-dark">
                            </Footer>
                            <GroupFooter CssClass="alert btn-dark">
                            </GroupFooter>
                            <GroupPanel Font-Names="Arial" Font-Size="12pt" >
                            </GroupPanel>
                            <HeaderPanel Font-Names="Arial" Font-Size="12pt" >
                            </HeaderPanel>
                            <PagerBottomPanel Font-Names="Arial" Font-Size="12pt" >
                            </PagerBottomPanel>
                            <CommandColumnItem Font-Names="Arial" Font-Size="12pt" >
                            </CommandColumnItem>
                            <EditForm HorizontalAlign="Center" VerticalAlign="Bottom">
                            </EditForm>
                            <EditFormCell >
                            </EditFormCell>
                            <SearchPanel Font-Names="Arial" Font-Size="12pt" >
                            </SearchPanel>
                        </Styles>

                      

                    </dx:ASPxGridView>
          
                  </div>
                <div class="card-footer">
                  <div class="stats">

              <input type="button" style="display:none" class="btn btn-warning" id="hide_columns" value="Show less" />
                    <dx:ASPxCheckBox ID="cbUnitPrice" Text="Show/Hide Columns" runat="server">
            <ClientSideEvents Init="cbUnitPrice_Init" CheckedChanged="cbUnitPrice_CheckedChanged" />
        </dx:ASPxCheckBox>
                  </div>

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
                
               
                <dx:GridViewDataTextColumn FieldName="Task_Lev_1" VisibleIndex="0"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="Task_Lev_2" VisibleIndex="1"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="Task_Lev_3" VisibleIndex="2"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="Task_code" VisibleIndex="3"></dx:GridViewDataTextColumn>
                <dx:GridViewDataTextColumn FieldName="UM" VisibleIndex="4"></dx:GridViewDataTextColumn>
                   <dx:GridViewDataMemoColumn FieldName="ac_count" Caption="Average Compliance" VisibleIndex="5">
                     <PropertiesMemoEdit DisplayFormatString="###.##%" />
                 </dx:GridViewDataMemoColumn>
                 <dx:GridViewDataMemoColumn FieldName="act" Caption="Actions (Nos.)"  VisibleIndex="6"></dx:GridViewDataMemoColumn>
                 <dx:GridViewDataMemoColumn FieldName="act_comp" Caption="Actions Completed (Nos.)"  VisibleIndex="7"></dx:GridViewDataMemoColumn>
                <dx:GridViewDataTextColumn FieldName="Id" ReadOnly="True" VisibleIndex="0">
                    <EditFormSettings Visible="False"></EditFormSettings>
                </dx:GridViewDataTextColumn>
            </Columns>
            <GroupSummary>
                  <%-- <dx:ASPxSummaryItem FieldName="Outputs" ShowInColumn="Task_Lev_1"  DisplayFormat="{0:n0}" SummaryType="Count" />
                <dx:ASPxSummaryItem FieldName="Outputs" ShowInColumn="Process"  DisplayFormat="{0:n0}" SummaryType="Count" />
                <dx:ASPxSummaryItem FieldName="Task_Lev_1" ShowInColumn="Task_Lev_1" DisplayFormat="{0} " SummaryType="Count" />--%>


                    <dx:ASPxSummaryItem FieldName="ac_count" ShowInColumn="Task_Lev_1" DisplayFormat="{0:p2}" SummaryType="Average" />
                    <dx:ASPxSummaryItem FieldName="ac_count" ShowInColumn="Task_Lev_2" DisplayFormat="{0:p2}" SummaryType="Average" />
                    <dx:ASPxSummaryItem FieldName="ac_count" ShowInColumn="Equipement" DisplayFormat="{0:p2}" SummaryType="Average" />

                      <%--  <dx:ASPxSummaryItem FieldName="act" ShowInColumn="Task_Lev_1"  DisplayFormat="{1} : {0:n0}" SummaryType="Sum" />
                        <dx:ASPxSummaryItem FieldName="act" ShowInColumn="Process"  DisplayFormat="{1} : {0:n0}" SummaryType="Sum" />
                        <dx:ASPxSummaryItem FieldName="act_comp" ShowInColumn="Task_Lev_1"  DisplayFormat="{1}  : {0:n0}" SummaryType="Sum" />--%>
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
                           <%-- <DetailRow CssClass="table table-active"></DetailRow>--%>
                            
                         
                            <Header Font-Names="Arial" HorizontalAlign="Center" Font-Size="20pt" CssClass="header" Wrap="True">
                            </Header>
                              
                            <FocusedRow>
                            </FocusedRow>
                           <Cell  Font-Names="Arial" CssClass="bg-gradient" Font-Size="12pt">

    </Cell>
                            <GroupRow  Font-Names="Arial" CssClass="bg-gradient" Font-Size="12pt"></GroupRow>
                  <DetailRow CssClass="bg-gradient"></DetailRow>
                            <Footer CssClass="alert btn-dark">
                            </Footer>
                            <GroupFooter CssClass="alert btn-dark">
                            </GroupFooter>
                            <GroupPanel Font-Names="Arial" Font-Size="12pt" >
                            </GroupPanel>
                            <HeaderPanel Font-Names="Arial" Font-Size="12pt" >
                            </HeaderPanel>
                            <PagerBottomPanel Font-Names="Arial" Font-Size="12pt" >
                            </PagerBottomPanel>
                            <CommandColumnItem Font-Names="Arial" Font-Size="12pt" >
                            </CommandColumnItem>
                            <EditForm HorizontalAlign="Center" VerticalAlign="Bottom">
                            </EditForm>
                            <EditFormCell >
                            </EditFormCell>
                            <SearchPanel Font-Names="Arial" Font-Size="12pt" >
                            </SearchPanel>
                  <StatusBar HorizontalAlign="Right"></StatusBar>
                        </Styles>

            <Border BorderStyle="Double" />

        </dx:ASPxGridView>
                        
                </div>
                </div>
              </div>
 
            </div>
                   <div class="row mt-4" style="visibility:hidden">
              <div class="col-md-5">
                <div class="box shadow mt-4">
                  <div id="polarareachart"></div>
                   
                </div>
              </div>
              <div class="col-md-7">
                <div class="box shadow mt-4">
                    
                    
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  
    <div id="gvdiv" style="margin-top:30px;display:none;visibility:hidden">
        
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

                                                         
<%--<div class="btn-primary" style="display:block" >
  &nbsp<i class="fa fa-database"></i>&nbsp<h3>Five-Dime   nsional Project Management Database</h3> 
</div>  --%>
                           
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
      <div class="dx-viewport demo-container">
      <div id="gridContainer"></div>
    </div>
     </div>
      <%-- <asp:UpdatePanel ID="UpdatePanel3" runat="server" UpdateMode="Always">
                                                        <ContentTemplate>  --%>


 <div class="row exclude" style="visibility:visible">
            <div class="col-md-4 exclude">
              <div class="card card-chart exclude">
                <div class="card-header card-header-success exclude">
                  <div style="display:none" class="ct-chart exclude" id="dailySalesChart"></div>
                                  <!-- Styles -->
<style>
.chart--container {
  margin: auto;
  max-width: 967px;
  min-height: 530px;
  width: 100%;
  height: 100%;
}

.zc-ref {
  display: none;
}

/* The Modal (background) */
.modal {
  display: none; /* Hidden by default */
  position: fixed; /* Stay in place */
  z-index: 1; /* Sit on top */
  left: 0;
  top: 0;
  width: 100%; /* Full width */
  height: 100%; /* Full height */
  overflow: auto; /* Enable scroll if needed */
  background-color: rgb(0,0,0); /* Fallback color */
  background-color: rgba(0,0,0,0.4); /* Black w/ opacity */
}

/* Modal Content/Box */
.modal-content {
  background-color: #fefefe;
  margin: 15% auto; /* 15% from the top and centered */
  padding: 20px;
  border: 1px solid #888;
  width: 80%; /* Could be more or less, depending on screen size */
}

/* The Close Button */
.close {
  color: #aaa;
  float: right;
  font-size: 28px;
  font-weight: bold;
}

.close:hover,
.close:focus {
  color: black;
  text-decoration: none;
  cursor: pointer;
}
</style>

<!-- Resources -->


<!-- Chart code -->


                    <!-- Modal -->





<div id="dialog"  title="Modify Annotations">
    <div class="input-group">
  <span class="input-group-text">JSON Data</span>
  <textarea id="name" class="form-control" aria-label="JSON Data"></textarea>
</div>
   
</div>
<div id="annot_dialog" class="input-group mb-3 custom-modal">
          <div class="danger danger-animation icon-top"><i class="fa fa-times"></i></div>
        <div class="danger border-bottom"></div>
     <div class="row">
     
<div class="input-group input-group-sm mb-3 col-md-6" style="height:50px">
  <span class="input-group-text" id="inputGroup-sizing-sm">X axis</span>
  <input type="text" id="x_v" class="form-control" aria-label="Sizing example input" aria-describedby="inputGroup-sizing-sm">
</div>

<div class="input-group mb-3 col-md-6" style="height:50px">
  <span class="input-group-text" id="inputGroup-sizing-default">Y value</span>
  <input type="text" id="y_v" class="form-control" aria-label="Sizing example input" aria-describedby="inputGroup-sizing-default">
</div>
</div>

      
    <div class="input-group input-group-lg">
  <span class="input-group-text" id="inputGroup-sizing-lg1">Annotation</span>
  <textarea id="anno_v" class="form-control form-control-danger" aria-label="Sizing example input" aria-describedby="inputGroup-sizing-lg1"></textarea>
</div>
    
</div>

        
<!-- HTML -->
<div id="chartdiv_1" class="exclude chart--container">
			
		</div>

                    <canvas id="chart" style="visibility:hidden;display:none" ></canvas>
                </div>
                <div class="card-body exclude">
                  <h4 class="card-title">Bar Chart</h4>
                  <p class="card-category exclude">
                    <span class="text-success exclude"><i class="fa fa-long-arrow-up"></i>90%</span> increase in today sales.</p>
                </div>
                <div class="card-footer exclude">
                  <div class="stats exclude">
                    <i class="material-icons fnt_ex">access_time</i> updated 4 minutes ago
                  </div>
                </div>
              </div>
            </div>
                 <div class="col-md-4">
              <div class="card card-chart">
                <div class="card-header card-header-success">
                  <div class="ct-chart" id="dailySalesChart1"></div>
                          <canvas class="exclude"  id="myDiv"><!-- Plotly chart will be drawn inside this DIV --></canvas>
                    <script id="plotly_chart" type="text/javascript">
                        // Base
                        var color = Chart.helpers.color;
                        var dt = 0;

                        if (localStorage.getItem('cpvar') == 'undefined' || localStorage.getItem('cpvar').includes(',,')) {
                            dt = null;
                        }
                        else {
                            dt = localStorage.getItem('cpvar').replace(',,', ',');
                        }
                        var lb = '';
                        var lb1 = '';
                        if (localStorage.getItem('cpvar1') == 'undefined' || localStorage.getItem('cpvar1').includes(',,')) {
                            lb = null;
                        }
                        else {
                            lb = localStorage.getItem('cpvar1').replace(',,', ',');

                        }
                        var labels = JSON.parse("[" + lb + "]");
                        var data = JSON.parse("[" + dt + "]");
                        var chartColors = {
                            red: function (context) {
                                var value = context.dataset.data[context.dataIndex];
                                return value < 20 ? '#ff2020'
                                  : value < 70 ? '#223388'
                                  : '#22cc22'
                            },
                            orange: 'rgb(255, 159, 64)',
                            yellow: 'rgb(255, 205, 86)',
                            green: 'rgb(75, 192, 192)',
                            blue: 'rgb(54, 162, 235)',
                            purple: 'rgb(153, 102, 255)',
                            grey: 'rgb(201, 203, 207)'

                        };
                        var effectColors = {
                            highlight: 'rgba(255, 255, 255, 0.75)',
                            shadow: 'rgba(0, 0, 0, 0.5)',
                            innerglow: 'rgba(255, 255, 0, 0.5)',
                            outerglow: 'rgb(255, 255, 0)'
                        };
                        var color = Chart.helpers.color;
                       var cps = localStorage.getItem('cpSummary');
                       var cp_pa = localStorage.getItem('cp_pa');
                        var cp_comp = localStorage.getItem('cp_comp');
                       var cp_out = localStorage.getItem('cp_outputs');
                        var cp_comp1 = (localStorage.getItem('cp_comp') / localStorage.getItem('cp_pa') * 100).toFixed(2) + '%';

                        var ctx = document.getElementById('myDiv').getContext('2d');

                        var chart = new Chart(ctx, {

                            type: 'polarArea',

                            data: {

                                labels: labels,// ['January', 'February', 'March', 'April', 'May', 'June', 'July'],
                            

                                datasets: labels.map(function (i) {

                                    return {

                                        label: '' ,//+ i,

                                        data: data,//.map(Math.random),

                                        fill: true,
                                        backgroundColor: [color(chartColors.red).alpha(0.2).rgbString(),
                                            color(chartColors.red).alpha(0.2).rgbString(),
                                            color(chartColors.orange).alpha(0.2).rgbString(),
                                            color(chartColors.yellow).alpha(0.2).rgbString(),
                                            color(chartColors.green).alpha(0.2).rgbString(),
                                            color(chartColors.blue).alpha(0.2).rgbString(),
                                            color(chartColors.grey).alpha(0.2).rgbString(),
                                            color(chartColors.red).alpha(0.7).rgbString(),
                                            color(chartColors.orange).alpha(0.7).rgbString(),
                                            color(chartColors.yellow).alpha(0.7).rgbString()
                                        ]

                                    };

                                })

                            },
                            options: {

                                plugins: {

                                    colorschemes: {

                                        scheme: 'brewer.Accent6'

                                    }

                                }
                              

                            }


                        });
                       

  </script>
                </div>
                <div class="card-body">
                  <h4 class="card-title">PlotlyChart</h4>
                  <p class="card-category">
                    <span class="text-success"><i class="fa fa-long-arrow-up"></i> 55% </span> increase in today sales.</p>
                </div>
                <div class="card-footer">
                  <div class="stats">
                    <i class="material-icons fnt_ex">access_time</i> updated 4 minutes ago
                  </div>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card card-chart">
                <div class="card-header card-header-warning">
                  <canvas class="ct-chart" id="myChart_1"></canvas>
                </div>
                <div class="card-body">
                  <h4 class="card-title">Email Subscriptions</h4>
                  <p class="card-category">Last Campaign Performance</p>
                </div>
                <div class="card-footer">
                  <div class="stats">
                    <i class="material-icons fnt_ex">access_time</i> campaign sent 2 days ago
                  </div>
                </div>
              </div>
            </div>
   
          </div>
  <div class="row">

    <div class="col-md-12" style="display:flex">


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

  <%--<div class="wrapper">
  <canvas id="chart1"></canvas>
</div>--%>
<script id="bar_chart">
    var color = Chart.helpers.color;
    var dt = 0;

    if (localStorage.getItem('cpvar') == 'undefined' || localStorage.getItem('cpvar').includes(',,')) {
        dt = null;
    }
    else {
        dt = localStorage.getItem('cpvar').replace(',,', ',');
    }
    var lb = '';
    var lb1 = '';
    if (localStorage.getItem('cpvar1') == 'undefined' || localStorage.getItem('cpvar1').includes(',,')) {
        lb = null;
    }
    else {
        lb = localStorage.getItem('cpvar1').replace(',,', ',');

    }
    var labels =JSON.parse("["+lb+"]");
    var data = JSON.parse("[" + dt + "]");
    
    var chart = new Chart('chart', {
        type: 'bar',
        data: {
            labels: labels,
            datasets: [{
                backgroundColor: function (context) {
                    var value = context.dataset.data[context.dataIndex];
                    return value < 40 ? '#ff2020' :
                      value < 80 ? '#223388' :
                      '#22cc22'
                },
                formatter: function (value) {
                    return value < 20 ? 'Poor' :
                      value < 50 ? "Good" :
                      "Great"
                },
                borderColor: '#5566aa',
                data: data
            }]
        },
        options: {
            legend: false,
            tooltip: false,
            scales: {
                yAxes: [{
                    ticks: {
                        max: 100
                    }
                }]
            },
            plugins: {
                datalabels: {
                    align: 'end',
                    anchor: 'end',
                    backgroundColor: function (context) {
                        var value = context.dataset.data[context.dataIndex];
                        return value < 40 ? '#ff2020' :
                          value < 80 ? '#223388' :
                          '#22cc22'
                    },
                    borderColor: null,
                    borderRadius: 4,
                    borderWidth: 1,
                    color: function (context) {
                        var value = context.dataset.data[context.dataIndex];
                        return value < 20 ? '#ff2020' :
                          value < 50 ? '#223388' :
                          '#22cc22'
                    },
                    font: {
                        size: 11,
                        weight: 600
                    },
                    offset: 4,
                    padding: 0,
                    formatter: function (value) {
                        return value < 20 ? 'Poor' :
                          value < 50 ? "Good" :
                          "Great"
                    }
                }
            }
        }
    });

    window.dispatchEvent(new Event('resize'))
</script>
       

   
        <asp:SqlDataSource ID="detailgv" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:tim17 %>' DeleteCommand="DELETE FROM [Action_Plan_RDD_Resultats_des_audits] WHERE [Id] = @original_Id AND [Entite] = @original_Entite AND (([Ecart_Id] = @original_Ecart_Id) OR ([Ecart_Id] IS NULL AND @original_Ecart_Id IS NULL)) AND (([Causes] = @original_Causes) OR ([Causes] IS NULL AND @original_Causes IS NULL)) AND (([Actions] = @original_Actions) OR ([Actions] IS NULL AND @original_Actions IS NULL)) AND (([echeance] = @original_echeance) OR ([echeance] IS NULL AND @original_echeance IS NULL)) AND (([Taux_d_avancement] = @original_Taux_d_avancement) OR ([Taux_d_avancement] IS NULL AND @original_Taux_d_avancement IS NULL)) AND (([Commentaires] = @original_Commentaires) OR ([Commentaires] IS NULL AND @original_Commentaires IS NULL)) AND (([Recorded_By] = @original_Recorded_By) OR ([Recorded_By] IS NULL AND @original_Recorded_By IS NULL)) AND (([Recorded_Date] = @original_Recorded_Date) OR ([Recorded_Date] IS NULL AND @original_Recorded_Date IS NULL)) AND (([Responsable] = @original_Responsable) OR ([Responsable] IS NULL AND @original_Responsable IS NULL)) AND (([Action_Weight_] = @original_Action_Weight_) OR ([Action_Weight_] IS NULL AND @original_Action_Weight_ IS NULL)) AND (([Completion_date] = @original_Completion_date) OR ([Completion_date] IS NULL AND @original_Completion_date IS NULL))" InsertCommand="INSERT INTO [Action_Plan_RDD_Resultats_des_audits] ([Entite], [Ecart_Id], [Causes], [Actions], [echeance], [Taux_d_avancement], [Commentaires], [Recorded_By], [Recorded_Date], [Responsable], [Action_Weight_], [Completion_date]) VALUES (@Entite, @Ecart_Id, @Causes, @Actions, @echeance, @Taux_d_avancement, @Commentaires, @Recorded_By, @Recorded_Date, @Responsable, @Action_Weight_, @Completion_date)" OldValuesParameterFormatString="original_{0}"
            SelectCommand="SELECT * FROM [Action_Plan_RDD_Resultats_des_audits] WHERE ([Ecart_Id] = @Ecart_Id) and Entite LIKE '%' + @Ent + '%' and [Recorded_By] LIKE '%dpm_wbs%' order by Id desc"
            UpdateCommand="UPDATE [Action_Plan_RDD_Resultats_des_audits] SET [Entite] = @Entite, [Ecart_Id] = @Ecart_Id, [Causes] = @Causes, [Actions] = @Actions, [echeance] = @echeance, [Taux_d_avancement] = @Taux_d_avancement, [Commentaires] = @Commentaires, [Recorded_By] = @Recorded_By, [Recorded_Date] = @Recorded_Date, [Responsable] = @Responsable, [Action_Weight_] = @Action_Weight_, [Completion_date] = @Completion_date WHERE [Id] = @original_Id AND [Entite] = @original_Entite AND (([Ecart_Id] = @original_Ecart_Id) OR ([Ecart_Id] IS NULL AND @original_Ecart_Id IS NULL)) AND (([Causes] = @original_Causes) OR ([Causes] IS NULL AND @original_Causes IS NULL)) AND (([Actions] = @original_Actions) OR ([Actions] IS NULL AND @original_Actions IS NULL)) AND (([echeance] = @original_echeance) OR ([echeance] IS NULL AND @original_echeance IS NULL)) AND (([Taux_d_avancement] = @original_Taux_d_avancement) OR ([Taux_d_avancement] IS NULL AND @original_Taux_d_avancement IS NULL)) AND (([Commentaires] = @original_Commentaires) OR ([Commentaires] IS NULL AND @original_Commentaires IS NULL)) AND (([Recorded_By] = @original_Recorded_By) OR ([Recorded_By] IS NULL AND @original_Recorded_By IS NULL)) AND (([Recorded_Date] = @original_Recorded_Date) OR ([Recorded_Date] IS NULL AND @original_Recorded_Date IS NULL)) AND (([Responsable] = @original_Responsable) OR ([Responsable] IS NULL AND @original_Responsable IS NULL)) AND (([Action_Weight_] = @original_Action_Weight_) OR ([Action_Weight_] IS NULL AND @original_Action_Weight_ IS NULL)) AND (([Completion_date] = @original_Completion_date) OR ([Completion_date] IS NULL AND @original_Completion_date IS NULL))">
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
                <asp:Parameter Name="original_Id" Type="Int32" />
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
            </UpdateParameters>
                        <SelectParameters>
                             
                                <asp:SessionParameter SessionField="Ecart_Id" Name="Ecart_Id" Type="Int16"></asp:SessionParameter>
                                <asp:SessionParameter SessionField="entsmi" Name="Ent" Type="String"></asp:SessionParameter>
                     </SelectParameters>
                    </asp:SqlDataSource>
    </div>

    
     <div class="row exclude">
            <div class="col-md-7 exclude">
              <div class="card card-chart exclude">
            
                <div class="card-body exclude">
                  <h4 class="card-title exclude">Daily Sales</h4>
                  <p class="card-category exclude">
                    <span class="text-success exclude"><i class="fa fa-long-arrow-up"></i> 55% </span> increase in today sales.</p>
                </div>
                <div class="card-footer exclude">
                  <div class="stats exclude">
                    <i class="material-icons fnt_ex">access_time</i> updated 4 minutes ago
                  </div>
                </div>
              </div>
            </div>
            <div class="col-md-5">
              <div class="card card-chart">
                <div class="card-header card-header-info exclude">

amCharts
        <div class="exclude" style="padding:30px;border-radius:10px;margin:1px">
       
   
               <div id="app"></div>
    <h1>ApexCharts Examples</h1>

    <div id="adpex_charts_1" class="charts">
      <h3>Radial example</h3>
      <div id="#radialchart"></div>
       <h3>Radar example</h3> 
      <div id="#radarchart_1"></div>
      <h3>Column chart example</h3>
      <div id="#columnchart_1"></div>
      <h3>Line example</h3>
      <div id="#linechart_1"></div>
      <h3>Mixed chart example</h3>
      <div id="#mixed-chart"></div>
      <h3>Heatmap example</h3>
      <div id="#heatmap"></div>
    </div> 
   
                  
           <dxchartsui:WebChartControl   ID="WebChartControl1" CssClass="border-gradient border-gradient-gold" Visible="False" Height="800px" Width="800px" runat="server" CrosshairEnabled="True">
           
           </dxchartsui:WebChartControl>
           




       <div style="display:none" class="chartBox">
  <div style="background-color:transparent" id='myDiv1'><!-- Plotly chart will be drawn inside this DIV --></div>
  <%--<script src="https://www.chartjs.org/dist/master/chart.js"></script>--%>
            
</div>

                <script id="recall_js">
                 
                    function pageLoad(sender, args) {
                        //myChart.destroy();
                          <%-- var gv1 = document.getElementById("<%# ASPxGridView1.ClientID%>");--%>
                            //localStorage.setItem('cpvar', ASPxGridView1_Client.cpvar);
                            //localStorage.setItem('cp_pa', ASPxGridView1_Client.cp_pa);

                            //localStorage.setItem('cpvar1', ASPxGridView1_Client.cpvar1);
                            //localStorage.setItem('cpSummary', (ASPxGridView1_Client.cpSummary * 100).toFixed(2) + '%');
                     
                        //    var chrt1 = document.getElementById('myChart');
                        //    if (gv1 && gv1 != 'NaN' && gv1 != null && gv1 != '')
                        //        gv1.refresh;
                        //    if (chrt1 && chrt1 != 'NaN' && chrt1 != null && chrt1 != '')
                        //        chrt1.refresh;
                        //    eval(document.getElementById('myChart_js').innerHTML);
                        //    eval(document.getElementById('bar_chart').innerHTML);
                        //    eval(document.getElementById('dailySalesChart').innerHTML);
                        //    eval(document.getElementById('plotly_chart').innerHTML);
                        //    eval(document.getElementById('sparklines_chrt').innerHTML);
                        //    eval(document.getElementById('line_chrt').innerHTML);
                        ////$("#spark1").load(window.location.href + " #spark1");
                        //    eval(document.getElementById('amchart').innerHTML);
                        //    eval(document.getElementById('columnchrt').innerHTML);

                        //$("#spark1").load(window.location.href + " #spark1");
                        //eval(document.getElementById('amchart').innerHTML);
                        //eval(document.getElementById('columnchrt').innerHTML);
                        //eval(document.getElementById('adpex_charts_1').innerHTML);
                        //localStorage.setItem('cp_mnth_chrt', ASPxGridView1_Client.cp_mnth_chrt);
                        //localStorage.setItem('cp_avg_chrt', ASPxGridView1_Client.cp_avg_chrt); console.log(ASPxGridView1_Client.cp_ag_chrt);
                        //localStorage.setItem('cp_ag_chrt', ASPxGridView1_Client.cp_ag_chrt);
                        //localStorage.setItem('cpvar', ASPxGridView1_Client.cpvar);
                        //localStorage.setItem('cp_pa', ASPxGridView1_Client.cp_pa);
                        //localStorage.setItem('cpvar1', ASPxGridView1_Client.cpvar1);
                        //localStorage.setItem('cp_comp', ASPxGridView1_Client.cp_comp);
                        //localStorage.setItem('cp_outputs', ASPxGridView1_Client.cp_outputs);
                        //localStorage.setItem('cpSummary', (ASPxGridView1_Client.cpSummary * 100).toFixed(2) + '%');
                    

                   
                       
                       
            var sm = Sys.WebForms.PageRequestManager.getInstance();
            if (!sm.get_isInAsyncPostBack()) {
           sm.add_endRequest(onRequestDone);
            }
        }

                    function onRequestDone() {
                        //call your function here
                       
                        <%--  localStorage.setItem('cpvar', ASPxGridView1_Client.cpvar);
                        localStorage.setItem('cp_pa', ASPxGridView1_Client.cp_pa);

                        localStorage.setItem('cpvar1', ASPxGridView1_Client.cpvar1);
                        localStorage.setItem('cpSummary', (ASPxGridView1_Client.cpSummary * 100).toFixed(2) + '%');
                       
                  
                        console.log('cpvar: ' + JSON.stringify( c      var chrt1 = document.getElementById('myChart');
                        if (gv1 && gv1 != 'NaN' && gv1 != null && gv1 != '')
                            gv1.refresh;
                        if (chrt1 && chrt1 != 'NaN' && chrt1 != null && chrt1 != '')
                            chrt1.refresh;pvar1 ));--%>
                        //eval(document.getElementById('myChart_js').innerHTML);
                        //eval(document.getElementById('bar_chart').innerHTML);
                        //eval(document.getElementById('dailySalesChart').innerHTML);
                        //eval(document.getElementById('plotly_chart').innerHTML);
                        eval(document.getElementById('sparklines_chrt').innerHTML);
                        //eval(document.getElementById('line_chrt').innerHTML);
                        //$("#spark1").load(window.location.href + " #spark1");echarts_js
                      //  eval(document.getElementById('radarchart_js').innerHTML);
                      //eval(document.getElementById('columnchrt').innerHTML);
                      //eval(document.getElementById('echarts_js').innerHTML);
                        //localStorage.setItem('cp_mnth_chrt', ASPxGridView1_Client.cp_mnth_chrt);
                        //localStorage.setItem('cp_avg_chrt', ASPxGridView1_Client.cp_avg_chrt); console.log(ASPxGridView1_Client.cp_ag_chrt);
                        //localStorage.setItem('cp_ag_chrt', ASPxGridView1_Client.cp_ag_chrt);
                       
                       
                        //localStorage.setItem('cp_outputs', ASPxGridView1_Client.cp_outputs);
                        //localStorage.setItem('cpSummary', (ASPxGridView1_Client.cpSummary * 100).toFixed(2) + '%');
                        
                        //gv1.performCallback();
                     

                    }
                    
</script>

                <div id="chartdiv1"  class=" exclude text-dark"  ></div>
                            <div class="card-footer">
               
                                 <script type="text/javascript">  
        function PrintDiv() {  
            var divContents = document.getElementById("myChart").innerHTML;
            var printWindow = window.open('', '', 'height=1000,width=1000');  
            printWindow.document.write('<html><head><title> WBS Map</title>');  
            printWindow.document.write('</head><body >');  
            printWindow.document.write(divContents);  
            printWindow.document.write('</body></html>');  
            printWindow.document.close();  
            printWindow.print();  
        }  
    </script>  
                    <a>
                    <span class="material-icons fnt_ex">
print
</span><input type="button" style="border:none"  value="Print" onclick="PrintDiv();"/> </a>
                </div>
                <p class="blue_orangethm exclude" style="display:none" >
		<button class="exclude" id="randomizeData">Randomize Data</button>
		<button class="exclude" id="addDataset">Add Dataset</button>
		<button class="exclude" id="removeDataset">Remove Dataset</button>
		<button class="exclude" id="addData">Add Data</button>
		<button class="exclude" id="removeData">Remove Data</button>
	</p>
<script id="myChart_js">
  
    var chartColors = {
        red:   function (context) {
            var value = context.dataset.data[context.dataIndex];
            return value < 20 ? '#ff2020'
              : value < 70 ? '#223388'
              : '#22cc22'
        },
        orange: 'rgb(255, 159, 64)',
        yellow: 'rgb(255, 205, 86)',
        green: 'rgb(75, 192, 192)',
        blue: 'rgb(54, 162, 235)',
        purple: 'rgb(153, 102, 255)',
        grey: 'rgb(201, 203, 207)'
    
    };
    var effectColors = {
        highlight: 'rgba(255, 255, 255, 0.75)',
        shadow: 'rgba(0, 0, 0, 0.5)',
        innerglow: 'rgba(255, 255, 0, 0.5)',
        outerglow: 'rgb(255, 255, 0)'
    };
    function cp(s,e){
        return s.cpvar * 100;
    }
    function randomScalingFactor() {
        return Math.round(Math.random() * 100);
    }

   
    var dt = 0;

    if (localStorage.getItem('cpvar') == 'undefined' || localStorage.getItem('cpvar').includes(',,')) {
        dt = null;
    }
    else {
        dt = localStorage.getItem('cpvar').replace(',,', ',');
    }
    var lb = '';
    var lb1 = '';
    if (localStorage.getItem('cpvar1') == 'undefined' || localStorage.getItem('cpvar1').includes(',,')) {
        lb = null;
    }
    else {
        lb = localStorage.getItem('cpvar1').replace(',,', ',');
    
    }
   
    var color = Chart.helpers.color;
    var ddlFruits = document.getElementById("<%=DropDownList30.ClientID %>");
    var avgcomp = document.getElementById("<%=avg_comp.ClientID %>");
    var ac_cnt = document.getElementById("<%=pas.ClientID %>");
    var ac_comp = document.getElementById("<%=Label5.ClientID %>");
    var ac_comp_p = document.getElementById("<%=Label6.ClientID %>");
      var outputs_lbl = document.getElementById("<%=Label3.ClientID %>");
    avgcomp.innerText = localStorage.getItem('cpSummary');
    ac_cnt.innerText = localStorage.getItem('cp_pa');
    ac_comp.innerText = localStorage.getItem('cp_comp');
    outputs_lbl.innerText = localStorage.getItem('cp_outputs');
    ac_comp_p.innerText = (localStorage.getItem('cp_comp') / localStorage.getItem('cp_pa') * 100).toFixed(2) + '%';
    var data = JSON.parse("[" + dt + "]");
     var objddl6 = document.getElementById("<%= DropDownList6.ClientID%>");
          var drp_6 = objddl6.options[objddl6.selectedIndex].value;
        var selectedText = ddlFruits.options[ddlFruits.selectedIndex].innerHTML;
        var selectedValue = ddlFruits.value;
    var ACTIONS = JSON.parse("[" + lb + "]");
    var config = {
        type: 'radar',
        data: {
            labels:JSON.parse("[" + lb + "]"),
            datasets: [{
                label: selectedText + ' (' + localStorage.getItem('cpSummary') + ')'  +'\n Process Group' + '\u0022 '+drp_6 + ' \u0022' ,
                backgroundColor: color(chartColors.red).alpha(0.2).rgbString(),
                borderColor: chartColors.red,
                pointBorderColor: chartColors.red,
                pointBackgroundColor: chartColors.red,
                data:data,//JSON.parse("[" + dt + "]"),
                //    [0, 0, 0, 0, 0, 0, 0, 0, 0, 0].map(function () {
                //    return randomScalingFactor();
                //}),
                    //
                shadowOffsetX: 3,
                shadowOffsetY: 3,
                shadowBlur: 10,
                shadowColor: effectColors.shadow,
                pointRadius: 4,
                pointBevelWidth: 6,
                pointBevelHighlightColor: effectColors.highlight,
                pointBevelShadowColor: effectColors.shadow,
                pointHoverRadius: 6,
                pointHoverBevelWidth: 3,
                pointHoverInnerGlowWidth: 20,
                pointHoverInnerGlowColor: effectColors.innerglow,
                pointHoverOuterGlowWidth: 20,
                pointHoverOuterGlowColor: effectColors.outerglow,
                borderWidth: 6
            }]
        },
        options: {
            
            backdropcolor:  function (context) {
                var value = context.dataset.data[context.dataIndex];
                return value < 20 ? '#ff2020'
                  : value < 70 ? '#223388'
                  : '#22cc22'
            },
            legend: {
                position: 'top',
                labels: {
                    fontColor: localStorage.getItem('frc'),
                    fontSize: 20,
                    wrap: true   //Change it to true, false
                    
                }
            },
            title: {
                display: true,
                text: ' WBS Map',
                fontSize: 30,
                fontColor: localStorage.getItem('frc'),
                fontFamily: localStorage.getItem('fnt'),
                align: 'center'
            },
        //        plugins: {
        //    datalabels: {
        //    align: 'end',
        //    anchor: 'end',
        //    //backgroundColor: null,
        //    //borderColor: null,
        //    borderRadius: 4,
        //    borderWidth: 1,
        //    color: function(context) {
        //        var value = context.dataset.data[context.dataIndex];
        //        return value < 20 ? '#ff2020'
        //          : value < 50 ? '#223388'
        //          : '#22cc22'
        //    },
        //    font: {
        //        size: 20,
        //        weight: 600
        //    },
        //    offset: 4,
        //    padding: 0,
        //    formatter: function(value) {
        //        return value < 20 ? "Poor"
        //        : value < 50 ? "Good"
        //        : "Great"
        //    }
        //}
    
               
        //},
        scale: {
                ticks: {
                    beginAtZero: true,
                    showLabelBackdrop: true,
                    callback: function (value, index, values) {
                        return  value + '%';
                    },
                    fontSize: 25,
                    fontColor: localStorage.getItem('frc'),
                    backdropColor: localStorage.getItem('bck'),
                    fontFamily: localStorage.getItem('fnt')
                },
                pointLabels: {
                    fontColor: localStorage.getItem('frc'), // labels around the edge like 'Running'
                    fontSize: 20,
                    fontFamily: localStorage.getItem('fnt'),
                    align: 'center',
                   
                },
                gridLines: {
                    color: localStorage.getItem('frc')
                },
                angleLines: {
                    color: localStorage.getItem('frc'),// lines radiating from the center
                   
                },
                label: {
                    fontColor: localStorage.getItem('frc'),
                    fontFamily: localStorage.getItem('fnt')
                }
            },
            tooltips: {
                callbacks: {
                    label: function(tooltipItem, data) {
                        var label = data.datasets[tooltipItem.datasetIndex].label || '';

                        if (label) {
                            label += ': ';
                        }
                        label += Math.round(tooltipItem.yLabel * 100) / 100;
                        return label;
                    }
                },
                shadowOffsetX: 3,
                shadowOffsetY: 3,
                shadowBlur: 10,
                shadowColor: effectColors.shadow,
                bevelWidth: 2,
                bevelHighlightColor: effectColors.highlight,
                bevelShadowColor: effectColors.shadow,
                fontSize: 100,
            },
            animations: {
                radius: {
                    duration: 400,
                    easing: 'linear',
                    loop: (context) => context.active
                }
            }
        },
      
    };

    window.onload = function () {
        var ctx = document.getElementById('myChart').getContext('2d');
        window.myChart = new Chart(ctx, config);
        
    };

    document.getElementById("<%=DropDownList30.ClientID %>").addEventListener('change', function () {
        config.data.datasets.forEach(function (dataset) {
            dataset.data = JSON.parse("[" + dt + "]");
            dataset.Labels = JSON.parse("[" + lb + "]");
        });
        window.myChart.update();
    });

    var colorNames = Object.keys(chartColors);
    document.getElementById('addDataset').addEventListener('click', function () {
        var colorName = colorNames[config.data.datasets.length % colorNames.length];
        var newColor = chartColors[colorName];
        var newDataset = {
            label: 'Dataset ' + (config.data.datasets.length + 1),
            backgroundColor: color(newColor).alpha(0.2).rgbString(),
            borderWidth: 3,
            borderColor: newColor,
            pointBackgroundColor: newColor,
            pointBorderColor: newColor,
            data: [],
            shadowOffsetX: 3,
            shadowOffsetY: 3,
            shadowBlur: 10,
            shadowColor: effectColors.shadow,
            pointRadius: 4,
            pointBevelWidth: 2,
            pointBevelHighlightColor: effectColors.highlight,
            pointBevelShadowColor: effectColors.shadow,
            pointHoverRadius: 6,
            pointHoverBevelWidth: 3,
            pointHoverInnerGlowWidth: 20,
            pointHoverInnerGlowColor: effectColors.innerglow,
            pointHoverOuterGlowWidth: 20,
            pointHoverOuterGlowColor: effectColors.outerglow
        };

        for (var index = 0; index < config.data.labels.length; ++index) {
            newDataset.data.push(randomScalingFactor());
        }

        config.data.datasets.push(newDataset);
        window.myChart.update();
    });

    document.getElementById('removeDataset').addEventListener('click', function () {
        config.data.datasets.pop();
        window.myChart.update();
    });

    document.getElementById('addData').addEventListener('click', function () {
        if (config.data.datasets.length > 0) {
            var month = ACTIONS[config.data.labels.length % ACTIONS.length];
            config.data.labels.push(month);

            config.data.datasets.forEach(function (dataset) {
                dataset.data.push(randomScalingFactor());
            });

            window.myChart.update();
        }
    });

    document.getElementById('removeData').addEventListener('click', function () {
        config.data.labels.splice(-1, 1); // remove the label first

        config.data.datasets.forEach(function (dataset) {
            dataset.data.pop();
        });

        window.myChart.update();
    });

    window.myChart = new Chart(document.getElementById("myChart"), config);

    window.dispatchEvent(new Event('resize'))
</script>

    

                <%--  <div class="bg-gradient" style="display:none">
            <canvas id="marksChart" style="display:none"  ></canvas> 
                </div>--%>
                  

       <dx:ASPxPivotGrid ID="ASPxPivotGrid1" Visible="false" runat="server" ClientIDMode="AutoID"  EnableTheming="False" Theme="Youthful" 
             OnFieldValueDisplayText="pivotGridControl1_FieldValueDisplayText"
           OnCustomCellDisplayText="CustomCellDisplayText"  
           oncustomcellstyle="ASPxPivotGrid1_CustomCellStyle" OnHtmlCellPrepared="ASPxPivotGrid1_HtmlCellPrepared"  CssClass="bg-gradient blue_orangethm border-gradient border-gradient-right  border-gradient-top">
           <Fields>
               <dx:PivotGridField ID="fieldIndicateur" Area="RowArea" AreaIndex="0" FieldName="Indicateur" Options-ShowCustomTotals="False" Options-ShowGrandTotal="False" Options-ShowTotals="False">
                 <HeaderStyle CssClass="bg-gradient blue_orangethm border-gradient border-gradient-right"  Font-Size="Large" />
                   <ValueStyle CssClass="bg-gradient blue_orangethm border-gradient border-gradient-right  border-gradient-top"  Font-Size="Large">
                   </ValueStyle>
               </dx:PivotGridField>
                <dx:PivotGridField ID="fieldIndicateur1" Area="RowArea" AreaIndex="1" FieldName="Frequence_de_calcul" Options-ShowCustomTotals="False" Options-ShowGrandTotal="False" Options-ShowTotals="False">
               
                  <HeaderStyle CssClass="bg-gradient blue_orangethm border-gradient border-gradient-right"  Font-Size="Large" />
                   <ValueStyle CssClass="bg-gradient blue_orangethm border-gradient border-gradient-right  border-gradient-top"  Font-Size="Large">
                   </ValueStyle>

                </dx:PivotGridField>
             
                <dx:PivotGridField ID="fieldIndicateur3" Area="RowArea" AreaIndex="2" FieldName="Valeur_cible" Options-ShowCustomTotals="False" Options-ShowGrandTotal="False" Options-ShowTotals="False">
                 <HeaderStyle CssClass="bg-gradient blue_orangethm border-gradient border-gradient-right"  Font-Size="Large" />
                   <ValueStyle CssClass="bg-gradient blue_orangethm border-gradient border-gradient-right  border-gradient-top"  Font-Size="Large">
                   </ValueStyle>
                </dx:PivotGridField>
               <dx:PivotGridField ID="fieldProcessus" AreaIndex="1" FieldName="Processus">
                 <HeaderStyle CssClass="bg-gradient blue_orangethm border-gradient border-gradient-right"  Font-Size="Large" />
                   <ValueStyle CssClass="bg-gradient blue_orangethm border-gradient border-gradient-right  border-gradient-top"  Font-Size="Large">
                   </ValueStyle>
               </dx:PivotGridField>
               <dx:PivotGridField ID="fieldMonth" Area="ColumnArea" AreaIndex="0" CellFormat-FormatString="MMM yyyy" CellFormat-FormatType="DateTime" ValueFormat-FormatString="MMM yyyy" ValueFormat-FormatType="DateTime" Options-ShowGrandTotal="False" Options-ShowTotals="False" Options-AllowSort="True" SortBySummaryInfo-FieldName="Date" Options-AllowSortBySummary="True" FieldName="Month" SortBySummaryInfo-CustomTotalSummaryType="Custom" SortByAttribute="fieldDate" SortBySummaryInfo-SummaryType="Average" Options-ShowCustomTotals="False">
                   <HeaderStyle CssClass="bg-gradient blue_orangethm border-gradient border-gradient-right"  Font-Size="Large" />
                   <ValueStyle CssClass="bg-gradient blue_orangethm border-gradient border-gradient-right  border-gradient-top"  Font-Size="Large">
                   </ValueStyle>
                   <ValueTotalStyle CssClass="blue_orangethm"  Font-Size="Large">
                   </ValueTotalStyle>
               </dx:PivotGridField>
               <dx:PivotGridField ID="fieldValeur" Area="DataArea" AreaIndex="0" CellFormat-FormatString="# ##0.##" CellFormat-FormatType="Numeric" EmptyCellText="*" EmptyValueText="0" FieldName="Valeur" TotalCellFormat-FormatString="# ###.##" TotalCellFormat-FormatType="Numeric" TotalValueFormat-FormatString="# ###.##" TotalValueFormat-FormatType="Numeric" ValueFormat-FormatString="# ###.##" ValueFormat-FormatType="Numeric" SummaryType="Average" Options-ShowCustomTotals="False" Options-ShowGrandTotal="False" Options-ShowTotals="False">
                   <CellStyle CssClass="bg-gradient blue_orangethm border-gradient border-gradient-right  border-gradient-top" Font-Size="Large">
                   </CellStyle>
                   <CustomTotals>
                       <dx:PivotGridCustomTotal CellFormat-FormatString="# ##0.##" CellFormat-FormatType="Custom" Format-FormatString="# ##0.##" Format-FormatType="Custom" SummaryType="Average" />
                   </CustomTotals>
               </dx:PivotGridField>
               <dx:PivotGridField ID="fieldEntite" AreaIndex="0" FieldName="Entite">
                   <HeaderStyle CssClass="bg-gradient blue_orangethm border-gradient border-gradient-right"  Font-Size="Large" />
                   <ValueStyle CssClass="bg-gradient blue_orangethm border-gradient border-gradient-right  border-gradient-top"  Font-Size="Large">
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
               <Style CssClass="blue_orangethm">
               </Style>
           </OptionsLoadingPanel>
           <OptionsBehavior SortBySummaryDefaultOrder="Ascending" />
           <Styles>
               <FilterAreaStyle CssClass="blue_orangethm"  Font-Size="Large">
               </FilterAreaStyle>
               <DataAreaStyle CssClass="blue_orangethm"  Font-Size="Large"></DataAreaStyle>
               <AreaStyle CssClass="blue_orangethm" Font-Size="Large" >
               </AreaStyle>
               <ColumnAreaStyle CssClass="blue_orangethm" Font-Size="Large" >
               </ColumnAreaStyle>
               <FieldValueStyle CssClass="blue_orangethm" Font-Size="Large">
               </FieldValueStyle>
             
               <CellStyle CssClass="blue_orangethm table-responsive table-dark table-hover table-striped"  Font-Size="Large">
               </CellStyle>
               <GrandTotalCellStyle CssClass="blue_orangethm" Font-Bold="True" Font-Size="Large">
               </GrandTotalCellStyle>
               <FilterItemsAreaStyle CssClass="blue_orangethm" Font-Size="Large">
               </FilterItemsAreaStyle>
               <FilterItemStyle CssClass="blue_orangethm" Font-Size="Large">
               </FilterItemStyle>
               <FilterButtonStyle CssClass="blue_orangethm" Font-Size="Large">
               </FilterButtonStyle>
               <FilterButtonPanelStyle CssClass="blue_orangethm" Font-Size="Large">
               </FilterButtonPanelStyle>
               <LoadingPanel CssClass="blue_orangethm" Font-Size="Large">
               </LoadingPanel>
               

                
   
           </Styles>
       </dx:ASPxPivotGrid>

                  <dx:ASPxGridView ID="res_rep" Visible="false" ClientInstanceName="gv1" runat="server" CssClass="blue_orangethm" AutoGenerateColumns="False"  DataSourceID="rep_res">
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
                <Table CssClass="table blue_orangethm align-middle table-responsive-md table-bordered table-hover ">
    </Table>
    <Header  CssClass="fcsd_row"  HorizontalAlign="Center" Wrap="True">
    </Header>
    <%--<Row CssClass="btn-info">
    </Row>--%>
<%--    <Cell  CssClass="blue_orangethm ">

    </Cell>--%>
 <FocusedRow CssClass="bg-gradient bg-primary"></FocusedRow>
            <Footer CssClass="alert blue_orangethm">
    </Footer>
    <GroupFooter CssClass="blue_orangethm">
    </GroupFooter>
               <%-- <GroupRow CssClass="blue_orangethm"></GroupRow>--%>
    <GroupPanel CssClass="alert blue_orangethm">
    </GroupPanel>
    <HeaderPanel CssClass="btn blue_orangethm">
    </HeaderPanel>
    <PagerBottomPanel CssClass="btn-blue_orangethm">
    </PagerBottomPanel>
    <CommandColumnItem CssClass="blue_orangethm">
    </CommandColumnItem>
    <EditFormCell CssClass="form-control">
    </EditFormCell>
    <SearchPanel  CssClass="alert blue_orangethm">
    </SearchPanel>
                <CommandColumn CssClass="blue_orangethm"></CommandColumn>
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
                <div class="card-body">
                  <h4 class="card-title"> WBS Map</h4>
                  <p class="card-category">Last Campaign Performance</p>
                </div>
                <div class="card-footer">
                  <div class="stats">
                    <i class="material-icons fnt_ex">access_time</i> Last Update 2 days ago
                  </div>
                </div>
              </div>
            </div>

         </div>
  </div>


          <dx:ASPxHiddenField ID="ASPxHiddenField1" ClientInstanceName="hf" runat="server"></dx:ASPxHiddenField>
            <dx:ASPxHiddenField ID="ASPxHiddenField2" ClientInstanceName="hf_1" runat="server"></dx:ASPxHiddenField>
      
         
      

          <asp:SqlDataSource ID="ds_5dpm" runat="server" ConflictDetection="CompareAllValues" ConnectionString='<%$ ConnectionStrings:tim17 %>'
              DeleteCommand="DELETE FROM [WBS] WHERE [Id] = @original_Id AND (([Task_Lev_1] = @original_Task_Lev_1) OR ([Task_Lev_1] IS NULL AND @original_Task_Lev_1 IS NULL)) AND (([Task_Lev_2] = @original_Task_Lev_2) OR ([Task_Lev_2] IS NULL AND @original_Task_Lev_2 IS NULL)) AND (([Task_Lev_3] = @original_Task_Lev_3) OR ([Task_Lev_3] IS NULL AND @original_Task_Lev_3 IS NULL)) AND (([Task_code] = @original_Task_code) OR ([Task_code] IS NULL AND @original_Task_code IS NULL)) AND (([UM] = @original_UM) OR ([UM] IS NULL AND @original_UM IS NULL))"
              InsertCommand="INSERT INTO [WBS] ([Task_Lev_1], [Task_Lev_2], [Task_Lev_3], [Task_code], [UM]) VALUES (@Task_Lev_1, @Task_Lev_2, @Task_Lev_3, @Task_code, @UM)"
              OldValuesParameterFormatString="original_{0}"
              SelectCommand="SELECT *,case when (SELECT  AVG(Taux_d_avancement) from [dbo].[Action_Plan_RDD_Resultats_des_audits] 
where [dbo].[WBS].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id and [dbo].[Action_Plan_RDD_Resultats_des_audits].[Recorded_By] LIKE '%dpm_wbs%'
and [dbo].[Action_Plan_RDD_Resultats_des_audits].Entite LIKE '%'+ @ent +'%') is null then 0 else 
(SELECT AVG(Taux_d_avancement) from [dbo].[Action_Plan_RDD_Resultats_des_audits]
where [dbo].[WBS].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id and [dbo].[Action_Plan_RDD_Resultats_des_audits].[Recorded_By] LIKE '%dpm_wbs%'
and [dbo].[Action_Plan_RDD_Resultats_des_audits].Entite LIKE '%'+ @ent +'%') end
as ac_count
,case when (SELECT  count(Ecart_Id) from [dbo].[Action_Plan_RDD_Resultats_des_audits] 
where [dbo].[WBS].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id and [dbo].[Action_Plan_RDD_Resultats_des_audits].[Recorded_By] LIKE '%dpm_wbs%'
and [dbo].[Action_Plan_RDD_Resultats_des_audits].Entite LIKE '%'+ @ent +'%') is null then 0 else 
(SELECT count(Ecart_Id) from [dbo].[Action_Plan_RDD_Resultats_des_audits]
where [dbo].[WBS].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id and [dbo].[Action_Plan_RDD_Resultats_des_audits].[Recorded_By] LIKE '%dpm_wbs%'
and [dbo].[Action_Plan_RDD_Resultats_des_audits].Entite LIKE '%'+ @ent +'%') end
as act,case when (SELECT  SUM(case when [Taux_d_avancement] = 1 then 1 else 0 end) from [dbo].[Action_Plan_RDD_Resultats_des_audits] 
where [dbo].[WBS].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id and [dbo].[Action_Plan_RDD_Resultats_des_audits].[Recorded_By] LIKE '%dpm_wbs%'
and [dbo].[Action_Plan_RDD_Resultats_des_audits].Entite LIKE '%'+ @ent +'%') is null then 0 else 
(SELECT SUM(case when [Taux_d_avancement] = 1 then 1 else 0 end) from [dbo].[Action_Plan_RDD_Resultats_des_audits]
where [dbo].[WBS].Id = [Action_Plan_RDD_Resultats_des_audits].Ecart_Id and [dbo].[Action_Plan_RDD_Resultats_des_audits].[Recorded_By] LIKE '%dpm_wbs%'
and [dbo].[Action_Plan_RDD_Resultats_des_audits].Entite LIKE '%'+ @ent +'%') end
as act_comp FROM [dbo].[WBS]"
              UpdateCommand="UPDATE [WBS] SET [Task_Lev_1] = @Task_Lev_1, [Task_Lev_2] = @Task_Lev_2, [Task_Lev_3] = @Task_Lev_3, [Task_code] = @Task_code, [UM] = @UM WHERE [Id] = @original_Id AND (([Task_Lev_1] = @original_Task_Lev_1) OR ([Task_Lev_1] IS NULL AND @original_Task_Lev_1 IS NULL)) AND (([Task_Lev_2] = @original_Task_Lev_2) OR ([Task_Lev_2] IS NULL AND @original_Task_Lev_2 IS NULL)) AND (([Task_Lev_3] = @original_Task_Lev_3) OR ([Task_Lev_3] IS NULL AND @original_Task_Lev_3 IS NULL)) AND (([Task_code] = @original_Task_code) OR ([Task_code] IS NULL AND @original_Task_code IS NULL)) AND (([UM] = @original_UM) OR ([UM] IS NULL AND @original_UM IS NULL))">
              <DeleteParameters>
                  <asp:Parameter Name="original_Id" Type="Int32"></asp:Parameter>
                  <asp:Parameter Name="original_Task_Lev_1" Type="String"></asp:Parameter>
                  <asp:Parameter Name="original_Task_Lev_2" Type="String"></asp:Parameter>
                  <asp:Parameter Name="original_Task_Lev_3" Type="String"></asp:Parameter>
                  <asp:Parameter Name="original_Task_code" Type="String"></asp:Parameter>
                  <asp:Parameter Name="original_UM" Type="String"></asp:Parameter>
              </DeleteParameters>
              <InsertParameters>
                  <asp:Parameter Name="Task_Lev_1" Type="String"></asp:Parameter>
                  <asp:Parameter Name="Task_Lev_2" Type="String"></asp:Parameter>
                  <asp:Parameter Name="Task_Lev_3" Type="String"></asp:Parameter>
                  <asp:Parameter Name="Task_code" Type="String"></asp:Parameter>
                  <asp:Parameter Name="UM" Type="String"></asp:Parameter>
              </InsertParameters>
              <UpdateParameters>
                  <asp:Parameter Name="Task_Lev_1" Type="String"></asp:Parameter>
                  <asp:Parameter Name="Task_Lev_2" Type="String"></asp:Parameter>
                  <asp:Parameter Name="Task_Lev_3" Type="String"></asp:Parameter>
                  <asp:Parameter Name="Task_code" Type="String"></asp:Parameter>
                  <asp:Parameter Name="UM" Type="String"></asp:Parameter>
                  <asp:Parameter Name="original_Id" Type="Int32"></asp:Parameter>
                  <asp:Parameter Name="original_Task_Lev_1" Type="String"></asp:Parameter>
                  <asp:Parameter Name="original_Task_Lev_2" Type="String"></asp:Parameter>
                  <asp:Parameter Name="original_Task_Lev_3" Type="String"></asp:Parameter>
                  <asp:Parameter Name="original_Task_code" Type="String"></asp:Parameter>
                  <asp:Parameter Name="original_UM" Type="String"></asp:Parameter>
              </UpdateParameters>
                                                                 <SelectParameters>
                               
                                <asp:SessionParameter SessionField="entsmi" Name="Ent" Type="String"></asp:SessionParameter>
                     </SelectParameters>
                                                            </asp:SqlDataSource>



                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:depdb %>" SelectCommand="SELECT *     FROM           dbo.Entite_List

WHERE Entite Not Like '%Processus%' and Entite Not Like '%Entreprise%' and Entite Not Like '%Siège%'
 and (year(start_on) &lt;= year(getdate() ) or start_on is null)
 and (year(end_on) &gt;= year(getdate()) )
                    and Entite IN (SELECT Entite from tblUsers where UserName LIKE '%'+ @Recorded_By + '%')
order by id desc">
                     <SelectParameters>
                <asp:SessionParameter SessionField="rcrdm" Name="Recorded_By" Type="String"></asp:SessionParameter>
              
               
            </SelectParameters>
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
                                 
  </div>
       </div>


        </div>

                                   </ContentTemplate>

</asp:UpdatePanel>

        </div>

</asp:Content>

