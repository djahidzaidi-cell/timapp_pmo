using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace TIM_App
{
    public partial class dpm_master_ : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Always show current page name (works on initial load and postbacks)
            ShowCurrentPageName();
             if (Request.QueryString["view"] == "controlOnly")
            {
                // Comprehensive CSS to hide everything except ASPxGridView
                string hideAllStyle = @"
    <style>
    
        /* Hide body background and margins */
        body {
            margin: 0 !important;
            padding: 0 !important;
            background: transparent !important;
            overflow-x: auto !important;
        }
        
        /* Hide all containers and wrappers */
        .dashboard-container,
        .bhp-dashboard-container,
        .risk-scores-grid,
        .container,
        .bhp-container,
        .main-container,
        .page-wrapper,
        .content-wrapper {
            background: transparent !important;
            padding: 0 !important;
            margin: 0 !important;
        }
        
        /* Hide header elements */
        header, .header, .bhp-header, .dashboard-header, .main-header, .page-footer-content,
        .page-header, .navbar, .top-bar, .menu-bar, .toolbar, #PopupFileManager {
            display: none !important;
        }
        
        /* Hide footer elements */
        footer, .footer, .bhp-footer, .page-footer, .bottom-bar, .dxgvTitlePanel,
        .dashboard-footer, .copyright, .credits {
            display: none !important;
        }
        
        /* Hide navigation */
        nav, .nav, .sidebar, .menu, .navigation, .side-panel,
        .left-menu, .right-panel, .breadcrumb {
            display: none !important;
        }
        
        /* Hide buttons and action bars */
        .btn, button, .action-buttons, .toolbar-buttons,
        .export-buttons, .print-button, .command-column {
            display: none !important;
        }
        
        /* Hide all FormView and external controls */
        .formview, .form-view, .kpi-card, .bloomberg-card,
        .summary-item, .live-indicator, .logo-section,
        .cover, .title-section, .page-title {
            display: none !important;
        }
        
        /* Hide DevExpress specific elements */
        .dxgvHeader, .dxgvHeader td, .dxgvHeader th,
        .dxgvCommandColumn, .dxgvCommandRow, dxgvTitlePanel,
        .dxgvGroupPanel, .dxgvGroupFooter,
        .dxgvPager, .dx-page, .dxpager,
        .dxgvStatusBar, .dxgvStatusBarPanel,
        .dxgvFooter, .dxgvFooterRow {
            display: none !important;
        }
        
        /* Hide filter row and search panel */
        .dxgvFilterRow, .dxgvSearchPanel, .dxgvHSDCell {
            display: none !important;
        }
        
        /* Hide edit form and popup elements */
        .dxgvEditForm, .dxgvEditFormDisplay,
        .dxpc-background, .dxpc-window {
            display: none !important;
        }
        
        /* Show only ASPxGridView */
        .dxgvControl, .dxgvData, .dxgvTable {
            visibility: visible !important;
            display: table !important;
        }
        
        /* Make grid full width */
        .dxgvControl, #ASPxGridView1, #ASPxGridView1 {
            position: relative !important;
            top: auto !important;
            left: auto !important;
            width: 98vw !important;
            margin: 0 !important;
            padding: 0 !important;
            background: #FFFFFF !important;
        }
        
        /* Remove borders and shadows */
        .dxgvControl, .dxgvTable {
            border: none !important;
            box-shadow: none !important;
        }
        
        /* Hide row selector if exists */
        .dxgvCommandColumn {
            display: none !important;
        }
        
        /* Optional: Keep group rows visible */
        .dxgvGroupRow, .dxgvGroupRow td {
          /*  display: table-row !important;*/
            visibility: visible !important;
        }
        
        /* Remove any leftover margins/paddings */
        form, .form, .aspNetForm, #form1 {
            margin: 0 !important;
            padding: 0 !important;
            background: #FFFFFF !important;
        }
        
        /* Hide scrollbars if needed */
        ::-webkit-scrollbar {
            width: 8px;
            height: 8px;
        }
          /* Hide group row expand/collapse buttons */
        .dxgvGroupRow .dxgvGroupExpandButton,
        .dxgvGroupRow .dxgvGroupExpandButton img,
        .dxgvGroupRow img[src*='expand'],
        .dxgvGroupRow img[src*='collapse'],
        .dxWeb_edvgv_ExpandImage, .page-header-content,
        .dxWeb_edvgv_CollapseImage {
            display: none !important;
            width: 0px !important;
            height: 0px !important;
        }
        
        /* Adjust first cell padding where button was */
        .dxgvGroupRow td:first-child {
            padding-left: 4px !important;
        }
        ::-webkit-scrollbar-track {
            background: #f1f1f1;
        }
        
        ::-webkit-scrollbar-thumb {
            background: #888;
            border-radius: 4px;
        }
            /* Print styles */
       /* Hide blank pages during print */
       
