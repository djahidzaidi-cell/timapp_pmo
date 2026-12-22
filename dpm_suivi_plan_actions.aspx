<%@ Page Title="Suivi des plans d’actions" Language="C#" MasterPageFile="~/pmo_master_.Master" AutoEventWireup="true" CodeFile="dpm_suivi_plan_actions.aspx.cs" ResponseEncoding="utf-8"
         Culture="auto" 
         UICulture="auto" Inherits="TIM_App.dpm_suivi_plan_actions" %>
<%@ Register Src="~/Controls/dpm_suivi_plan_actions.ascx" TagName="DpmSuiviActions" TagPrefix="uc" %>
<%@ Register Src="~/Controls/GanttChartControl.ascx" TagName="GanttChart" TagPrefix="uc" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<style>
    /* Tabs Styles */
    .pmo-tabs-container {
        width: calc(100% - 32px);
        max-width: 1720px;
        background: #ffffff;
        border-radius: 12px;
        overflow: hidden;
        margin: 18px auto 24px;
        box-shadow: 0 1px 3px rgba(0,0,0,0.1);
    }

    .pmo-tab-headers {
        display: flex;
        flex-wrap: wrap;
        background: #f8fafc;
        border-bottom: 1px solid #e2e8f0;
        padding: 0 16px;
        gap: 4px;
    }

    .pmo-tab-btn {
        min-height: 48px;
        padding: 12px 16px;
        background: transparent;
        border: none;
        font-size: 14px;
        font-weight: 600;
        color: #64748b;
        cursor: pointer;
        transition: all 0.2s ease;
        position: relative;
        display: inline-flex;
        align-items: center;
        gap: 8px;
    }

    .pmo-tab-btn:hover {
        color: #3b82f6;
        background: rgba(59, 130, 246, 0.05);
    }

    .pmo-tab-btn.active {
        color: #3b82f6;
    }

    .pmo-tab-btn.active::after {
        content: '';
        position: absolute;
        bottom: -1px;
        left: 0;
        right: 0;
        height: 2px;
        background: #3b82f6;
        border-radius: 2px;
    }

    .tab-icon {
        font-size: 16px;
    }

    .pmo-tab-badge {
        background: #e2e8f0;
        color: #475569;
        font-size: 11px;
        font-weight: 600;
        padding: 2px 8px;
        border-radius: 20px;
        margin-left: 6px;
    }

    .pmo-tab-content {
        display: none;
        padding: 18px;
        animation: fadeIn 0.3s ease;
    }

    .pmo-tab-content.active {
        display: block;
    }

    .pmo-tab-content[hidden] {
        display: none !important;
    }

    .pmo-tab-content-actions {
        padding: 8px;
    }

    .pmo-tab-btn:focus-visible {
        outline: 3px solid #2563eb;
        outline-offset: -3px;
        border-radius: 6px;
    }

    .dpm-plan-header {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        justify-content: space-between;
        gap: 12px;
        width: calc(100% - 32px);
        max-width: 1720px;
        margin: 22px auto 0;
        padding: 18px 22px;
        border: 1px solid #e2e8f0;
        border-radius: 14px;
        background: linear-gradient(120deg, #ffffff 0%, #f5f8ff 100%);
        box-shadow: 0 8px 24px rgba(15, 23, 42, .06);
    }

    .dpm-plan-header .eyebrow {
        margin: 0 0 3px;
        color: #2563eb;
        font-size: .68rem;
        font-weight: 800;
        letter-spacing: .12em;
        text-transform: uppercase;
    }

    .dpm-plan-header h1 {
        margin: 0;
        color: #15243b;
        font-size: clamp(1.25rem, 2vw, 1.7rem);
        font-weight: 800;
        letter-spacing: -.03em;
    }

    .dpm-plan-header p:last-child {
        margin: 4px 0 0;
        color: #64748b;
        font-size: .85rem;
    }

    .dpm-plan-header .header-note {
        padding: 7px 11px;
        border: 1px solid #dbeafe;
        border-radius: 999px;
        background: #eff6ff;
        color: #1d4ed8;
        font-size: .75rem;
        font-weight: 700;
    }

    @media (max-width: 640px) {
        .pmo-tabs-container, .dpm-plan-header {
            width: calc(100% - 16px);
        }

        .pmo-tab-headers {
            padding: 6px 8px;
        }

        .pmo-tab-btn {
            flex: 1 1 100%;
            justify-content: flex-start;
        }

        .pmo-tab-content {
            padding: 12px;
        }

        .pmo-tab-content-actions {
            padding: 4px;
        }
    }

    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(10px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    /* Gantt Chart Tab Styles */
    .gantt-chart-tab-content {
        background: #ffffff;
        border-radius: 8px;
        padding: 0;
    }
</style>

<!-- Hidden field keeps the selected panel during server postbacks. -->
<asp:HiddenField ID="hfActiveTab" runat="server" Value="tabActions" ClientIDMode="Static" />

<!-- Define and expose pageInfo object globally -->
<script type="text/javascript">
    // This runs when content page is fully loaded
    window.addEventListener('load', function () {
        window.pageInfo = {
            title: "11",
            pageId: "Rév: 00",
            userName: document.getElementById('txtUser')?.value || "Guest",
            userRole: "Date: 11/01/2026",
            department: "Page -- sur --",
            isAuthenticated: true,
            permissions: ["view", "edit", "export"],
            theme: document.documentElement.getAttribute('data-theme') || 'light',
            lastLogin: "2025-11-26T10:30:00Z",
            features: {
                exportEnabled: true,
                chatSupport: false
            }
        };
        console.log("pageInfo object published from content page:", window.pageInfo);
    });
</script>

<header class="dpm-plan-header">
    <div>
        <p class="eyebrow">PMO · PILOTAGE OPÉRATIONNEL</p>
        <h1>Suivi des plans d’actions</h1>
        <p>Un registre opérationnel et un calendrier consolidé.</p>
    </div>
    <span class="header-note">Actions · Échéancier</span>
</header>

<!-- Tabs Container -->
<div class="pmo-tabs-container">
    <div class="pmo-tab-headers" role="tablist" aria-label="Vues du plan d’actions">
        <button id="tabActions-tab" type="button" class="pmo-tab-btn active" role="tab"
            aria-selected="true" aria-controls="tabActions" tabindex="0" data-tab="tabActions">
            <span class="tab-icon" aria-hidden="true">📋</span>
            Registre des actions
            <span class="pmo-tab-badge">Pilotage</span>
        </button>
        <button id="tabGantt-tab" type="button" class="pmo-tab-btn  d-none" role="tab"
            aria-selected="false" aria-controls="tabGantt" tabindex="-1" data-tab="tabGantt">
            <span class="tab-icon" aria-hidden="true">📊</span>
            Échéancier Gantt
            <span class="pmo-tab-badge">Calendrier</span>
        </button>
    </div>

    <div id="tabActions" class="pmo-tab-content pmo-tab-content-actions active"
        role="tabpanel" aria-labelledby="tabActions-tab" tabindex="0">
        <uc:DpmSuiviActions ID="DpmSuiviActions1" runat="server" />
    </div>

    <div id="tabGantt" class="pmo-tab-content d-none" role="tabpanel" aria-labelledby="tabGantt-tab" tabindex="0" hidden>
        <div class="gantt-chart-tab-content">
            <uc:GanttChart ID="GanttChart1" runat="server" Title="Plan d'Actions - Gantt Chart" />
        </div>
    </div>
</div>

<!-- Accessible tabs without unnecessary Web Forms postbacks. -->
<script type="text/javascript">
    (function () {
        var activeField = document.getElementById('hfActiveTab');
        var tabButtons = Array.prototype.slice.call(document.querySelectorAll('.pmo-tab-btn[role="tab"]'));
        var tabPanels = Array.prototype.slice.call(document.querySelectorAll('.pmo-tab-content[role="tabpanel"]'));

        function activateTab(tabId) {
            var selectedButton = tabButtons.filter(function (button) {
                return button.getAttribute('data-tab') === tabId;
            })[0];
            if (!selectedButton) return;

            tabButtons.forEach(function (button) {
                var selected = button === selectedButton;
                button.classList.toggle('active', selected);
                button.setAttribute('aria-selected', selected ? 'true' : 'false');
                button.tabIndex = selected ? 0 : -1;
            });

            tabPanels.forEach(function (panel) {
                var selected = panel.id === tabId;
                panel.hidden = !selected;
                panel.classList.toggle('active', selected);
            });

            if (activeField) activeField.value = tabId;

            if (tabId === 'tabGantt') {
                window.setTimeout(function () {
                    if (typeof window.refreshGanttChart === 'function') window.refreshGanttChart();
                }, 80);
            }
        }

        window.setActiveTab = function (tabId) {
            activateTab(tabId);
        };

        window.refreshGanttChart = function () {
            if (typeof window.GanttChart1_refresh === 'function') window.GanttChart1_refresh();
        };

        document.addEventListener('click', function (event) {
            var button = event.target.closest('.pmo-tab-btn[role="tab"]');
            if (button) activateTab(button.getAttribute('data-tab'));
        });

        document.addEventListener('keydown', function (event) {
            var button = event.target.closest('.pmo-tab-btn[role="tab"]');
            if (!button) return;
            var currentIndex = tabButtons.indexOf(button);
            var nextIndex = currentIndex;
            if (event.key === 'ArrowRight') nextIndex = (currentIndex + 1) % tabButtons.length;
            else if (event.key === 'ArrowLeft') nextIndex = (currentIndex - 1 + tabButtons.length) % tabButtons.length;
            else if (event.key === 'Home') nextIndex = 0;
            else if (event.key === 'End') nextIndex = tabButtons.length - 1;
            else return;
            event.preventDefault();
            tabButtons[nextIndex].focus();
            activateTab(tabButtons[nextIndex].getAttribute('data-tab'));
        });

        // Fall back to the first tab if the stored value no longer matches a panel (e.g. the removed "tab1").
        var initialTab = activeField && activeField.value ? activeField.value : 'tabActions';
        if (!tabPanels.some(function (panel) { return panel.id === initialTab; })) initialTab = 'tabActions';
        activateTab(initialTab);
    }());
</script>

<!-- Font Awesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" />

</asp:Content>
