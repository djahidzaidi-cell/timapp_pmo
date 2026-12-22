<%@ Page Title="Risk Management" Language="C#" MasterPageFile="~/pmo_master_.Master" AutoEventWireup="true" %>
<%@ Register Src="~/Controls/dpm_risk_register_crud.ascx" TagName="cover" TagPrefix="uc" %>

<asp:Content ID="RiskRegisterContent" ContentPlaceHolderID="MainContent" runat="server">
   
    
  <uc:cover ID="cover" runat="server"
        ViewMode="ControlOnly"
        ShowFilters="false"
        MaxHeight="600px" />

  <section class="risk-news-watch" aria-label="External risk intelligence">
    <details id="riskNewsPanel" data-api-url="<%= ResolveUrl("~/dpm_risk_register_crud.ashx?action=news-risk") %>">
      <summary>
        <span><i class="bi bi-globe2" aria-hidden="true"></i> Monthly external risk watch</span>
        <span class="risk-news-summary-note">Political · Legal · Economic</span>
      </summary>
      <div class="risk-news-body">
        <p class="risk-news-disclaimer">
          Grounded in news published during the previous calendar month. AI-proposed ratings use
          the register scale (Probability 1–5 × negative Impact −1 to −5); review before recording.
          Suggestions are not automatically added to the risk register.
        </p>
        <div class="risk-news-toolbar">
          <span id="riskNewsPeriod" class="small text-body-secondary"></span>
          <button id="riskNewsRefresh" class="btn btn-sm btn-outline-primary" type="button">
            <i class="bi bi-arrow-clockwise" aria-hidden="true"></i> Refresh analysis
          </button>
        </div>
        <div id="riskNewsStatus" class="risk-news-status" role="status" aria-live="polite">
          Expand this panel to load the previous month's news analysis.
        </div>
        <div id="riskNewsResults" class="risk-news-results"></div>
      </div>
    </details>
  </section>

  <style>
    .risk-news-watch { margin: 1rem 0 1.5rem; }
    .risk-news-watch details { overflow: hidden; border: 1px solid var(--line,#dce4ef); border-radius: 14px; background: var(--sheet,#fff); box-shadow: 0 8px 24px rgba(20,35,60,.08); }
    .risk-news-watch summary { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: .5rem; padding: .85rem 1rem; color: var(--ink,#172033); cursor: pointer; font-weight: 800; list-style: none; }
    .risk-news-watch summary::-webkit-details-marker { display: none; }
    .risk-news-watch summary > span:first-child { display: inline-flex; align-items: center; gap: .55rem; }
    .risk-news-watch summary i { color: var(--accent,#1677a8); }
    .risk-news-summary-note { color: var(--ink-2,#64748b); font-size: .72rem; font-weight: 650; }
    .risk-news-body { padding: .85rem 1rem 1rem; border-top: 1px solid var(--line,#dce4ef); }
    .risk-news-disclaimer { margin: 0 0 .75rem; color: var(--ink-2,#64748b); font-size: .76rem; }
    .risk-news-toolbar { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: .6rem; margin-bottom: .65rem; }
    .risk-news-status { padding: .55rem .7rem; border-radius: 8px; background: var(--sheet-2,#f8fafc); color: var(--ink-2,#64748b); font-size: .78rem; }
    .risk-news-status[data-state="error"] { background: #fef2f2; color: #b91c1c; }
    .risk-news-status[data-state="loading"] { background: #eff6ff; color: #1d4ed8; }
    .risk-news-results { display: grid; grid-template-columns: repeat(auto-fit,minmax(min(100%,290px),1fr)); gap: .7rem; margin-top: .75rem; }
    .risk-news-card { min-width: 0; padding: .8rem; border: 1px solid var(--line,#dce4ef); border-radius: 10px; background: var(--sheet,#fff); }
    .risk-news-card-head { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: .4rem; margin-bottom: .5rem; }
    .risk-news-category,.risk-news-score { display: inline-flex; align-items: center; padding: .2rem .45rem; border-radius: 99px; font-size: .65rem; font-weight: 800; }
    .risk-news-category { background: var(--primary-soft,#e8f4fb); color: var(--accent,#1677a8); }
    .risk-news-score { background: #fff1f2; color: #be123c; }
    .risk-news-card h3 { margin: 0 0 .35rem; color: var(--ink,#172033); font-size: .9rem; font-weight: 800; }
    .risk-news-card p { margin: .35rem 0; color: var(--ink-2,#475569); font-size: .73rem; }
    .risk-news-ratings { display: flex; flex-wrap: wrap; gap: .35rem; margin: .55rem 0; }
    .risk-news-ratings span { padding: .2rem .4rem; border-radius: 6px; background: var(--sheet-2,#f8fafc); color: var(--ink-2,#475569); font-size: .67rem; }
    .risk-news-card a { color: var(--accent,#1677a8); font-size: .7rem; text-decoration: underline; text-underline-offset: 2px; }
    .risk-news-missing { grid-column: 1 / -1; margin: 0; color: var(--ink-2,#64748b); font-size: .75rem; }
    @media (max-width: 640px) { .risk-news-watch summary { align-items: flex-start; } .risk-news-toolbar { align-items: flex-start; } }
  </style>
  <script src="<%= ResolveUrl("~/Scripts/dpm_risk_news_gemini.js") %>"></script>

</asp:Content>
