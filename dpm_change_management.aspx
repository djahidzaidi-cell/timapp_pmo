<%@ Page Title="Change Management" Language="C#" MasterPageFile="~/pmo_master_.Master" AutoEventWireup="true" %>

<asp:Content ID="ChangeManagementContent" ContentPlaceHolderID="MainContent" runat="server">
    <main id="changeManagementApp" class="container-fluid py-3 change-management"
        data-handler-url="<%= ResolveUrl("~/dpm_change_management.ashx") %>">
        <header class="change-page-header">
            <div>
                <span class="change-eyebrow">PROJECT CONTROLS</span>
                <h1>Change Management Register</h1>
                <p>Track project changes, assess impact, and manage delivery actions by project.</p>
            </div>
            <button type="button" class="btn btn-outline-primary" id="refreshChangesButton">
                <i class="bi bi-arrow-clockwise" aria-hidden="true"></i> Refresh
            </button>
        </header>

        <section class="change-overview" aria-label="Overall change management and action plan overview">
            <article class="overview-changes"><span>Changes</span><strong id="changeTotalCount">—</strong></article>
            <article class="overview-projects"><span>Projects</span><strong id="changeProjectCount">—</strong></article>
            <article class="overview-active"><span>Open / active</span><strong id="changeActiveCount">—</strong></article>
            <article class="overview-closed"><span>Closed</span><strong id="changeClosedCount">—</strong></article>
            <article class="overview-priority"><span>High priority</span><strong id="changeHighCount">—</strong></article>
            <article class="overview-actions"><span>Action plans</span><strong id="changeActionCount">—</strong></article>
            <article class="overview-completed"><span>Completed actions</span><strong id="changeCompletedActionCount">—</strong></article>
            <article class="overview-remaining"><span>Remaining actions</span><strong id="changeRemainingActionCount">—</strong></article>
            <article class="overview-overdue"><span>Overdue actions</span><strong id="changeOverdueCount">—</strong></article>
            <article class="overview-progress">
                <span>Weighted action progress</span>
                <div id="changeWeightedProgressGauge" class="change-progress-circle global-progress-circle rounded-circle"
                    role="progressbar" aria-label="Overall weighted action progress" aria-valuenow="0"
                    aria-valuemin="0" aria-valuemax="100" style="--progress:0deg">
                    <span class="change-progress-content"><strong id="changeWeightedProgress">—</strong><small>WEIGHTED</small></span>
                </div>
            </article>
        </section>

        <section class="card shadow-sm change-register-card" aria-label="Project change records">
            <div class="card-header change-toolbar">
                <div class="change-toolbar-actions">
                    <button class="btn btn-sm btn-primary" id="addChangeButton" type="button">
                        <i class="bi bi-plus-lg" aria-hidden="true"></i> Add change
                    </button>
                    <button class="btn btn-sm btn-outline-secondary" id="editChangeButton" type="button" disabled>
                        <i class="bi bi-pencil" aria-hidden="true"></i> Edit selected
                    </button>
                    <button class="btn btn-sm btn-outline-danger" id="deleteChangeButton" type="button" disabled>
                        <i class="bi bi-trash" aria-hidden="true"></i> Delete selected
                    </button>
                </div>
                <div class="change-toolbar-tools">
                    <label class="input-group input-group-sm change-search">
                        <span class="input-group-text"><i class="bi bi-search" aria-hidden="true"></i></span>
                        <span class="visually-hidden">Search changes</span>
                        <input class="form-control" id="changeSearch" type="search" placeholder="Search changes..." />
                    </label>
                    <select class="form-select form-select-sm" id="changeStatusFilter" aria-label="Filter by status">
                        <option value="">All statuses</option>
                    </select>
                    <select class="form-select form-select-sm" id="changePriorityFilter" aria-label="Filter by priority">
                        <option value="">All priorities</option>
                    </select>
                    <select class="form-select form-select-sm" id="changePageSize" aria-label="Projects per page">
                        <option value="10">10 projects</option>
                        <option value="25" selected>25 projects</option>
                        <option value="50">50 projects</option>
                    </select>
                </div>
            </div>
            <div class="alert alert-danger d-none m-3" id="changeLoadError" role="alert"></div>
            <div id="changeProjectList" class="change-project-list" aria-live="polite">
                <div class="change-empty">Loading change records…</div>
            </div>
            <footer class="change-table-footer">
                <span id="changeResultCount" aria-live="polite"></span>
                <div class="change-pagination">
                    <button class="btn btn-sm btn-outline-secondary" id="previousChangePage" type="button">Previous</button>
                    <span id="changePageIndicator">1 / 1</span>
                    <button class="btn btn-sm btn-outline-secondary" id="nextChangePage" type="button">Next</button>
                </div>
            </footer>
        </section>

        <div class="modal fade" id="changeModal" tabindex="-1" aria-labelledby="changeModalTitle" aria-hidden="true">
            <div class="modal-dialog modal-xl modal-dialog-scrollable">
                <div class="modal-content">
                    <div class="modal-header">
                        <div><span class="change-eyebrow">PROJECT CHANGE</span><h2 class="modal-title fs-5" id="changeModalTitle">Add change</h2></div>
                        <button class="btn-close" type="button" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="alert alert-danger d-none" id="changeFormError" role="alert"></div>
                        <input type="hidden" id="changeId" />
                        <div class="row g-3">
                            <div class="col-md-6"><label class="form-label" for="changeEntite">Project <span class="text-danger">*</span></label><input class="form-control" id="changeEntite" required /></div>
                            <div class="col-md-3"><label class="form-label" for="changeType">Type <span class="text-danger">*</span></label><input class="form-control" id="changeType" required /></div>
                            <div class="col-md-3"><label class="form-label" for="changeDateIdentified">Date identified <span class="text-danger">*</span></label><input class="form-control" id="changeDateIdentified" type="date" required /></div>
                            <div class="col-md-8"><label class="form-label" for="changeDescription">Description <span class="text-danger">*</span></label><textarea class="form-control" id="changeDescription" rows="3" required></textarea></div>
                            <div class="col-md-2"><label class="form-label" for="changeStatus">Status <span class="text-danger">*</span></label><input class="form-control" id="changeStatus" list="changeStatusOptions" required /><datalist id="changeStatusOptions"><option value="Open"></option><option value="In Progress"></option><option value="On Hold"></option><option value="Closed"></option><option value="Rejected"></option></datalist></div>
                            <div class="col-md-2"><label class="form-label" for="changePriority">Priority</label><input class="form-control" id="changePriority" list="changePriorityOptions" /><datalist id="changePriorityOptions"><option value="Low"></option><option value="Medium"></option><option value="High"></option><option value="Critical"></option></datalist></div>
                            <div class="col-md-4"><label class="form-label" for="changeAssigned">Assigned to</label><input class="form-control" id="changeAssigned" /></div>
                            <div class="col-md-4"><label class="form-label" for="changeExpectedResolution">Expected resolution</label><input class="form-control" id="changeExpectedResolution" placeholder="Target date or resolution timeframe" /></div>
                            <div class="col-md-4"><label class="form-label" for="changeEscalation">Escalation required</label><input class="form-control" id="changeEscalation" list="changeEscalationOptions" /><datalist id="changeEscalationOptions"><option value="Yes"></option><option value="No"></option></datalist></div>
                            <div class="col-md-6"><label class="form-label" for="changeAction">Action</label><textarea class="form-control" id="changeAction" rows="2"></textarea></div>
                            <div class="col-md-6"><label class="form-label" for="changeImpact">Impact</label><textarea class="form-control" id="changeImpact" rows="2"></textarea></div>
                            <div class="col-md-4"><label class="form-label" for="changeWorkBegins">Work begins</label><input class="form-control" id="changeWorkBegins" type="date" /></div>
                            <div class="col-md-4"><label class="form-label" for="changeWorkResolved">Work resolved</label><input class="form-control" id="changeWorkResolved" type="date" /></div>
                            <div class="col-md-4"><label class="form-label" for="changeSignoff">Signoff</label><input class="form-control" id="changeSignoff" /></div>
                            <div class="col-12"><label class="form-label" for="changeComments">Comments</label><textarea class="form-control" id="changeComments" rows="2"></textarea></div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-outline-secondary" type="button" data-bs-dismiss="modal">Cancel</button>
                        <button class="btn btn-primary" id="saveChangeButton" type="button">Save change</button>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="changeActionModal" tabindex="-1" aria-labelledby="changeActionModalTitle" aria-hidden="true">
            <div class="modal-dialog modal-xl modal-dialog-scrollable">
                <div class="modal-content">
                    <div class="modal-header">
                        <div><span class="change-eyebrow">CHANGE ACTION PLAN</span><h2 class="modal-title fs-5" id="changeActionModalTitle">Add action</h2></div>
                        <button class="btn-close" type="button" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="alert alert-danger d-none" id="changeActionFormError" role="alert"></div>
                        <input type="hidden" id="changeActionId" />
                        <input type="hidden" id="changeActionChangeId" />
                        <div class="row g-3">
                            <div class="col-md-6"><label class="form-label" for="changeActionCauses">Causes / context</label><textarea class="form-control" id="changeActionCauses" rows="3"></textarea></div>
                            <div class="col-md-6"><label class="form-label" for="changeActionText">Planned action <span class="text-danger">*</span></label><textarea class="form-control" id="changeActionText" rows="3" required></textarea></div>
                            <div class="col-md-4"><label class="form-label" for="changeActionOwner">Responsible</label><input class="form-control" id="changeActionOwner" /></div>
                            <div class="col-md-4"><label class="form-label" for="changeActionDueDate">Due date</label><input class="form-control" id="changeActionDueDate" type="date" /></div>
                            <div class="col-md-2"><label class="form-label" for="changeActionProgress">Progress (0–1)</label><input class="form-control" id="changeActionProgress" type="number" min="0" max="1" step="0.01" value="0" /></div>
                            <div class="col-md-2"><label class="form-label" for="changeActionWeight">Weight (0–1)</label><input class="form-control" id="changeActionWeight" type="number" min="0" max="1" step="0.01" value="1" /></div>
                            <div class="col-md-6"><label class="form-label" for="changeActionEffectiveness">Effectiveness criteria</label><textarea class="form-control" id="changeActionEffectiveness" rows="2"></textarea></div>
                            <div class="col-md-6"><label class="form-label" for="changeActionEfficiency">Efficiency criteria</label><textarea class="form-control" id="changeActionEfficiency" rows="2"></textarea></div>
                            <div class="col-md-4"><label class="form-label" for="changeActionCompletionDate">Completion date</label><input class="form-control" id="changeActionCompletionDate" type="date" /></div>
                            <div class="col-md-4"><label class="form-label" for="changeActionReview">Review</label><input class="form-control" id="changeActionReview" /></div>
                            <div class="col-md-4"><label class="form-label" for="changeActionFounded">Founded</label><input class="form-control" id="changeActionFounded" /></div>
                            <div class="col-12"><label class="form-label" for="changeActionComments">Comments</label><textarea class="form-control" id="changeActionComments" rows="2"></textarea></div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-outline-secondary" type="button" data-bs-dismiss="modal">Cancel</button>
                        <button class="btn btn-primary" id="saveChangeActionButton" type="button">Save action</button>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <style>
        .change-management{--change-line:var(--border,#e2e8f0);--change-muted:var(--text-soft,#64748b);max-width:1800px;font-family:var(--font-sans,'Inter','Segoe UI',sans-serif)}
        .change-page-header{display:flex;align-items:center;justify-content:space-between;gap:1rem;margin-bottom:1rem;padding:1.2rem 1.4rem;border:1px solid var(--change-line);border-radius:var(--radius-md,14px);background:var(--bg-card,#fff);box-shadow:var(--shadow-sm,0 4px 12px rgba(0,0,0,.08))}
        .change-page-header h1{margin:.2rem 0 .3rem;font-family:var(--font-display,'Space Grotesk',sans-serif);font-size:clamp(1.3rem,2.1vw,1.8rem);font-weight:750}
        .change-page-header p{margin:0;color:var(--change-muted);font-size:.84rem}
        .change-eyebrow{color:var(--primary,#3b82f6);font-size:.67rem;font-weight:800;letter-spacing:.13em}
        .change-overview{display:grid;grid-template-columns:repeat(5,minmax(120px,1fr));gap:.65rem;margin-bottom:1rem}
        .change-overview article{position:relative;display:flex;min-width:0;min-height:82px;flex-direction:column;justify-content:space-between;gap:.35rem;overflow:hidden;padding:.75rem .9rem;border:1px solid var(--change-line);border-radius:var(--radius-sm,10px);background:var(--bg-card,#fff);box-shadow:0 2px 8px rgba(15,23,42,.035);transition:transform .16s ease,box-shadow .16s ease}
        .change-overview article:hover{transform:translateY(-2px);box-shadow:0 7px 16px rgba(15,23,42,.08)}
        .change-overview article:before{position:absolute;top:0;right:0;bottom:0;width:3px;background:#64748b;content:""}
        .change-overview article span{color:var(--change-muted);font-size:.65rem;font-weight:750;letter-spacing:.045em;text-transform:uppercase}
        .change-overview article strong{font-size:1.35rem;font-variant-numeric:tabular-nums;line-height:1.1}
        .overview-active:before,.overview-actions:before{background:#3b82f6!important}
        .overview-closed:before,.overview-completed:before{background:#16a34a!important}
        .overview-priority:before,.overview-overdue:before{background:#ef4444!important}
        .overview-remaining:before{background:#f59e0b!important}
        .overview-progress:before{background:#8b5cf6!important}
        .change-overview .overview-progress{grid-column:span 2;display:flex;flex-direction:row;align-items:center;justify-content:space-between}
        .change-progress-circle{position:relative;display:inline-flex;flex:none;align-items:center;justify-content:center;overflow:hidden;border:4px solid #fff5f6;border-radius:50%;background:conic-gradient(from -90deg,#ff5966 0deg var(--progress),#f2dfe2 var(--progress) 360deg);box-shadow:0 7px 14px rgba(45,28,38,.22),inset 0 2px 3px rgba(255,255,255,.95),inset 0 -4px 6px rgba(151,57,76,.18);isolation:isolate}
        .change-progress-circle:before{position:absolute;inset:7px;border:1px solid rgba(255,255,255,.9);border-radius:50%;background:linear-gradient(145deg,#fffafb,#f7e9eb);box-shadow:inset 0 3px 7px rgba(155,76,91,.12),inset 0 -2px 3px rgba(255,255,255,.95);content:""}
        .change-progress-content{position:relative;z-index:1;display:grid;justify-items:center;gap:1px;line-height:1}
        .change-progress-content strong{color:#26354b;font-size:.78rem;font-weight:850;font-variant-numeric:tabular-nums;text-shadow:0 1px 0 #fff}
        .change-progress-content small{color:#68758a;font-size:.34rem;font-weight:850;letter-spacing:.11em}
        .global-progress-circle{width:72px;height:72px}
        .global-progress-circle:before{inset:8px}
        .global-progress-circle .change-progress-content strong{font-size:.92rem}
        .global-progress-circle .change-progress-content small{font-size:.4rem}
        .change-toolbar{display:flex;flex-wrap:wrap;justify-content:space-between;gap:.7rem}
        .change-toolbar-actions,.change-toolbar-tools{display:flex;flex-wrap:wrap;align-items:center;gap:.45rem}
        .change-toolbar-tools select{width:auto;min-width:130px}
        .change-search{width:min(270px,100%)}
        .change-project-list{display:grid;gap:.85rem;padding:.85rem}
        .change-project{overflow:hidden;border:1px solid var(--change-line);border-radius:.75rem;background:var(--bg-card,#fff);box-shadow:0 3px 12px rgba(15,23,42,.045);transition:border-color .16s ease,box-shadow .16s ease}
        .change-project:hover{border-color:#b8c5d5;box-shadow:0 7px 20px rgba(15,23,42,.08)}
        .change-project-heading{display:grid;grid-template-columns:32px minmax(170px,.72fr) minmax(0,2fr);align-items:center;gap:.9rem;padding:.9rem 1rem;background:linear-gradient(115deg,#24384d,#344f69);color:#f8fafc}
        .change-project-toggle{display:grid;width:30px;height:30px;flex:none;place-items:center;border:1px solid rgba(255,255,255,.28);border-radius:.5rem;background:rgba(255,255,255,.1);color:inherit;transition:background .15s ease,transform .15s ease}
        .change-project-toggle:hover{background:rgba(255,255,255,.2)}
        .change-project-identity{display:grid;min-width:0;gap:.25rem}
        .change-project-kicker{color:#b9c9d9;font-size:.58rem;font-weight:800;letter-spacing:.13em}
        .change-project-name{min-width:0;overflow-wrap:anywhere;font-size:1rem;font-weight:750;line-height:1.3}
        .change-project-summary{display:grid;grid-template-columns:minmax(0,1fr) 78px;align-items:center;gap:.8rem;min-width:0}
        .change-project-metrics{display:flex;flex-wrap:wrap;gap:.35rem}
        .project-metric{display:flex;align-items:baseline;gap:.28rem;padding:.25rem .48rem;border:1px solid rgba(255,255,255,.16);border-radius:.45rem;background:rgba(255,255,255,.08);white-space:nowrap}
        .project-metric strong{font-size:.78rem;font-variant-numeric:tabular-nums}
        .project-metric small{color:#cfdae5;font-size:.61rem}
        .priority-metric strong,.overdue-metric strong{color:#fecaca}
        .completed-metric strong{color:#bbf7d0}
        .change-project-progress{display:grid;justify-items:center;gap:.25rem;min-width:0}
        .change-project-progress-label{color:#d4deea;font-size:.57rem;text-align:center}
        .project-progress-circle{width:64px;height:64px}
        .project-progress-circle:before{inset:7px}
        .project-progress-circle .change-progress-content strong{font-size:.77rem}
        .project-progress-circle .change-progress-content small{font-size:.32rem}
        .change-project-table{min-width:1250px}
        .change-project-table th{position:sticky;top:0;z-index:1;white-space:nowrap}
        .change-project-table td{max-width:320px;overflow-wrap:anywhere}
        .change-expand-button{width:28px;height:28px;padding:0}
        .change-detail-row>td{padding:0!important;background:var(--bg-soft,#f8fafc)}
        .change-action-panel{padding:.8rem}
        .change-action-panel header{display:flex;align-items:center;justify-content:space-between;gap:.75rem;margin-bottom:.6rem}
        .change-action-panel header span{margin-left:.5rem;color:var(--change-muted);font-size:.75rem}
        .change-action-table{min-width:1200px}
        .change-action-table th{white-space:nowrap}
        .change-table-footer{display:flex;align-items:center;justify-content:space-between;gap:1rem;padding:.75rem 1rem;border-top:1px solid var(--change-line);color:var(--change-muted);font-size:.8rem}
        .change-pagination{display:flex;align-items:center;gap:.65rem}
        .change-empty{padding:1.5rem;border:1px dashed var(--change-line);border-radius:.6rem;color:var(--change-muted);text-align:center}
        .change-description{min-width:240px;font-weight:600}
        .change-badge{display:inline-block;padding:.2rem .5rem;border-radius:999px;background:#e2e8f0;color:#334155;font-size:.7rem;font-weight:700;white-space:nowrap}
        .change-badge.status-closed{background:#dcfce7;color:#166534}
        .change-badge.status-progress{background:#dbeafe;color:#1d4ed8}
        .change-badge.status-hold{background:#fef3c7;color:#92400e}
        .change-badge.priority-high{background:#fee2e2;color:#991b1b}
        @media(max-width:1200px){.change-overview{grid-template-columns:repeat(4,minmax(110px,1fr))}}
        @media(max-width:1050px){.change-project-heading{grid-template-columns:32px minmax(0,1fr)}.change-project-summary{grid-column:1/-1;grid-template-columns:minmax(0,1fr) 78px;padding-left:2.6rem}}
        @media(max-width:850px){.change-overview{grid-template-columns:repeat(3,minmax(110px,1fr))}.change-overview .overview-progress{grid-column:span 1}.change-project-summary{grid-template-columns:minmax(0,1fr) 78px}}
        @media(max-width:650px){.change-page-header{align-items:flex-start;padding:1rem}.change-page-header .btn{flex:none}.change-overview{grid-template-columns:repeat(2,minmax(0,1fr))}.change-overview .overview-progress{grid-column:span 2}.change-toolbar{align-items:stretch;flex-direction:column}.change-toolbar-tools>*{flex:1}.change-search{width:100%}.change-table-footer{align-items:flex-start;flex-direction:column}.change-project-heading{gap:.65rem;padding:.75rem}.change-project-summary{gap:.65rem;padding-left:0}.project-metric{padding:.22rem .4rem}.project-metric small{font-size:.58rem}}
    </style>
    <script src="<%= ResolveUrl("~/Scripts/dpm_change_management.js") %>"></script>
</asp:Content>
