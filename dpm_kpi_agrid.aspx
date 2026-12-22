<%@ Page Language="C#" AutoEventWireup="true" CodeFile="dpm_kpi_agrid.aspx.cs" Inherits="TIM_App.dpm_kpi_agrid" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>DPM KPI Manager - AG Grid</title>
    
    <!-- AG Grid CSS & JS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/ag-grid-community@31.3.2/styles/ag-grid.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/ag-grid-community@31.3.2/styles/ag-theme-alpine.css">
    <script src="https://cdn.jsdelivr.net/npm/ag-grid-community@31.3.2/dist/ag-grid-community.min.js"></script>
    
    <!-- jQuery for AJAX -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f0f2f5;
            padding: 20px;
        }
        .header {
            background: white;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .header h1 {
            color: #1e4668;
            margin-bottom: 10px;
        }
        .toolbar {
            background: white;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
            align-items: center;
        }
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            transition: all 0.3s;
        }
        .btn-primary {
            background: #1e4668;
            color: white;
        }
        .btn-primary:hover { background: #0f3552; }
        .btn-danger {
            background: #dc3545;
            color: white;
        }
        .btn-danger:hover { background: #c82333; }
        .btn-success {
            background: #28a745;
            color: white;
        }
        .btn-success:hover { background: #218838; }
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        .btn-secondary:hover { background: #5a6268; }
        
        .search-box {
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            width: 250px;
            margin-left: auto;
        }
        
        .stats {
            display: inline-block;
            margin-left: 20px;
            padding: 8px 15px;
            background: #e9ecef;
            border-radius: 4px;
            font-size: 14px;
        }
        
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.5);
        }
        .modal-content {
            background-color: white;
            margin: 5% auto;
            padding: 20px;
            border-radius: 8px;
            width: 600px;
            max-width: 90%;
            max-height: 80%;
            overflow-y: auto;
        }
        .modal-header {
            display: flex;
            justify-content: space-between;
            margin-bottom: 20px;
            border-bottom: 1px solid #ddd;
            padding-bottom: 10px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        .form-group input, .form-group select {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }
        .close {
            cursor: pointer;
            font-size: 24px;
            font-weight: bold;
            color: #aaa;
        }
        .close:hover {
            color: #000;
        }
        .loading {
            display: none;
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.2);
            z-index: 1001;
        }
        .loading-spinner {
            border: 3px solid #f3f3f3;
            border-top: 3px solid #1e4668;
            border-radius: 50%;
            width: 30px;
            height: 30px;
            animation: spin 1s linear infinite;
            margin: 0 auto 10px;
        }
        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
        #myGrid {
            height: 600px;
            width: 100%;
            background: white;
            border-radius: 8px;
            overflow: hidden;
        }
        .status-msg {
            padding: 10px;
            margin-top: 10px;
            border-radius: 4px;
            display: none;
        }
        .status-success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        .status-error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePageMethods="true">
            <Services>
                <asp:ServiceReference Path="~/dpm_kpi_agrid.aspx" />
            </Services>
        </asp:ScriptManager>
        
        <div class="header">
            <h1><i class="fas fa-chart-line"></i> DPM KPI Management</h1>
            <p>Manage Project Progress, Earned Value, Budgets and Costs</p>
        </div>
        
        <div class="toolbar">
            <button type="button" class="btn btn-primary" onclick="openAddModal()">
                <i class="fas fa-plus"></i> Add New Record
            </button>
            <button type="button" class="btn btn-danger" onclick="deleteSelected()">
                <i class="fas fa-trash"></i> Delete Selected
            </button>
            <button type="button" class="btn btn-success" onclick="exportToExcel()">
                <i class="fas fa-file-excel"></i> Export to Excel
            </button>
            <button type="button" class="btn btn-secondary" onclick="refreshGrid()">
                <i class="fas fa-sync-alt"></i> Refresh
            </button>
            <input type="text" id="quickFilter" class="search-box" placeholder="Quick filter..." onkeyup="onQuickFilterChanged()">
            <div class="stats" id="stats">
                Records: <span id="totalRecords">0</span> | 
                Total BAC: <span id="totalBAC">$0</span>
            </div>
        </div>
        
        <div id="myGrid" class="ag-theme-alpine"></div>
        
        <!-- Modal for Add/Edit -->
        <div id="recordModal" class="modal">
            <div class="modal-content">
                <div class="modal-header">
                    <h2 id="modalTitle">Add New Record</h2>
                    <span class="close" onclick="closeModal()">&times;</span>
                </div>
                <div id="modalBody">
                    <div class="form-row">
                        <div class="form-group">
                            <label>Entity *</label>
                            <input type="text" id="txtEntite" class="form-control" />
                        </div>
                        <div class="form-group">
                            <label>DPM KPI ID *</label>
                            <input type="text" id="txtDPM_KPI_Id" class="form-control" />
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label>Date</label>
                            <input type="date" id="txtDate" class="form-control" />
                        </div>
                        <div class="form-group">
                            <label>Scheduled Progress (PV)</label>
                            <input type="number" step="any" id="txtScheduled_Progress_PV" class="form-control" />
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label>Actual Progress (EV)</label>
                            <input type="number" step="any" id="txtActual_Progress_EV" class="form-control" />
                        </div>
                        <div class="form-group">
                            <label>Budget (BAC)</label>
                            <input type="number" step="any" id="txtBudget_BAC" class="form-control" />
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label>Costs (AC)</label>
                            <input type="number" step="any" id="txtCosts_AC" class="form-control" />
                        </div>
                        <div class="form-group">
                            <label>Recorded By</label>
                            <input type="text" id="txtRecorded_By" class="form-control" />
                        </div>
                    </div>
                    <div class="form-group">
                        <label>Recorded Date</label>
                        <input type="date" id="txtRecorded_Date" class="form-control" />
                    </div>
                </div>
                <div class="modal-footer" style="margin-top: 20px; text-align: right;">
                    <button type="button" class="btn btn-secondary" onclick="closeModal()">Cancel</button>
                    <button type="button" class="btn btn-primary" onclick="saveRecord()">Save</button>
                </div>
            </div>
        </div>
        
        <div class="loading" id="loading">
            <div class="loading-spinner"></div>
            <div>Loading data...</div>
        </div>
    </form>

    <script type="text/javascript">
        let gridApi = null;
        let gridColumnApi = null;
        let currentEditId = null;
        let allData = [];
        let isGridReady = false;
        
        // Column Definitions
        const columnDefs = [
            { 
                field: 'Id', 
                headerName: 'ID', 
                width: 80, 
                checkboxSelection: true,
                headerCheckboxSelection: true,
                pinned: 'left',
                filter: 'agNumberColumnFilter'
            },
            { field: 'Entite', headerName: 'Entity', width: 150, editable: true, filter: 'agTextColumnFilter' },
            { field: 'DPM_KPI_Id', headerName: 'DPM KPI ID', width: 130, editable: true, filter: 'agTextColumnFilter' },
            { 
                field: 'Date', 
                headerName: 'Date', 
                width: 120, 
                editable: true,
                filter: 'agDateColumnFilter',
                valueFormatter: (params) => params.value ? new Date(params.value).toLocaleDateString() : ''
            },
            { 
                field: 'Scheduled_Progress_PV', 
                headerName: 'Scheduled Progress (PV)', 
                width: 170, 
                editable: true,
                filter: 'agNumberColumnFilter',
                valueFormatter: (params) => params.value ? params.value.toLocaleString() : ''
            },
            { 
                field: 'Actual_Progress_EV', 
                headerName: 'Actual Progress (EV)', 
                width: 170, 
                editable: true,
                filter: 'agNumberColumnFilter',
                valueFormatter: (params) => params.value ? params.value.toLocaleString() : ''
            },
            { 
                field: 'Budget_BAC', 
                headerName: 'Budget (BAC)', 
                width: 150, 
                editable: true,
                filter: 'agNumberColumnFilter',
                valueFormatter: (params) => params.value ? '$ ' + params.value.toLocaleString() : ''
            },
            { 
                field: 'Costs_AC', 
                headerName: 'Costs (AC)', 
                width: 150, 
                editable: true,
                filter: 'agNumberColumnFilter',
                valueFormatter: (params) => params.value ? '$ ' + params.value.toLocaleString() : ''
            },
            { field: 'Recorded_By', headerName: 'Recorded By', width: 130, editable: true, filter: 'agTextColumnFilter' },
            { 
                field: 'Recorded_Date', 
                headerName: 'Recorded Date', 
                width: 130, 
                editable: true,
                filter: 'agDateColumnFilter',
                valueFormatter: (params) => params.value ? new Date(params.value).toLocaleDateString() : ''
            },
            {
                headerName: 'Actions',
                width: 100,
                pinned: 'right',
                cellRenderer: (params) => {
                    const button = document.createElement('button');
                    button.innerHTML = '<i class="fas fa-edit"></i> Edit';
                    button.style.cssText = 'padding: 4px 8px; font-size: 12px; background: #6c757d; color: white; border: none; border-radius: 4px; cursor: pointer;';
                    button.addEventListener('click', () => openEditModal(params.data));
                    return button;
                }
            }
        ];
        
        // Load data from server
        function loadData() {
            if (!isGridReady) {
                console.log('Grid not ready yet, waiting...');
                return;
            }
            
            showLoading(true);
            
            // Use jQuery AJAX instead of PageMethods for better compatibility
            $.ajax({
                type: "POST",
                url: window.location.pathname + "/GetAllRecords",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function(response) {
                    if (response.d && response.d.success) {
                        allData = response.d.data;
                        if (gridApi) {
                            gridApi.setRowData(allData);
                            updateStats();
                        } else {
                            console.error('gridApi is still null after load');
                        }
                    } else {
                        showError('Error loading data: ' + (response.d?.message || 'Unknown error'));
                    }
                    showLoading(false);
                },
                error: function(xhr, status, error) {
                    console.error("AJAX Error:", error);
                    showError('Failed to load data. Please check the server connection.');
                    showLoading(false);
                }
            });
        }
        
        // Save record (Insert or Update)
        function saveRecord() {
            const record = {
                Entite: $('#txtEntite').val(),
                DPM_KPI_Id: $('#txtDPM_KPI_Id').val(),
                Date: $('#txtDate').val(),
                Scheduled_Progress_PV: parseFloat($('#txtScheduled_Progress_PV').val()) || null,
                Actual_Progress_EV: parseFloat($('#txtActual_Progress_EV').val()) || null,
                Budget_BAC: parseFloat($('#txtBudget_BAC').val()) || null,
                Costs_AC: parseFloat($('#txtCosts_AC').val()) || null,
                Recorded_By: $('#txtRecorded_By').val(),
                Recorded_Date: $('#txtRecorded_Date').val()
            };
            
            // Validation
            if (!record.Entite || !record.DPM_KPI_Id) {
                alert('Entity and DPM KPI ID are required fields.');
                return;
            }
            
            showLoading(true);
            
            const url = currentEditId ? window.location.pathname + "/UpdateRecord" : window.location.pathname + "/InsertRecord";
            const data = currentEditId ? { id: currentEditId, record: record } : { record: record };
            
            $.ajax({
                type: "POST",
                url: url,
                contentType: "application/json; charset=utf-8",
                data: JSON.stringify(data),
                dataType: "json",
                success: function(response) {
                    if (response.d && response.d.success) {
                        alert(currentEditId ? 'Record updated successfully!' : 'Record added successfully!');
                        closeModal();
                        loadData(); // Refresh grid
                    } else {
                        alert('Error: ' + (response.d?.message || 'Unknown error'));
                    }
                    showLoading(false);
                },
                error: function(xhr, status, error) {
                    alert('Error saving record: ' + error);
                    showLoading(false);
                }
            });
        }
        
        // Delete selected records
        function deleteSelected() {
            if (!gridApi) {
                alert('Grid is not ready');
                return;
            }
            
            const selectedRows = gridApi.getSelectedRows();
            if (selectedRows.length === 0) {
                alert('Please select at least one record to delete.');
                return;
            }
            
            const ids = selectedRows.map(row => row.Id);
            
            if (confirm(`Are you sure you want to delete ${ids.length} record(s)?`)) {
                showLoading(true);
                
                $.ajax({
                    type: "POST",
                    url: window.location.pathname + "/DeleteMultipleRecords",
                    contentType: "application/json; charset=utf-8",
                    data: JSON.stringify({ ids: ids }),
                    dataType: "json",
                    success: function(response) {
                        if (response.d && response.d.success) {
                            alert(`${ids.length} record(s) deleted successfully.`);
                            loadData();
                        } else {
                            alert('Error deleting records: ' + (response.d?.message || 'Unknown error'));
                        }
                        showLoading(false);
                    },
                    error: function(xhr, status, error) {
                        alert('Error deleting records: ' + error);
                        showLoading(false);
                    }
                });
            }
        }
        
        // Export to Excel
        function exportToExcel() {
            if (gridApi) {
                gridApi.exportDataAsCsv({
                    fileName: 'DPM_KPI_Export.csv'
                });
            } else {
                alert('Grid is not ready');
            }
        }
        
        // Refresh grid
        function refreshGrid() {
            loadData();
        }
        
        // Quick filter
        function onQuickFilterChanged() {
            if (gridApi) {
                gridApi.setQuickFilter(document.getElementById('quickFilter').value);
            }
        }
        
        // Open Add Modal
        function openAddModal() {
            currentEditId = null;
            $('#modalTitle').text('Add New Record');
            clearForm();
            $('#recordModal').show();
        }
        
        // Open Edit Modal
        function openEditModal(record) {
            currentEditId = record.Id;
            $('#modalTitle').text('Edit Record');
            $('#txtEntite').val(record.Entite || '');
            $('#txtDPM_KPI_Id').val(record.DPM_KPI_Id || '');
            $('#txtDate').val(record.Date ? record.Date.split('T')[0] : '');
            $('#txtScheduled_Progress_PV').val(record.Scheduled_Progress_PV || '');
            $('#txtActual_Progress_EV').val(record.Actual_Progress_EV || '');
            $('#txtBudget_BAC').val(record.Budget_BAC || '');
            $('#txtCosts_AC').val(record.Costs_AC || '');
            $('#txtRecorded_By').val(record.Recorded_By || '');
            $('#txtRecorded_Date').val(record.Recorded_Date ? record.Recorded_Date.split('T')[0] : '');
            $('#recordModal').show();
        }
        
        // Clear form
        function clearForm() {
            $('#txtEntite').val('');
            $('#txtDPM_KPI_Id').val('');
            $('#txtDate').val('');
            $('#txtScheduled_Progress_PV').val('');
            $('#txtActual_Progress_EV').val('');
            $('#txtBudget_BAC').val('');
            $('#txtCosts_AC').val('');
            $('#txtRecorded_By').val('');
            $('#txtRecorded_Date').val(new Date().toISOString().split('T')[0]);
        }
        
        // Close modal
        function closeModal() {
            $('#recordModal').hide();
            currentEditId = null;
        }
        
        // Show/Hide loading indicator
        function showLoading(show) {
            if (show) {
                $('#loading').fadeIn(200);
            } else {
                $('#loading').fadeOut(200);
            }
        }
        
        function showError(message) {
            alert(message);
        }
        
        // Update statistics
        function updateStats() {
            if (allData && allData.length > 0) {
                const total = allData.length;
                const totalBAC = allData.reduce((sum, r) => sum + (parseFloat(r.Budget_BAC) || 0), 0);
                $('#totalRecords').text(total);
                $('#totalBAC').text('$ ' + totalBAC.toLocaleString());
            } else {
                $('#totalRecords').text(0);
                $('#totalBAC').text('$ 0');
            }
        }
        
        // Grid Ready Event
        function onGridReady(params) {
            gridApi = params.api;
            gridColumnApi = params.columnApi;
            isGridReady = true;
            console.log('Grid is ready, loading data...');
            loadData();
        }
        
        // Initialize AG Grid
        function initGrid() {
            const gridDiv = document.getElementById('myGrid');
            if (!gridDiv) {
                console.error('Grid container not found');
                return;
            }
            
            const gridOptions = {
                columnDefs: columnDefs,
                rowData: [],
                defaultColDef: {
                    sortable: true,
                    filter: true,
                    resizable: true,
                    editable: true
                },
                rowSelection: 'multiple',
                pagination: true,
                paginationPageSize: 20,
                paginationAutoPageSize: false,
                onGridReady: onGridReady,
                onCellValueChanged: function(event) {
                    // Auto-save inline edits
                    const { data, colDef, newValue, oldValue } = event;
                    if (data && data.Id && newValue !== oldValue) {
                        const updateData = {};
                        updateData[colDef.field] = newValue;
                        
                        $.ajax({
                            type: "POST",
                            url: window.location.pathname + "/UpdateRecord",
                            contentType: "application/json; charset=utf-8",
                            data: JSON.stringify({ id: data.Id, record: updateData }),
                            dataType: "json",
                            success: function(response) {
                                if (!response.d?.success) {
                                    alert('Failed to update: ' + (response.d?.message || 'Unknown error'));
                                    loadData(); // Reload to revert
                                }
                            },
                            error: function() {
                                alert('Error updating cell');
                                loadData();
                            }
                        });
                    }
                }
            };
            
            // Create grid
            new agGrid.Grid(gridDiv, gridOptions);
        }
        
        // Initialize on page load
        $(document).ready(function() {
            console.log('Document ready, initializing grid...');
            initGrid();
            
            // Close modal when clicking outside
            $(window).click(function(event) {
                if (event.target.id === 'recordModal') {
                    closeModal();
                }
            });
            
            // Set default recorded date
            $('#txtRecorded_Date').val(new Date().toISOString().split('T')[0]);
        });
    </script>
</body>
</html>