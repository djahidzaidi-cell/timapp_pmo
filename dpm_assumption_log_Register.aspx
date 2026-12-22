<%@ Page Title="Assumption Register" Language="C#" MasterPageFile="~/pmo_master_.Master" AutoEventWireup="true" CodeBehind="dpm_assumption_log_Register.aspx.cs" Inherits="TIM_App.dpm_assumption_log_Register" %>
<%@ Register Src="~/Controls/assumption_register.ascx" TagName="AssumptionRegister" TagPrefix="uc" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <uc:AssumptionRegister ID="AssumptionRegister" runat="server" />
</asp:Content>
