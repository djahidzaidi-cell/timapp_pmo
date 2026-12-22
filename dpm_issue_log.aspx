<%@ Page Title="Registre des problèmes DPM" Language="C#" MasterPageFile="~/pmo_master_.Master" AutoEventWireup="true" CodeBehind="dpm_issue_log.aspx.cs" Inherits="TIM_App.dpm_issue_log" %>
<%@ Register Src="~/Controls/dpm_issue_log.ascx" TagName="issue_log" TagPrefix="uc" %>

<asp:Content ID="IssueLogContent" ContentPlaceHolderID="MainContent" runat="server">
    <uc:issue_log ID="IssueLogControl" runat="server" />
</asp:Content>
