<%@ Page Title="Risk Management" Language="C#" MasterPageFile="~/pmo_master_.Master" AutoEventWireup="true" %>


<asp:Content ID="RiskRegisterContent" ContentPlaceHolderID="MainContent" runat="server">
   
    
    <main class="container-fluid py-2 risk-register-app" id="riskRegisterApp"
        data-handler-url="<%= ResolveUrl("~/dpm_risk_register_crud.ashx") %>">
            <header class="d-flex flex-wrap align-items-center gap-3 mb-3">
                <div>
                    <h1 class="risk-page-title">Risk Register</h1>
                    
                    <p class="text-body-secondary mb-0">Consult and manage risks grouped by project.</p>
                </div>
            </header>

            <section class="risk-matrix-card mb-4" aria-labelledby="riskMatrixTitle">
                <header class="risk-matrix-header">
                    <div class="d-flex align-items-center gap-2">
                        <span class="risk-matrix-icon" aria-hidden="true"><i class="bi bi-bullseye"></i></span>
                        <div>
                            <h2 class="h5 mb-0" id="riskMatrixTitle">Matrice Probabilité × Impact</h2>
                            <p class="small text-body-secondary mb-0">Analyse quantitative des risques et opportunités</p>
                        </div>
                    </div>
                    <div class="risk-matrix-caption"><span>Score = P × I</span><span>Échelle : −25 à +25</span></div>
                </header>
                <div class="risk-matrix-layout">
                    <div class="risk-matrix-main">
                        <div class="risk-matrix-legend" aria-label="Score categories">
                            <span><i class="risk-matrix-swatch risk-matrix-critical"></i><b>Critique</b><small>−25 à −16</small></span>
                            <span><i class="risk-matrix-swatch risk-matrix-high-risk"></i><b>Élevé</b><small>−15 à −10</small></span>
                            <span><i class="risk-matrix-swatch risk-matrix-moderate"></i><b>Modéré</b><small>−9 à −1</small></span>
                            <span><i class="risk-matrix-swatch risk-matrix-neutral"></i><b>Neutre</b><small>0</small></span>
                            <span><i class="risk-matrix-swatch risk-matrix-low"></i><b>Faible</b><small>1 à 4</small></span>
                            <span><i class="risk-matrix-swatch risk-matrix-medium"></i><b>Moyen</b><small>5 à 12</small></span>
                            <span><i class="risk-matrix-swatch risk-matrix-high-opportunity"></i><b>Élevé</b><small>15 à 25</small></span>
                        </div>
                        <div class="risk-matrix-scroll">
                            <table class="risk-matrix" aria-label="Probability by impact matrix">
                                <thead>
                                    <tr class="risk-matrix-zones">
                                        <th class="risk-matrix-axis" rowspan="2">P \ I</th>
                                        <th colspan="5"><span>⚠ RISQUES</span><small>Négatif</small></th>
                                        <th class="risk-matrix-neutral-zone"><span>○ NEUTRE</span></th>
                                        <th colspan="5"><span>◎ OPPORTUNITÉS</span><small>Positif</small></th>
                                    </tr>
                                    <tr class="risk-matrix-impact-axis">
                                        <th colspan="11" class="risk-matrix-impact-values">
                                            <div>Impact →</div>
                                            <div><span>−5</span><span>−4</span><span>−3</span><span>−2</span><span>−1</span>
                                            <span>0</span><span>+1</span><span>+2</span><span>+3</span><span>+4</span><span>+5</span>
                                            </div>
                                        </th>
                                    </tr>
                                </thead>
                                <tbody id="riskMatrixBody"></tbody>
                            </table>
                        </div>
                        <footer class="risk-matrix-footer">
                            <span>Score = Probabilité × Impact</span><span>Matrice 5 × 11 (Probabilité 1–5, Impact −5 à +5)</span>
                            <span>Basé sur la méthodologie ISO 31000</span>
                        </footer>
                    </div>
                    <div class="risk-matrix-insights">
                        <article class="risk-matrix-insight risk-matrix-critical-insight">
                            <h3><i class="bi bi-exclamation-triangle-fill" aria-hidden="true"></i> Zone critique</h3>
                            <p id="riskMatrixCritical"></p>
                        </article>
                        <article class="risk-matrix-insight risk-matrix-opportunity-insight">
                            <h3><i class="bi bi-graph-up-arrow" aria-hidden="true"></i> Opportunités majeures</h3>
                            <p id="riskMatrixOpportunities"></p>
                        </article>
                        <article class="risk-matrix-insight">
                            <h3><i class="bi bi-bar-chart-line" aria-hidden="true"></i> Distribution</h3>
                            <div id="riskMatrixDistribution"></div>
                        </article>
                        <article class="risk-matrix-insight">
                            <h3><i class="bi bi-signpost-split" aria-hidden="true"></i> Seuils d’action</h3>
                            <ul>
                                <li><b>Action immédiate :</b> score ≤ −10 ou ≥ +15</li>
                                <li><b>Surveillance :</b> score −9 à −5 ou +5 à +14</li>
                                <li><b>Acceptable :</b> score −4 à +4</li>
                            </ul>
                        </article>
                    </div>
                </div>
            </section>

            <section class="card shadow-sm" aria-label="Risk register records">
                <div class="card-header bg-dark text-white d-flex flex-wrap align-items-center gap-2">
                    <div class="d-flex flex-wrap align-items-center gap-2 risk-register-actions">
                        <button class="btn btn-sm btn-outline-light" id="generateMilestoneRisksButton" type="button">
                            Generate from milestones
                        </button>
                        <button class="btn btn-sm btn-primary" id="addRiskButton" type="button">Add risk</button>
                        <button class="btn btn-sm btn-outline-secondary" id="editRiskButton" type="button" disabled>Edit selected</button>
                        <button class="btn btn-sm btn-outline-danger" id="deleteRiskButton" type="button" disabled>Delete selected</button>
                    </div>
                    <span class="fw-semibold">Group by</span>
                    <div class="d-flex gap-2">
                        <label class="visually-hidden" for="riskGroupField">Field to group by</label>
                        <select class="form-select form-select-sm" id="riskGroupField"></select>
                        <button class="btn btn-sm btn-outline-light text-nowrap" id="addRiskGroup" type="button">Add group</button>
                    </div>
                    <div id="riskGroupChips" class="d-flex flex-wrap gap-2" aria-live="polite"></div>
                    <div class="dropdown ms-auto">
                        <button class="btn btn-sm btn-outline-light dropdown-toggle" type="button"
                            id="riskColumnMenuButton" data-bs-toggle="dropdown" aria-expanded="false">
                            Columns
                        </button>
                        <div class="dropdown-menu dropdown-menu-end p-3 risk-column-menu"
                            id="riskColumnMenu" aria-labelledby="riskColumnMenuButton"></div>
                    </div>
                    <button class="btn btn-sm btn-outline-light" id="clearRiskFilters" type="button">Clear filters</button>
                </div>
                <div class="card-header bg-white d-flex flex-wrap align-items-center gap-2">
                    <label class="visually-hidden" for="riskSearch">Search risks</label>
                    <input class="form-control form-control-sm risk-search" id="riskSearch" type="search"
                        placeholder="Search project, owner, description..." autocomplete="off" />
                    <label class="visually-hidden" for="riskStatusFilter">Filter by status</label>
                    <select class="form-select form-select-sm risk-status-filter" id="riskStatusFilter">
                        <option value="">All statuses</option>
                    </select>
                    <span class="small text-body-secondary ms-auto" id="riskCount" aria-live="polite"></span>
                </div>
                <div class="table-responsive">
                    <table class="table table-hover table-striped align-middle mb-0 risk-table">
                        <thead class="table-light">
                            <tr>
                                <th scope="col" class="risk-select-column" data-field="__detail">Detail</th>
                                <th scope="col" class="risk-select-column" data-field="__select">
                                    <input class="form-check-input" id="selectAllRisks" type="checkbox"
                                        aria-label="Select all risks on this page" />
                                </th>
                                <th scope="col" data-field="Id" data-sort="Id">ID</th>
                                <th scope="col" data-field="Entite" data-sort="Entite">Project</th>
                                <th scope="col" data-field="Risk_Number" data-sort="Risk_Number">Risk number</th>
                                <th scope="col" data-field="Risk_Owner" data-sort="Risk_Owner">Risk owner</th>
                                <th scope="col" class="risk-description-column" data-field="Risk_Name_and_Description" data-sort="Risk_Name_and_Description">Risk name and description</th>
                                <th scope="col" data-field="Probability" data-sort="Probability">Probability</th>
                                <th scope="col" data-field="Impact" data-sort="Impact">Impact</th>
                                <th scope="col" data-field="Total_Score" data-sort="Total_Score">Criticity (P x I)</th>
                                <th scope="col" data-field="ActionPlanProgress" data-sort="ActionPlanProgress">Action plan</th>
                                <th scope="col" data-field="Mitigation_Summary" data-sort="Mitigation_Summary">Mitigation</th>
                                <th scope="col" data-field="Response_Summary" data-sort="Response_Summary">Response</th>
                                <th scope="col" data-field="Status" data-sort="Status">Status</th>
                                <th scope="col" data-field="Recorded_By" data-sort="Recorded_By">Recorded by</th>
                                <th scope="col" data-field="Recorded_Date" data-sort="Recorded_Date">Recorded date</th>
                            </tr>
                            <tr id="riskFilterRow" class="risk-filter-row"></tr>
                        </thead>
                        <tbody id="riskTableBody">
                            <tr><td class="text-center text-body-secondary py-4" colspan="16">Loading risks...</td></tr>
                        </tbody>
                    </table>
                </div>
                <footer class="card-footer bg-white d-flex justify-content-between align-items-center">
                    <span class="small text-body-secondary" id="riskPageInfo"></span>
                    <nav aria-label="Risk register pages">
                        <ul class="pagination pagination-sm mb-0">
                            <li class="page-item"><button class="page-link" id="previousRiskPage" type="button">Previous</button></li>
                            <li class="page-item"><button class="page-link" id="nextRiskPage" type="button">Next</button></li>
                        </ul>
                    </nav>
                </footer>
            </section>

            <div class="modal fade" id="milestoneRiskReviewModal" tabindex="-1"
                aria-labelledby="milestoneRiskReviewTitle" aria-hidden="true">
                <div class="modal-dialog modal-xl modal-dialog-scrollable">
                    <div class="modal-content">
                        <div class="modal-header">
                            <div>
                                <h2 class="modal-title fs-5" id="milestoneRiskReviewTitle">Review milestone risk proposals</h2>
                                <p class="small text-body-secondary mb-0" id="milestoneRiskReviewSummary"></p>
                            </div>
                            <button class="btn-close" type="button" data-bs-dismiss="modal" aria-label="Close"></button>
                        </div>
                        <div class="modal-body">
                            <div class="alert alert-info py-2" role="note">
                                Review the AI-generated proposals. Selected items will be added to the risk register
                                with Risk owner set to <strong>Milestone</strong>.
                            </div>
                            <div class="alert alert-danger d-none" id="milestoneRiskReviewError" role="alert"></div>
                            <div class="table-responsive">
                                <table class="table table-sm table-bordered table-hover align-middle">
                                    <thead class="table-light">
                                        <tr>
                                            <th scope="col">Add</th>
                                            <th scope="col">Project / milestone</th>
                                            <th scope="col">Proposed risk</th>
                                            <th scope="col">Probability</th>
                                            <th scope="col">Impact</th>
                                            <th scope="col">Mitigation</th>
                                            <th scope="col">Response</th>
                                        </tr>
                                    </thead>
                                    <tbody id="milestoneRiskReviewTableBody"></tbody>
                                </table>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button class="btn btn-outline-secondary" type="button" data-bs-dismiss="modal">Cancel</button>
                            <button class="btn btn-primary" id="insertMilestoneRisksButton" type="button">
                                Add selected risks
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <div class="modal fade" id="riskModal" tabindex="-1" aria-labelledby="riskDialogTitle" aria-hidden="true">
                <div class="modal-dialog modal-lg modal-dialog-scrollable">
                    <div class="modal-content">
                        <div id="riskForm">
                            <div class="modal-header">
                                <h2 class="modal-title fs-5" id="riskDialogTitle">Add risk</h2>
                                <button class="btn-close" type="button" data-bs-dismiss="modal" aria-label="Close"></button>
                            </div>
                            <div class="modal-body">
                                <input id="riskId" name="Id" type="hidden" />
                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <label class="form-label" for="riskEntity">Project</label>
                                        <input class="form-control" id="riskEntity" name="Entite" maxlength="250" required />
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label" for="riskNumber">Risk number</label>
                                        <input class="form-control" id="riskNumber" name="Risk_Number" maxlength="100" />
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label" for="riskOwner">Risk owner</label>
                                        <input class="form-control" id="riskOwner" name="Risk_Owner" maxlength="250" required />
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label" for="riskStatus">Status</label>
                                        <input class="form-control" id="riskStatus" name="Status" maxlength="100" value="Open" required />
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label" for="riskProbability">Probability (1-5)</label>
                                        <input class="form-control" id="riskProbability" name="Probability"
                                            type="number" min="1" max="5" step="0.01" required />
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label" for="riskImpact">Impact (-5 to +5)</label>
                                        <input class="form-control" id="riskImpact" name="Impact"
                                            type="number" min="-5" max="5" step="0.01" required />
                                    </div>
                                    <div class="col-12">
                                        <label class="form-label" for="riskDescription">Risk name and description</label>
                                        <textarea class="form-control" id="riskDescription"
                                            name="Risk_Name_and_Description" rows="3" required></textarea>
                                    </div>
                                    <div class="col-12">
                                        <label class="form-label" for="riskMitigation">Mitigation summary</label>
                                        <textarea class="form-control" id="riskMitigation" name="Mitigation_Summary" rows="2"></textarea>
                                    </div>
                                    <div class="col-12">
                                        <label class="form-label" for="riskResponse">Response summary</label>
                                        <textarea class="form-control" id="riskResponse" name="Response_Summary" rows="2"></textarea>
                                    </div>
                                </div>
                                <div class="alert alert-danger mt-3 mb-0 d-none" id="riskFormError" role="alert"></div>
                            </div>
                            <div class="modal-footer">
                                <button class="btn btn-outline-secondary" type="button" data-bs-dismiss="modal">Cancel</button>
                                <button class="btn btn-primary" id="saveRiskButton" type="button">Save risk</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal fade" id="actionPlanModal" tabindex="-1" aria-labelledby="actionPlanDialogTitle" aria-hidden="true">
                <div class="modal-dialog modal-xl modal-dialog-scrollable">
                    <div class="modal-content">
                        <div id="actionPlanForm">
                            <div class="modal-header">
                                <h2 class="modal-title fs-5" id="actionPlanDialogTitle">Action plan</h2>
                                <button class="btn-close" type="button" data-bs-dismiss="modal" aria-label="Close"></button>
                            </div>
                            <div class="modal-body">
                                <input id="actionPlanId" name="Id" type="hidden" />
                                <input id="actionPlanRiskId" name="Ecart_Id" type="hidden" />
                                <div class="row g-3">
                                    <div class="col-md-6"><label class="form-label" for="actionCauses">Causes</label><textarea class="form-control" id="actionCauses" name="Causes" rows="2"></textarea></div>
                                    <div class="col-md-6"><label class="form-label" for="actionText">Actions</label><textarea class="form-control" id="actionText" name="Actions" rows="2" required></textarea></div>
                                    <div class="col-md-6"><label class="form-label" for="actionOwner">Responsable</label><input class="form-control" id="actionOwner" name="Responsable" /></div>
                                    <div class="col-md-6"><label class="form-label" for="actionDueDate">Échéance</label><input class="form-control" id="actionDueDate" name="echeance" type="date" /></div>
                                    <div class="col-md-6"><label class="form-label" for="actionProgress">Taux d'avancement</label><input class="form-control" id="actionProgress" name="Taux_d_avancement" type="number" min="0" max="1" step="0.01" value="0" required /></div>
                                    <div class="col-md-6"><label class="form-label" for="actionWeight">Poids de l'action</label><input class="form-control" id="actionWeight" name="Action_Weight_" type="number" min="0" max="1" step="0.01" value="1" required /></div>
                                    <div class="col-md-6"><label class="form-label" for="actionCompletionDate">Date d'achèvement</label><input class="form-control" id="actionCompletionDate" name="Completion_date" type="date" /></div>
                                    <div class="col-md-6"><label class="form-label" for="actionFounded">Fondée</label><input class="form-control" id="actionFounded" name="Fondee" /></div>
                                    <div class="col-md-6"><label class="form-label" for="actionEffectiveness">Critères d'effectivité</label><textarea class="form-control" id="actionEffectiveness" name="Criteres_Effectivite" rows="2"></textarea></div>
                                    <div class="col-md-6"><label class="form-label" for="actionEfficiency">Critères d'efficacité</label><textarea class="form-control" id="actionEfficiency" name="Criteres_Effecacite" rows="2"></textarea></div>
                                    <div class="col-12"><label class="form-label" for="actionComments">Commentaires</label><textarea class="form-control" id="actionComments" name="Commentaires" rows="2"></textarea></div>
                                    <div class="col-md-6"><label class="form-label" for="actionReview">Revue</label><textarea class="form-control" id="actionReview" name="Revue" rows="2"></textarea></div>
                                </div>
                                <div class="alert alert-danger mt-3 mb-0 d-none" id="actionPlanFormError" role="alert"></div>
                            </div>
                            <div class="modal-footer">
                                <button class="btn btn-outline-secondary" type="button" data-bs-dismiss="modal">Cancel</button>
                                <button class="btn btn-primary" id="saveActionPlanButton" type="button">Save action</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="alert alert-danger mt-3 d-none" id="riskLoadError" role="alert"></div>
    </main>

    <style>
        .risk-search {
            flex: 1 1 16rem;
            max-width: 28rem;
        }

        .risk-status-filter {
            flex: 0 1 12rem;
        }

        .risk-table {
            min-width: 1180px;
            --bs-table-bg: #fff;
        }

        .risk-select-column {
            width: 4.5rem;
            min-width: 4.5rem;
        }

        .risk-description-column {
            min-width: 18rem;
        }

        .risk-table td {
            max-width: 22rem;
            white-space: normal;
            overflow-wrap: anywhere;
        }

        .risk-table thead th {
            position: sticky;
            top: 0;
            z-index: 2;
            white-space: nowrap;
        }

        .risk-table thead th[data-sort] {
            cursor: pointer;
        }

        .risk-table thead th[data-sort]:hover {
            color: var(--bs-primary);
        }

        .risk-table thead th[data-sort][aria-sort="ascending"]::after {
            content: " \2191";
        }

        .risk-table thead th[data-sort][aria-sort="descending"]::after {
            content: " \2193";
        }

        .risk-filter-row th {
            top: 2.6rem !important;
            z-index: 2;
            padding: 0.35rem;
            background: #f8f9fa;
        }

        .risk-group-dropzone {
            min-height: 2rem;
            min-width: 8rem;
            border: 1px dashed rgba(255, 255, 255, 0.55);
            border-radius: 0.5rem;
            padding: 0.2rem 0.45rem;
        }

        .risk-group-dropzone.drag-over {
            background: rgba(255, 255, 255, 0.15);
        }

        .risk-group-row > td {
            padding: 0.45rem 0.65rem !important;
            border-bottom: 1px solid #e2e8f0 !important;
            background: linear-gradient(135deg, #f8fafc, #eef4fb) !important;
        }

        .risk-group-toggle {
            width: 2rem;
            height: 2rem;
            flex: 0 0 auto;
            align-self: center;
            border-radius: 0.6rem;
            background-color: #fff;
            box-shadow: 0 0.15rem 0.4rem rgba(15, 23, 42, 0.08);
        }

        .risk-table .risk-group-row > td {
            white-space: normal;
        }

        .risk-group-title {
            margin: 0;
            color: #fff;
            font-size: 1.05rem;
            font-weight: 700;
            line-height: 1.15;
            overflow-wrap: anywhere;
        }

        .risk-project-overview {
            display: grid;
            width: 100%;
            max-width: 100%;
            min-width: 0;
            box-sizing: border-box;
            grid-template-columns: minmax(0, 2fr) minmax(0, 0.8fr) minmax(0, 0.8fr) minmax(0, 1.15fr);
            overflow: hidden;
            border: 1px solid #d9e2ec;
            border-radius: 0.65rem;
            background: #fff;
            box-shadow: 0 0.15rem 0.4rem rgba(15, 23, 42, 0.06);
        }

        .risk-project-identity {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 0.7rem;
            min-width: 0;
            padding: 0.55rem 0.7rem;
            color: #fff;
            background: #293d51;
        }

        .risk-project-heading {
            display: flex;
            min-width: 0;
            flex-direction: column;
            gap: 0.35rem;
            overflow: hidden;
        }

        .risk-project-heading .risk-group-title {
            overflow-wrap: anywhere;
        }

        .risk-project-meta {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 0.25rem;
        }

        .risk-project-chip {
            display: inline-flex;
            align-items: center;
            gap: 0.25rem;
            padding: 0.12rem 0.4rem;
            border: 1px solid rgba(255, 255, 255, 0.16);
            border-radius: 999px;
            color: #e2e8f0;
            background: rgba(255, 255, 255, 0.08);
            font-size: 0.58rem;
            line-height: 1.2;
            white-space: nowrap;
        }

        .risk-project-chip:nth-child(2) {
            color: #ddd6fe;
            background: rgba(139, 92, 246, 0.18);
        }

        .risk-project-chip:nth-child(3) {
            color: #a7f3d0;
            background: rgba(16, 185, 129, 0.14);
        }

        .risk-project-chip.risk-project-overdue {
            color: #fbbf24;
        }

        .risk-project-action-progress {
            position: relative;
            width: 3.5rem;
            height: 1.1rem;
            flex: 0 0 auto;
            overflow: hidden;
            border-radius: 999px;
            color: #fff;
            background: rgba(255, 255, 255, 0.22);
            text-align: center;
        }

        .risk-project-action-progress > span {
            position: absolute;
            inset: 0 auto 0 0;
            border-radius: inherit;
            background: #10b981;
        }

        .risk-project-action-progress > b {
            position: relative;
            z-index: 1;
            font-size: 0.62rem;
            line-height: 1.1rem;
        }

        .risk-project-counter {
            display: flex;
            min-width: 0;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 0.15rem;
            padding: 0.35rem 0.6rem;
            border-right: 1px solid #e8edf2;
            text-align: center;
        }

        .risk-project-counter > span {
            color: #64748b;
            font-size: 0.62rem;
            font-weight: 600;
        }

        .risk-project-counter > strong {
            color: #1e293b;
            font-size: 1.15rem;
            line-height: 1.1;
        }

        .risk-project-counter > strong small {
            margin-left: 0.12rem;
            color: #94a3b8;
            font-size: 0.68rem;
        }

        .risk-project-opportunities > strong {
            color: #059669;
        }

        .risk-project-risks > strong {
            color: #dc2626;
        }

        .risk-project-counter-track {
            width: 70%;
            height: 0.22rem;
            overflow: hidden;
            border-radius: 1rem;
            background: #e9edf2;
        }

        .risk-project-counter-track > span {
            display: block;
            height: 100%;
            background: #10b981;
        }

        .risk-project-risks .risk-project-counter-track > span {
            background: #ef4444;
        }

        .risk-project-score-panel {
            display: flex;
            align-items: center;
            justify-content: space-around;
            gap: 0.4rem;
            padding: 0.35rem 0.5rem;
            background: #fafbfc;
        }

        .risk-project-index {
            display: flex;
            flex-direction: column;
            gap: 0.15rem;
            text-align: center;
        }

        .risk-project-index > span,
        .risk-project-score > span {
            color: #64748b;
            font-size: 0.53rem;
            font-weight: 700;
            text-transform: uppercase;
        }

        .risk-project-index > b {
            color: #059669;
            font-size: 0.72rem;
        }

        .risk-project-losses > b {
            color: #dc2626;
        }

        .risk-project-score {
            display: flex;
            min-width: 3.4rem;
            flex-direction: column;
            align-items: center;
            gap: 0.08rem;
            padding: 0.28rem 0.4rem;
            border: 1px solid transparent;
            border-radius: 0.4rem;
        }

        .risk-project-score > span {
            color: inherit;
            font-size: 0.48rem;
        }

        .risk-project-score strong {
            font-size: 0.78rem;
            line-height: 1.1;
        }

        .risk-project-score-danger {
            border-color: #fecaca;
            color: #b91c1c;
            background: #fef2f2;
        }

        .risk-project-score-warning {
            border-color: #fde68a;
            color: #92400e;
            background: #fffbeb;
        }

        .risk-project-score-success {
            border-color: #bbf7d0;
            color: #166534;
            background: #f0fdf4;
        }

        @media (max-width: 991.98px) {
            .risk-project-overview {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media (max-width: 767.98px) {
            .risk-project-overview {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }

            .risk-project-identity {
                grid-column: 1 / -1;
            }

            .risk-project-score-panel {
                grid-column: 1 / -1;
                min-height: 3.5rem;
                border-top: 1px solid #e8edf2;
            }
        }

        @media (max-width: 575.98px) {
            .risk-project-identity {
                align-items: flex-start;
            }

            .risk-project-meta {
                gap: 0.2rem;
            }

            .risk-project-chip {
                font-size: 0.55rem;
            }

            .risk-project-counter {
                min-height: 3.5rem;
            }
        }

        .risk-matrix-card {
            padding: 0.75rem;
            border: 1px solid #e2e8f0;
            border-radius: 0.85rem;
            background: #fff;
            box-shadow: 0 0.25rem 0.8rem rgba(15, 23, 42, 0.06);
        }

        .risk-matrix-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 0.75rem;
            padding: 0.1rem 0 0.65rem;
            border-bottom: 1px solid #e9edf2;
        }

        .risk-matrix-icon {
            display: grid;
            width: 2.25rem;
            height: 2.25rem;
            place-items: center;
            border-radius: 0.7rem;
            color: #fff;
            background: #5967f2;
            font-size: 1.15rem;
        }

        .risk-matrix-caption {
            display: flex;
            flex-wrap: wrap;
            justify-content: flex-end;
            gap: 0.4rem;
            color: #64748b;
            font-size: 0.7rem;
        }

        .risk-matrix-caption span {
            padding: 0.25rem 0.55rem;
            border: 1px solid #e2e8f0;
            border-radius: 999px;
            white-space: nowrap;
        }

        .risk-matrix-legend {
            display: grid;
            grid-template-columns: repeat(7, minmax(0, 1fr));
            gap: 0.5rem;
            margin: 0.65rem 0;
            padding: 0.55rem;
            border: 1px solid #e2e8f0;
            border-radius: 0.7rem;
            box-shadow: 0 0.1rem 0.3rem rgba(15, 23, 42, 0.04);
        }

        .risk-matrix-legend > span {
            display: grid;
            grid-template-columns: 1.4rem minmax(0, 1fr);
            grid-template-rows: auto auto;
            column-gap: 0.4rem;
            align-items: center;
            min-width: 0;
        }

        .risk-matrix-swatch {
            width: 1.3rem;
            height: 1.3rem;
            grid-row: 1 / 3;
            border-radius: 0.4rem;
        }

        .risk-matrix-legend b {
            font-size: 0.72rem;
        }

        .risk-matrix-legend small {
            color: #64748b;
            font-size: 0.58rem;
        }

        .risk-matrix-scroll {
            overflow-x: auto;
            border: 1px solid #e2e8f0;
            border-radius: 0.6rem;
        }

        .risk-matrix {
            width: 100%;
            min-width: 760px;
            table-layout: fixed;
            border-collapse: separate;
            border-spacing: 1px;
            background: #e2e8f0;
            text-align: center;
        }

        .risk-matrix th,
        .risk-matrix td {
            height: 2.4rem;
            padding: 0.12rem;
            background: #fff;
        }

        .risk-matrix .risk-matrix-axis,
        .risk-matrix .risk-matrix-probability {
            width: 4.3rem;
            background: #fff;
        }

        .risk-matrix-zones th {
            height: 2rem;
            font-size: 0.68rem;
        }

        .risk-matrix-zones > th:nth-child(2) {
            color: #dc2626;
            background: #fef2f2;
        }

        .risk-matrix-zones > th:nth-child(3) {
            color: #475569;
            background: #f1f5f9;
        }

        .risk-matrix-zones > th:nth-child(4) {
            color: #059669;
            background: #ecfdf5;
        }

        .risk-matrix-zones small {
            margin-left: 0.35rem;
            font-size: 0.58rem;
        }

        .risk-matrix-impact-axis th {
            height: 2.1rem;
            color: #64748b;
            font-size: 0.62rem;
        }

        .risk-matrix-impact-values > div:last-child {
            display: grid;
            grid-template-columns: repeat(11, minmax(0, 1fr));
            color: #dc2626;
        }

        .risk-matrix-impact-values > div:last-child > span:nth-child(6) {
            color: #475569;
        }

        .risk-matrix-impact-values > div:last-child > span:nth-child(n+7) {
            color: #059669;
        }

        .risk-matrix-probability {
            color: #1e293b;
        }

        .risk-matrix-probability b {
            display: block;
            font-size: 0.75rem;
        }

        .risk-matrix-probability small {
            display: block;
            color: #64748b;
            font-size: 0.52rem;
            font-weight: 400;
        }

        .risk-matrix-cell {
            position: relative;
            width: 100%;
            height: 2.4rem;
            border: 1px solid transparent;
            color: #fff;
            font-size: 0.7rem;
            font-weight: 700;
            transition: filter 0.15s ease, transform 0.15s ease;
        }

        .risk-matrix-cell:hover {
            z-index: 1;
            filter: brightness(0.94);
            transform: scale(1.04);
        }

        .risk-matrix-cell.is-selected {
            outline: 3px solid #2563eb;
            outline-offset: -3px;
        }

        .risk-matrix-cell > small {
            position: absolute;
            top: 0.08rem;
            right: 0.15rem;
            min-width: 0.85rem;
            border-radius: 999px;
            color: #1e293b;
            background: rgba(255, 255, 255, 0.85);
            font-size: 0.52rem;
            line-height: 0.85rem;
        }

        .risk-matrix-critical { color: #fff; background: #8f1d1d; }
        .risk-matrix-high-risk { color: #fff; background: #c51f26; }
        .risk-matrix-moderate { color: #fff; background: #f97316; }
        .risk-matrix-neutral { color: #334155; background: #fff; }
        .risk-matrix-low { color: #1e293b; background: #d9f99d; }
        .risk-matrix-medium { color: #1e293b; background: #84cc16; }
        .risk-matrix-high-opportunity { color: #fff; background: #15803d; }

        .risk-matrix-legend .risk-matrix-critical { background: #8f1d1d; }
        .risk-matrix-legend .risk-matrix-high-risk { background: #dc2626; }
        .risk-matrix-legend .risk-matrix-moderate { background: #f97316; }
        .risk-matrix-legend .risk-matrix-neutral { border: 1px solid #e2e8f0; }
        .risk-matrix-legend .risk-matrix-low { background: #a3e635; }
        .risk-matrix-legend .risk-matrix-medium { background: #65a30d; }
        .risk-matrix-legend .risk-matrix-high-opportunity { background: #15803d; }

        .risk-matrix-insights {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 0.55rem;
            margin-top: 0.6rem;
        }

        .risk-matrix-insight {
            min-width: 0;
            min-height: 4.5rem;
            padding: 0.55rem 0.7rem;
            border: 1px solid #e2e8f0;
            border-radius: 0.65rem;
        }

        .risk-matrix-insight h3 {
            margin: 0 0 0.35rem;
            font-size: 0.75rem;
            font-weight: 700;
        }

        .risk-matrix-insight p,
        .risk-matrix-insight ul {
            margin: 0;
            color: #475569;
            font-size: 0.62rem;
            line-height: 1.5;
        }

        .risk-matrix-insight ul {
            padding-left: 1rem;
        }

        .risk-matrix-insight p span {
            color: #64748b;
        }

        .risk-matrix-critical-insight {
            border-left: 3px solid #ef4444;
            background: #fef2f2;
        }

        .risk-matrix-critical-insight h3 { color: #b91c1c; }
        .risk-matrix-opportunity-insight { border-left: 3px solid #10b981; background: #ecfdf5; }
        .risk-matrix-opportunity-insight h3 { color: #047857; }

        .risk-matrix-distribution-labels {
            display: flex;
            justify-content: space-between;
            gap: 0.2rem;
            margin-bottom: 0.55rem;
            color: #475569;
            font-size: 0.55rem;
        }

        .risk-matrix-distribution-bar {
            display: flex;
            height: 0.25rem;
            overflow: hidden;
            border-radius: 999px;
            background: #e2e8f0;
        }

        .risk-matrix-dist-risk { background: #ef4444; }
        .risk-matrix-dist-neutral { background: #64748b; }
        .risk-matrix-dist-opportunity { background: #10b981; }

        .risk-matrix-footer {
            display: flex;
            flex-wrap: wrap;
            gap: 0.35rem 1rem;
            margin-top: 0.55rem;
            padding: 0.4rem 0.6rem;
            border: 1px solid #e2e8f0;
            border-radius: 0.55rem;
            color: #64748b;
            font-size: 0.58rem;
        }

        @media (max-width: 991.98px) {
            .risk-matrix-legend {
                grid-template-columns: repeat(4, minmax(0, 1fr));
            }

            .risk-matrix-insights {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media (max-width: 575.98px) {
            .risk-matrix-card { padding: 0.5rem; }
            .risk-matrix-header { align-items: flex-start; }
            .risk-matrix-caption { flex-direction: column; font-size: 0.58rem; }
            .risk-matrix-legend { grid-template-columns: repeat(2, minmax(0, 1fr)); }
            .risk-matrix-insights { grid-template-columns: 1fr; }
            .risk-matrix-footer { gap: 0.25rem 0.6rem; }
            .risk-project-identity { align-items: flex-start; }
            .risk-project-meta { gap: 0.2rem; }
            .risk-project-chip { font-size: 0.55rem; }
            .risk-project-counter { min-height: 3.5rem; }
            .risk-group-row > td { padding: 0.4rem !important; }
        }

        .risk-score-high {
            color: #fff;
            background-color: #e74c3c;
        }

        .risk-score-medium {
            color: #fff;
            background-color: #f56511;
        }

        .risk-score-low {
            color: #fff;
            background-color: #198754;
        }

        .risk-detail-row > td {
            padding: 0 !important;
            background: #f8fafc;
        }

        .risk-detail-panel {
            border-left: 0.25rem solid #0d6efd;
        }

        .risk-action-table {
            min-width: 1500px;
        }

        .risk-action-table td {
            max-width: 20rem;
        }

        .risk-action-table .progress {
            min-width: 5.5rem;
            height: 0.5rem;
        }

        .risk-mini-progress {
            width: 5.5rem;
            height: 0.45rem;
        }

        .risk-column-menu {
            min-width: 15rem;
            max-height: 65vh;
            overflow-y: auto;
        }

        .risk-selected-row > td {
            --bs-table-bg: #e8f1ff;
            --bs-table-accent-bg: #e8f1ff;
        }

        .risk-register-app {
            color: #1e293b;
            font-size: 0.95rem;
            line-height: 1.4;
        }

        .risk-page-title {
            margin: 0 0 0.1rem;
            color: #0f172a;
            font-size: 1.35rem;
            font-weight: 750;
            letter-spacing: -0.02em;
        }

        .risk-register-app > header {
            gap: 0.65rem !important;
            margin-bottom: 0.8rem !important;
        }

        .risk-register-app > header p {
            font-size: 0.9rem;
        }

        .risk-register-app .btn {
            font-size: 0.875rem;
            font-weight: 600;
        }

        .risk-register-app .btn-sm {
            font-size: 0.8rem;
        }

        .risk-matrix-card {
            margin-bottom: 0.85rem !important;
            padding: 0.6rem;
            border-radius: 0.7rem;
        }

        .risk-matrix-header {
            padding-bottom: 0.45rem;
        }

        .risk-matrix-header h2 {
            font-size: 1.1rem !important;
            font-weight: 700;
        }

        .risk-matrix-header p {
            font-size: 0.8rem !important;
        }

        .risk-matrix-legend {
            gap: 0.35rem;
            margin: 0.45rem 0;
            padding: 0.4rem;
        }

        .risk-matrix-legend b {
            font-size: 0.82rem;
        }

        .risk-matrix-legend small,
        .risk-matrix-caption {
            font-size: 0.72rem;
        }

        .risk-matrix-swatch {
            width: 1.15rem;
            height: 1.15rem;
        }

        .risk-matrix th,
        .risk-matrix td,
        .risk-matrix-cell {
            height: 2.15rem;
        }

        .risk-matrix-cell {
            font-size: 0.82rem;
        }

        .risk-matrix-cell > small {
            font-size: 0.62rem;
        }

        .risk-matrix-zones th,
        .risk-matrix-impact-axis th {
            font-size: 0.75rem;
        }

        .risk-matrix-zones small,
        .risk-matrix-probability small {
            font-size: 0.66rem;
        }

        .risk-matrix-probability b {
            font-size: 0.85rem;
        }

        .risk-matrix-insights {
            gap: 0.4rem;
            margin-top: 0.45rem;
        }

        .risk-matrix-insight {
            min-height: 4rem;
            padding: 0.45rem 0.55rem;
        }

        .risk-matrix-insight h3 {
            margin-bottom: 0.2rem;
            font-size: 0.88rem;
        }

        .risk-matrix-insight p,
        .risk-matrix-insight ul,
        .risk-matrix-distribution-labels {
            font-size: 0.72rem;
        }

        .risk-matrix-footer {
            gap: 0.25rem 0.75rem;
            margin-top: 0.4rem;
            padding: 0.3rem 0.5rem;
            font-size: 0.7rem;
        }

        .risk-register-app > .card {
            overflow: hidden;
            border: 1px solid #dfe6ee;
            border-radius: 0.7rem;
            box-shadow: 0 0.2rem 0.65rem rgba(15, 23, 42, 0.06) !important;
        }

        .risk-register-app > .card .card-header {
            padding: 0.55rem 0.7rem;
            font-size: 0.88rem;
        }

        #riskGroupField {
            min-width: 10rem;
        }

        .risk-group-dropzone {
            min-height: 1.85rem;
            padding: 0.15rem 0.35rem;
        }

        .risk-group-dropzone .badge {
            padding: 0.35rem 0.55rem;
            font-size: 0.76rem;
        }

        .risk-search,
        .risk-status-filter {
            min-height: 2.2rem;
            font-size: 0.88rem !important;
        }

        .risk-table {
            font-size: 0.875rem;
        }

        .risk-table thead th {
            padding: 0.5rem 0.55rem;
            background: #f1f5f9;
            color: #334155;
            font-size: 0.8rem;
            font-weight: 700;
        }

        .risk-filter-row th {
            padding: 0.3rem !important;
        }

        .risk-filter-row .form-control {
            min-width: 4.5rem;
            min-height: 2rem;
            font-size: 0.78rem;
        }

        .risk-table tbody td {
            padding: 0.5rem 0.55rem;
            font-size: 0.875rem;
            line-height: 1.35;
        }

        .risk-table .badge,
        .risk-project-chip {
            font-size: 0.72rem;
        }

        .risk-group-row > td {
            padding: 0.35rem 0.5rem !important;
        }

        .risk-project-overview {
            border-radius: 0.5rem;
            box-shadow: 0 0.1rem 0.35rem rgba(15, 23, 42, 0.05);
        }

        .risk-project-identity {
            gap: 0.45rem;
            padding: 0.45rem 0.6rem;
        }

        .risk-group-title {
            font-size: 1.05rem;
        }

        .risk-project-chip {
            padding: 0.15rem 0.45rem;
            font-size: 0.68rem;
        }

        .risk-project-counter > span,
        .risk-project-index > span,
        .risk-project-score > span {
            font-size: 0.66rem;
        }

        .risk-project-counter > strong {
            font-size: 1.25rem;
        }

        .risk-project-index > b {
            font-size: 0.82rem;
        }

        .risk-project-score strong {
            font-size: 0.88rem;
        }

        .risk-detail-panel {
            padding: 0.8rem !important;
            background: #f8fafc;
        }

        .risk-detail-panel h3 {
            font-size: 1rem !important;
            font-weight: 700;
        }

        .risk-action-table {
            font-size: 0.84rem;
        }

        .risk-action-table th {
            padding: 0.5rem;
            font-size: 0.78rem;
            white-space: nowrap;
        }

        .risk-action-table td {
            padding: 0.45rem;
            font-size: 0.84rem;
        }

        .risk-register-app .card-footer {
            padding: 0.5rem 0.7rem;
            font-size: 0.82rem;
        }

        .risk-register-app .pagination .page-link {
            padding: 0.3rem 0.6rem;
            font-size: 0.82rem;
        }

        .risk-register-app .modal-title {
            font-size: 1.15rem !important;
            font-weight: 700;
        }

        .risk-register-app .modal-body {
            padding: 1rem;
        }

        .risk-register-app .form-label {
            margin-bottom: 0.3rem;
            font-size: 0.9rem;
            font-weight: 600;
        }

        .risk-register-app .form-control {
            font-size: 0.9rem;
        }

        @media (max-width: 767.98px) {
            .risk-matrix-legend {
                grid-template-columns: repeat(4, minmax(0, 1fr));
            }

            .risk-project-overview {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }

            .risk-matrix-card {
                padding: 0.45rem;
            }
        }

        @media (max-width: 575.98px) {
            .risk-page-title {
                font-size: 1.2rem;
            }

            .risk-matrix-legend {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }

            .risk-project-chip {
                font-size: 0.65rem;
            }

            .risk-register-app > .card .card-header {
                padding: 0.45rem;
            }
        }

        .risk-register-app {
            --risk-ink: #172554;
            --risk-muted: #64748b;
            --risk-line: #dce5f0;
            --risk-surface: #fff;
            --risk-blue: #3157d5;
            --risk-shadow: 0 0.65rem 2rem rgba(26, 47, 86, 0.07);
            max-width: 1800px;
            color: #24324a;
            background:
                radial-gradient(ellipse at 2% 0%, rgba(80, 120, 255, 0.08), transparent 34rem),
                radial-gradient(ellipse at 98% 20%, rgba(36, 190, 160, 0.06), transparent 28rem);
        }

        .risk-register-app > header {
            position: relative;
            overflow: hidden;
            min-height: 4.25rem;
            padding: 0.85rem 1rem;
            border: 1px solid rgba(220, 229, 240, 0.9);
            border-radius: 0.9rem;
            background: linear-gradient(110deg, #fff 0%, #f7faff 65%, #f1f8ff 100%);
            box-shadow: var(--risk-shadow);
        }

        .risk-register-app > header::before {
            position: absolute;
            top: 0;
            bottom: 0;
            left: 0;
            width: 0.22rem;
            background: linear-gradient(180deg, #5375ed, #22b99a);
            content: "";
        }

        .risk-page-title {
            color: var(--risk-ink);
            font-size: clamp(1.35rem, 2vw, 1.65rem);
            font-weight: 750;
            letter-spacing: -0.035em;
        }

        .risk-register-app > header p {
            color: var(--risk-muted) !important;
            font-size: 0.9rem !important;
        }

        .risk-register-app .btn {
            min-height: 2.35rem;
            border-radius: 0.6rem;
            font-weight: 650;
            transition: transform 0.16s ease, box-shadow 0.16s ease, background-color 0.16s ease;
        }

        .risk-register-app .btn:not(:disabled):hover {
            transform: translateY(-1px);
            box-shadow: 0 0.35rem 0.8rem rgba(23, 37, 84, 0.12);
        }

        .risk-register-app .btn-primary {
            border-color: #3157d5;
            background: linear-gradient(135deg, #4168e8, #3157d5);
            box-shadow: 0 0.25rem 0.65rem rgba(49, 87, 213, 0.2);
        }

        .risk-register-app .btn-outline-secondary,
        .risk-register-app .btn-outline-danger {
            background: rgba(255, 255, 255, 0.8);
        }

        .risk-register-app :focus-visible {
            outline: 3px solid rgba(49, 87, 213, 0.42);
            outline-offset: 2px;
        }

        .risk-matrix-card {
            padding: 0.8rem;
            border: 1px solid var(--risk-line);
            border-radius: 0.9rem;
            background: rgba(255, 255, 255, 0.96);
            box-shadow: var(--risk-shadow);
        }

        .risk-matrix-header {
            border-color: #e8edf5;
        }

        .risk-matrix-icon {
            border-radius: 0.72rem;
            background: linear-gradient(145deg, #6678f4, #4357d4);
            box-shadow: 0 0.35rem 0.75rem rgba(75, 96, 220, 0.22);
        }

        .risk-matrix-header h2 {
            color: var(--risk-ink);
            letter-spacing: -0.02em;
        }

        .risk-matrix-caption span {
            border-color: #e3eaf3;
            color: #52627a;
            background: #f8faff;
        }

        .risk-matrix-legend {
            border-color: #e5ebf3;
            background: linear-gradient(180deg, #fff, #fbfcff);
        }

        .risk-matrix-swatch {
            box-shadow: inset 0 0 0 1px rgba(17, 24, 39, 0.06);
        }

        .risk-matrix-scroll {
            border-color: #dfe7f1;
            background: #e5ebf3;
        }

        .risk-matrix {
            border-spacing: 2px;
            background: #e5ebf3;
        }

        .risk-matrix th,
        .risk-matrix td {
            background-clip: padding-box;
        }

        .risk-matrix-cell {
            border-radius: 0.18rem;
            cursor: pointer;
            font-variant-numeric: tabular-nums;
        }

        .risk-matrix-cell.is-selected {
            outline-color: #1d4ed8;
            box-shadow: inset 0 0 0 1px #fff;
        }

        .risk-matrix-insight {
            border-color: #e1e8f0;
            border-radius: 0.7rem;
            background: linear-gradient(145deg, #fff, #fbfcfe);
            box-shadow: 0 0.15rem 0.5rem rgba(23, 37, 84, 0.035);
        }

        .risk-matrix-critical-insight {
            border-color: #fee0df;
            border-left-color: #ef4444;
            background: linear-gradient(120deg, #fff5f4, #fff);
        }

        .risk-matrix-opportunity-insight {
            border-color: #d1fae5;
            border-left-color: #10b981;
            background: linear-gradient(120deg, #effdf6, #fff);
        }

        .risk-matrix-insight h3 {
            font-size: 0.92rem;
            letter-spacing: -0.01em;
        }

        .risk-matrix-footer {
            border-color: #e5ebf3;
            background: #fafcff;
        }

        .risk-register-app > .card {
            border-color: var(--risk-line);
            border-radius: 0.9rem;
            background: var(--risk-surface);
            box-shadow: var(--risk-shadow) !important;
        }

        .risk-register-app > .card .card-header.bg-dark {
            border: 0;
            background: linear-gradient(110deg, #202f49, #2d4363) !important;
        }

        .risk-register-app > .card .card-header.bg-white {
            border-bottom-color: #e9eef5;
            background: #fbfcff !important;
        }

        .risk-register-app > .card .card-header.bg-dark .fw-semibold {
            color: #eef4ff;
            font-size: 0.88rem;
            letter-spacing: 0.015em;
        }

        .risk-register-app .form-select,
        .risk-register-app .form-control {
            border-color: #d7e0eb;
            border-radius: 0.55rem;
            background-color: #fff;
            color: #26364f;
            box-shadow: 0 1px 2px rgba(23, 37, 84, 0.025);
        }

        .risk-register-app .form-select:focus,
        .risk-register-app .form-control:focus {
            border-color: #7e9af2;
            box-shadow: 0 0 0 0.2rem rgba(65, 104, 232, 0.13);
        }

        .risk-register-app .form-control::placeholder {
            color: #8a97aa;
        }

        .risk-group-dropzone {
            border-color: rgba(211, 225, 255, 0.55);
            background: rgba(255, 255, 255, 0.035);
        }

        .risk-group-dropzone.drag-over {
            border-color: #a9c1ff;
            background: rgba(107, 145, 255, 0.15);
        }

        .risk-group-dropzone .badge {
            border: 1px solid rgba(255, 255, 255, 0.15);
            background: #4268d8 !important;
        }

        .risk-column-menu {
            border: 1px solid #e1e8f0;
            border-radius: 0.75rem;
            box-shadow: 0 0.75rem 2rem rgba(23, 37, 84, 0.16);
        }

        .risk-column-menu .dropdown-item {
            border-radius: 0.4rem;
            font-size: 0.86rem;
        }

        .risk-column-menu .dropdown-item:hover {
            background: #f0f5ff;
        }

        .risk-table {
            --bs-table-striped-bg: #f8faff;
            --bs-table-hover-bg: #f0f5ff;
            border-collapse: separate;
            border-spacing: 0;
        }

        .risk-table thead th {
            border-bottom: 1px solid #dfe7f1;
            background: #f2f6fb;
            color: #475872;
            font-size: 0.83rem;
            letter-spacing: 0.015em;
        }

        .risk-table thead th[data-sort]:hover {
            color: #3157d5;
            background: #eaf0ff;
        }

        .risk-table thead th[aria-sort="ascending"],
        .risk-table thead th[aria-sort="descending"] {
            color: #244bc0;
            background: #e9efff;
        }

        .risk-filter-row th {
            background: #f7f9fd;
        }

        .risk-filter-row .form-control {
            min-width: 4rem;
            border-radius: 0.4rem;
        }

        .risk-table tbody tr:not(.risk-group-row):not(.risk-detail-row) > td {
            border-bottom-color: #edf1f6;
            color: #33435b;
        }

        .risk-table tbody tr:not(.risk-group-row):not(.risk-detail-row) {
            transition: background-color 0.14s ease;
        }

        .risk-table tbody tr:not(.risk-group-row):not(.risk-detail-row):hover > td {
            --bs-table-bg: #f1f5ff;
        }

        .risk-table .risk-description-column,
        .risk-table td[data-field="Risk_Name_and_Description"] {
            color: #7f3440;
        }

        .risk-table .badge {
            padding: 0.34em 0.62em;
            border-radius: 999px;
            font-weight: 700;
            letter-spacing: 0.01em;
        }

        .risk-score-high,
        .risk-score-medium,
        .risk-score-low {
            min-width: 2.7rem;
            display: inline-flex;
            justify-content: center;
            box-shadow: inset 0 0 0 1px rgba(255, 255, 255, 0.15);
        }

        .risk-group-row > td {
            border-bottom: 1px solid #e5ebf3 !important;
            background: linear-gradient(110deg, #f3f6fc, #f8faff) !important;
        }

        .risk-group-toggle {
            border-color: #d8e2f0;
            color: #3157d5;
            box-shadow: 0 0.2rem 0.55rem rgba(23, 37, 84, 0.1);
        }

        .risk-group-toggle:hover {
            border-color: #b9c9ed;
            background: #edf2ff;
        }

        .risk-project-overview {
            border-color: #d9e3ef;
            box-shadow: 0 0.2rem 0.65rem rgba(25, 45, 80, 0.07);
        }

        .risk-project-identity {
            background: linear-gradient(125deg, #263a50, #344c65);
        }

        .risk-project-chip {
            border-color: rgba(255, 255, 255, 0.2);
            background: rgba(255, 255, 255, 0.1);
        }

        .risk-project-counter {
            background: linear-gradient(180deg, #fff, #fbfcfe);
        }

        .risk-project-counter-track {
            height: 0.28rem;
            background: #e8edf4;
        }

        .risk-project-score-panel {
            background: linear-gradient(145deg, #fafcff, #f5f8fc);
        }

        .risk-detail-row > td {
            border-bottom: 1px solid #dfe7f1;
            background: #f4f7fc !important;
        }

        .risk-detail-panel {
            border-left: 0.22rem solid #5878e6;
            border-radius: 0 0 0.65rem 0.65rem;
            background: linear-gradient(145deg, #f7f9fd, #fff);
        }

        .risk-action-table {
            border-color: #dfe7f1;
            border-radius: 0.65rem;
            overflow: hidden;
            background: #fff;
        }

        .risk-action-table thead th {
            border-bottom-color: #dfe7f1;
            background: #edf2f9;
            color: #45566e;
        }

        .risk-action-table tbody tr:hover > td {
            background: #f5f8ff;
        }

        .risk-action-table .btn-sm {
            min-height: 2rem;
            border-radius: 0.45rem;
        }

        .risk-register-app .card-footer {
            border-top-color: #e8edf4;
            background: #fbfcff !important;
            color: #64748b;
        }

        .risk-register-app .pagination {
            gap: 0.2rem;
        }

        .risk-register-app .pagination .page-link {
            border-color: #dce5f0;
            border-radius: 0.45rem !important;
            color: #3e567d;
            background: #fff;
        }

        .risk-register-app .pagination .page-link:hover {
            border-color: #bdccef;
            color: #244bc0;
            background: #edf2ff;
        }

        .risk-load-error,
        #riskLoadError {
            border: 1px solid #fecaca;
            border-radius: 0.7rem;
            box-shadow: 0 0.25rem 0.8rem rgba(185, 28, 28, 0.06);
        }

        .risk-register-app .modal-content {
            overflow: hidden;
            border: 1px solid rgba(220, 229, 240, 0.9);
            border-radius: 1rem;
            box-shadow: 0 1.25rem 4rem rgba(15, 23, 42, 0.22);
        }

        .risk-register-app .modal-header {
            border-bottom-color: #e7edf5;
            background: linear-gradient(110deg, #f7f9ff, #fff);
        }

        .risk-register-app .modal-footer {
            border-top-color: #e7edf5;
            background: #fafbfe;
        }

        .risk-register-app .modal-body {
            background: #fff;
        }

        .risk-register-app .form-label {
            color: #42536b;
        }

        @media (max-width: 767.98px) {
            .risk-register-app {
                padding-right: 0.65rem;
                padding-left: 0.65rem;
            }

            .risk-register-app > header {
                align-items: flex-start !important;
                padding: 0.75rem;
            }

            .risk-register-app > header > div:last-child {
                width: 100%;
            }

            .risk-register-app > header > div:last-child .btn {
                flex: 1 1 auto;
            }

            .risk-matrix-card {
                padding: 0.55rem;
            }

            .risk-register-app > .card .card-header {
                gap: 0.45rem !important;
            }

            .risk-group-dropzone {
                flex: 1 1 100%;
                order: 3;
            }
        }

        @media (max-width: 575.98px) {
            .risk-page-title {
                font-size: 1.3rem;
            }

            .risk-matrix-header {
                gap: 0.4rem;
            }

            .risk-matrix-caption span {
                padding: 0.2rem 0.4rem;
            }

            .risk-matrix-legend b {
                font-size: 0.8rem;
            }

            .risk-project-identity {
                padding: 0.55rem;
            }

            .risk-project-score-panel {
                gap: 0.25rem;
                padding: 0.35rem;
            }

            .risk-register-app > .card .card-header.bg-dark > .d-flex {
                flex-wrap: wrap;
            }

            #riskGroupField {
                min-width: 0;
                width: 8.5rem;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            .risk-register-app *,
            .risk-register-app *::before,
            .risk-register-app *::after {
                scroll-behavior: auto !important;
                animation-duration: 0.01ms !important;
                animation-iteration-count: 1 !important;
                transition-duration: 0.01ms !important;
            }
        }

        .risk-register-app .table-responsive {
            width: 100%;
            max-width: 100%;
            min-width: 0;
            overflow-x: auto;
            overflow-y: hidden;
            scrollbar-color: #94a3b8 #e2e8f0;
            scrollbar-width: thin;
            -webkit-overflow-scrolling: touch;
        }

        .risk-register-app .table-responsive::-webkit-scrollbar {
            height: 10px;
        }

        .risk-register-app .table-responsive::-webkit-scrollbar-track {
            border-radius: 999px;
            background: #e2e8f0;
        }

        .risk-register-app .table-responsive::-webkit-scrollbar-thumb {
            border: 2px solid #e2e8f0;
            border-radius: 999px;
            background: #94a3b8;
        }

        .risk-register-app .table-responsive::-webkit-scrollbar-thumb:hover {
            background: #64748b;
        }

        .risk-register-app > .card,
        .risk-register-app .risk-detail-panel {
            min-width: 0;
        }

        .risk-register-app .risk-action-table-scroll {
            width: 100%;
            max-width: 100%;
            min-width: 0;
        }

        .risk-table,
        .risk-action-table {
            width: max-content;
            min-width: 100%;
            table-layout: fixed;
        }

        .risk-table {
            min-width: 1180px;
        }

        .risk-action-table {
            min-width: 2500px;
        }

        .risk-group-row > td > .d-flex {
            width: 100%;
            min-width: 0;
        }

        .risk-group-row > td > .d-flex > .flex-grow-1 {
            min-width: 0;
            flex: 1 1 0%;
        }

        .risk-group-row .risk-project-overview {
            width: 100%;
        }

        @supports (width: 1cqi) {
            .risk-register-app .table-responsive {
                container-type: inline-size;
            }

            .risk-group-row .risk-project-overview {
                max-width: 100cqi;
            }
        }

        .risk-register-app {
            box-sizing: border-box;
            width: 100%;
            max-width: 100%;
            min-width: 0;
        }

        .risk-table .risk-resizable-header,
        .risk-action-table .risk-resizable-header {
            position: sticky;
            overflow: visible;
        }

        .risk-column-resizer {
            position: absolute;
            z-index: 4;
            top: 15%;
            right: -0.28rem;
            width: 0.62rem;
            height: 70%;
            padding: 0;
            border: 0;
            background: transparent;
            cursor: col-resize;
            touch-action: none;
        }

        .risk-column-resizer::after {
            position: absolute;
            top: 20%;
            left: 50%;
            width: 2px;
            height: 60%;
            border-radius: 2px;
            background: #b7c4d6;
            content: "";
            transform: translateX(-50%);
            transition: background-color 0.15s ease, width 0.15s ease;
        }

        .risk-resizable-header:hover .risk-column-resizer::after,
        .risk-column-resizer:hover::after,
        .risk-column-resizer:focus-visible::after,
        .is-resizing .risk-column-resizer::after {
            width: 3px;
            background: #4168e8;
        }

        .risk-column-resizer:focus-visible {
            outline: 2px solid rgba(65, 104, 232, 0.55);
            outline-offset: -2px;
        }

        .risk-table.is-resizing,
        .risk-action-table.is-resizing {
            cursor: col-resize;
        }

        .risk-action-table th:last-child,
        .risk-action-table td:last-child {
            min-width: 250px;
            white-space: nowrap;
        }

        .risk-table th[data-field="Id"],
        .risk-table td[data-field="Id"],
        .risk-action-table th[data-resize-key="Id"],
        .risk-action-table td[data-field="Id"] {
            white-space: nowrap;
        }

        .risk-action-table td:last-child .btn {
            min-width: 5.2rem;
            margin: 0.08rem;
        }

        .risk-matrix-card {
            padding: 0.55rem;
        }

        .risk-matrix-header {
            padding-bottom: 0.4rem;
        }

        .risk-matrix-icon {
            width: 1.85rem;
            height: 1.85rem;
            flex: 0 0 auto;
            font-size: 0.95rem;
        }

        .risk-matrix-layout {
            display: grid;
            grid-template-columns: minmax(0, 1fr) minmax(15rem, 0.72fr);
            align-items: start;
            gap: 0.55rem;
            padding-top: 0.5rem;
        }

        .risk-matrix-main {
            min-width: 0;
        }

        .risk-matrix-legend {
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 0.25rem 0.4rem;
            margin: 0 0 0.4rem;
            padding: 0.35rem;
        }

        .risk-matrix-legend > span {
            grid-template-columns: 1rem minmax(0, 1fr);
            column-gap: 0.25rem;
        }

        .risk-matrix-swatch {
            width: 0.9rem;
            height: 0.9rem;
            border-radius: 0.25rem;
        }

        .risk-matrix-legend b {
            font-size: 0.7rem;
            line-height: 1.1;
        }

        .risk-matrix-legend small {
            font-size: 0.58rem;
            line-height: 1.1;
        }

        .risk-matrix {
            min-width: 680px;
        }

        .risk-matrix th,
        .risk-matrix td,
        .risk-matrix-cell {
            height: 1.75rem;
        }

        .risk-matrix-probability b {
            font-size: 0.72rem;
        }

        .risk-matrix-probability small {
            font-size: 0.48rem;
        }

        .risk-matrix-cell {
            font-size: 0.72rem;
        }

        .risk-matrix-insights {
            grid-template-columns: minmax(0, 1fr);
            gap: 0.35rem;
            min-width: 0;
            margin: 0;
        }

        .risk-matrix-insight {
            min-height: 0;
            padding: 0.4rem 0.5rem;
            border-radius: 0.55rem;
        }

        .risk-matrix-insight h3 {
            margin-bottom: 0.15rem;
            font-size: 0.78rem;
        }

        .risk-matrix-insight p,
        .risk-matrix-insight ul,
        .risk-matrix-distribution-labels {
            font-size: 0.66rem;
            line-height: 1.35;
        }

        .risk-matrix-distribution-labels {
            margin-bottom: 0.3rem;
        }

        .risk-matrix-footer {
            gap: 0.2rem 0.55rem;
            margin-top: 0.35rem;
            padding: 0.25rem 0.4rem;
            font-size: 0.58rem;
        }

        @media (max-width: 1099.98px) {
            .risk-matrix-layout {
                grid-template-columns: minmax(0, 1fr);
            }

            .risk-matrix-insights {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media (max-width: 575.98px) {
            .risk-matrix-layout {
                gap: 0.45rem;
            }

            .risk-matrix-insights {
                grid-template-columns: minmax(0, 1fr);
            }
        }
    </style>

    <script src="<%= ResolveUrl("~/Scripts/dpm_risk_register_crud.js") %>"></script>

</asp:Content>
