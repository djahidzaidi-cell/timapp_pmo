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
            <article class="dash-card dash-hero">
                <header class="dash-head"><i class="bi bi-collection" aria-hidden="true"></i><h2>Register overview</h2></header>
                <div class="dash-hero-main">
                    <div class="dash-hero-total">
                        <span>All records</span>
                        <strong id="procurementTotalCount">—</strong>
                        <small id="procurementTypeShare">Purchase orders and contracts</small>
                    </div>
                    <div class="dash-split-wrap">
                        <div class="dash-split" role="img" aria-label="Share of purchase orders versus contracts">
                            <span class="dash-split-po" id="dashSplitPO"></span><span class="dash-split-ct" id="dashSplitCT"></span>
                        </div>
                        <div class="dash-split-legend">
                            <div class="dash-legend-po"><i></i><span>Purchase orders</span><strong id="procurementOrderCount">—</strong><small id="procurementOrderShare">Bon de commande</small></div>
                            <div class="dash-legend-ct"><i></i><span>Contracts &amp; agreements</span><strong id="procurementContractCount">—</strong><small id="procurementContractShare">Contracts, amendments, conventions</small></div>
                        </div>
                    </div>
                </div>
                <div class="dash-chips">
                    <div class="dash-chip chip-projects"><i class="bi bi-diagram-3" aria-hidden="true"></i><div><strong id="procurementProjectCount">—</strong><span>Projects</span></div></div>
                    <div class="dash-chip chip-suppliers"><i class="bi bi-shop" aria-hidden="true"></i><div><strong id="procurementSupplierCount">—</strong><span>Suppliers</span></div></div>
                    <div class="dash-chip chip-managers"><i class="bi bi-person-badge" aria-hidden="true"></i><div><strong id="procurementManagerCount">—</strong><span>Managers</span></div></div>
                    <div class="dash-chip chip-currencies"><i class="bi bi-currency-exchange" aria-hidden="true"></i><div><strong id="procurementCurrencyCount">—</strong><span>Currencies</span></div></div>
                </div>
            </article>

            <article class="dash-card dash-actions">
                <header class="dash-head"><i class="bi bi-check2-square" aria-hidden="true"></i><h2>Action plans</h2></header>
                <div class="dash-ring-wrap">
                    <div class="dash-ring" id="dashActionRing" style="--pct:0" role="img" aria-label="Weighted action progress">
                        <div class="dash-ring-center"><strong id="procurementWeightedActionProgress">—</strong><span>weighted progress</span></div>
                    </div>
                    <ul class="dash-action-stats">
                        <li class="stat-total"><span>Total actions</span><strong id="procurementActionCount">—</strong><small id="procurementActionRecordCount">— procurement records with actions</small></li>
                        <li class="stat-done"><span>Completed</span><strong id="procurementCompletedActionCount">—</strong><small id="procurementCompletedActionShare">—</small></li>
                        <li class="stat-overdue"><span>Overdue</span><strong id="procurementOverdueActionCount">—</strong><small>Past due and incomplete</small></li>
                    </ul>
                </div>
                <div class="dash-segbar" role="img" aria-label="Completed, overdue and other actions">
                    <span class="seg-done" id="dashSegDone"></span><span class="seg-overdue" id="dashSegOverdue"></span>
                </div>
            </article>

            <article class="dash-card dash-quality">
                <header class="dash-head"><i class="bi bi-shield-check" aria-hidden="true"></i><h2>Data completeness</h2><span class="dash-score" id="dashQualityScore">—</span></header>
                <ul class="dash-meters">
                    <li><div class="meter-top"><span>References</span><strong id="procurementMissingReferenceCount">—</strong></div><div class="meter-track"><span id="dashMeterRef"></span></div><small>Records without a reference</small></li>
                    <li><div class="meter-top"><span>Suppliers</span><strong id="procurementMissingSupplierCount">—</strong></div><div class="meter-track"><span id="dashMeterSup"></span></div><small>Records without a supplier</small></li>
                    <li><div class="meter-top"><span>Subjects</span><strong id="procurementMissingObjectCount">—</strong></div><div class="meter-track"><span id="dashMeterObj"></span></div><small>Records without a subject</small></li>
                </ul>
            </article>

            <article class="dash-card dash-financial">
                <header class="dash-head"><i class="bi bi-cash-stack" aria-hidden="true"></i><h2>Financial summary</h2><span class="dash-note">Currency totals are shown separately; no cross-currency sum</span></header>
                <div class="dash-fin-layout">
                    <div class="fin-amount-grid" aria-label="Recorded amounts grouped by currency">
                        <div class="fin-tile fin-po"><span><i class="bi bi-receipt" aria-hidden="true"></i> Purchase order amount</span><strong id="procurementOrderValue">—</strong><small>Recorded purchase-order amounts by currency</small></div>
                        <div class="fin-tile fin-ct"><span><i class="bi bi-file-earmark-text" aria-hidden="true"></i> Contract amount</span><strong id="procurementContractAmount">—</strong><small>Recorded contract amounts by currency</small></div>
                        <div class="fin-tile fin-before"><span><i class="bi bi-arrow-up-right" aria-hidden="true"></i> Contract amount before discount</span><strong id="procurementContractBefore">—</strong><small>Numeric source values, grouped by currency</small></div>
                        <div class="fin-tile fin-after"><span><i class="bi bi-arrow-down-right" aria-hidden="true"></i> Contract amount after discount</span><strong id="procurementContractAfter">—</strong><small>Numeric source values, grouped by currency</small></div>
                    </div>
                    <div class="fin-highlight-grid">
                        <div class="fin-tile fin-savings">
                            <span><i class="bi bi-piggy-bank" aria-hidden="true"></i> Estimated contract savings</span>
                            <strong id="procurementContractSavings">—</strong>
                            <small>Before minus after; only contracts with both numeric values</small>
                        </div>
                        <div class="fin-tile fin-mini" aria-label="Discount and offer counts">
                            <div class="fin-mini-metric"><span>Discounts recorded</span><strong id="procurementDiscountCount">—</strong></div>
                            <div class="fin-mini-metric"><span>Unique offers</span><strong id="procurementUniqueOfferCount">—</strong></div>
                            <small>Contract records with a discount or unique-offer value</small>
                        </div>
                    </div>
                </div>
            </article>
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
           
            <div class="row row-cols-1 row-cols-md-3 g-3 mb-4" id="procurementSummaryCards">
                <!-- Summary cards will be loaded here dynamically -->
            </div>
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
        /* ===== Overview dashboard ===== */
        .dop-dash{display:grid;grid-template-columns:repeat(12,minmax(0,1fr));gap:.75rem;margin-bottom:1rem}
        .dash-card{--d-accent:#60a5fa;position:relative;min-width:0;overflow:hidden;padding:.9rem 1rem 1rem;border:1px solid rgba(148,163,184,.16);border-radius:.9rem;background:radial-gradient(90% 120% at 100% 0%,color-mix(in srgb,var(--d-accent) 14%,transparent),transparent 55%),linear-gradient(180deg,#14213b,#0c1426);box-shadow:0 8px 24px rgba(2,6,23,.22),inset 0 1px 0 rgba(255,255,255,.04);color:#e2e8f0}
        .dash-hero{grid-column:span 5;--d-accent:#38bdf8}
        .dash-actions{grid-column:span 3;--d-accent:#22c55e}
        .dash-quality{grid-column:span 4;--d-accent:#fb7185}
        .dash-financial{grid-column:1/-1;--d-accent:#a78bfa}
        .dash-head{display:flex;align-items:center;gap:.55rem;margin-bottom:.8rem}
        .dash-head>i{display:grid;width:28px;height:28px;place-items:center;border-radius:.55rem;background:color-mix(in srgb,var(--d-accent) 18%,transparent);color:var(--d-accent);font-size:.9rem}
        .dash-head h2{margin:0;font-size:.74rem;font-weight:800;letter-spacing:.08em;text-transform:uppercase}
        .dash-note,.dash-score{margin-left:auto;color:#94a3b8;font-size:.68rem}
        .dash-score{padding:.15rem .6rem;border-radius:999px;background:rgba(251,113,133,.14);color:#fda4af;font-weight:800;font-size:.75rem}
        .dash-score.is-good{background:rgba(34,197,94,.15);color:#4ade80}
        .dash-score.is-mid{background:rgba(250,204,21,.15);color:#fde047}
        .dash-hero-main{display:grid;grid-template-columns:auto 1fr;align-items:center;gap:1.1rem}
        .dash-hero-total span{display:block;color:#94a3b8;font-size:.65rem;font-weight:700;letter-spacing:.06em;text-transform:uppercase}
        .dash-hero-total strong{display:block;color:#fff;font-family:var(--font-display,'Space Grotesk',sans-serif);font-size:3rem;font-weight:800;line-height:1.05;font-variant-numeric:tabular-nums}
        .dash-hero-total small{display:block;max-width:150px;color:#8a9bb3;font-size:.64rem}
        .dash-split{display:flex;height:12px;overflow:hidden;border-radius:12px;background:rgba(148,163,184,.2)}
        .dash-split-po{background:linear-gradient(90deg,#3b82f6,#60a5fa);width:0;transition:width .6s ease}
        .dash-split-ct{background:linear-gradient(90deg,#8b5cf6,#a78bfa);width:0;transition:width .6s ease}
        .dash-split-legend{display:grid;grid-template-columns:1fr 1fr;gap:.6rem;margin-top:.6rem}
        .dash-split-legend>div{display:grid;grid-template-columns:auto 1fr;column-gap:.4rem;align-items:center}
        .dash-split-legend i{width:9px;height:9px;border-radius:50%}
        .dash-legend-po i{background:#60a5fa}.dash-legend-ct i{background:#a78bfa}
        .dash-split-legend span{color:#94a3b8;font-size:.62rem;font-weight:700;text-transform:uppercase}
        .dash-split-legend strong{grid-column:2;font-size:1.25rem;font-variant-numeric:tabular-nums}
        .dash-legend-po strong{color:#60a5fa}.dash-legend-ct strong{color:#a78bfa}
        .dash-split-legend small{grid-column:2;color:#8a9bb3;font-size:.58rem;line-height:1.25}
        .dash-chips{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:.45rem;margin-top:1rem}
        .dash-chip{display:flex;align-items:center;gap:.5rem;padding:.5rem .55rem;border:1px solid rgba(148,163,184,.12);border-radius:.6rem;background:rgba(10,14,26,.5)}
        .dash-chip>i{font-size:1.05rem;color:var(--c,#38bdf8)}
        .dash-chip strong{display:block;color:#f8fafc;font-size:1.05rem;line-height:1.1;font-variant-numeric:tabular-nums}
        .dash-chip span{color:#94a3b8;font-size:.58rem;font-weight:700;text-transform:uppercase}
        .chip-projects{--c:#22c55e}.chip-suppliers{--c:#38bdf8}.chip-managers{--c:#f59e0b}.chip-currencies{--c:#a78bfa}
        .dash-ring-wrap{display:flex;flex-direction:column;align-items:center;gap:.8rem}
        .dash-ring{--pct:0;display:grid;width:128px;height:128px;place-items:center;border-radius:50%;background:conic-gradient(#22c55e calc(var(--pct)*1%),rgba(148,163,184,.2) 0);box-shadow:0 0 24px rgba(34,197,94,.18)}
        .dash-ring::before{content:"";grid-area:1/1;width:100px;height:100px;border-radius:50%;background:#0f1a30}
        .dash-ring-center{grid-area:1/1;z-index:1;text-align:center}
        .dash-ring-center strong{display:block;color:#4ade80;font-size:1.35rem;font-weight:800;font-variant-numeric:tabular-nums}
        .dash-ring-center span{display:block;color:#94a3b8;font-size:.55rem;font-weight:700;text-transform:uppercase}
        .dash-action-stats{display:grid;width:100%;grid-template-columns:repeat(3,minmax(0,1fr));gap:.4rem;margin:0;padding:0;list-style:none}
        .dash-action-stats li{display:flex;flex-direction:column;gap:.1rem;padding:.4rem .5rem;border-radius:.5rem;background:rgba(10,14,26,.5)}
        .dash-action-stats span{color:#94a3b8;font-size:.55rem;font-weight:700;text-transform:uppercase}
        .dash-action-stats strong{font-size:1.1rem;font-variant-numeric:tabular-nums}
        .dash-action-stats small{color:#8a9bb3;font-size:.54rem;line-height:1.2}
        .stat-total strong{color:#e2e8f0}.stat-done strong{color:#4ade80}.stat-overdue strong{color:#fb7185}
        .dash-segbar{display:flex;height:6px;overflow:hidden;margin-top:.8rem;border-radius:6px;background:rgba(148,163,184,.22)}
        .seg-done{background:#22c55e;width:0;transition:width .6s}.seg-overdue{background:#fb7185;width:0;transition:width .6s}
        .dash-meters{display:grid;gap:.75rem;margin:0;padding:0;list-style:none}
        .meter-top{display:flex;justify-content:space-between;align-items:baseline}
        .meter-top span{color:#cbd5e1;font-size:.72rem;font-weight:700}
        .meter-top strong{color:#fb7185;font-size:1rem;font-variant-numeric:tabular-nums}
        .meter-track{height:7px;margin:.3rem 0 .2rem;overflow:hidden;border-radius:7px;background:rgba(148,163,184,.2)}
        .meter-track>span{display:block;width:0;height:100%;border-radius:inherit;background:linear-gradient(90deg,#22c55e,#4ade80);transition:width .6s}
        .dash-meters small{color:#8a9bb3;font-size:.6rem}
        .dash-financial{--d-accent:var(--tone-violet);grid-column:1/-1;background:linear-gradient(145deg,var(--sheet-2),var(--sheet));border-color:var(--line);box-shadow:var(--glass-shadow);color:var(--ink)}
        .dash-financial .dash-note{color:var(--ink-2)}
        .dash-fin-layout{display:grid;grid-template-columns:minmax(0,1.55fr) minmax(270px,.85fr);gap:.65rem}
        .fin-amount-grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:.55rem}
        .fin-highlight-grid{display:grid;align-content:start;gap:.55rem}
        .fin-tile{display:flex;min-width:0;flex-direction:column;justify-content:space-between;gap:.4rem;padding:.8rem .9rem;border:1px solid var(--line);border-top:3px solid var(--f,var(--tone-violet));border-radius:.75rem;background:var(--glass-bg);color:var(--ink)}
        .fin-tile>span{color:var(--ink-2);font-size:.68rem;font-weight:750;letter-spacing:.025em;text-transform:uppercase}
        .fin-tile>span i{margin-right:.25rem;color:var(--f,var(--tone-violet))}
        .fin-tile>strong{color:var(--f,var(--tone-violet));font-size:clamp(.95rem,1.2vw,1.2rem);font-weight:800;line-height:1.4;font-variant-numeric:tabular-nums;overflow-wrap:anywhere}
        .fin-tile>small{color:var(--ink-2);font-size:.65rem;line-height:1.4}
        .fin-po{--f:var(--tone-cyan)}.fin-ct{--f:var(--tone-violet)}.fin-before{--f:var(--tone-slate)}.fin-after{--f:var(--tone-indigo)}
        .fin-savings{--f:var(--tone-emerald);background:linear-gradient(145deg,var(--bg-emerald),var(--sheet));border-color:color-mix(in srgb,var(--tone-emerald) 32%,var(--line))}
        .fin-savings>strong{font-size:clamp(1.05rem,1.45vw,1.4rem)}
        .fin-mini{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:.5rem;align-content:space-between;background:var(--sheet-2)}
        .fin-mini-metric{display:flex;flex-direction:column;gap:.15rem}
        .fin-mini-metric>span{color:var(--ink-2);font-size:.62rem;font-weight:750;letter-spacing:.025em;text-transform:uppercase}
        .fin-mini-metric>strong{color:var(--tone-amber);font-size:1.35rem;font-variant-numeric:tabular-nums}
        .fin-mini>small{grid-column:1/-1}
        @media(prefers-reduced-motion:reduce){.dash-split span,.dash-segbar span,.meter-track>span{transition:none}}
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
        .dop-table td:last-child,.dop-action-table td:last-child{position:sticky;right:0;z-index:2;background:#fff;box-shadow:-8px 0 8px -8px rgba(15,23,42,.25)}
        .dop-table th:last-child,.dop-action-table th:last-child{position:sticky;right:0;z-index:3}
        .dop-table tbody tr:hover td:last-child,.dop-action-table tbody tr:hover td:last-child{background:#f1f5f9}
        .dop-action-table tr.table-danger td:last-child{background:#f8d7da}
        .dop-action-progress .progress{height:.45rem}
        .dop-action-error{white-space:pre-wrap}
        .dop-table-footer{display:flex;align-items:center;justify-content:space-between;gap:1rem;padding:.75rem 1rem;border-top:1px solid var(--dop-line);color:var(--dop-muted);font-size:.8rem}
        .dop-pagination{display:flex;align-items:center;gap:.65rem}
        @media(max-width:1200px){.dash-hero{grid-column:span 7}.dash-actions{grid-column:span 5}.dash-quality{grid-column:1/-1}}
        @media(max-width:760px){.dop-dash{grid-template-columns:minmax(0,1fr)}.dash-hero,.dash-actions,.dash-quality{grid-column:1/-1}.dash-hero-main{grid-template-columns:1fr}.dop-group-meta{display:none}}
        @media(max-width:650px){.dop-page-header{align-items:flex-start;flex-direction:column;padding:1rem}.dop-page-header>div:last-child{width:100%}.dash-chips{grid-template-columns:repeat(2,minmax(0,1fr))}.dop-toolbar{align-items:stretch;flex-direction:column}.dop-toolbar-tools>*{flex:1}.dop-search{width:100%}.dop-register-tabs .nav-link{flex:1}.dop-table-footer{align-items:flex-start;flex-direction:column}.dop-pagination{flex-wrap:wrap}.dop-group-heading-identity strong{font-size:.9rem}}
        @media(max-width:760px){.dash-fin-layout{grid-template-columns:minmax(0,1fr)}}
        @media(max-width:420px){.fin-amount-grid,.fin-mini{grid-template-columns:minmax(0,1fr)}}
    </style>
    <script src="<%= ResolveUrl("~/Scripts/dpm_dop_procurement_register.js") %>?v=<%= System.IO.File.GetLastWriteTime(Server.MapPath("~/Scripts/dpm_dop_procurement_register.js")).Ticks %>"></script>
</asp:Content>