@media print {
    /* Prevent blank pages from appearing */
    body, html {
        margin: 0 !important;
        padding: 0 !important;
        height: auto !important;
        min-height: 0 !important;
    }
 @page {
        size: A3 landscape;
        margin: 1cm 1.5cm;
    }
    
    
    /* Remove unnecessary page breaks */
    div, section, article, .dxgvControl, #ASPxGridView1 {
        page-break-after: avoid !important;
        page-break-before: avoid !important;
        break-after: avoid !important;
        break-before: avoid !important;
    }
    
    /* Remove empty containers that create blank pages */
    div:empty, span:empty, .empty, [class*='empty'], [class*='blank'] {
        display: none !important;
        height: 0 !important;
        min-height: 0 !important;
        max-height: 0 !important;
        page-break-after: avoid !important;
    }
    
    /* Remove unnecessary margins/padding that cause blank pages */
    .dxgvControl, .dxgvTable {
        margin: 0 !important;
        padding: 0 !important;
    }
    
    /* Force grid to start at top of page */
    #ASPxGridView1 {
        margin-top: 0 !important;
        padding-top: 0 !important;
        page-break-before: avoid !important;
    }
    
    /* Prevent orphaned content */
    .dxgvDataRow:last-child, .dxgvGroupRow:last-child {
        page-break-after: avoid !important;
    }
    
    /* Remove any forced page breaks */
    .page-break, .break, .separator {
        display: none !important;
    }
    
    /* Remove background images and unnecessary elements */
    .dxgvHeader, .dxgvFooter, .dxgvStatusBar {
        page-break-inside: avoid !important;
    }
}

      
    </style>";

                Page.Header.Controls.Add(new LiteralControl(hideAllStyle));

                // Hide any visible panels or containers via JavaScript
                string hideElementsScript = @"
    <script>
        if (document.readyState === 'loading') {
            document.addEventListener('DOMContentLoaded', hideElements);
        } else {
            hideElements();
        }
        
        function hideElements() {
            // Hide common containers
            var containers = [
                '.dashboard-container',  '.risk-scores-grid',
                '.container', '.bhp-container', '.main-container', '.bloomberg-card',
                '.kpi-card', '.cover', '.summary', '.bhp-summary', '.bhp-cover',
                '.bhp-header', '.dashboard-header', '.footer', '.bhp-footer',
                '.logo-section', '.live-indicator', '.kpi-summary', '.summary-item'
            ];
            
            containers.forEach(function(selector) {
                var elements = document.querySelectorAll(selector);
                elements.forEach(function(el) {
                    if (el) el.style.display = 'none';
                });
            });
            
            // Ensure only the grid is visible
            var grid = document.getElementById('ASPxGridView1');
            if (grid) {
                grid.style.display = '';
                grid.style.position = 'relative';
                grid.style.margin = '0';
                grid.style.padding = '0';
                grid.style.width = '100%';
            }
            
            // Remove any background from body
            document.body.style.background = '#FFFFFF';
            document.body.style.margin = '0';
            document.body.style.padding = '0';
            
            // Remove any backdrop from forms
            var forms = document.getElementsByTagName('form');
            for (var i = 0; i < forms.length; i++) {
                forms[i].style.background = '#FFFFFF';
                forms[i].style.margin = '0';
                forms[i].style.padding = '0';
            }
        }
    </script>";

                Page.Header.Controls.Add(new LiteralControl(hideElementsScript));

                // Set session variables
                Session["User"] = "";
                Session["entsmi1"] = "DPM";
                Session["seclevel"] = "";

                // Optional: Disable master page if exists
                if (Master != null)
                {
                    Master.Visible = false;
                }

                // Remove any scripts that might add extra controls
                Page.ClientScript.RegisterStartupScript(this.GetType(), "hideControls",
                    "document.body.style.background='#FFFFFF';", true);
            }
        }
     private void ShowCurrentPageName()
    {
        string pageName = Page.Title;

        // Fallback: clean filename without extension
        if (string.IsNullOrWhiteSpace(pageName))
        {
            string fileName = System.IO.Path.GetFileNameWithoutExtension(Request.Path);
            // Optional: make it more readable
            pageName = System.Text.RegularExpressions.Regex.Replace(fileName, "([a-z])([A-Z])", "$1 $2");
        }

        lblCurrentPageName.Text = " " + (pageName ?? "Untitled Page");
    }

    }
}