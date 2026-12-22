<%@ Page Title="Projects KPI Analytics" Language="C#" MasterPageFile="~/pmo_master_.Master" AutoEventWireup="true" CodeFile="dpm_kpi_pmbok.aspx.cs" Inherits="TIM_App.dpm_kpi_pmbok" %>
<%@ Register Assembly="DevExpress.Web.ASPxPivotGrid.v15.2, Version=15.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web.ASPxPivotGrid" TagPrefix="dx" %>

<%@ Register Assembly="DevExpress.Web.v15.2, Version=15.2.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>
<%@ Import Namespace="System.Drawing" %>
<%@ Import Namespace="System.Globalization" %>
<%@ Import Namespace="System.Windows" %>
<%@ Import Namespace="System.Linq" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Collections" %>
<%@ Register Src="~/Controls/dpm_kpi_pmbok.ascx" TagName="kpidata" TagPrefix="uc" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

  

     <div class="bhp-frame-box">
            <uc:kpidata ID="kpidata" runat="server" 
    ViewMode="ControlOnly" 
    ShowFilters="false" 
    MaxHeight="600px" />
     </div>
           
     
</asp:Content>

