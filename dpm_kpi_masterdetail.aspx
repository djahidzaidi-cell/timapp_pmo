<%@ Page Language="C#" AutoEventWireup="true" CodeFile="dpm_kpi_masterdetail.aspx.cs" Inherits="TIM_App.dpm_kpi_masterdetail" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>SARPI Spa - DPM KPI Dashboard | Performance Management Suite</title>
    
    <!-- AG Grid Enterprise CSS & JS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/ag-grid-enterprise@31.3.2/styles/ag-grid.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/ag-grid-enterprise@31.3.2/styles/ag-theme-alpine.css">
    <script src="https://cdn.jsdelivr.net/npm/ag-grid-enterprise@31.3.2/dist/ag-grid-enterprise.min.js"></script>
    
    <!-- jQuery & Font Awesome -->
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        
        body {
            font-family: 'Inter', sans-serif;
            background: #f5f7fb;
            color: #1e293b;
        }
        
        /* Modern Header with Company Branding */
        .header {
            background: linear-gradient(135deg, #0f2b3d 0%, #1b4f72 100%);
            color: white;
            padding: 24px 32px;
            margin-bottom: 24px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
            position: relative;
            overflow: hidden;
        }
        
        .header::before {
            content: "SARPI Spa";
            position: absolute;
            right: 20px;
            bottom: 10px;
            font-size: 48px;
            font-weight: 800;
            opacity: 0.08;
            pointer-events: none;
        }
        
        .header h1 {
            font-size: 28px;
            font-weight: 600;
            letter-spacing: -0.5px;
            margin-bottom: 8px;
        }
        
        .header h1 i {
            margin-right: 12px;
            color: #60a5fa;
        }
        
        .header p {
            font-size: 14px;
            opacity: 0.85;
            margin-bottom: 12px;
        }
        
        .stats-container {
            display: flex;
            gap: 24px;
            flex-wrap: wrap;
            margin-top: 16px;
        }
        
        .stat-card {
            background: rgba(255,255,255,0.12);
            backdrop-filter: blur(10px);
            border-radius: 12px;
            padding: 12px 20px;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        
        .stat-card i {
            font-size: 28px;
            opacity: 0.9;
        }
        
        .stat-info h4 {
            font-size: 11px;
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 1px;
            opacity: 0.7;
            margin-bottom: 4px;
        }
        
        .stat-info .value {
            font-size: 24px;
            font-weight: 700;
        }
        
        .connection-status {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: rgba(0,0,0,0.3);
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 11px;
            margin-top: 12px;
        }
        
        /* Toolbar */
        .toolbar {
            background: white;
            padding: 16px 24px;
            border-radius: 16px;
            margin: 0 24px 24px 24px;
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
            align-items: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.04);
            border: 1px solid #e9eef3;
        }
        
        .btn-group {
            display: flex;
            gap: 8px;
            border-right: 1px solid #e2e8f0;
            padding-right: 16px;
            margin-right: 8px;
        }
        
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-size: 13px;
            font-weight: 500;
            transition: all 0.2s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            font-family: 'Inter', sans-serif;
        }
        
        .btn-primary { background: #1e4668; color: white; }
        .btn-primary:hover { background: #0f3552; transform: translateY(-1px); }
        .btn-success { background: #059669; color: white; }
        .btn-success:hover { background: #047857; transform: translateY(-1px); }
        .btn-danger { background: #dc2626; color: white; }
        .btn-danger:hover { background: #b91c1c; }
        .btn-warning { background: #d97706; color: white; }
        .btn-warning:hover { background: #b45309; }
        .btn-secondary { background: #64748b; color: white; }
        .btn-secondary:hover { background: #475569; }
        .btn-info { background: #0891b2; color: white; }
        .btn-info:hover { background: #0e7490; }
        
        .search-box {
            padding: 8px 16px;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            width: 280px;
            font-size: 13px;
            font-family: 'Inter', sans-serif;
            transition: all 0.2s;
        }
        
        .search-box:focus {
            outline: none;
            border-color: #1e4668;
            box-shadow: 0 0 0 3px rgba(30,70,104,0.1);
        }
        
        .grid-container {
            margin: 0 24px;
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 4px 20px rgba(0,0,0,0.05);
            border: 1px solid #e9eef3;
        }
        
        #myGrid {
            height: 550px;
            width: 100%;
        }
        
        .status-bar {
            background: white;
            padding: 12px 24px;
            border-radius: 12px;
            margin: 16px 24px;
            font-size: 12px;
            display: flex;
            justify-content: space-between;
            border: 1px solid #e9eef3;
            color: #475569;
        }
        
        .loading-overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.6);
            backdrop-filter: blur(4px);
            z-index: 2000;
            justify-content: center;
            align-items: center;
        }
        
        .loading-content {
            background: white;
            padding: 32px;
            border-radius: 24px;
            text-align: center;
            box-shadow: 0 20px 40px rgba(0,0,0,0.2);
        }
        
        .spinner {
            width: 48px;
            height: 48px;
            border: 4px solid #e2e8f0;
            border-top-color: #1e4668;
            border-radius: 50%;
            animation: spin 0.8s linear infinite;
            margin: 0 auto 16px;
        }
        
        @keyframes spin { to { transform: rotate(360deg); } }
        
        .ag-theme-alpine {
            --ag-header-background-color: #f8fafc;
            --ag-header-foreground-color: #1e293b;
            --ag-header-font-weight: 600;
            --ag-font-family: 'Inter', sans-serif;
            --ag-font-size: 13px;
            --ag-border-color: #e9eef3;
        }
        
        .detail-grid-wrapper {
            padding: 16px;
            background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
            border-radius: 12px;
            margin: 8px;
        }
        
        .detail-title {
            font-weight: 600;
            font-size: 14px;
            margin-bottom: 16px;
            color: #1e4668;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.5);
            backdrop-filter: blur(4px);
            z-index: 1500;
            justify-content: center;
            align-items: center;
        }
        
        .modal-content {
            background: white;
            border-radius: 24px;
            width: 600px;
            max-width: 90%;
            max-height: 85%;
            overflow-y: auto;
            box-shadow: 0 25px 50px -12px rgba(0,0,0,0.25);
        }
        
        .modal-header {
            padding: 20px 24px;
            border-bottom: 1px solid #e9eef3;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .modal-header h2 { font-size: 20px; font-weight: 600; color: #1e293b; }
        .modal-body { padding: 24px; }
        
        .form-group { margin-bottom: 20px; }
        .form-group label {
            display: block;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: #64748b;
            margin-bottom: 6px;
        }
        
        .form-group input, .form-group select {
            width: 100%;
            padding: 10px 14px;
            border: 1px solid #e2e8f0;
            border-radius: 10px;
            font-size: 14px;
            font-family: 'Inter', sans-serif;
        }
        
        .form-group input:focus {
            outline: none;
            border-color: #1e4668;
            box-shadow: 0 0 0 3px rgba(30,70,104,0.1);
        }
        
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
        .modal-footer { padding: 16px 24px; border-top: 1px solid #e9eef3; display: flex; justify-content: flex-end; gap: 12px; }
        .close { cursor: pointer; font-size: 24px; color: #94a3b8; transition: color 0.2s; }
        .close:hover { color: #1e293b; }
        
        .sample-badge {
            background: #fef3c7;
            color: #b45309;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 500;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
        
        @media (max-width: 768px) {
            .toolbar { flex-direction: column; align-items: stretch; margin: 12px; }
            .btn-group { border-right: none; padding-right: 0; justify-content: center; }
            .stats-container { flex-direction: column; gap: 12px; }
            .grid-container { margin: 12px; }
            .form-row { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePageMethods="true" />
        
        <div class="header">
            <h1><i class="fas fa-water"></i> SARPI Spa - DPM KPI Dashboard</h1>
            <p>Algeria Mega Projects | Performance Monitoring | Master-Detail Analytics</p>
            <div class="stats-container">
                <div class="stat-card">
                    <i class="fas fa-database"></i>
                    <div class="stat-info">
                        <h4>Total Projects</h4>
                        <div class="value" id="totalRecords">0</div>
                    </div>
                </div>
                <div class="stat-card">
                    <i class="fas fa-dollar-sign"></i>
                    <div class="stat-info">
                        <h4>Total Budget</h4>
                        <div class="value" id="totalBudget">$0</div>
                    </div>
                </div>
                <div class="stat-card">
                    <i class="fas fa-chart-pie"></i>
                    <div class="stat-info">
                        <h4>Avg Performance</h4>
                        <div class="value" id="avgCompletion">0%</div>
                    </div>
                </div>
                <div class="stat-card">
                    <i class="fas fa-flag-checkered"></i>
                    <div class="stat-info">
                        <h4>Active Projects</h4>
                        <div class="value" id="activeProjects">0</div>
                    </div>
                </div>
            </div>
            <div class="connection-status" id="connStatus">
                <i class="fas fa-plug"></i> <span id="connText">Connecting to database...</span>
            </div>
        </div>
        
        <div class="toolbar">
            <div class="btn-group">
                <button type="button" class="btn btn-primary" onclick="openAddModal()"><i class="fas fa-plus"></i> New Project</button>
                <button type="button" class="btn btn-danger" onclick="deleteSelected()"><i class="fas fa-trash"></i> Delete</button>
                <button type="button" class="btn btn-secondary" onclick="refreshData()"><i class="fas fa-sync-alt"></i> Refresh</button>
            </div>
            <div class="btn-group">
                <button type="button" class="btn btn-success" onclick="exportToExcel()"><i class="fas fa-file-excel"></i> Excel</button>
                <button type="button" class="btn btn-secondary" onclick="exportToCsv()"><i class="fas fa-file-csv"></i> CSV</button>
                <button type="button" class="btn btn-outline" onclick="copyToClipboard()"><i class="fas fa-copy"></i> Copy</button>
            </div>
            <div class="btn-group">
                <button type="button" class="btn btn-warning" onclick="togglePivotMode()"><i class="fas fa-chart-pie"></i> Pivot</button>
                <button type="button" class="btn btn-warning" onclick="toggleGrouping()"><i class="fas fa-layer-group"></i> Group</button>
                <button type="button" class="btn btn-info" onclick="showAnalytics()"><i class="fas fa-chart-bar"></i> Analytics</button>
            </div>
            <div class="btn-group">
                <button type="button" class="btn btn-primary" onclick="expandAllRows()"><i class="fas fa-expand-alt"></i> Expand All</button>
                <button type="button" class="btn btn-secondary" onclick="collapseAllRows()"><i class="fas fa-compress-alt"></i> Collapse All</button>
            </div>
            <input type="text" id="quickFilter" class="search-box" placeholder="🔍 Search by Project, Entity, or KPI..." onkeyup="onQuickFilter()">
        </div>
        
        <div class="grid-container">
            <div id="myGrid" class="ag-theme-alpine"></div>
        </div>
        
        <div class="status-bar">
            <span><i class="fas fa-info-circle" style="color: #60a5fa;"></i> <span id="statusMsg">Ready</span></span>
            <span><i class="fas fa-mouse-pointer"></i> Right-click for context menu | Double-click to edit | Drag to group/pivot</span>
        </div>
        
        <!-- Modal -->
        <div id="recordModal" class="modal">
            <div class="modal-content">
                <div class="modal-header">
                    <h2 id="modalTitle">Add New Project</h2>
                    <span class="close" onclick="closeModal()">&times;</span>
                </div>
                <div class="modal-body">
                    <div class="form-row">
                        <div class="form-group">
                            <label><i class="fas fa-building"></i> Entity *</label>
                            <input type="text" id="txtEntite" placeholder="e.g., SARPI Spa Mostaganem" />
                        </div>
                        <div class="form-group">
                            <label><i class="fas fa-tag"></i> KPI ID *</label>
                            <input type="text" id="txtKPIId" placeholder="e.g., DESAL-MOSTA-001" />
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label><i class="fas fa-calendar"></i> Date</label>
                            <input type="date" id="txtDate" />
                        </div>
                        <div class="form-group">
                            <label><i class="fas fa-chart-line"></i> Planned Value (PV)</label>
                            <input type="number" step="any" id="txtPV" placeholder="0.00" />
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label><i class="fas fa-check-circle"></i> Earned Value (EV)</label>
                            <input type="number" step="any" id="txtEV" placeholder="0.00" />
                        </div>
                        <div class="form-group">
                            <label><i class="fas fa-dollar-sign"></i> Budget (BAC)</label>
                            <input type="number" step="any" id="txtBAC" placeholder="0.00" />
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label><i class="fas fa-coins"></i> Actual Cost (AC)</label>
                            <input type="number" step="any" id="txtAC" placeholder="0.00" />
                        </div>
                        <div class="form-group">
                            <label><i class="fas fa-user"></i> Project Manager</label>
                            <input type="text" id="txtRecordedBy" placeholder="Name" />
                        </div>
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-calendar-alt"></i> Recorded Date</label>
                        <input type="date" id="txtRecordedDate" />
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" onclick="closeModal()">Cancel</button>
                    <button type="button" class="btn btn-primary" onclick="saveRecord()">Save Project</button>
                </div>
            </div>
        </div>
        
        <div id="loadingOverlay" class="loading-overlay">
            <div class="loading-content">
                <div class="spinner"></div>
                <p>Loading project data...</p>
            </div>
        </div>
    </form>

    <script type="text/javascript">
        let gridApi = null;
        let masterData = [];
        let editId = null;
        let pivotActive = false;
        let groupActive = true;
        let isUsingSampleData = false;
        
        // ============================================================
        // SAMPLE DATA - SARPI Spa Algeria Projects
        // ============================================================
        function getSampleData() {
            return [
                { 
                    Id: 1, 
                    Entite: "SARPI Spa - Mostaganem", 
                    DPM_KPI_Id: "DESAL-MOSTA-001", 
                    Date: "2024-06-15", 
                    Scheduled_Progress_PV: 78.5, 
                    Actual_Progress_EV: 72.3, 
                    Budget_BAC: 450000000, 
                    Costs_AC: 468000000, 
                    Recorded_By: "Mohamed Benali", 
                    Recorded_Date: "2024-06-20",
                    ProjectName: "Usine de Dessalement d'Eau de Mer Mostaganem",
                    ProjectType: "EPC - Desalination",
                    Location: "Mostaganem, Algérie"
                },
                { 
                    Id: 2, 
                    Entite: "SARPI Spa - Tipaza", 
                    DPM_KPI_Id: "DESAL-TIPA-002", 
                    Date: "2024-07-10", 
                    Scheduled_Progress_PV: 65.2, 
                    Actual_Progress_EV: 58.7, 
                    Budget_BAC: 380000000, 
                    Costs_AC: 395000000, 
                    Recorded_By: "Karim Boudiaf", 
                    Recorded_Date: "2024-07-15",
                    ProjectName: "Station de Dessalement Tipaza (Cap Djinet)",
                    ProjectType: "EPC - Desalination",
                    Location: "Tipaza, Algérie"
                },
                { 
                    Id: 3, 
                    Entite: "SARPI Spa - Oran", 
                    DPM_KPI_Id: "DESAL-ORAN-003", 
                    Date: "2024-08-05", 
                    Scheduled_Progress_PV: 92.0, 
                    Actual_Progress_EV: 88.5, 
                    Budget_BAC: 520000000, 
                    Costs_AC: 535000000, 
                    Recorded_By: "Samir Hadjadj", 
                    Recorded_Date: "2024-08-10",
                    ProjectName: "Usine de Dessalement El Maleh (Oran)",
                    ProjectType: "EPC - Desalination",
                    Location: "Oran, Algérie"
                },
                { 
                    Id: 4, 
                    Entite: "SARPI Spa - Béjaïa", 
                    DPM_KPI_Id: "DESAL-BEJA-004", 
                    Date: "2024-05-20", 
                    Scheduled_Progress_PV: 45.3, 
                    Actual_Progress_EV: 42.1, 
                    Budget_BAC: 310000000, 
                    Costs_AC: 325000000, 
                    Recorded_By: "Nadia Khelladi", 
                    Recorded_Date: "2024-05-25",
                    ProjectName: "Station de Dessalement Toudja (Béjaïa)",
                    ProjectType: "EPC - Desalination",
                    Location: "Béjaïa, Algérie"
                },
                { 
                    Id: 5, 
                    Entite: "SARPI Spa - Alger", 
                    DPM_KPI_Id: "DESAL-ALGER-005", 
                    Date: "2024-09-01", 
                    Scheduled_Progress_PV: 35.8, 
                    Actual_Progress_EV: 30.2, 
                    Budget_BAC: 490000000, 
                    Costs_AC: 510000000, 
                    Recorded_By: "Lyes Mebarki", 
                    Recorded_Date: "2024-09-05",
                    ProjectName: "Usine de Dessalement Hammam Melouane (Alger)",
                    ProjectType: "EPC - Desalination",
                    Location: "Alger, Algérie"
                },
                { 
                    Id: 6, 
                    Entite: "SARPI Spa - Skikda", 
                    DPM_KPI_Id: "REF-SKIK-006", 
                    Date: "2024-04-12", 
                    Scheduled_Progress_PV: 98.2, 
                    Actual_Progress_EV: 95.6, 
                    Budget_BAC: 620000000, 
                    Costs_AC: 640000000, 
                    Recorded_By: "Rachid Bensalah", 
                    Recorded_Date: "2024-04-18",
                    ProjectName: "Modernisation Raffinerie Skikda",
                    ProjectType: "Refinery Modernization",
                    Location: "Skikda, Algérie"
                },
                { 
                    Id: 7, 
                    Entite: "SARPI Spa - Annaba", 
                    DPM_KPI_Id: "STEEL-ANNA-007", 
                    Date: "2024-03-25", 
                    Scheduled_Progress_PV: 82.4, 
                    Actual_Progress_EV: 79.8, 
                    Budget_BAC: 750000000, 
                    Costs_AC: 770000000, 
                    Recorded_By: "Ahmed Chérif", 
                    Recorded_Date: "2024-03-30",
                    ProjectName: "Extension Complexe Sidérurgique El Hadjar",
                    ProjectType: "Industrial Infrastructure",
                    Location: "Annaba, Algérie"
                },
                { 
                    Id: 8, 
                    Entite: "SARPI Spa - Tlemcen", 
                    DPM_KPI_Id: "WATER-TLEM-008", 
                    Date: "2024-06-28", 
                    Scheduled_Progress_PV: 55.6, 
                    Actual_Progress_EV: 52.3, 
                    Budget_BAC: 280000000, 
                    Costs_AC: 295000000, 
                    Recorded_By: "Fatima Zohra", 
                    Recorded_Date: "2024-07-02",
                    ProjectName: "Système d'Irrigation Beni Bahdel",
                    ProjectType: "Water Infrastructure",
                    Location: "Tlemcen, Algérie"
                },
                { 
                    Id: 9, 
                    Entite: "SARPI Spa - Constantine", 
                    DPM_KPI_Id: "AUTOROUTE-CON-009", 
                    Date: "2024-07-18", 
                    Scheduled_Progress_PV: 72.9, 
                    Actual_Progress_EV: 68.4, 
                    Budget_BAC: 850000000, 
                    Costs_AC: 880000000, 
                    Recorded_By: "Mourad Khelifa", 
                    Recorded_Date: "2024-07-22",
                    ProjectName: "Autoroute Est-Ouest - Lot Constantine",
                    ProjectType: "Highway Construction",
                    Location: "Constantine, Algérie"
                },
                { 
                    Id: 10, 
                    Entite: "SARPI Spa - Ouargla", 
                    DPM_KPI_Id: "SOLAR-OUAR-010", 
                    Date: "2024-08-20", 
                    Scheduled_Progress_PV: 28.5, 
                    Actual_Progress_EV: 25.1, 
                    Budget_BAC: 360000000, 
                    Costs_AC: 378000000, 
                    Recorded_By: "Ali Benziane", 
                    Recorded_Date: "2024-08-25",
                    ProjectName: "Centrale Solaire Photovoltaïque",
                    ProjectType: "Renewable Energy",
                    Location: "Ouargla, Algérie"
                }
            ];
        }
        
        // Generate detail data (historical progress)
        function getDetailData(masterRow) {
            const details = [];
            const baseDate = new Date(masterRow.Date);
            for (let i = 1; i <= 4; i++) {
                const date = new Date(baseDate);
                date.setMonth(baseDate.getMonth() - i);
                details.push({
                    Id: masterRow.Id * 100 + i,
                    Entite: masterRow.Entite,
                    DPM_KPI_Id: `${masterRow.DPM_KPI_Id}_Q${i}`,
                    Date: date.toISOString().split('T')[0],
                    Scheduled_Progress_PV: Math.max(0, (masterRow.Scheduled_Progress_PV * (0.5 + i * 0.15)).toFixed(1)),
                    Actual_Progress_EV: Math.max(0, (masterRow.Actual_Progress_EV * (0.45 + i * 0.14)).toFixed(1)),
                    Budget_BAC: Math.round(masterRow.Budget_BAC * (0.6 + i * 0.12)),
                    Costs_AC: Math.round(masterRow.Costs_AC * (0.55 + i * 0.13))
                });
            }
            return details;
        }
        
        // Column Definitions
        const columnDefs = [
            { field: 'Id', headerName: 'ID', width: 70, checkboxSelection: true, headerCheckboxSelection: true, pinned: 'left', filter: 'agNumberColumnFilter' },
            { field: 'Entite', headerName: 'Project Entity', width: 200, editable: true, filter: 'agTextColumnFilter', enableRowGroup: true, enablePivot: true },
            { field: 'DPM_KPI_Id', headerName: 'Project ID', width: 150, editable: true, filter: 'agTextColumnFilter', enableRowGroup: true },
            { field: 'Date', headerName: 'Reporting Date', width: 120, editable: true, filter: 'agDateColumnFilter', valueFormatter: (p) => p.value ? new Date(p.value).toLocaleDateString('fr-FR') : '-' },
            { field: 'Scheduled_Progress_PV', headerName: 'Planned Progress (PV) %', width: 170, editable: true, type: 'numericColumn', filter: 'agNumberColumnFilter', valueFormatter: (p) => p.value ? p.value + '%' : '-', aggFunc: 'avg' },
            { field: 'Actual_Progress_EV', headerName: 'Actual Progress (EV) %', width: 170, editable: true, type: 'numericColumn', filter: 'agNumberColumnFilter', valueFormatter: (p) => p.value ? p.value + '%' : '-', aggFunc: 'avg' },
            { field: 'Budget_BAC', headerName: 'Budget (DZD)', width: 160, editable: true, type: 'numericColumn', filter: 'agNumberColumnFilter', valueFormatter: (p) => p.value ? p.value.toLocaleString() + ' DA' : '-', aggFunc: 'sum', cellStyle: { fontWeight: 'bold', color: '#059669' } },
            { field: 'Costs_AC', headerName: 'Actual Costs (DZD)', width: 160, editable: true, type: 'numericColumn', filter: 'agNumberColumnFilter', valueFormatter: (p) => p.value ? p.value.toLocaleString() + ' DA' : '-', aggFunc: 'sum' },
            { 
                headerName: 'CPI', field: 'cpi', width: 90,
                valueGetter: (p) => {
                    const ev = p.data?.Actual_Progress_EV;
                    const ac = p.data?.Costs_AC;
                    if (ev && ac && ac !== 0) return (ev / ac).toFixed(2);
                    return '-';
                },
                cellStyle: (p) => {
                    const val = p.value;
                    if (val !== '-' && val < 0.9) return { color: '#dc2626', fontWeight: 'bold' };
                    if (val !== '-' && val >= 1) return { color: '#059669', fontWeight: 'bold' };
                    return {};
                }
            },
            {
                headerName: 'SPI', field: 'spi', width: 90,
                valueGetter: (p) => {
                    const ev = p.data?.Actual_Progress_EV;
                    const pv = p.data?.Scheduled_Progress_PV;
                    if (ev && pv && pv !== 0) return (ev / pv).toFixed(2);
                    return '-';
                },
                cellStyle: (p) => {
                    const val = p.value;
                    if (val !== '-' && val < 0.9) return { color: '#dc2626' };
                    if (val !== '-' && val >= 1) return { color: '#059669' };
                    return {};
                }
            },
            { field: 'Recorded_By', headerName: 'Project Manager', width: 160, editable: true, filter: 'agTextColumnFilter' },
            { field: 'Recorded_Date', headerName: 'Recorded Date', width: 130, editable: true, filter: 'agDateColumnFilter', valueFormatter: (p) => p.value ? new Date(p.value).toLocaleDateString('fr-FR') : '-' }
        ];
        
        // Detail Column Definitions
        const detailColDefs = [
            { field: 'Id', headerName: 'ID', width: 80 },
            { field: 'Entite', headerName: 'Entity', width: 180 },
            { field: 'DPM_KPI_Id', headerName: 'Quarter ID', width: 130 },
            { field: 'Date', headerName: 'Date', width: 110, valueFormatter: (p) => p.value ? new Date(p.value).toLocaleDateString('fr-FR') : '-' },
            { field: 'Scheduled_Progress_PV', headerName: 'Planned %', width: 120, valueFormatter: (p) => p.value ? p.value + '%' : '-' },
            { field: 'Actual_Progress_EV', headerName: 'Actual %', width: 120, valueFormatter: (p) => p.value ? p.value + '%' : '-' },
            { field: 'Budget_BAC', headerName: 'Budget (DZD)', width: 150, valueFormatter: (p) => p.value ? p.value.toLocaleString() + ' DA' : '-' },
            { field: 'Costs_AC', headerName: 'Costs (DZD)', width: 150, valueFormatter: (p) => p.value ? p.value.toLocaleString() + ' DA' : '-' }
        ];
        
        // Detail Cell Renderer
        class DetailRenderer {
            init(params) {
                const wrapper = document.createElement('div');
                wrapper.className = 'detail-grid-wrapper';
                
                const title = document.createElement('div');
                title.className = 'detail-title';
                title.innerHTML = `<i class="fas fa-chart-line"></i> Quarterly Progress History - ${params.data.Entite}`;
                wrapper.appendChild(title);
                
                const gridDiv = document.createElement('div');
                gridDiv.style.height = '220px';
                gridDiv.style.width = '100%';
                wrapper.appendChild(gridDiv);
                
                const detailData = getDetailData(params.data);
                
                new agGrid.Grid(gridDiv, {
                    columnDefs: detailColDefs,
                    rowData: detailData,
                    defaultColDef: { sortable: true, filter: true, resizable: true },
                    pagination: true,
                    paginationPageSize: 4
                });
                
                this.eGui = wrapper;
            }
            getGui() { return this.eGui; }
            refresh() { return true; }
        }
        
        // Load data from server or use sample
        function loadData() {
            showLoading(true);
            updateStatus('Connecting to SQL Server...');
            
            $.ajax({
                type: "POST",
                url: window.location.pathname + "/GetAllKpiRecords",
                contentType: "application/json; charset=utf-8",
                data: "{}",
                dataType: "json",
                timeout: 10000,
                success: function(response) {
                    const result = response.d || response;
                    if (result.success && result.data && result.data.length > 0) {
                        masterData = result.data;
                        isUsingSampleData = false;
                        document.getElementById('connStatus').innerHTML = '<i class="fas fa-database"></i> <span style="color: #86efac;">✓ Connected to SQL Server</span>';
                        updateStatus(`Loaded ${masterData.length} projects from database`);
                    } else {
                        useSampleData();
                    }
                    if (gridApi) {
                        gridApi.setGridOption('rowData', masterData);
                        updateDashboardStats();
                    }
                    showLoading(false);
                },
                error: function(xhr, status, error) {
                    console.warn('SQL Server connection failed, using sample data');
                    useSampleData();
                    showLoading(false);
                }
            });
        }
        
        function useSampleData() {
            masterData = getSampleData();
            isUsingSampleData = true;
            document.getElementById('connStatus').innerHTML = '<i class="fas fa-flask"></i> <span style="color: #fcd34d;">📊 Using Sample Data (SARPI Algeria Projects)</span>';
            updateStatus('Using sample data - SARPI Spa Algeria mega projects');
            if (gridApi) {
                gridApi.setGridOption('rowData', masterData);
                updateDashboardStats();
            }
        }
        
        function updateDashboardStats() {
            const total = masterData.length;
            const totalBudget = masterData.reduce((sum, r) => sum + (r.Budget_BAC || 0), 0);
            const avgProgress = masterData.reduce((sum, r) => sum + (r.Actual_Progress_EV || 0), 0) / (total || 1);
            const activeProjects = masterData.filter(r => (r.Actual_Progress_EV || 0) < 95).length;
            
            document.getElementById('totalRecords').innerHTML = total;
            document.getElementById('totalBudget').innerHTML = totalBudget.toLocaleString() + ' DA';
            document.getElementById('avgCompletion').innerHTML = Math.round(avgProgress) + '%';
            document.getElementById('activeProjects').innerHTML = activeProjects;
        }
        
        // CRUD Operations
        function openAddModal() {
            editId = null;
            document.getElementById('modalTitle').innerHTML = 'Add New Project';
            clearForm();
            document.getElementById('recordModal').style.display = 'flex';
        }
        
        function editRecord(record) {
            editId = record.Id;
            document.getElementById('modalTitle').innerHTML = 'Edit Project';
            document.getElementById('txtEntite').value = record.Entite || '';
            document.getElementById('txtKPIId').value = record.DPM_KPI_Id || '';
            document.getElementById('txtDate').value = record.Date ? record.Date.split('T')[0] : '';
            document.getElementById('txtPV').value = record.Scheduled_Progress_PV || '';
            document.getElementById('txtEV').value = record.Actual_Progress_EV || '';
            document.getElementById('txtBAC').value = record.Budget_BAC || '';
            document.getElementById('txtAC').value = record.Costs_AC || '';
            document.getElementById('txtRecordedBy').value = record.Recorded_By || '';
            document.getElementById('txtRecordedDate').value = record.Recorded_Date ? record.Recorded_Date.split('T')[0] : new Date().toISOString().split('T')[0];
            document.getElementById('recordModal').style.display = 'flex';
        }
        
        function saveRecord() {
            const record = {
                Entite: document.getElementById('txtEntite').value,
                DPM_KPI_Id: document.getElementById('txtKPIId').value,
                Date: document.getElementById('txtDate').value,
                Scheduled_Progress_PV: parseFloat(document.getElementById('txtPV').value) || null,
                Actual_Progress_EV: parseFloat(document.getElementById('txtEV').value) || null,
                Budget_BAC: parseFloat(document.getElementById('txtBAC').value) || null,
                Costs_AC: parseFloat(document.getElementById('txtAC').value) || null,
                Recorded_By: document.getElementById('txtRecordedBy').value,
                Recorded_Date: document.getElementById('txtRecordedDate').value
            };
            
            if (!record.Entite || !record.DPM_KPI_Id) {
                alert('Please fill in Entity and Project ID fields');
                return;
            }
            
            if (isUsingSampleData) {
                if (editId) {
                    const index = masterData.findIndex(r => r.Id === editId);
                    if (index !== -1) masterData[index] = { ...masterData[index], ...record };
                } else {
                    const newId = Math.max(...masterData.map(r => r.Id)) + 1;
                    masterData.push({ Id: newId, ...record });
                }
                gridApi.setGridOption('rowData', [...masterData]);
                updateDashboardStats();
                alert(editId ? 'Project updated!' : 'Project added!');
                closeModal();
            } else {
                showLoading(true);
                const url = editId ? window.location.pathname + "/UpdateKpiRecord" : window.location.pathname + "/InsertKpiRecord";
                const data = editId ? { id: editId, record: record } : { record: record };
                
                $.ajax({
                    type: "POST",
                    url: url,
                    contentType: "application/json; charset=utf-8",
                    data: JSON.stringify(data),
                    dataType: "json",
                    success: function(response) {
                        const result = response.d || response;
                        if (result.success) {
                            alert(editId ? 'Project updated!' : 'Project added!');
                            closeModal();
                            loadData();
                        } else { alert('Error: ' + (result.message || 'Unknown error')); }
                        showLoading(false);
                    },
                    error: function() { alert('Error saving record'); showLoading(false); }
                });
            }
        }
        
        function deleteSelected() {
            const selected = gridApi.getSelectedRows();
            if (selected.length === 0) { alert('Please select at least one project to delete'); return; }
            if (confirm(`Delete ${selected.length} project(s)? This action cannot be undone.`)) {
                if (isUsingSampleData) {
                    const idsToDelete = new Set(selected.map(r => r.Id));
                    masterData = masterData.filter(r => !idsToDelete.has(r.Id));
                    gridApi.setGridOption('rowData', [...masterData]);
                    updateDashboardStats();
                    alert(`${selected.length} project(s) deleted`);
                } else {
                    showLoading(true);
                    const ids = selected.map(r => r.Id);
                    $.ajax({
                        type: "POST",
                        url: window.location.pathname + "/DeleteKpiRecords",
                        contentType: "application/json; charset=utf-8",
                        data: JSON.stringify({ ids: ids }),
                        dataType: "json",
                        success: function(response) {
                            const result = response.d || response;
                            if (result.success) {
                                alert(`${ids.length} project(s) deleted`);
                                loadData();
                            } else { alert('Error: ' + (result.message || 'Unknown error')); }
                            showLoading(false);
                        },
                        error: function() { alert('Error deleting records'); showLoading(false); }
                    });
                }
            }
        }
        
        function clearForm() {
            document.getElementById('txtEntite').value = '';
            document.getElementById('txtKPIId').value = '';
            document.getElementById('txtDate').value = '';
            document.getElementById('txtPV').value = '';
            document.getElementById('txtEV').value = '';
            document.getElementById('txtBAC').value = '';
            document.getElementById('txtAC').value = '';
            document.getElementById('txtRecordedBy').value = '';
            document.getElementById('txtRecordedDate').value = new Date().toISOString().split('T')[0];
        }
        
        function closeModal() { document.getElementById('recordModal').style.display = 'none'; editId = null; }
        function refreshData() { loadData(); }
        function exportToExcel() { gridApi?.exportDataAsExcel({ fileName: 'SARPI_Projects_Export.xlsx' }); }
        function exportToCsv() { gridApi?.exportDataAsCsv({ fileName: 'SARPI_Projects_Export.csv' }); }
        function copyToClipboard() { gridApi?.copySelectedRowsToClipboard(); updateStatus('Copied to clipboard'); }
        function togglePivotMode() { pivotActive = !pivotActive; gridApi?.setGridOption('pivotMode', pivotActive); updateStatus(pivotActive ? 'Pivot Mode Active' : 'Pivot Mode Off'); }
        function toggleGrouping() { groupActive = !groupActive; gridApi?.setGridOption('rowGroupPanelShow', groupActive ? 'always' : 'never'); }
        function expandAllRows() { gridApi?.forEachNode(node => gridApi.setRowNodeExpanded(node, true)); }
        function collapseAllRows() { gridApi?.forEachNode(node => gridApi.setRowNodeExpanded(node, false)); }
        function onQuickFilter() { gridApi?.setGridOption('quickFilterText', document.getElementById('quickFilter').value); }
        
        function showAnalytics() {
            const totalBudget = masterData.reduce((s, r) => s + (r.Budget_BAC || 0), 0);
            const totalCosts = masterData.reduce((s, r) => s + (r.Costs_AC || 0), 0);
            const avgCpi = (masterData.reduce((s, r) => {
                const ev = r.Actual_Progress_EV, ac = r.Costs_AC;
                return s + (ev && ac && ac !== 0 ? ev / ac : 0);
            }, 0) / masterData.length || 0).toFixed(2);
            
            alert(`📊 SARPI Spa - Project Analytics\n\n` +
                  `🏗️ Total Projects: ${masterData.length}\n` +
                  `💰 Total Budget: ${totalBudget.toLocaleString()} DA\n` +
                  `💸 Total Costs: ${totalCosts.toLocaleString()} DA\n` +
                  `📈 Budget Variance: ${(totalBudget - totalCosts).toLocaleString()} DA\n` +
                  `🎯 Average CPI: ${avgCpi}\n` +
                  `✅ Active Projects: ${masterData.filter(r => (r.Actual_Progress_EV || 0) < 95).length}\n` +
                  `🏁 Completed Projects: ${masterData.filter(r => (r.Actual_Progress_EV || 0) >= 95).length}`);
        }
        
        function updateStatus(msg) {
            document.getElementById('statusMsg').innerHTML = '<i class="fas fa-clock"></i> ' + msg + ' (' + new Date().toLocaleTimeString() + ')';
            setTimeout(() => {
                if (document.getElementById('statusMsg').innerHTML.includes(msg))
                    document.getElementById('statusMsg').innerHTML = '<i class="fas fa-check-circle"></i> Ready';
            }, 3000);
        }
        
        function showLoading(show) { document.getElementById('loadingOverlay').style.display = show ? 'flex' : 'none'; }
        
        function getContextMenu(params) {
            const row = params.node?.data;
            return [
                { name: '<i class="fas fa-edit"></i> Edit Project', action: () => row && editRecord(row) },
                { name: '<i class="fas fa-copy"></i> Duplicate Project', action: () => { if(row) { const newRow = {...row, Id: null}; masterData.push(newRow); gridApi.setGridOption('rowData', [...masterData]); updateDashboardStats(); } } },
                'separator',
                { name: '<i class="fas fa-chart-line"></i> Project Statistics', action: () => row && alert(`📊 ${row.Entite}\nBudget: ${(row.Budget_BAC||0).toLocaleString()} DA\nCosts: ${(row.Costs_AC||0).toLocaleString()} DA\nProgress: ${row.Actual_Progress_EV || 0}%\nCPI: ${row.cpi || '-'}`) },
                'separator',
                { name: '<i class="fas fa-file-excel"></i> Export to Excel', action: () => gridApi?.exportDataAsExcel() },
                { name: '<i class="fas fa-print"></i> Clear Filters', action: () => { gridApi?.setFilterModel(null); gridApi?.setQuickFilter(''); document.getElementById('quickFilter').value = ''; } }
            ];
        }
        
        function initGrid() {
            const gridDiv = document.getElementById('myGrid');
            const gridOptions = {
                columnDefs: columnDefs,
                rowData: [],
                defaultColDef: { sortable: true, filter: true, resizable: true, editable: true, floatingFilter: true, enableRowGroup: true, enablePivot: true, enableValue: true },
                masterDetail: true,
                detailCellRenderer: DetailRenderer,
                detailRowAutoHeight: true,
                pivotMode: false,
                rowGroupPanelShow: 'always',
                undoRedoCellEditing: true,
                rowSelection: 'multiple',
                enableRangeSelection: true,
                enableFillHandle: true,
                enableCharts: true,
                sideBar: { toolPanels: [{ id: 'columns', labelDefault: 'Columns', iconKey: 'columns', toolPanel: 'agColumnsToolPanel' }], defaultToolPanel: 'columns' },
                statusBar: { statusPanels: [{ statusPanel: 'agTotalAndFilteredRowCountComponent' }, { statusPanel: 'agAggregationComponent' }] },
                getContextMenuItems: getContextMenu,
                pagination: true,
                paginationPageSize: 50,
                onGridReady: (params) => { gridApi = params.api; loadData(); },
                onCellValueChanged: (event) => { if (event.data?.Id) updateStatus(`Updated ${event.colDef.field}`); },
                onSelectionChanged: () => updateStats()
            };
            
            if (typeof agGrid.createGrid === 'function') gridApi = agGrid.createGrid(gridDiv, gridOptions);
            else new agGrid.Grid(gridDiv, gridOptions);
        }
        
        function updateStats() {
            const selected = gridApi?.getSelectedRows().length || 0;
            if (document.getElementById('selectedCount')) document.getElementById('selectedCount').innerHTML = selected;
        }
        
        $(document).ready(function() { initGrid(); });
    </script>
</body>
</html>