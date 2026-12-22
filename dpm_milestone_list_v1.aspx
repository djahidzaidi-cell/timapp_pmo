<%@ Page Title="Milestone Management" Language="C#" MasterPageFile="~/pmo_master_.Master" AutoEventWireup="true" %>
<%@ Register Src="~/MilestoneGanttControl.ascx" TagPrefix="uc" TagName="GanttChart" %>
<%@ Register Src="~/Controls/dpm_milestone_list_v2.ascx" TagPrefix="uc" TagName="mlstn" %>


<asp:Content ID="MilestoneListV1Content" ContentPlaceHolderID="MainContent" runat="server">
    <main class="container-fluid py-2 milestone-list-app" id="milestoneListApp" data-handler-url="<%= ResolveUrl("~/dpm_milestone_list_v1.ashx") %>">
        <header class="d-flex flex-wrap align-items-center gap-3 mb-3">
            <div><h1 class="milestone-page-title mb-1">Milestone Register</h1><p class="text-body-secondary mb-0">Consult and manage project milestones.</p></div>
        </header>
        <nav class="milestone-tab-menu" role="tablist" aria-label="Milestone views">
            <button class="milestone-tab-button" id="milestoneGanttTab" type="button" role="tab" aria-controls="milestoneGanttPanel" aria-selected="false" data-milestone-tab="milestoneGanttPanel">Milestone control</button>
            <button class="milestone-tab-button active" id="milestoneRegisterTab" type="button" role="tab" aria-controls="milestoneRegisterPanel" aria-selected="true" data-milestone-tab="milestoneRegisterPanel">Milestone register</button>
        </nav>
        <section class="milestone-tab-panel" id="milestoneGanttPanel" role="tabpanel" aria-labelledby="milestoneGanttTab" hidden>
            <uc:GanttChart ID="GanttChart1_V1" runat="server" />
        </section>
   <section class="milestone-tab-panel active" id="milestoneRegisterPanel" role="tabpanel" aria-labelledby="milestoneRegisterTab">
            <uc:mlstn ID="MilestoneList1_V1" runat="server" />
        </section>
    </main>
  
</asp:Content>