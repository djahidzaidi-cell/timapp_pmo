<%@ Control Language="C#" AutoEventWireup="true" CodeFile="dpm_kpi_pmbok_charts.ascx.cs" Inherits="TIM_App.dpm_kpi_pmbok_charts" %>

<!-- ChartJS Library Engine -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
    .pmbok-chart-container {
        font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
        background: #f8fafc;
        padding: 20px;
        border-radius: 12px;
        box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.05);
        max-width: 1200px;
        margin: 0 auto;
    }
    .chart-row {
        display: flex;
        flex-wrap: wrap;
        gap: 20px;
        margin-top: 15px;
    }
    .chart-card {
        flex: 1;
        min-width: 450px;
        background: #ffffff;
        padding: 15px;
        border-radius: 8px;
        border: 1px solid #e2e8f0;
    }
    .chart-header {
        margin: 0 0 10px 0;
        font-size: 1.1rem;
        color: #1e293b;
        font-weight: 600;
        border-bottom: 2px solid #f1f5f9;
        padding-bottom: 8px;
    }
</style>

<div class="pmbok-chart-container">
    <div class="chart-row">
        <!-- EVM Cumulative Trend S-Curve Canvas -->
        <div class="chart-card">
            <h3 class="chart-header">PMBOK Earned Value Progress (PV, EV, AC)</h3>
            <canvas id="evmTrendChart" height="280"></canvas>
        </div>
        
        <!-- Efficiency Indexes Trend Canvas -->
        <div class="chart-card">
            <h3 class="chart-header">Performance Index Trends (CPI vs SPI)</h3>
            <canvas id="indexTrendChart" height="280"></canvas>
        </div>
    </div>
</div>

    <script type="text/javascript">
        document.addEventListener("DOMContentLoaded", function () {
        var handlerUrl = 'SparklineHandler.ashx?action=pmbok_trends';
            // Fetching data payload from your consolidated ASHX Handler
            fetch(handlerUrl, { method: 'POST' })
                .then(response => response.json())
                .then(result => {
                    if (result.success && result.data && result.data.length > 0) {
                        renderPmbokCharts(result.data);
                    } else {
                        console.error("Failed to load PMBOK baseline trend data arrays.");
                    }
                })
                .catch(error => console.error("Error communicating with SparklineHandler:", error));
        });

        function renderPmbokCharts(data) {
            // Map time series points dynamically from your SQL window partition results
            var labels = data.map(item => item.Date);
            var pvData = data.map(item => item.Overall_PV || 0);
            var evData = data.map(item => item.Overall_EV || 0);
            var acData = data.map(item => item.Overall_AC || 0);
            var cpiData = data.map(item => item.Overall_CPI || 1.0);
            var spiData = data.map(item => item.Overall_SPI || 1.0);

            // Chart 1: The Cumulative S-Curve Tracker (PV, EV, AC Tracking)
            var ctxEvm = document.getElementById('evmTrendChart').getContext('2d');
            new Chart(ctxEvm, {
                type: 'line',
                data: {
                    labels: labels,
                    datasets: [
                        { label: 'Planned Value (PV)', data: pvData, borderColor: '#3b82f6', backgroundColor: 'transparent', borderWidth: 2, tension: 0.2 },
                        { label: 'Earned Value (EV)', data: evData, borderColor: '#10b981', backgroundColor: 'transparent', borderWidth: 3, tension: 0.2 },
                        { label: 'Actual Cost (AC)', data: acData, borderColor: '#ef4444', backgroundColor: 'transparent', borderWidth: 2, tension: 0.2 }
                    ]
                },
                options: { responsive: true, plugins: { legend: { position: 'bottom' } } }
            });

            // Chart 2: Efficiency Ratio Tracker (CPI vs SPI Performance Indexes)
            var ctxIndex = document.getElementById('indexTrendChart').getContext('2d');
            new Chart(ctxIndex, {
                type: 'line',
                data: {
                    labels: labels,
                    datasets: [
                        { label: 'CPI (Cost Efficiency)', data: cpiData, borderColor: '#a78bfa', backgroundColor: 'transparent', borderWidth: 2.5, tension: 0.1 },
                        { label: 'SPI (Schedule Efficiency)', data: spiData, borderColor: '#f59e0b', backgroundColor: 'transparent', borderWidth: 2.5, tension: 0.1 }
                    ]
                },
                options: {
                    responsive: true,
                    plugins: {
                        legend: { position: 'bottom' },
                        // Visual threshold indicating the critical target value of 1.0
                        annotation: {
                            annotations: {
                                line1: { type: 'line', yMin: 1.0, yMax: 1.0, borderColor: '#94a3b8', borderWidth: 1, borderDash: [6, 6] }
                            }
                        }
                    },
                    scales: {
                        y: { min: 0.4, max: 1.6 } // Standard indexing scope bounds for project visibility
                    }
                }
            });
        }
    </script>