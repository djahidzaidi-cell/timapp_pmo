<%@ Page Title="DPM Procurement Register" Language="C#" MasterPageFile="~/pmo_master_.Master" AutoEventWireup="true" ResponseEncoding="utf-8" %>

<asp:Content ID="DopProcurementContent" ContentPlaceHolderID="MainContent" runat="server">
    <main id="dopProcurementApp" class="container-fluid py-3 dop-procurement"
        data-handler-url="<%= ResolveUrl("~/dpm_dop_procurement_register.ashx") %>">
        <header class="dop-page-header">
            <div>
                <span class="dop-eyebrow">PROJECT CONTROLS · DPM / DOP 2026</span>
                <h1>Procurement &amp; Contracts Register</h1>
                <p>Manage purchase orders, contracts, amendments and conventions from the 2026 workbook.</p>
            </div>
            <div class="d-flex flex-wrap gap-2">
                <button type="button" class="btn btn-outline-primary" id="refreshProcurementButton">
                    <i class="bi bi-arrow-clockwise" aria-hidden="true"></i> Refresh
                </button>
                <button type="button" class="btn btn-primary" id="addProcurementButton">
                    <i class="bi bi-plus-lg" aria-hidden="true"></i> Add record
                </button>
            </div>
        </header>

        <section class="dop-dash" aria-label="Procurement register dashboard">
            <article class="dk dk-records">
                <header class="dk-head"><i class="bi bi-collection" aria-hidden="true"></i><h2>Register</h2><small id="procurementTypeShare"></small></header>
                <div class="dk-main"><strong class="dk-big" id="procurementTotalCount">—</strong><span class="dk-unit">records</span></div>
                <div class="dash-split" role="img" aria-label="Share of purchase orders versus contracts"><span class="dash-split-po" id="dashSplitPO"></span><span class="dash-split-ct" id="dashSplitCT"></span></div>
                <div class="dk-legend">
                    <span class="lg-po"><i></i>Purchase orders <strong id="procurementOrderCount">—</strong> <em id="procurementOrderShare"></em></span>
                    <span class="lg-ct"><i></i>Contracts <strong id="procurementContractCount">—</strong> <em id="procurementContractShare"></em></span>
                </div>
            </article>

            <article class="dk dk-actions" id="dashActionsCard">
                <header class="dk-head"><i class="bi bi-check2-square" aria-hidden="true"></i><h2>Action plans</h2></header>
                <div class="dk-actions-body">
                    <div class="dash-ring" id="dashActionRing" style="--pct:0" role="img" aria-label="Weighted action progress">
                        <div class="dash-ring-center"><strong id="procurementWeightedActionProgress">—</strong></div>
                    </div>
                    <ul class="dk-stats">
                        <li><span>Total</span><strong id="procurementActionCount">—</strong></li>
                        <li class="st-done"><span>Done</span><strong id="procurementCompletedActionCount">—</strong></li>
                        <li class="st-overdue"><span>Overdue</span><strong id="procurementOverdueActionCount">—</strong></li>
                    </ul>
                </div>
                <div class="dash-segbar" role="img" aria-label="Completed, overdue and other actions"><span class="seg-done" id="dashSegDone"></span><span class="seg-overdue" id="dashSegOverdue"></span></div>
                <small class="dk-foot"><span id="procurementActionRecordCount">—</span> · <span id="procurementCompletedActionShare">—</span></small>
            </article>

            <article class="dk dk-quality">
                <header class="dk-head"><i class="bi bi-shield-check" aria-hidden="true"></i><h2>Data completeness</h2><span class="dash-score" id="dashQualityScore">—</span></header>
                <ul class="dash-meters">
                    <li title="Records without a reference"><span>Reference</span><div class="meter-track"><span id="dashMeterRef"></span></div><strong id="procurementMissingReferenceCount">—</strong></li>
                    <li title="Records without a supplier"><span>Supplier</span><div class="meter-track"><span id="dashMeterSup"></span></div><strong id="procurementMissingSupplierCount">—</strong></li>
                    <li title="Records without a subject"><span>Subject</span><div class="meter-track"><span id="dashMeterObj"></span></div><strong id="procurementMissingObjectCount">—</strong></li>
                </ul>
                <small class="dk-foot">Bar = share filled · number = records missing</small>
            </article>

            <article class="dk dk-entities">
                <header class="dk-head"><i class="bi bi-diagram-3" aria-hidden="true"></i><h2>Coverage</h2></header>
                <div class="dk-chips">
                    <div class="chip-projects"><i class="bi bi-diagram-3" aria-hidden="true"></i><strong id="procurementProjectCount">—</strong><span>Projects</span></div>
                    <div class="chip-suppliers"><i class="bi bi-shop" aria-hidden="true"></i><strong id="procurementSupplierCount">—</strong><span>Suppliers</span></div>
                    <div class="chip-managers"><i class="bi bi-person-badge" aria-hidden="true"></i><strong id="procurementManagerCount">—</strong><span>Managers</span></div>
                    <div class="chip-currencies"><i class="bi bi-currency-exchange" aria-hidden="true"></i><strong id="procurementCurrencyCount">—</strong><span>Currencies</span></div>
                </div>
            </article>

            <details class="dk dk-financial" open>
                <summary class="dk-head"><i class="bi bi-cash-stack" aria-hidden="true"></i><h2>Financial summary</h2><span class="dash-note">M = million · Md = milliard · HTVA/TTC = DZD · no cross-currency sum</span><i class="bi bi-chevron-down dk-caret" aria-hidden="true"></i></summary>
                <div class="fin-row">
                    <div class="fin-tile fin-po"><span><i class="bi bi-receipt" aria-hidden="true"></i> PO amount</span><strong id="procurementOrderValue">—</strong><small>—</small></div>
                    <div class="fin-tile fin-ct"><span><i class="bi bi-file-earmark-text" aria-hidden="true"></i> Contract amount</span><strong id="procurementContractAmount">—</strong><small>—</small></div>
                    <div class="fin-tile fin-before"><span><i class="bi bi-arrow-up-right" aria-hidden="true"></i> Before discount</span><strong id="procurementContractBefore">—</strong><small>—</small></div>
                    <div class="fin-tile fin-after"><span><i class="bi bi-arrow-down-right" aria-hidden="true"></i> After discount</span><strong id="procurementContractAfter">—</strong><small>—</small></div>
                    <div class="fin-tile fin-savings"><span><i class="bi bi-piggy-bank" aria-hidden="true"></i> Est. savings</span><strong id="procurementContractSavings">—</strong><small>—</small></div>
                    <div class="fin-tile fin-mini">
                        <div><span>Discounts</span><strong id="procurementDiscountCount">—</strong></div>
                        <div><span>Unique offers</span><strong id="procurementUniqueOfferCount">—</strong></div>
                    </div>
                </div>
                <section class="fx-rate-panel" aria-label="Live exchange rates">
                    <div class="fx-rate-heading">
                        <div>
                            <span class="fx-live-indicator" aria-hidden="true"></span>
                            <strong>Live exchange rates</strong>
                            <small>1 unit of foreign currency in DZD · Frankfurter reference rate</small>
                        </div>
                        <div class="fx-rate-tools">
                            <span id="fxRatesUpdated" aria-live="polite">Waiting for rates…</span>
                            <button class="btn btn-sm btn-outline-light" id="refreshFxRates" type="button">
                                <i class="bi bi-arrow-clockwise" aria-hidden="true"></i> Refresh rates
                            </button>
                        </div>
                    </div>
                    <div class="fx-rate-list" id="fxRateList" aria-live="polite">
                        <span class="fx-rate-placeholder">Exchange rates will appear when currency data is available.</span>
                    </div>
                    <section class="fx-trend" aria-label="Thirty-day exchange-rate trend">
                        <div class="fx-trend-heading">
                            <div>
                                <strong>30-day daily trends</strong>
                                <small>Frankfurter reference rates · DZD per unit</small>
                            </div>
                            <span id="fxTrendStatus" aria-live="polite">Waiting for rate history…</span>
                        </div>
                        <div class="fx-trend-grid" id="fxTrendGrid" aria-live="polite" aria-busy="false">
                            <span class="fx-rate-placeholder">Daily rate history will appear when currency data is available.</span>
                        </div>
                    </section>
                </section>
            </details>
            <details class="dk dk-amounts" open>
                <summary class="dk-head"><i class="bi bi-bar-chart-line" aria-hidden="true"></i><h2>Amount statistics</h2><span class="dash-note" id="amtCoverage">—</span><i class="bi bi-chevron-down dk-caret" aria-hidden="true"></i></summary>
                <div class="amt-toolbar">
                    <div class="amt-seg" role="group" aria-label="Register scope">
                        <button type="button" class="active" data-amt-scope="ALL">All</button>
                        <button type="button" data-amt-scope="PO">Purchase orders</button>
                        <button type="button" data-amt-scope="CT">Contracts</button>
                    </div>
                    <label class="visually-hidden" for="amtCurrency">Currency</label>
                    <select class="form-select form-select-sm" id="amtCurrency"></select>
                </div>
                <div class="amt-tiles">
                    <div class="amt-tile t-total"><span>Total</span><strong id="amtTotal">—</strong></div>
                    <div class="amt-tile"><span>Records</span><strong id="amtCount">—</strong></div>
                    <div class="amt-tile"><span>Average</span><strong id="amtAvg">—</strong></div>
                    <div class="amt-tile"><span>Median</span><strong id="amtMedian">—</strong></div>
                    <div class="amt-tile"><span>Smallest</span><strong id="amtMin">—</strong></div>
                    <div class="amt-tile"><span>Largest</span><strong id="amtMax">—</strong><small id="amtMaxRef"></small></div>
                </div>
                <div class="amt-split-wrap">
                    <div class="dash-split" role="img" aria-label="Purchase order versus contract share of the total amount"><span class="dash-split-po" id="amtSplitPO"></span><span class="dash-split-ct" id="amtSplitCT"></span></div>
                    <div class="dk-legend"><span class="lg-po"><i></i>Purchase orders <strong id="amtSplitPOText">—</strong></span><span class="lg-ct"><i></i>Contracts <strong id="amtSplitCTText">—</strong></span></div>
                </div>
                <div class="amt-ranks">
                    <section><h3><i class="bi bi-diagram-3" aria-hidden="true"></i> Top projects by amount</h3><ol id="amtTopProjects"></ol></section>
                    <section><h3><i class="bi bi-shop" aria-hidden="true"></i> Top suppliers by amount</h3><ol id="amtTopSuppliers"></ol></section>
                </div>
            </details>
        </section>

        <section class="card shadow-sm dop-register-card" aria-label="Procurement records">
            <div class="card-header dop-toolbar">
                <div class="nav nav-pills dop-register-tabs" role="tablist" aria-label="Register type">
                    <button class="nav-link active" id="purchaseOrdersTab" type="button" role="tab"
                        aria-selected="true" data-register-type="PO">
                        <i class="bi bi-receipt me-1" aria-hidden="true"></i> Purchase orders
                        <span class="badge text-bg-light ms-1" id="purchaseOrdersTabCount">0</span>
                    </button>
                    <button class="nav-link" id="contractsTab" type="button" role="tab"
                        aria-selected="false" data-register-type="CT">
                        <i class="bi bi-file-earmark-text me-1" aria-hidden="true"></i> Contracts &amp; agreements
                        <span class="badge text-bg-light ms-1" id="contractsTabCount">0</span>
                    </button>
                </div>
                <div class="dop-toolbar-tools">
                    <label class="input-group input-group-sm dop-search">
                        <span class="input-group-text"><i class="bi bi-search" aria-hidden="true"></i></span>
                        <span class="visually-hidden">Search records</span>
                        <input class="form-control" id="procurementSearch" type="search" placeholder="Search reference, supplier, project..." />
                    </label>
                    <select class="form-select form-select-sm" id="procurementProjectFilter" aria-label="Filter by project">
                        <option value="">All projects</option>
                    </select>
                    <span class="fw-semibold small">Group by</span>
                    <div class="d-flex gap-2 dop-group-controls">
                        <label class="visually-hidden" for="procurementGroupField">Field to group by</label>
                        <select class="form-select form-select-sm" id="procurementGroupField"></select>
                        <button class="btn btn-sm btn-outline-primary text-nowrap" id="addProcurementGroup" type="button">Add group</button>
                    </div>
                    <div id="procurementGroupChips" class="d-flex flex-wrap gap-2" aria-live="polite"></div>
                    <select class="form-select form-select-sm" id="procurementPageSize" aria-label="Records per page">
                        <option value="10">10 records</option>
                        <option value="25" selected>25 records</option>
                        <option value="50">50 records</option>
                    </select>
                </div>
            </div>
            <div class="alert alert-danger d-none m-3" id="procurementLoadError" role="alert"></div>
            <div class="table-responsive dop-table-wrap">
                <table class="table table-hover align-middle mb-0 dop-table">
                    <thead id="procurementTableHead" class="table-light"></thead>
                    <tbody id="procurementTableBody">
                        <tr><td class="text-center py-5 text-body-secondary"><div class="spinner-border text-primary" role="status"><span class="visually-hidden">Loading...</span></div> Loading records…</td></tr>
                    </tbody>
                </table>
            </div>
            <footer class="dop-table-footer">
                <span id="procurementResultCount" aria-live="polite"></span>
                <div class="dop-pagination">
                    <button class="btn btn-primary" id="expandProcurementGroups" type="button">Expand all</button>
                    <button class="btn btn-secondary" id="collapseProcurementGroups" type="button">Collapse all</button>
                    <button class="btn btn-outline-primary" id="previousProcurementPage" type="button">Previous</button>
                    <span id="procurementPageIndicator" class="mx-2">1 / 1</span>
                    <button class="btn btn-outline-primary" id="nextProcurementPage" type="button">Next</button>
                </div>
            </footer>
        </section>

        <div class="modal fade" id="procurementRecordModal" tabindex="-1" aria-labelledby="procurementModalTitle" aria-hidden="true">
            <div class="modal-dialog modal-xl modal-dialog-scrollable">
                <div class="modal-content">
                    <div class="modal-header">
                        <div>
                            <span class="dop-eyebrow">DPM / DOP 2026</span>
                            <h2 class="modal-title fs-5" id="procurementModalTitle">Add record</h2>
                        </div>
                        <button class="btn-close" type="button" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="alert alert-danger d-none" id="procurementFormError" role="alert"></div>
                        <input type="hidden" id="procurementRecordId" />
                        <input type="hidden" id="procurementRecordType" />
                        <div id="purchaseOrderFields" class="row g-3">
                            <div class="col-md-4"><label class="form-label" for="poReference">Purchase order number</label><input class="form-control" id="poReference" data-field="Reference" maxlength="500" /></div>
                            <div class="col-md-4"><label class="form-label" for="poOrderDate">Purchase order date</label><input class="form-control" id="poOrderDate" data-field="OrderDate" type="date" /></div>
                            <div class="col-md-4"><label class="form-label" for="poAwardMethod">Award method</label><input class="form-control" id="poAwardMethod" data-field="AwardMethod" maxlength="1000" /></div>
                            <div class="col-md-6"><label class="form-label" for="poSupplier">Supplier</label><input class="form-control" id="poSupplier" data-field="Supplier" maxlength="500" /></div>
                            <div class="col-md-6"><label class="form-label" for="poProject">Project <span class="text-danger">*</span></label><select class="form-select" id="poProject" data-field="Project" required><option value="">Loading projects…</option></select></div>
                            <div class="col-md-12"><label class="form-label" for="poObject">Purchase order subject</label><textarea class="form-control" id="poObject" data-field="Object" rows="3"></textarea></div>
                            <div class="col-md-3"><label class="form-label" for="poAmount">Amount (as recorded)</label><input class="form-control" id="poAmount" data-field="Amount" maxlength="250" /></div>
                            <div class="col-md-3"><label class="form-label" for="poDiscount">Discount / rebate</label><input class="form-control" id="poDiscount" data-field="Discount" maxlength="1000" /></div>
                            <div class="col-md-3"><label class="form-label" for="poCurrency">Currency</label><input class="form-control" id="poCurrency" data-field="Currency" maxlength="100" /></div>
                            <div class="col-md-3"><label class="form-label" for="poManager">Purchase order manager</label><input class="form-control" id="poManager" data-field="Manager" maxlength="256" /></div>
                            <div class="col-md-4"><label class="form-label" for="poSignatory">Signatory</label><input class="form-control" id="poSignatory" data-field="Signatory" maxlength="250" /></div>
                            <div class="col-md-4"><label class="form-label" for="poSignatureDate">Signature date</label><input class="form-control" id="poSignatureDate" data-field="SignatureDate" type="date" /></div>
                            <div class="col-md-12"><label class="form-label" for="poComments">Comment</label><textarea class="form-control" id="poComments" data-field="Comments" rows="3"></textarea></div>
                        </div>
                        <div id="contractFields" class="row g-3 d-none">
                            <div class="col-md-6"><label class="form-label" for="contractReference">Contract / amendment / convention reference</label><input class="form-control" id="contractReference" data-field="Reference" maxlength="500" /></div>
                            <div class="col-md-6"><label class="form-label" for="contractProject">Project <span class="text-danger">*</span></label><select class="form-select" id="contractProject" data-field="Project" required><option value="">Loading projects…</option></select></div>
                            <div class="col-md-12"><label class="form-label" for="contractObject">Contract subject</label><textarea class="form-control" id="contractObject" data-field="Object" rows="3"></textarea></div>
                            <div class="col-md-6"><label class="form-label" for="contractAwardMethod">Award method</label><input class="form-control" id="contractAwardMethod" data-field="AwardMethod" maxlength="1000" /></div>
                            <div class="col-md-3"><label class="form-label" for="contractDuration">Contract duration</label><input class="form-control" id="contractDuration" data-field="ContractDuration" maxlength="250" /></div>
                            <div class="col-md-3"><label class="form-label" for="contractDeadline">Execution deadline</label><input class="form-control" id="contractDeadline" data-field="ExecutionDeadline" maxlength="1000" /></div>
                            <div class="col-md-4"><label class="form-label" for="contractManager">Contract manager</label><input class="form-control" id="contractManager" data-field="Manager" maxlength="256" /></div>
                            <div class="col-md-4"><label class="form-label" for="contractAmountBefore">Amount before discount (as recorded)</label><input class="form-control" id="contractAmountBefore" data-field="AmountBeforeDiscount" maxlength="250" /></div>
                            <div class="col-md-4"><label class="form-label" for="contractDiscount">Discount / rebate</label><input class="form-control" id="contractDiscount" data-field="Discount" maxlength="1000" /></div>
                            <div class="col-md-4"><label class="form-label" for="contractAmountAfter">Amount after discount (as recorded)</label><input class="form-control" id="contractAmountAfter" data-field="AmountAfterDiscount" maxlength="250" /></div>
                            <div class="col-md-4"><label class="form-label" for="contractCurrency">Currency</label><input class="form-control" id="contractCurrency" data-field="Currency" maxlength="100" /></div>
                            <div class="col-md-4"><label class="form-label" for="contractSupplier">Supplier</label><input class="form-control" id="contractSupplier" data-field="Supplier" maxlength="500" /></div>
                            <div class="col-md-4"><label class="form-label" for="contractSignatory">Signatory</label><input class="form-control" id="contractSignatory" data-field="Signatory" maxlength="250" /></div>
                            <div class="col-md-4"><label class="form-label" for="contractSignatureDate">Signature date</label><input class="form-control" id="contractSignatureDate" data-field="SignatureDate" type="date" /></div>
                            <div class="col-md-4"><label class="form-label" for="contractUniqueOffer">Unique offer</label><input class="form-control" id="contractUniqueOffer" data-field="UniqueOffer" maxlength="100" /></div>
                            <div class="col-md-12"><label class="form-label" for="contractComments">Comment</label><textarea class="form-control" id="contractComments" data-field="Comments" rows="3"></textarea></div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-outline-secondary" type="button" data-bs-dismiss="modal">Cancel</button>
                        <button class="btn btn-primary" id="saveProcurementRecordButton" type="button">Save record</button>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="procurementActionModal" tabindex="-1" aria-labelledby="procurementActionModalTitle" aria-hidden="true">
            <div class="modal-dialog modal-xl modal-dialog-scrollable">
                <div class="modal-content">
                    <div class="modal-header">
                        <div>
                            <span class="dop-eyebrow">PROCUREMENT ACTION PLAN</span>
                            <h2 class="modal-title fs-5" id="procurementActionModalTitle">Add action</h2>
                        </div>
                        <button class="btn-close" type="button" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="alert alert-danger d-none" id="procurementActionFormError" role="alert"></div>
                        <div id="procurementActionForm">
                            <input type="hidden" id="procurementActionId" />
                            <input type="hidden" id="procurementActionRecordId" />
                            <div class="row g-3">
                                <div class="col-12">
                                    <label class="form-label" for="procurementActionCauses">Causes</label>
                                    <textarea class="form-control" id="procurementActionCauses" rows="2"></textarea>
                                </div>
                                <div class="col-12">
                                    <label class="form-label" for="procurementActionText">Actions <span class="text-danger">*</span></label>
                                    <textarea class="form-control" id="procurementActionText" required rows="3"></textarea>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label" for="procurementActionOwner">Responsable</label>
                                    <input class="form-control" id="procurementActionOwner" maxlength="256" />
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label" for="procurementActionDueDate">Échéance</label>
                                    <input class="form-control" id="procurementActionDueDate" type="date" />
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label" for="procurementActionProgress">Taux d'avancement (0–1)</label>
                                    <input class="form-control" id="procurementActionProgress" type="number" min="0" max="1" step="0.0001" value="0" required />
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label" for="procurementActionWeight">Poids de l'action (0–1)</label>
                                    <input class="form-control" id="procurementActionWeight" type="number" min="0" max="1" step="0.0001" value="1" required />
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label" for="procurementActionCompletionDate">Date d'achèvement</label>
                                    <input class="form-control" id="procurementActionCompletionDate" type="date" />
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label" for="procurementActionFounded">Fondée</label>
                                    <input class="form-control" id="procurementActionFounded" maxlength="1000" />
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label" for="procurementActionEffectiveness">Critères d'effectivité</label>
                                    <textarea class="form-control" id="procurementActionEffectiveness" rows="2"></textarea>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label" for="procurementActionEfficiency">Critères d'efficacité</label>
                                    <textarea class="form-control" id="procurementActionEfficiency" rows="2"></textarea>
                                </div>
                                <div class="col-12">
                                    <label class="form-label" for="procurementActionComments">Commentaires</label>
                                    <textarea class="form-control" id="procurementActionComments" rows="3"></textarea>
                                </div>
                                <div class="col-12">
                                    <label class="form-label" for="procurementActionReview">Revue</label>
                                    <textarea class="form-control" id="procurementActionReview" rows="2"></textarea>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-outline-secondary" type="button" data-bs-dismiss="modal">Cancel</button>
                        <button class="btn btn-primary" id="saveProcurementActionButton" type="button">Save action</button>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="procurementAttachmentsModal" tabindex="-1" aria-labelledby="procurementAttachmentsTitle" aria-hidden="true">
            <div class="modal-dialog modal-lg modal-dialog-scrollable">
                <div class="modal-content">
                    <div class="modal-header">
                        <div>
                            <span class="dop-eyebrow">PROCUREMENT DOCUMENTS</span>
                            <h2 class="modal-title fs-5" id="procurementAttachmentsTitle">Attachments</h2>
                            <p class="small text-body-secondary mb-0" id="procurementAttachmentsContext"></p>
                        </div>
                        <button class="btn-close" type="button" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="alert alert-danger d-none" id="procurementAttachmentsError" role="alert"></div>
                        <div class="alert alert-success d-none" id="procurementAttachmentsNotice" role="status" aria-live="polite"></div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold" for="procurementAttachmentFile">Upload a file</label>
                            <div class="input-group">
                                <input class="form-control" id="procurementAttachmentFile" type="file"
                                    accept=".pdf,.doc,.docx,.xls,.xlsx,.xlsm,.ppt,.pptx,.csv,.txt,.rtf,.odt,.ods,.png,.jpg,.jpeg,.tif,.tiff" />
                                <button class="btn btn-primary" id="uploadProcurementAttachmentButton" type="button">
                                    <i class="bi bi-upload me-1" aria-hidden="true"></i>Upload
                                </button>
                            </div>
                            <div class="form-text">One file at a time, up to 10 MB. PDF, Office, text, spreadsheet, and image formats.</div>
                        </div>
                        <div id="procurementAttachmentList" aria-live="polite">
                            <div class="text-body-secondary py-3">Loading attachments…</div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button class="btn btn-outline-secondary" type="button" data-bs-dismiss="modal">Close</button>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <style>
        .dop-procurement{--dop-line:var(--border,#e2e8f0);--dop-muted:var(--text-soft,#64748b);max-width:1800px;font-family:var(--font-sans,'Inter','Segoe UI',sans-serif)}
        .dop-page-header{display:flex;align-items:center;justify-content:space-between;gap:1rem;margin-bottom:1rem;padding:1.2rem 1.4rem;border:1px solid var(--dop-line);border-radius:var(--radius-md,14px);background:var(--bg-card,#fff);box-shadow:var(--shadow-sm,0 4px 12px rgba(0,0,0,.08))}
        .dop-page-header h1{margin:.2rem 0 .3rem;font-family:var(--font-display,'Space Grotesk',sans-serif);font-size:clamp(1.3rem,2.1vw,1.8rem);font-weight:750}
        .dop-page-header p{margin:0;color:var(--dop-muted);font-size:.84rem}
        .dop-eyebrow{color:var(--primary,#3b82f6);font-size:.67rem;font-weight:800;letter-spacing:.13em}
        /* ===== Compact overview dashboard ===== */
        .dop-dash{display:grid;grid-template-columns:repeat(12,minmax(0,1fr));gap:.55rem;margin-bottom:.8rem}
        .dk{--a:#60a5fa;position:relative;min-width:0;padding:.6rem .75rem .65rem;border:1px solid rgba(148,163,184,.16);border-radius:.7rem;background:radial-gradient(90% 140% at 100% 0%,color-mix(in srgb,var(--a) 12%,transparent),transparent 60%),linear-gradient(180deg,#14213b,#0c1426);box-shadow:0 4px 14px rgba(2,6,23,.2);color:#e2e8f0}
        .dk-records{grid-column:span 3;--a:#38bdf8}.dk-actions{grid-column:span 3;--a:#22c55e}.dk-quality{grid-column:span 3;--a:#fb7185}.dk-entities{grid-column:span 3;--a:#f59e0b}
        .dk-financial{grid-column:1/-1;--a:#a78bfa;padding:0}
        .dk-head{display:flex;align-items:center;gap:.45rem;margin-bottom:.45rem;list-style:none}
        .dk-head::-webkit-details-marker{display:none}
        .dk-head>i:first-child{display:grid;width:22px;height:22px;place-items:center;border-radius:.4rem;background:color-mix(in srgb,var(--a) 20%,transparent);color:var(--a);font-size:.75rem}
        .dk-head h2{margin:0;font-size:.64rem;font-weight:800;letter-spacing:.09em;text-transform:uppercase}
        .dk-head small,.dash-note{margin-left:auto;color:#8a9bb3;font-size:.6rem}
        .dk-foot{display:block;margin-top:.35rem;color:#8a9bb3;font-size:.58rem}
        .dk-main{display:flex;align-items:baseline;gap:.4rem;margin-bottom:.4rem}
        .dk-big{color:#fff;font-family:var(--font-display,'Space Grotesk',sans-serif);font-size:2rem;font-weight:800;line-height:1;font-variant-numeric:tabular-nums}
        .dk-unit{color:#94a3b8;font-size:.62rem;font-weight:700;text-transform:uppercase}
        .dash-split{display:flex;height:8px;overflow:hidden;border-radius:8px;background:rgba(148,163,184,.2)}
        .dash-split-po{width:0;background:linear-gradient(90deg,#3b82f6,#60a5fa);transition:width .6s ease}
        .dash-split-ct{width:0;background:linear-gradient(90deg,#8b5cf6,#a78bfa);transition:width .6s ease}
        .dk-legend{display:flex;flex-wrap:wrap;gap:.2rem .75rem;margin-top:.4rem;color:#94a3b8;font-size:.62rem}
        .dk-legend span{display:inline-flex;align-items:center;gap:.3rem}
        .dk-legend i{width:7px;height:7px;border-radius:50%}
        .dk-legend strong{font-size:.85rem;font-variant-numeric:tabular-nums}
        .dk-legend em{font-style:normal;color:#8a9bb3}
        .lg-po i{background:#60a5fa}.lg-po strong{color:#60a5fa}.lg-ct i{background:#a78bfa}.lg-ct strong{color:#a78bfa}
        .dk-actions-body{display:flex;align-items:center;gap:.8rem}
        .dash-ring{--pct:0;display:grid;width:68px;height:68px;flex:none;place-items:center;border-radius:50%;background:conic-gradient(#22c55e calc(var(--pct)*1%),rgba(148,163,184,.2) 0)}
        .dash-ring::before{content:"";grid-area:1/1;width:54px;height:54px;border-radius:50%;background:#0f1a30}
        .dash-ring-center{grid-area:1/1;z-index:1;text-align:center}
        .dash-ring-center strong{color:#4ade80;font-size:.78rem;font-weight:800;font-variant-numeric:tabular-nums}
        .dk-stats{display:grid;flex:1;grid-template-columns:repeat(3,minmax(0,1fr));gap:.3rem;margin:0;padding:0;list-style:none}
        .dk-stats li{display:flex;flex-direction:column;padding:.25rem .4rem;border-radius:.4rem;background:rgba(10,14,26,.5)}
        .dk-stats span{color:#94a3b8;font-size:.52rem;font-weight:700;text-transform:uppercase}
        .dk-stats strong{font-size:1rem;line-height:1.15;font-variant-numeric:tabular-nums}
        .st-done strong{color:#4ade80}.st-overdue strong{color:#fb7185}
        .dk-actions.has-overdue{border-color:rgba(251,113,133,.4)}
        .dash-segbar{display:flex;height:4px;overflow:hidden;margin-top:.5rem;border-radius:4px;background:rgba(148,163,184,.22)}
        .seg-done{width:0;background:#22c55e;transition:width .6s}.seg-overdue{width:0;background:#fb7185;transition:width .6s}
        .dash-score{margin-left:auto;padding:.1rem .5rem;border-radius:999px;background:rgba(251,113,133,.14);color:#fda4af;font-size:.7rem;font-weight:800}
        .dash-score.is-good{background:rgba(34,197,94,.15);color:#4ade80}.dash-score.is-mid{background:rgba(250,204,21,.15);color:#fde047}
        .dash-meters{display:grid;gap:.4rem;margin:0;padding:0;list-style:none}
        .dash-meters li{display:grid;grid-template-columns:4.2rem 1fr 2rem;align-items:center;gap:.5rem}
        .dash-meters li>span{color:#cbd5e1;font-size:.66rem;font-weight:700}
        .dash-meters li>strong{text-align:right;color:#fb7185;font-size:.8rem;font-variant-numeric:tabular-nums}
        .meter-track{height:6px;overflow:hidden;border-radius:6px;background:rgba(148,163,184,.2)}
        .meter-track>span{display:block;width:0;height:100%;border-radius:inherit;background:linear-gradient(90deg,#22c55e,#4ade80);transition:width .6s}
        .dk-chips{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:.35rem}
        .dk-chips>div{display:grid;grid-template-columns:auto auto;grid-template-rows:auto auto;align-items:center;column-gap:.5rem;padding:.3rem .5rem;border-radius:.45rem;background:rgba(10,14,26,.5)}
        .dk-chips i{grid-row:1/3;color:var(--c);font-size:1rem}
        .dk-chips strong{color:#f8fafc;font-size:.98rem;line-height:1.1;font-variant-numeric:tabular-nums}
        .dk-chips span{color:#94a3b8;font-size:.52rem;font-weight:700;text-transform:uppercase}
        .chip-projects{--c:#22c55e}.chip-suppliers{--c:#38bdf8}.chip-managers{--c:#f59e0b}.chip-currencies{--c:#a78bfa}
        .dk-financial>.dk-head{margin:0;padding:.5rem .75rem;cursor:pointer}
        .dk-caret{transition:transform .2s;color:#8a9bb3;font-size:.7rem}
        .dk-financial:not([open]) .dk-caret{transform:rotate(-90deg)}
        .dk-financial:not([open])>.dk-head{padding-bottom:.5rem}
        .fin-row{display:grid;grid-template-columns:repeat(5,minmax(0,1fr)) minmax(120px,.55fr);gap:.4rem;padding:0 .75rem .65rem}
        .fin-tile{display:flex;min-width:0;min-height:76px;flex-direction:column;gap:.15rem;padding:.5rem .6rem;border:1px solid rgba(148,163,184,.14);border-top:2px solid var(--f,#a78bfa);border-radius:.55rem;background:linear-gradient(145deg,rgba(255,255,255,.035),rgba(10,14,26,.55));box-shadow:inset 0 1px 0 rgba(255,255,255,.035);transition:transform .18s ease,border-color .18s ease,box-shadow .18s ease}
        .fin-tile:hover{transform:translateY(-2px);border-color:color-mix(in srgb,var(--f,#a78bfa) 45%,rgba(148,163,184,.2));box-shadow:0 9px 22px rgba(2,6,23,.24),inset 0 1px 0 rgba(255,255,255,.06)}
        .fin-tile>span{color:#94a3b8;font-size:.55rem;font-weight:750;letter-spacing:.03em;text-transform:uppercase;white-space:nowrap}
        .fin-tile>span i{margin-right:.2rem;color:var(--f,#a78bfa)}
        .fin-tile>strong{display:flex;align-items:flex-start;flex-wrap:wrap;gap:.22rem;color:var(--f,#a78bfa);font-size:.86rem;font-weight:800;line-height:1.3;font-variant-numeric:tabular-nums;overflow-wrap:anywhere}
        .fin-amount-chip{display:inline-flex;align-items:baseline;gap:.22rem;padding:.1rem .3rem;border:1px solid color-mix(in srgb,var(--f,#a78bfa) 26%,transparent);border-radius:.35rem;background:color-mix(in srgb,var(--f,#a78bfa) 8%,transparent);white-space:nowrap}
        .fin-amount-chip>span:first-child{color:var(--f,#a78bfa);font-size:.88rem}
        .fin-amount-chip>span:last-child{color:#94a3b8;font-size:.57rem;font-weight:750;letter-spacing:.03em}
        .fin-tile>strong[title]{cursor:help}
        .fin-tile>small{color:#8a9bb3;font-size:.54rem}
        .fin-po{--f:#22d3ee}.fin-ct{--f:#a78bfa}.fin-before{--f:#94a3b8}.fin-after{--f:#818cf8}.fin-savings{--f:#34d399}
        .fin-mini{justify-content:center;gap:.35rem;border-top-color:#f59e0b}
        .fin-mini>div{display:flex;align-items:baseline;justify-content:space-between;gap:.4rem}
        .fin-mini span{color:#94a3b8;font-size:.55rem;font-weight:750;text-transform:uppercase}
        .fin-mini strong{color:#fbbf24;font-size:1rem}
        .fx-rate-panel{margin:0 .75rem .65rem;padding:.55rem .65rem;border:1px solid rgba(56,189,248,.18);border-radius:.55rem;background:linear-gradient(110deg,rgba(8,145,178,.09),rgba(10,14,26,.42) 48%,rgba(99,102,241,.06))}
        .fx-rate-heading,.fx-rate-heading>div,.fx-rate-tools{display:flex;align-items:center;gap:.45rem}
        .fx-rate-heading{justify-content:space-between;gap:.7rem;flex-wrap:wrap}
        .fx-rate-heading>div:first-child{min-width:0;flex-wrap:wrap}
        .fx-rate-heading strong{color:#dbeafe;font-size:.68rem;font-weight:800;letter-spacing:.04em;text-transform:uppercase}
        .fx-rate-heading small,.fx-rate-tools>span{color:#8a9bb3;font-size:.59rem}
        .fx-live-indicator{width:7px;height:7px;border-radius:50%;background:#34d399;box-shadow:0 0 0 3px rgba(52,211,153,.12)}
        .fx-rate-tools .btn{padding:.18rem .45rem;font-size:.62rem}
        .fx-rate-list{display:flex;flex-wrap:wrap;gap:.35rem;margin-top:.45rem}
        .fx-rate-item{display:flex;align-items:baseline;gap:.3rem;padding:.25rem .45rem;border:1px solid rgba(148,163,184,.14);border-radius:.4rem;background:rgba(10,14,26,.48);font-size:.65rem}
        .fx-rate-item strong{color:#7dd3fc;font-size:.73rem;font-variant-numeric:tabular-nums}
        .fx-rate-item span{color:#cbd5e1;font-weight:700}
        .fx-rate-item small{color:#8a9bb3;font-size:.57rem}
        .fx-rate-placeholder{color:#8a9bb3;font-size:.62rem}
        .fx-trend{margin-top:.65rem;padding-top:.55rem;border-top:1px solid rgba(148,163,184,.14)}
        .fx-trend-heading,.fx-trend-heading>div{display:flex;align-items:center;gap:.45rem}
        .fx-trend-heading{justify-content:space-between;flex-wrap:wrap}
        .fx-trend-heading>div:first-child{align-items:flex-start;flex-direction:column;gap:.12rem}
        .fx-trend-heading strong{color:#cbd5e1;font-size:.63rem;font-weight:800;letter-spacing:.04em;text-transform:uppercase}
        .fx-trend-heading small,#fxTrendStatus{color:#8a9bb3;font-size:.58rem}
        .fx-trend-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(300px,1fr));gap:.5rem;margin-top:.45rem}
        .fx-trend-card{min-width:0;padding:.4rem .5rem .3rem;border:1px solid rgba(148,163,184,.14);border-radius:.5rem;background:rgba(10,14,26,.42)}
        .fx-trend-card-head{display:flex;align-items:center;justify-content:space-between;gap:.4rem}
        .fx-trend-card-head>div{display:flex;min-width:0;align-items:baseline;gap:.35rem;flex-wrap:wrap}
        .fx-trend-card-head strong{color:#cbd5e1;font-size:.64rem;font-weight:800}
        .fx-trend-card-head small{color:#8a9bb3;font-size:.57rem}
        .fx-trend-change{flex:none;color:#7dd3fc;font-size:.6rem;font-weight:750;font-variant-numeric:tabular-nums}
        .fx-trend-plot{min-height:3rem}
        .fx-trend-plot svg{display:block;width:100%;height:160px;overflow:visible}
        .fx-trend-plot text{fill:#8a9bb3;font-family:inherit;font-size:14px}
        .fx-trend-plot .fx-trend-grid-line{stroke:rgba(148,163,184,.14);stroke-width:1}
        .fx-trend-plot .fx-trend-line{fill:none;stroke:#38bdf8;stroke-linecap:round;stroke-linejoin:round;stroke-width:2.5}
        .fx-trend-plot .fx-trend-point{fill:#0b1220;stroke:#7dd3fc;stroke-width:2}
        .fx-trend-plot .fx-trend-latest{fill:#7dd3fc;font-weight:700}
        .fx-trend-unavailable{grid-column:1/-1;color:#8a9bb3;font-size:.62rem}
        .fx-rate-panel.is-error{border-color:rgba(251,113,133,.28)}
        .fx-rate-panel.is-error .fx-live-indicator{background:#fb7185;box-shadow:0 0 0 3px rgba(251,113,133,.12)}
        @media(max-width:640px){.fx-rate-heading{align-items:flex-start}.fx-rate-tools{width:100%;justify-content:space-between}.fx-trend-heading{align-items:flex-start}.fx-trend-grid{grid-template-columns:minmax(0,1fr)}.fx-trend-plot svg{height:145px}}
        @media(prefers-reduced-motion:reduce){.dash-split span,.dash-segbar span,.meter-track>span,.dk-caret,.fin-tile{transition:none}.fin-tile:hover{transform:none}}
        .dk-amounts{grid-column:1/-1;--a:#38bdf8;padding:0}
        .dk-amounts>.dk-head{margin:0;padding:.5rem .75rem;cursor:pointer}
        .dk-amounts:not([open]) .dk-caret{transform:rotate(-90deg)}
        .amt-toolbar{display:flex;flex-wrap:wrap;align-items:center;gap:.5rem;padding:0 .75rem .5rem}
        .amt-toolbar .form-select{width:auto;min-width:110px}
        .amt-seg{display:inline-flex;overflow:hidden;border:1px solid rgba(148,163,184,.25);border-radius:.45rem}
        .amt-seg button{padding:.22rem .6rem;border:0;background:transparent;color:#94a3b8;font-size:.68rem;font-weight:700}
        .amt-seg button+button{border-left:1px solid rgba(148,163,184,.2)}
        .amt-seg button.active{background:rgba(56,189,248,.18);color:#7dd3fc}
        .amt-tiles{display:grid;grid-template-columns:1.4fr repeat(5,minmax(0,1fr));gap:.4rem;padding:0 .75rem}
        .amt-tile{display:flex;min-width:0;flex-direction:column;gap:.1rem;padding:.4rem .6rem;border:1px solid rgba(148,163,184,.14);border-radius:.5rem;background:rgba(10,14,26,.45)}
        .amt-tile>span{color:#94a3b8;font-size:.55rem;font-weight:750;letter-spacing:.03em;text-transform:uppercase}
        .amt-tile>strong{color:#e2e8f0;font-size:.88rem;font-weight:800;font-variant-numeric:tabular-nums;overflow-wrap:anywhere}
        .amt-tile>small{overflow:hidden;color:#8a9bb3;font-size:.54rem;text-overflow:ellipsis;white-space:nowrap}
        .amt-tile.t-total{border-top:2px solid #38bdf8}.amt-tile.t-total>strong{color:#7dd3fc;font-size:1rem}
        .amt-split-wrap{padding:.5rem .75rem 0}
        .amt-ranks{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:.6rem;padding:.55rem .75rem .7rem}
        .amt-ranks h3{display:flex;align-items:center;gap:.3rem;margin:0 0 .3rem;color:#94a3b8;font-size:.58rem;font-weight:800;letter-spacing:.08em;text-transform:uppercase}
        .amt-ranks ol{display:grid;gap:.28rem;margin:0;padding:0;list-style:none}
        .amt-ranks li{display:grid;grid-template-columns:minmax(0,1fr) auto;gap:.05rem .6rem;font-size:.68rem}
        .amt-ranks li>span{overflow:hidden;color:#cbd5e1;text-overflow:ellipsis;white-space:nowrap}
        .amt-ranks li>strong{color:#7dd3fc;font-variant-numeric:tabular-nums}
        .amt-ranks li>strong em{margin-left:.3rem;color:#8a9bb3;font-size:.58rem;font-style:normal;font-weight:600}
        .amt-ranks li>i{display:block;grid-column:1/-1;height:4px;border-radius:4px;background:linear-gradient(90deg,#38bdf8,#818cf8)}
        .amt-empty{color:#8a9bb3;font-size:.66rem}
        @media(max-width:1200px){.amt-tiles{grid-template-columns:repeat(3,minmax(0,1fr))}}
        @media(max-width:760px){.amt-ranks{grid-template-columns:minmax(0,1fr)}.amt-tiles{grid-template-columns:repeat(2,minmax(0,1fr))}}
        .dop-toolbar{display:flex;flex-wrap:wrap;justify-content:space-between;gap:.8rem}
        .dop-register-tabs{gap:.35rem}
        .dop-register-tabs .nav-link{padding:.45rem .7rem;font-size:.82rem;font-weight:650}
        .dop-toolbar-tools{display:flex;flex-wrap:wrap;align-items:center;gap:.45rem}
        .dop-toolbar-tools select{width:auto;min-width:145px}
        .dop-group-controls select{min-width:150px}
        #procurementGroupChips{flex:1 1 100%;min-height:1.8rem;align-items:center;padding:.3rem;border:1px dashed transparent;border-radius:.4rem}
        #procurementGroupChips.dop-group-dropzone{border-color:var(--dop-line)}
        #procurementGroupChips.drag-over{border-color:var(--primary,#3b82f6);background:rgba(59,130,246,.08)}
        .dop-group-chip{display:inline-flex;align-items:center;gap:.5rem;padding:.35rem .55rem;border-radius:999px;background:var(--primary,#3b82f6);color:#fff;font-size:.73rem}
        .dop-group-chip button{width:.8rem;height:.8rem;padding:0;background:transparent;opacity:.85}
        .dop-search{width:min(310px,100%)}
        .dop-table-wrap{min-height:220px}
        .dop-table{min-width:1050px;font-size:.82rem}
        .dop-table th{position:sticky;top:0;z-index:1;white-space:nowrap;font-size:.7rem;text-transform:uppercase;letter-spacing:.035em}
        .dop-table td{max-width:330px;overflow-wrap:anywhere}
        .dop-table .dop-ref{min-width:180px;font-weight:700}
        .dop-table .dop-object{min-width:260px}
        .dop-table .dop-amount{white-space:nowrap;text-align:right;font-variant-numeric:tabular-nums}
        /* ===== Group / project summary cards (compact) ===== */
        .dop-group-row>td{padding:.3rem .5rem!important;border-top:0;background:transparent}
        .dop-group-summary{position:relative;overflow:hidden;border:1px solid rgba(148,163,184,.16);border-radius:.6rem;background:linear-gradient(180deg,#14213b,#0d1527);box-shadow:0 3px 10px rgba(2,6,23,.2);color:#f8fafc}
        .dop-group-summary::before{content:"";position:absolute;inset:0 auto 0 0;width:3px;background:linear-gradient(180deg,#34d399,#38bdf8 55%,#a78bfa)}
        .dop-group-heading{display:flex;min-height:38px;align-items:center;gap:.6rem;padding:.35rem .7rem .35rem .9rem;border-bottom:1px solid rgba(148,163,184,.12)}
        .dop-group-toggle{display:grid;width:26px;height:26px;flex:none;place-items:center;border:1px solid rgba(251,146,60,.35);border-radius:.4rem;background:rgba(251,146,60,.12);color:#fb923c;font-size:.75rem;cursor:pointer;transition:background .15s}
        .dop-group-toggle:hover{background:rgba(251,146,60,.25);color:#fdba74}
        .dop-group-toggle:focus-visible{outline:2px solid #fdba74;outline-offset:2px}
        .dop-group-heading-identity{display:flex;min-width:0;flex:1;align-items:baseline;gap:.55rem}
        .dop-group-heading-identity small{flex:none;color:#34d399;font-size:.58rem;font-weight:800;letter-spacing:.1em;text-transform:uppercase}
        .dop-group-heading-identity strong{min-width:0;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;font-size:.88rem;font-weight:750}
        .dop-group-meta{display:flex;flex:none;gap:.3rem}
        .dop-group-meta>span{padding:.12rem .5rem;border:1px solid rgba(148,163,184,.2);border-radius:999px;background:rgba(148,163,184,.1);color:#cbd5e1;font-size:.65rem;font-weight:700;white-space:nowrap}
        .dop-group-meta>span:first-child{border-color:rgba(52,211,153,.35);background:rgba(52,211,153,.12);color:#6ee7b7}
        .dop-group-summary-body{display:flex;flex-wrap:wrap;align-items:center;gap:.4rem 1.1rem;padding:.4rem .7rem .45rem .9rem}
        .dop-project-summary-section{--s-accent:#38bdf8;display:flex;min-width:0;flex-wrap:wrap;align-items:center;gap:.35rem .5rem}
        .dop-project-actions-section{--s-accent:#22c55e}
        .dop-project-summary-section>h3{display:flex;align-items:center;gap:.3rem;margin:0;color:var(--s-accent);font-size:.58rem;font-weight:800;letter-spacing:.1em;text-transform:uppercase}
        .dop-project-summary-section>h3 i{font-size:.75rem}
        .dop-project-metrics{display:flex;flex-wrap:wrap;align-items:center;gap:.3rem}
        .dop-project-metric{display:inline-flex;align-items:baseline;gap:.35rem;padding:.15rem .5rem;border:1px solid rgba(148,163,184,.12);border-radius:.4rem;background:rgba(148,163,184,.07)}
        .dop-project-metric>span{color:#94a3b8;font-size:.58rem;font-weight:700;letter-spacing:.02em;text-transform:uppercase}
        .dop-project-metric>strong{color:var(--s-accent);font-size:.82rem;font-weight:750;font-variant-numeric:tabular-nums}
        .dop-project-metric>small{display:none}
        .dop-project-metric.is-positive>strong{color:#34d399}
        .dop-project-metric.is-warning{border-color:rgba(251,113,133,.4);background:rgba(251,113,133,.1)}
        .dop-project-metric.is-warning>strong{color:#fb7185}
        .dop-project-progress{display:inline-flex;align-items:center;gap:.45rem;min-width:170px;padding:.15rem .5rem;border:1px solid rgba(34,197,94,.25);border-radius:.4rem;background:rgba(34,197,94,.07)}
        .dop-project-progress-heading{display:contents}
        .dop-project-progress-heading>span{color:#94a3b8;font-size:.58rem;font-weight:700;text-transform:uppercase;white-space:nowrap}
        .dop-project-progress-heading>strong{order:3;color:#4ade80;font-size:.8rem;font-variant-numeric:tabular-nums}
        .dop-group-progress-track{flex:1;min-width:50px;height:5px;overflow:hidden;border-radius:5px;background:rgba(148,163,184,.22)}
        .dop-group-progress-track>span{display:block;height:100%;border-radius:inherit;background:linear-gradient(90deg,#22c55e,#6ee7b7)}
        @media(prefers-reduced-motion:reduce){.dop-group-toggle{transition:none}}
        .dop-record-detail-row>td{padding:.5rem!important;background:#f8fafc}
        .dop-action-panel{padding:1rem;border:1px solid #dce5ef;border-radius:.6rem;background:#fff;box-shadow:0 3px 12px rgba(15,23,42,.04)}
        .dop-action-panel-header{display:flex;align-items:flex-start;justify-content:space-between;gap:1rem;margin-bottom:.75rem}
        .dop-action-panel-header h3{margin:0;font-size:.95rem;font-weight:750}
        .dop-action-panel-header p{margin:.25rem 0 0;color:#64748b;font-size:.75rem}
        .dop-action-stat{display:flex;flex-wrap:wrap;gap:.45rem;margin-bottom:.75rem}
        .dop-action-stat>span{display:flex;align-items:center;gap:.35rem;padding:.3rem .55rem;border:1px solid #dce5ef;border-radius:999px;background:#f8fafc;color:#475569;font-size:.72rem}
        .dop-action-table{min-width:1000px;font-size:.78rem}
        .dop-action-table th{white-space:nowrap;font-size:.67rem;text-transform:uppercase}
        .dop-action-progress{min-width:115px}
        .dop-attachment-button{position:relative}
        .dop-attachment-count{position:absolute;top:-.35rem;right:-.35rem;display:grid;min-width:.95rem;height:.95rem;place-items:center;padding:0 .15rem;border:1px solid #fff;border-radius:999px;background:#e11d48;color:#fff;font-size:.58rem;font-weight:800;line-height:1;white-space:nowrap}
        .dop-table tbody tr[data-procurement-record]>td:last-child,.dop-action-table td:last-child{position:sticky;right:0;z-index:2;background:#fff;box-shadow:-8px 0 8px -8px rgba(15,23,42,.25)}
        .dop-table th:last-child,.dop-action-table th:last-child{position:sticky;right:0;z-index:3}
        .dop-table tbody tr[data-procurement-record]:hover>td:last-child,.dop-action-table tbody tr:hover td:last-child{background:#f1f5f9}
        .dop-action-table tr.table-danger td:last-child{background:#f8d7da}
        .dop-action-progress .progress{height:.45rem}
        .dop-action-error{white-space:pre-wrap}
        .dop-table-footer{display:flex;align-items:center;justify-content:space-between;gap:1rem;padding:.75rem 1rem;border-top:1px solid var(--dop-line);color:var(--dop-muted);font-size:.8rem}
        .dop-pagination{display:flex;align-items:center;gap:.65rem}
        @media(max-width:1200px){.dk-records,.dk-actions,.dk-quality,.dk-entities{grid-column:span 6}.fin-row{grid-template-columns:repeat(3,minmax(0,1fr))}}
        @media(max-width:760px){.dop-dash{grid-template-columns:minmax(0,1fr)}.dk-records,.dk-actions,.dk-quality,.dk-entities{grid-column:1/-1}.dop-group-meta{display:none}}
        @media(max-width:650px){.dop-page-header{align-items:flex-start;flex-direction:column;padding:1rem}.dop-page-header>div:last-child{width:100%}.dop-toolbar{align-items:stretch;flex-direction:column}.dop-toolbar-tools>*{flex:1}.dop-search{width:100%}.dop-register-tabs .nav-link{flex:1}.dop-table-footer{align-items:flex-start;flex-direction:column}.dop-pagination{flex-wrap:wrap}.dop-group-heading-identity strong{font-size:.9rem}}
        @media(max-width:760px){.fin-row{grid-template-columns:repeat(2,minmax(0,1fr))}}
        @media(max-width:420px){.fin-row{grid-template-columns:minmax(0,1fr)}}
    </style>
    <script src="<%= ResolveUrl("~/Scripts/dpm_dop_procurement_register.js") %>?v=<%= System.IO.File.GetLastWriteTime(Server.MapPath("~/Scripts/dpm_dop_procurement_register.js")).Ticks %>"></script>
</asp:Content>
