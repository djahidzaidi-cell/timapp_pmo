<%@ Page Title="KNOWLEDGE MANAGEMENT" Language="C#" MasterPageFile="~/pmo_master_.Master" AutoEventWireup="true" CodeBehind="dpm_learned_lessons_register.aspx.cs" Inherits="TIM_App.dpm_learned_lessons_register" %>

<asp:Content ID="LearnedLessonsContent" ContentPlaceHolderID="MainContent" runat="server">
    <main class="container-fluid py-3 lesson-register" id="lessonRegisterApp"
        data-handler-url="<%= ResolveUrl("~/dpm_learned_lessons_register.ashx") %>">
        <header class="lesson-page-header">
            <div>
                <span class="lesson-eyebrow">KNOWLEDGE MANAGEMENT</span>
                <h1>Learned Lessons Register</h1>
                <p>Capture project experience, share insights, and turn lessons into practical recommendations.</p>
            </div>
            <div class="lesson-header-mark" aria-hidden="true"><i class="bi bi-journal-check"></i></div>
        </header>

        <section class="lesson-project-overview" aria-label="Project lessons and action overview">
            <div class="lesson-project-identity">
                <span class="lesson-project-accent" aria-hidden="true"></span>
                <div class="lesson-project-title-wrap">
                    <strong id="lessonOverviewProject">Global overview</strong>
                    <small>Last synced: <span id="lessonOverviewUpdated">—</span></small>
                </div>
            </div>
            <article class="lesson-overview-metric"><span>Lessons count</span><strong id="lessonTotal">—</strong></article>
            <article class="lesson-overview-metric"><span>Workload</span><strong id="lessonActionCount">—</strong></article>
            <article class="lesson-overview-metric"><span>Team</span><strong id="lessonTeamCount">—</strong></article>
            <article class="lesson-overview-metric lesson-metric-done"><span>Done</span><strong id="lessonDoneCount">—</strong></article>
            <article class="lesson-overview-metric lesson-metric-active"><span>Active</span><strong id="lessonActiveCount">—</strong></article>
            <article class="lesson-overview-metric lesson-metric-risk"><span>Risk</span><strong id="lessonOverdueCount">—</strong></article>
            <article class="lesson-overview-metric lesson-metric-pending"><span>Pending</span><strong id="lessonPendingCount">—</strong></article>
            <article class="lesson-overview-progress" aria-label="Action completion">
                <div class="lesson-progress-ring" id="lessonProgressRing"><strong id="lessonProgressPercent">0%</strong></div>
                <small>Complete</small>
                <span id="lessonNextDue">Due: —</span>
            </article>
            <article class="lesson-overview-performance">
                <span>Weighted progress</span>
                <strong id="lessonWeightedProgress">0%</strong>
                <div class="lesson-progress-track"><i id="lessonWeightedProgressBar"></i></div>
            </article>
            <article class="lesson-overview-health">
                <span>System health</span>
                <strong id="lessonSystemHealth" class="lesson-health-pill">NO ACTIONS</strong>
            </article>
        </section>

        <section class="card lesson-register-card" aria-label="Learned lessons records">
            <div class="card-header lesson-toolbar">
                <div class="lesson-toolbar-actions">
                    <button class="btn btn-primary" id="addLessonButton" type="button"><i class="bi bi-plus-lg"></i> Add lesson</button>
                    <button class="btn btn-outline-secondary" id="editLessonButton" type="button" disabled><i class="bi bi-pencil"></i> Edit selected</button>
                    <button class="btn btn-outline-danger" id="deleteLessonButton" type="button" disabled><i class="bi bi-trash"></i> Delete selected</button>
                </div>
                <div class="lesson-toolbar-tools">
                    <div class="input-group input-group-sm lesson-search">
                        <span class="input-group-text"><i class="bi bi-search"></i></span>
                        <input class="form-control" id="lessonSearch" type="search" placeholder="Search lessons..." aria-label="Search lessons" />
                    </div>
                    <select class="form-select form-select-sm lesson-polarity-filter" id="lessonPolarityFilter" aria-label="Filter by positive or negative">
                        <option value="">All lessons</option>
                        <option value="positive">Positive</option>
                        <option value="negative">Improvement opportunities</option>
                    </select>
                    <div class="dropdown">
                        <button class="btn btn-sm btn-outline-secondary dropdown-toggle" id="lessonColumnButton" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                            <i class="bi bi-layout-three-columns"></i> Columns
                        </button>
                        <div class="dropdown-menu dropdown-menu-end p-3 lesson-column-menu" id="lessonColumnMenu" aria-labelledby="lessonColumnButton"></div>
                    </div>
                    <button class="btn btn-sm btn-outline-secondary" id="clearLessonFilters" type="button"><i class="bi bi-x-circle"></i> Clear filters</button>
                </div>
            </div>

            <div class="lesson-filter-bar">
                <div class="lesson-group-control">
                    <label class="form-label mb-0" for="lessonGroupField">Group by</label>
                    <select class="form-select form-select-sm" id="lessonGroupField" aria-label="Choose grouping field"></select>
                    <button class="btn btn-sm btn-outline-secondary text-nowrap" id="addLessonGroup" type="button">Add group</button>
                </div>
                <div id="lessonGroupChips" class="lesson-group-chips" aria-live="polite"></div>
                <div class="lesson-filter-fields">
                    <select class="form-select form-select-sm" id="lessonPhaseFilter" aria-label="Filter by phase"><option value="">All phases</option></select>
                    <select class="form-select form-select-sm" id="lessonCategoryFilter" aria-label="Filter by category"><option value="">All categories</option></select>
                </div>
            </div>

            <div class="alert alert-danger d-none m-3" id="lessonLoadError" role="alert"></div>
            <div class="table-responsive lesson-table-scroll" id="lessonTableScroll">
                <table class="table lesson-table mb-0" id="lessonTable">
                    <thead><tr id="lessonTableHead"></tr><tr id="lessonFilterHead"></tr></thead>
                    <tbody id="lessonTableBody">
                        <tr><td class="text-center text-body-secondary py-5">Loading lessons…</td></tr>
                    </tbody>
                </table>
            </div>
            <footer class="lesson-table-footer">
                <span id="lessonResultCount" aria-live="polite"></span>
                <div class="lesson-pagination">
                    <label class="visually-hidden" for="lessonPageSize">Rows per page</label>
                    <select class="form-select form-select-sm" id="lessonPageSize">
                        <option value="25">25 rows</option><option value="50" selected>50 rows</option><option value="100">100 rows</option>
                    </select>
                    <nav aria-label="Learned lessons pages">
                        <ul class="pagination pagination-sm mb-0">
                            <li class="page-item"><button class="page-link" id="previousLessonPage" type="button">Previous</button></li>
                            <li class="page-item"><span class="page-link lesson-page-indicator" id="lessonPageIndicator"></span></li>
                            <li class="page-item"><button class="page-link" id="nextLessonPage" type="button">Next</button></li>
                        </ul>
                    </nav>
                </div>
            </footer>
        </section>

        <div class="modal fade" id="lessonModal" tabindex="-1" aria-labelledby="lessonModalTitle" aria-hidden="true">
            <div class="modal-dialog modal-lg modal-dialog-scrollable">
                <div class="modal-content">
                    <div class="modal-header">
                        <div><span class="lesson-eyebrow">LESSONS REGISTER</span><h2 class="modal-title fs-5" id="lessonModalTitle">Add lesson</h2></div>
                        <button class="btn-close" type="button" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="alert alert-danger d-none" id="lessonFormError" role="alert"></div>
                        <input type="hidden" id="lessonId" />
                        <div class="row g-3">
                            <div class="col-md-7">
                                <label class="form-label" for="lessonEntite">Project <span class="text-danger">*</span></label>
                                <input class="form-control" id="lessonEntite" maxlength="250" required />
                            </div>
                            <div class="col-md-5">
                                <label class="form-label" for="lessonObservedOn">Observed on <span class="text-danger">*</span></label>
                                <input class="form-control" id="lessonObservedOn" type="date" required />
                            </div>
                            <div class="col-md-4">
                                <label class="form-label" for="lessonPolarity">Type <span class="text-danger">*</span></label>
                                <select class="form-select" id="lessonPolarity" required>
                                    <option value="">Choose type</option><option value="Positive">Positive</option><option value="Negative">Negative</option>
                                </select>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label" for="lessonPhase">Phase</label>
                                <input class="form-control" id="lessonPhase" maxlength="250" />
                            </div>
                            <div class="col-md-4">
                                <label class="form-label" for="lessonCategory">Category</label>
                                <input class="form-control" id="lessonCategory" maxlength="250" />
                            </div>
                            <div class="col-12">
                                <label class="form-label" for="lessonSummary">Problem / success summary <span class="text-danger">*</span></label>
                                <textarea class="form-control" id="lessonSummary" rows="4" required></textarea>
                            </div>
                            <div class="col-12">
                                <label class="form-label" for="lessonImpact">Impact</label>
                                <textarea class="form-control" id="lessonImpact" rows="3"></textarea>
                            </div>
                            <div class="col-12">
                                <label class="form-label" for="lessonRecommendations">Recommendations</label>
                                <textarea class="form-control" id="lessonRecommendations" rows="4"></textarea>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-outline-secondary" type="button" data-bs-dismiss="modal">Cancel</button>
                        <button class="btn btn-primary" id="saveLessonButton" type="button"><i class="bi bi-check2"></i> Save lesson</button>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="lessonActionModal" tabindex="-1" aria-labelledby="lessonActionModalTitle" aria-hidden="true">
            <div class="modal-dialog modal-xl modal-dialog-scrollable">
                <div class="modal-content">
                    <div class="modal-header">
                        <div><span class="lesson-eyebrow">LESSON ACTION PLAN</span><h2 class="modal-title fs-5" id="lessonActionModalTitle">Add action</h2></div>
                        <button class="btn-close" type="button" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="alert alert-danger d-none" id="lessonActionFormError" role="alert"></div>
                        <input type="hidden" id="lessonActionId" />
                        <input type="hidden" id="lessonActionLessonId" />
                        <div class="row g-3">
                            <div class="col-md-6"><label class="form-label" for="lessonActionCauses">Causes / context</label><textarea class="form-control" id="lessonActionCauses" rows="3"></textarea></div>
                            <div class="col-md-6"><label class="form-label" for="lessonActionText">Planned action <span class="text-danger">*</span></label><textarea class="form-control" id="lessonActionText" rows="3" required></textarea></div>
                            <div class="col-md-4"><label class="form-label" for="lessonActionOwner">Responsible</label><input class="form-control" id="lessonActionOwner" /></div>
                            <div class="col-md-4"><label class="form-label" for="lessonActionDueDate">Due date</label><input class="form-control" id="lessonActionDueDate" type="date" /></div>
                            <div class="col-md-2"><label class="form-label" for="lessonActionProgress">Progress (0–1)</label><input class="form-control" id="lessonActionProgress" type="number" min="0" max="1" step="0.01" value="0" /></div>
                            <div class="col-md-2"><label class="form-label" for="lessonActionWeight">Weight (0–1)</label><input class="form-control" id="lessonActionWeight" type="number" min="0" max="1" step="0.01" value="1" /></div>
                            <div class="col-md-6"><label class="form-label" for="lessonActionEffectiveness">Effectiveness criteria</label><textarea class="form-control" id="lessonActionEffectiveness" rows="2"></textarea></div>
                            <div class="col-md-6"><label class="form-label" for="lessonActionEfficiency">Efficiency criteria</label><textarea class="form-control" id="lessonActionEfficiency" rows="2"></textarea></div>
                            <div class="col-md-4"><label class="form-label" for="lessonActionCompletionDate">Completion date</label><input class="form-control" id="lessonActionCompletionDate" type="date" /></div>
                            <div class="col-md-4"><label class="form-label" for="lessonActionReview">Review</label><input class="form-control" id="lessonActionReview" /></div>
                            <div class="col-md-4"><label class="form-label" for="lessonActionFounded">Founded</label><input class="form-control" id="lessonActionFounded" /></div>
                            <div class="col-12"><label class="form-label" for="lessonActionComments">Comments</label><textarea class="form-control" id="lessonActionComments" rows="2"></textarea></div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-outline-secondary" type="button" data-bs-dismiss="modal">Cancel</button>
                        <button class="btn btn-primary" id="saveLessonActionButton" type="button">Save action</button>
                    </div>
                </div>
            </div>
        </div>
 
    </main>

    <style>
        .lesson-register{--lesson-ink:#0f172a;--lesson-muted:#64748b;--lesson-line:#e2e8f0;--lesson-primary:var(--primary,#3b82f6);font-family:var(--font-sans,'Inter','Segoe UI',sans-serif);color:var(--lesson-ink);max-width:1800px;margin-inline:auto}
        .lesson-page-header{display:flex;align-items:center;justify-content:space-between;margin:0 0 1.35rem;padding:1.55rem 1.8rem;border:1px solid #334155;border-radius:.75rem;background:linear-gradient(115deg,#172033 28%,#293d51 100%);box-shadow:var(--shadow-sm,0 .45rem 1.8rem #26345b0b)}
        .lesson-page-header h1{font-size:clamp(1.55rem,2.4vw,2.15rem);font-weight:750;letter-spacing:-.04em;margin:.2rem 0 .35rem}
        .lesson-page-header h1{color:#f8fafc}
        .lesson-page-header p{margin:0;color:#cbd5e1}
        .lesson-eyebrow{font-size:.67rem;font-weight:800;letter-spacing:.13em;color:#60a5fa}
        .lesson-header-mark{display:grid;place-items:center;width:3.6rem;height:3.6rem;border-radius:.75rem;background:rgba(59,130,246,.18);color:#93c5fd;font-size:1.65rem}
        .lesson-project-overview{display:flex;align-items:stretch;gap:.65rem;overflow-x:auto;margin-bottom:1.2rem;padding:.7rem;border:1px solid #dfe5ed;border-radius:1.15rem;background:linear-gradient(110deg,#f8fafc,#e9eef5);box-shadow:0 .45rem 1.8rem #26345b0b}
        .lesson-project-identity{position:relative;display:flex;align-items:center;flex:1 0 235px;min-width:210px;gap:.8rem;padding:.8rem 1rem;border:1px solid #e5e9f0;border-radius:1rem;background:#fff}
        .lesson-project-accent{align-self:stretch;width:5px;flex:none;border-radius:5px;background:linear-gradient(180deg,#3867ed,#17ae67)}
        .lesson-project-title-wrap{min-width:0}.lesson-project-title-wrap strong{display:block;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;font-size:1rem;font-weight:800;color:#12213a}.lesson-project-title-wrap small{display:block;margin-top:.35rem;color:#6b778c;font-size:.68rem}
        .lesson-overview-metric{display:flex;flex:0 0 84px;flex-direction:column;align-items:center;justify-content:center;min-height:82px;padding:.55rem .4rem;border:1px solid #e6eaf0;border-radius:1rem;background:#fff;text-align:center}
        .lesson-overview-metric span,.lesson-overview-performance span,.lesson-overview-health span{color:#59677c;font-size:.62rem;font-weight:750;letter-spacing:.04em;text-transform:uppercase;white-space:nowrap}
        .lesson-overview-metric strong{margin-top:.2rem;color:#142541;font-size:1.65rem;line-height:1.1;font-weight:800}
        .lesson-metric-done{background:#f1fcf5;border-color:#c4efd3}.lesson-metric-done strong{color:#128243}
        .lesson-metric-active{background:#f0f6ff;border-color:#cbdcff}.lesson-metric-active strong{color:#215bd5}
        .lesson-metric-risk{background:#fff4f3;border-color:#ffc9c6}.lesson-metric-risk strong{color:#c93131}
        .lesson-metric-pending{background:#fffaed;border-color:#f5e1a8}.lesson-metric-pending strong{color:#a76b00}
        .lesson-overview-progress{display:flex;flex:0 0 94px;flex-direction:column;align-items:center;justify-content:center;gap:.2rem;padding:.45rem .3rem;border:1px solid #e6eaf0;border-radius:1rem;background:#fff}
        .lesson-progress-ring{display:grid;place-items:center;width:52px;height:52px;border:6px solid transparent;border-radius:50%;background:linear-gradient(#fff,#fff) padding-box,conic-gradient(var(--lesson-primary) 0%,#e2e8f0 0) border-box}
        .lesson-progress-ring strong{display:grid;place-items:center;width:40px;height:40px;border-radius:50%;background:#fff;font-size:.78rem;color:#203451}.lesson-overview-progress small,.lesson-overview-progress span{font-size:.58rem;color:#68778d;white-space:nowrap}
        .lesson-overview-performance{display:flex;flex:0 0 128px;flex-direction:column;justify-content:center;gap:.25rem;padding:.65rem .8rem;border:1px solid #e6eaf0;border-radius:1rem;background:#fff}
        .lesson-overview-performance strong{color:#102d5c;font-size:1.2rem}.lesson-progress-track{height:6px;border-radius:9px;background:#e4e9f0;overflow:hidden}.lesson-progress-track i{display:block;width:0;height:100%;border-radius:inherit;background:linear-gradient(90deg,#3970ed,#22b36b);transition:width .25s ease}
        .lesson-overview-health{display:flex;flex:0 0 112px;flex-direction:column;align-items:center;justify-content:center;gap:.4rem;padding:.55rem;border:1px solid #e6eaf0;border-radius:1rem;background:#fff}
        .lesson-health-pill{padding:.32rem .6rem;border-radius:2rem;background:#edf0f5;color:#68748a;font-size:.66rem;font-weight:800;white-space:nowrap}
        .lesson-health-good{background:#e2f6e9;color:#137d3e}.lesson-health-warning{background:#fff1d2;color:#996100}.lesson-health-critical{background:#fce1e1;color:#bd2e37}
        .lesson-register-card{overflow:hidden;border:1px solid var(--lesson-line);border-radius:1rem;background:#fff;box-shadow:0 .5rem 1.8rem #26345b0a}
        .lesson-toolbar{display:flex;align-items:center;justify-content:space-between;gap:1rem;padding:1rem 1.15rem;background:#fff;border-bottom:1px solid var(--lesson-line)}
        .lesson-toolbar-actions,.lesson-toolbar-tools{display:flex;align-items:center;flex-wrap:wrap;gap:.55rem}.lesson-toolbar .btn{font-weight:600}
        .lesson-toolbar-actions .btn-primary{background:var(--lesson-primary);border-color:var(--lesson-primary)}
        .lesson-search{width:min(270px,75vw)}.lesson-polarity-filter{width:180px}.lesson-column-menu{width:250px;max-height:70vh;overflow:auto}
        .lesson-filter-bar{display:flex;align-items:center;gap:1rem;flex-wrap:wrap;padding:.8rem 1.15rem;background:#fbfcfe;border-bottom:1px solid var(--lesson-line)}
        .lesson-group-control,.lesson-filter-fields,.lesson-group-chips{display:flex;align-items:center;gap:.5rem}.lesson-group-control label{white-space:nowrap;font-size:.8rem;color:var(--lesson-muted)}
        .lesson-group-control select{width:auto;min-width:145px}.lesson-filter-fields{margin-left:auto}.lesson-filter-fields select{min-width:145px}
        .lesson-group-chips{flex:1;flex-wrap:wrap}.lesson-group-chip{display:inline-flex;align-items:center;gap:.4rem;padding:.28rem .55rem;border-radius:2rem;background:#eef0ff;color:#3e4eb0;font-size:.76rem;font-weight:650}
        .lesson-group-chip button{border:0;background:transparent;color:inherit;padding:0;line-height:1}.lesson-table-scroll{width:100%;overflow:auto;max-height:calc(100vh - 360px);min-height:300px}
        .lesson-table{min-width:1250px;table-layout:fixed;border-collapse:separate;border-spacing:0}
        .lesson-table th,.lesson-table td{position:relative;padding:.7rem .75rem;vertical-align:top;border-bottom:1px solid #edf0f5;font-size:.82rem}
        .lesson-table thead th{position:sticky;top:0;z-index:3;white-space:nowrap;background:#f7f8fc;color:#526078;font-size:.72rem;font-weight:750;letter-spacing:.035em;text-transform:uppercase}
        .lesson-table thead tr:nth-child(2) th{top:38px;z-index:2;padding:.35rem .45rem;background:#fff}
        .lesson-table thead tr:nth-child(2) input{min-width:72px;font-size:.72rem}
        .lesson-table thead th[data-sort-field]{cursor:pointer}.lesson-table thead th[data-sort-field]:hover{color:var(--lesson-primary)}
        .lesson-table td{overflow-wrap:anywhere;white-space:normal}.lesson-table tbody tr:hover:not(.lesson-group-row){background:#f8f9ff}
        .lesson-table .lesson-cell-id,.lesson-table .lesson-cell-date{white-space:nowrap;font-variant-numeric:tabular-nums}
        .lesson-table .lesson-cell-text{min-width:190px}.lesson-table .lesson-cell-summary{min-width:260px}
        .lesson-table .lesson-cell-actions{min-width:116px;white-space:nowrap}
        .lesson-resize-handle{position:absolute;top:0;right:-3px;width:7px;height:100%;cursor:col-resize;z-index:4}
        .lesson-resize-handle:hover,.lesson-resize-handle.lesson-resizing{background:#6274e4aa}
        .lesson-group-row>td{padding:.35rem .5rem!important;background:#f1f5f9;color:#334155}
        .lesson-group-row>td>.lesson-group-content{display:flex;align-items:stretch;gap:.5rem;width:100%;min-width:0}
        .lesson-group-toggle{flex:0 0 auto;align-self:stretch}
        .lesson-group-summary{flex:1 1 0%;min-width:0}
        .lesson-group-count{display:none}
        .lesson-group-overview{display:grid;grid-template-columns:minmax(0,2fr) repeat(4,minmax(75px,.55fr)) minmax(145px,1fr) minmax(110px,.7fr);width:100%;min-width:0;overflow:hidden;border:1px solid #d9e2ec;border-radius:.55rem;background:#fff;box-shadow:0 .1rem .35rem rgba(15,23,42,.05)}
        .lesson-group-overview-identity{display:flex;align-items:center;justify-content:space-between;gap:.7rem;min-width:0;padding:.5rem .7rem;background:#293d51;color:#fff}
        .lesson-group-overview-identity>div{min-width:0}
        .lesson-group-overview-identity h3{margin:0;overflow-wrap:anywhere;font-size:.92rem;font-weight:700;line-height:1.2}
        .lesson-group-overview-meta{display:flex;flex-wrap:wrap;gap:.25rem;margin-top:.35rem}
        .lesson-group-overview-meta span{padding:.12rem .4rem;border:1px solid rgba(255,255,255,.16);border-radius:999px;background:rgba(255,255,255,.08);color:#e2e8f0;font-size:.58rem;line-height:1.2;white-space:nowrap}
        .lesson-group-overview-meta .is-overdue{color:#fbbf24}
        .lesson-group-stat{display:flex;flex-direction:column;justify-content:center;gap:.2rem;padding:.45rem .55rem;border-right:1px solid #e2e8f0}
        .lesson-group-stat span,.lesson-group-progress>span,.lesson-group-health>span{color:#64748b;font-size:.58rem;font-weight:700;letter-spacing:.04em;text-transform:uppercase}
        .lesson-group-stat strong{color:#0f172a;font-size:1.15rem;line-height:1.15}
        .lesson-group-stat small{color:#64748b;font-size:.62rem}
        .lesson-group-progress{display:flex;flex-direction:column;justify-content:center;gap:.28rem;padding:.45rem .6rem;border-right:1px solid #e2e8f0}
        .lesson-group-progress strong{color:#0f172a;font-size:.82rem}
        .lesson-group-progress-track{height:5px;overflow:hidden;border-radius:999px;background:#e2e8f0}
        .lesson-group-progress-track span{display:block;height:100%;border-radius:inherit;background:var(--lesson-primary)}
        .lesson-group-overview-completion{display:grid;place-items:center;width:2.7rem;height:2.7rem;flex:0 0 auto;border:4px solid transparent;border-radius:50%;background:linear-gradient(#293d51,#293d51) padding-box,conic-gradient(var(--lesson-primary) 0%,rgba(255,255,255,.25) 0) border-box}
        .lesson-group-overview-completion span{display:grid;place-items:center;width:2.05rem;height:2.05rem;border-radius:50%;background:#293d51;color:#fff;font-size:.62rem;font-weight:800}
        .lesson-group-health{display:flex;flex-direction:column;justify-content:center;align-items:flex-start;gap:.3rem;padding:.45rem .6rem}
        .lesson-group-generic{display:flex;align-items:center;gap:.6rem;min-height:52px;padding:.55rem .75rem;border:1px solid #d9e2ec;border-radius:.55rem;background:#fff;color:#334155;box-shadow:0 .1rem .35rem rgba(15,23,42,.05)}
        .lesson-group-generic>strong{color:#293d51}
        .lesson-expand-cell{white-space:nowrap}.lesson-expand-button{display:inline-grid;place-items:center;width:1.75rem;height:1.75rem;border:1px solid #dfe4ef;border-radius:.45rem;background:#fff;color:#4055ce}
        .lesson-detail-row>td{padding:0!important;background:#f7f8fc!important}
        .lesson-detail-panel{margin:.75rem;border:1px solid #dfe4ef;border-radius:.75rem;background:#fff;overflow:hidden}
        .lesson-detail-panel>header{display:flex;align-items:center;justify-content:space-between;gap:1rem;padding:.8rem 1rem;background:#f5f7fc;border-bottom:1px solid #e6eaf0}
        .lesson-detail-panel>header strong,.lesson-detail-panel>header span{display:block}.lesson-detail-panel>header strong{font-size:.9rem;color:#203451}
        .lesson-detail-panel>header span{margin-top:.15rem;color:#718096;font-size:.72rem}
        .lesson-detail-loading{display:flex;align-items:center;gap:.6rem;padding:1.2rem;color:#65728a;font-size:.82rem}
        .lesson-action-scroll{width:100%;overflow:auto}
        .lesson-action-table{min-width:1900px;table-layout:fixed}
        .lesson-action-table th,.lesson-action-table td{min-width:130px;max-width:290px;padding:.55rem .65rem;vertical-align:top;overflow-wrap:anywhere;border-bottom:1px solid #edf0f5;font-size:.76rem}
        .lesson-action-table th{position:sticky;top:0;z-index:1;background:#eef1f8;color:#526078;font-size:.68rem;letter-spacing:.025em;text-transform:uppercase;white-space:nowrap}
        .lesson-action-table th:first-child,.lesson-action-table td:first-child{min-width:70px}
        .lesson-action-table th:nth-child(3),.lesson-action-table td:nth-child(3){min-width:260px}
        .lesson-action-table th:last-child,.lesson-action-table td:last-child{min-width:155px;white-space:nowrap}
        .lesson-action-manage{white-space:nowrap}
        .lesson-badge{display:inline-flex;padding:.22rem .58rem;border-radius:2rem;font-size:.72rem;font-weight:700}
        .lesson-badge-positive{background:#e6f6ed;color:#167443}.lesson-badge-negative{background:#fff0eb;color:#bd4d2d}.lesson-badge-neutral{background:#eef1f6;color:#58657a}
        .lesson-row-select{width:1rem;height:1rem;cursor:pointer}.lesson-selected-row{background:#f3f5ff!important}
        .lesson-row-actions{display:inline-flex;gap:.28rem}.lesson-row-actions .btn{padding:.22rem .42rem}
        .lesson-table-footer{display:flex;align-items:center;justify-content:space-between;gap:1rem;padding:.8rem 1.1rem;color:var(--lesson-muted);font-size:.8rem}
        .lesson-pagination{display:flex;align-items:center;gap:.75rem}.lesson-pagination select{width:100px}.lesson-page-indicator{min-width:75px;text-align:center}
        .lesson-modal .form-label,.lesson-register .form-label{font-size:.82rem;font-weight:650;color:#45536b}.lesson-register textarea{resize:vertical}
        @media(max-width:1100px){.lesson-toolbar{align-items:flex-start;flex-direction:column}.lesson-toolbar-tools{width:100%}.lesson-search{flex:1}}
        @media(max-width:900px){.lesson-group-overview{grid-template-columns:repeat(4,minmax(75px,1fr))}.lesson-group-overview-identity{grid-column:1/-1}.lesson-group-progress{grid-column:span 2}.lesson-group-health{grid-column:span 2}}
        @media(max-width:700px){.lesson-page-header{padding:1.1rem}.lesson-header-mark{display:none}.lesson-filter-bar{align-items:flex-start}.lesson-group-control{width:100%}.lesson-group-chips{order:3;flex-basis:100%}.lesson-filter-fields{width:100%;margin-left:0}.lesson-filter-fields select{flex:1;min-width:0}.lesson-table-footer{align-items:flex-start;flex-direction:column}.lesson-pagination{width:100%;justify-content:space-between}.lesson-table-scroll{max-height:calc(100vh - 400px)}.lesson-detail-panel{margin:.4rem}.lesson-detail-panel>header{align-items:flex-start}.lesson-group-content{align-items:flex-start!important}.lesson-group-overview{grid-template-columns:repeat(2,minmax(0,1fr))}.lesson-group-overview-identity{grid-column:1/-1}.lesson-group-stat{min-height:58px}.lesson-group-progress,.lesson-group-health{grid-column:span 1}}
    </style>
    <script src="<%= ResolveUrl("~/Scripts/dpm_learned_lessons_register.js") %>"></script>
</asp:Content>
