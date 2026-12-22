<%@ Page Title="Milestone Management" Language="C#" MasterPageFile="~/pmo_master_.Master" AutoEventWireup="true" %>
<%@ Register Src="~/MilestoneGanttControl.ascx" TagPrefix="uc" TagName="GanttChart" %>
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
        <div class="row g-2 mb-3 milestone-summary-dashboard" aria-label="Milestone and action-plan summary">
            <div class="col-6 col-xl-2"><section class="milestone-glass-card h-100"><div class="p-3"><div class="milestone-kpi-label">Total milestones</div><div class="milestone-kpi-value" id="milestoneTotal" aria-live="polite">—</div><div class="milestone-kpi-mark">REGISTER</div></div></section></div>
            <div class="col-6 col-xl-2"><section class="milestone-glass-card h-100 milestone-kpi-success"><div class="p-3"><div class="milestone-kpi-label">Completed milestones</div><div class="milestone-kpi-value" id="milestoneCompleted" aria-live="polite">—</div><div class="milestone-kpi-mark">DELIVERED</div></div></section></div>
            <div class="col-6 col-xl-2"><section class="milestone-glass-card h-100 milestone-kpi-primary"><div class="p-3"><div class="milestone-kpi-label">Pending milestones</div><div class="milestone-kpi-value" id="milestonePending" aria-live="polite">—</div><div class="milestone-kpi-mark">OPEN</div></div></section></div>
            <div class="col-6 col-xl-2"><section class="milestone-glass-card h-100 milestone-kpi-violet"><div class="p-3"><div class="milestone-kpi-label">Action-plan entries</div><div class="milestone-kpi-value" id="actionPlanTotal" aria-live="polite">—</div><div class="milestone-kpi-mark">ACTIONS</div></div></section></div>
            <div class="col-6 col-xl-2"><section class="milestone-glass-card h-100 milestone-kpi-success"><div class="p-3"><div class="milestone-kpi-label">Completed actions</div><div class="milestone-kpi-value" id="actionPlanCompleted" aria-live="polite">—</div><div class="milestone-kpi-mark">CLOSED</div></div></section></div>
            <div class="col-6 col-xl-2"><section class="milestone-glass-card h-100 milestone-kpi-primary"><div class="p-3"><div class="milestone-kpi-label">Weighted action progress</div><div class="milestone-kpi-value" id="actionPlanProgress" aria-live="polite">—</div><div class="milestone-kpi-mark">WEIGHTED</div></div></section></div>
        </div>
        <section class="card shadow-sm" aria-label="Milestone records">
            <div class="card-header bg-dark text-white d-flex flex-wrap align-items-center gap-2">
                <div class="d-flex flex-wrap align-items-center gap-2">
                    <button class="btn btn-sm btn-primary" id="addMilestoneButton" type="button" disabled>Add milestone</button>
                    <button class="btn btn-sm btn-outline-light" id="editMilestoneButton" type="button" disabled>Edit selected</button>
                    <button class="btn btn-sm btn-outline-danger" id="deleteMilestoneButton" type="button" disabled>Delete selected</button>
                </div>
                <label class="small fw-semibold mb-0" for="milestoneStatusFilter">Status</label>
                <select class="form-select form-select-sm milestone-status-filter" id="milestoneStatusFilter"><option value="">All statuses</option><option value="Pending">Pending</option><option value="Completed">Completed</option></select>
                <button class="btn btn-sm btn-outline-light" id="refreshMilestonesButton" type="button">Refresh</button>
            </div>
            <div class="card-header bg-white d-flex flex-wrap align-items-center gap-2">
                <label class="visually-hidden" for="milestoneSearch">Search milestones</label>
                <input class="form-control form-control-sm milestone-search" id="milestoneSearch" type="search" placeholder="Search project, number, milestone, verification..." autocomplete="off" />
                <button class="btn btn-sm btn-outline-secondary" id="clearMilestoneFilters" type="button">Clear filters</button>
                <span class="small text-body-secondary ms-auto" id="milestoneCount" aria-live="polite"></span>
            </div>
            <div class="milestone-group-panel d-flex flex-wrap align-items-center gap-2 p-2 border-bottom bg-light" id="milestoneGroupPanel">
                <label class="form-label small fw-semibold mb-0" for="milestoneGroupBy">Group by</label>
                <select class="form-select form-select-sm milestone-group-select" id="milestoneGroupBy" aria-label="Group milestones by">
                    <option value="Entite" selected>Project</option><option value="Milestone_Status">Status</option><option value="Mandatory_Optional">Mandatory / optional</option><option value="None">No grouping</option>
                </select>
                <span class="badge text-bg-primary" id="milestoneGroupLabel">Grouped by Project</span>
                <span class="ms-auto d-flex flex-wrap gap-2">
                    <button class="btn btn-sm btn-outline-primary" id="expandMilestoneGroupsButton" type="button">Expand milestone groups</button>
                    <button class="btn btn-sm btn-outline-secondary" id="collapseMilestoneGroupsButton" type="button">Collapse milestone groups</button>
                </span>
            </div>
            <div class="alert alert-danger m-3 mb-0 d-none" id="milestoneLoadError" role="alert"></div>
            <div class="alert alert-warning m-3 mb-0 d-none" id="milestoneProjectError" role="alert"></div>
            <div class="table-responsive">
                <table class="table table-hover table-striped align-middle mb-0 milestone-table" id="milestoneTable">
                    <thead class="table-light"><tr>
                        <th scope="col" class="milestone-select-column"><input class="form-check-input" id="selectAllMilestones" type="checkbox" aria-label="Select all milestones on this page" /></th><th scope="col">Action plan</th>
                        <th scope="col" data-sort="Id">ID</th><th scope="col" data-sort="Entite">Project</th>
                        <th scope="col" data-sort="Date_">Planned date</th><th scope="col" data-sort="Milestone_No">Milestone number</th>
                        <th scope="col" data-sort="Milestone">Milestone</th><th scope="col" data-sort="Mandatory_Optional">Mandatory / optional</th>
                        <th scope="col" data-sort="Completion_Date">Completion date</th><th scope="col" data-sort="Milestone_Status">Status</th>
                        <th scope="col" data-sort="Verification">Verification</th><th scope="col" data-sort="Comments">Comments</th>
                        <th scope="col" data-sort="Recorded_By">Recorded by</th><th scope="col" data-sort="Recorded_Date">Recorded date</th>
                    </tr></thead>
                    <tbody id="milestoneTableBody"><tr><td class="text-center text-body-secondary py-4" colspan="14">Loading milestones...</td></tr></tbody>
                </table>
            </div>
            <footer class="card-footer bg-white d-flex justify-content-between align-items-center">
                <span class="small text-body-secondary" id="milestonePageInfo"></span>
                <nav aria-label="Milestone register pages"><ul class="pagination pagination-sm mb-0">
                    <li class="page-item"><button class="page-link" id="previousMilestonePage" type="button">Previous</button></li>
                    <li class="page-item"><button class="page-link" id="nextMilestonePage" type="button">Next</button></li>
                </ul></nav>
            </footer>
        </section>
        <div class="modal fade" id="milestoneModal" tabindex="-1" aria-labelledby="milestoneDialogTitle" aria-hidden="true">
            <div class="modal-dialog modal-lg modal-dialog-scrollable"><div class="modal-content"><div id="milestoneForm">
                <div class="modal-header"><h2 class="modal-title fs-5" id="milestoneDialogTitle">Add milestone</h2><button class="btn-close" type="button" data-bs-dismiss="modal" aria-label="Close"></button></div>
                <div class="modal-body">
                    <input id="milestoneId" name="Id" type="hidden" />
                    <div class="row g-3">
                        <div class="col-md-6"><label class="form-label" for="milestoneEntity">Project</label><select class="form-select" id="milestoneEntity" name="Entite" required><option value="">Select a project</option></select></div>
                        <div class="col-md-6"><label class="form-label" for="milestoneDate">Planned date</label><input class="form-control" id="milestoneDate" name="Date_" type="date" required /></div>
                        <div class="col-md-6"><label class="form-label" for="milestoneNumber">Milestone number</label><input class="form-control" id="milestoneNumber" name="Milestone_No" /></div>
                        <div class="col-md-6"><label class="form-label" for="milestoneName">Milestone</label><input class="form-control" id="milestoneName" name="Milestone" required /></div>
                        <div class="col-md-6"><label class="form-label" for="milestoneMandatoryOptional">Mandatory / optional</label><input class="form-control" id="milestoneMandatoryOptional" name="Mandatory_Optional" /></div>
                        <div class="col-md-6"><label class="form-label" for="milestoneCompletionDate">Completion date</label><input class="form-control" id="milestoneCompletionDate" name="Completion_Date" type="date" /></div>
                        <div class="col-12"><label class="form-label" for="milestoneVerification">Verification</label><textarea class="form-control" id="milestoneVerification" name="Verification" rows="2"></textarea></div>
                        <div class="col-12"><label class="form-label" for="milestoneComments">Comments</label><textarea class="form-control" id="milestoneComments" name="Comments" rows="3"></textarea></div>
                    </div>
                    <div class="alert alert-danger mt-3 mb-0 d-none" id="milestoneFormError" role="alert"></div>
                </div>
                <div class="modal-footer"><button class="btn btn-outline-secondary" type="button" data-bs-dismiss="modal">Cancel</button><button class="btn btn-primary" id="saveMilestoneButton" type="button">Save milestone</button></div>
            </div></div></div>
        </div>
        <div class="modal fade" id="actionPlanModal" tabindex="-1" aria-labelledby="actionPlanDialogTitle" aria-hidden="true">
            <div class="modal-dialog modal-xl modal-dialog-scrollable"><div class="modal-content"><div id="actionPlanForm">
                <div class="modal-header"><h2 class="modal-title fs-5" id="actionPlanDialogTitle">Add action-plan entry</h2><button class="btn-close" type="button" data-bs-dismiss="modal" aria-label="Close"></button></div>
                <div class="modal-body">
                    <input id="actionPlanId" name="Id" type="hidden" /><input id="actionPlanMilestoneId" name="MilestoneId" type="hidden" />
                    <div class="row g-3">
                        <div class="col-md-6"><label class="form-label" for="actionPlanAction">Action</label><textarea class="form-control" id="actionPlanAction" name="Actions" rows="3" required></textarea></div>
                        <div class="col-md-6"><label class="form-label" for="actionPlanCause">Cause</label><textarea class="form-control" id="actionPlanCause" name="Causes" rows="3"></textarea></div>
                        <div class="col-md-6"><label class="form-label" for="actionPlanResponsible">Responsible</label><textarea class="form-control" id="actionPlanResponsible" name="Responsable" rows="2"></textarea></div>
                        <div class="col-md-3"><label class="form-label" for="actionPlanDeadline">Deadline</label><input class="form-control" id="actionPlanDeadline" name="echeance" type="date" /></div>
                        <div class="col-md-3"><label class="form-label" for="actionPlanProgress">Progress (0–1)</label><input class="form-control" id="actionPlanProgress" name="Taux_d_avancement" type="number" min="0" max="1" step="0.01" value="0" /></div>
                        <div class="col-md-3"><label class="form-label" for="actionPlanWeight">Action weight</label><input class="form-control" id="actionPlanWeight" name="Action_Weight_" type="number" min="0" step="0.01" value="0" /></div>
                        <div class="col-md-3"><label class="form-label" for="actionPlanFounded">Founded</label><input class="form-control" id="actionPlanFounded" name="Fondee" /></div>
                        <div class="col-md-3"><label class="form-label" for="actionPlanReview">Review</label><input class="form-control" id="actionPlanReview" name="Revue" /></div>
                        <div class="col-md-6"><label class="form-label" for="actionPlanEffectiveness">Effectiveness criteria</label><textarea class="form-control" id="actionPlanEffectiveness" name="Criteres_Effectivite" rows="2"></textarea></div>
                        <div class="col-md-6"><label class="form-label" for="actionPlanEfficiency">Efficiency criteria</label><textarea class="form-control" id="actionPlanEfficiency" name="Criteres_Effecacite" rows="2"></textarea></div>
                        <div class="col-12"><label class="form-label" for="actionPlanComments">Comments</label><textarea class="form-control" id="actionPlanComments" name="Commentaires" rows="3"></textarea></div>
                    </div>
                    <div class="alert alert-danger mt-3 mb-0 d-none" id="actionPlanFormError" role="alert"></div>
                </div>
                <div class="modal-footer"><button class="btn btn-outline-secondary" type="button" data-bs-dismiss="modal">Cancel</button><button class="btn btn-primary" id="saveActionPlanButton" type="button">Save action</button></div>
            </div></div></div>
        </div>
        </section>
    </main>
    <style>
        .milestone-summary-dashboard { position: relative; }
        .milestone-glass-card { height: 100%; border: 1px solid rgba(255,255,255,.72); border-radius: 14px; background: linear-gradient(145deg, rgba(255,255,255,.88), rgba(236,244,255,.62)); box-shadow: 0 8px 24px rgba(28,58,97,.09), inset 0 1px 0 rgba(255,255,255,.85); backdrop-filter: blur(14px); -webkit-backdrop-filter: blur(14px); overflow: hidden; position: relative; }
        .milestone-glass-card > div { position: relative; z-index: 1; }
        .milestone-glass-card::after { content: ""; position: absolute; pointer-events: none; z-index: 0; width: 76px; height: 76px; right: -24px; top: -28px; border-radius: 50%; background: rgba(75,145,222,.09); }
        .milestone-kpi-label { color: #61738a; font-size: .68rem; line-height: 1.2; font-weight: 700; letter-spacing: .075em; text-transform: uppercase; min-height: 1.7em; }
        .milestone-kpi-value { color: #173452; font-size: clamp(1.35rem, 2vw, 1.8rem); line-height: 1.15; font-weight: 750; margin-top: .25rem; }
        .milestone-kpi-mark { color: #8798ac; font-size: .57rem; letter-spacing: .12em; font-weight: 700; margin-top: .35rem; }
        .milestone-kpi-success { border-bottom: 3px solid rgba(30,154,112,.45); }
        .milestone-kpi-primary { border-bottom: 3px solid rgba(49,122,215,.45); }
        .milestone-kpi-violet { border-bottom: 3px solid rgba(126,87,194,.45); }
        .milestone-page-title { font-size: clamp(1.35rem, 2vw, 1.8rem); font-weight: 700; letter-spacing: -0.02em; }
        .milestone-search { flex: 1 1 20rem; max-width: 38rem; }
        .milestone-status-filter { width: auto; min-width: 9rem; }
        .milestone-group-select { width: auto; min-width: 11rem; }
        .milestone-table { min-width: 1280px; }
        .milestone-group-row td { background: linear-gradient(125deg, #102e4b, #194c72); color: #fff; padding: .4rem .75rem; }
        .milestone-group-row td > div { max-height: 200px; overflow-y: auto; overflow-x: hidden; scrollbar-width: thin; }
        .milestone-group-row .milestone-group-toggle { display: inline-flex; align-items: center; justify-content: center; gap: .3rem; flex: 0 0 auto; padding: .15rem .55rem; font-size: .72rem; font-weight: 600; line-height: 1.4; color: #fff; background: rgba(255,255,255,.14); border: 1px solid rgba(255,255,255,.35); border-radius: 999px; cursor: pointer; }
        .milestone-group-row .milestone-group-toggle:hover, .milestone-group-row .milestone-group-toggle:focus-visible { background: rgba(255,255,255,.26); outline: 2px solid rgba(255,255,255,.6); outline-offset: 1px; }
        .milestone-group-row .milestone-group-toggle .chevron { display: inline-block; transition: transform .15s ease; }
        .milestone-group-row .milestone-group-toggle[aria-expanded="true"] .chevron { transform: rotate(90deg); }
        .milestone-action-detail td { background: #f4f7fb; padding: 1rem; }
        .milestone-group-summary { display: flex; flex-wrap: wrap; gap: .3rem; margin-top: .35rem; }
        .milestone-group-kpi { display: inline-flex; align-items: baseline; gap: .35rem; flex: 0 1 auto; border: 1px solid rgba(255,255,255,.2); border-radius: 6px; padding: .15rem .5rem; background: rgba(255,255,255,.11); line-height: 1.3; white-space: nowrap; }
        .milestone-group-kpi-label { display: inline; color: rgba(255,255,255,.72); font-size: .6rem; text-transform: uppercase; letter-spacing: .06em; }
        .milestone-group-kpi-value { display: inline; color: #fff; font-size: .85rem; font-weight: 700; margin-top: 0; }
        .milestone-group-kpi-note { color: rgba(255,255,255,.78); font-size: .66rem; }
        .milestone-table th[data-sort] { cursor: pointer; white-space: nowrap; }
        .milestone-table td { max-width: 20rem; overflow-wrap: anywhere; }
        .milestone-table .milestone-select-column { width: 3rem; text-align: center; }
        .milestone-status-badge { min-width: 5.5rem; }
    </style>
    <script src="<%= ResolveUrl("~/Scripts/dpm_milestone_list_v1.js") %>"></script>
</asp:Content>