using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Net;
using System.IO;
using System.Text;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;



using System.ComponentModel;

namespace TIM_App
{
    public partial class dpm_change_log_Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected string GetSummaryCount(object container)
        {
            return ((GridViewGroupRowTemplateContainer)container).SummaryText;
        }

      

     
      
      
        // Sample data structure for demonstration
        private static readonly Dictionary<string, GroupMetrics> SampleData = new Dictionary<string, GroupMetrics>
        {
            ["Iron Ore"] = new GroupMetrics { Total = 45, High = 8, InProgress = 22, Closed = 15, Impact = 87.5 },
            ["Copper"] = new GroupMetrics { Total = 32, High = 12, InProgress = 14, Closed = 6, Impact = 92.3 },
            ["Coal"] = new GroupMetrics { Total = 28, High = 3, InProgress = 18, Closed = 7, Impact = 64.1 },
            ["Petroleum"] = new GroupMetrics { Total = 19, High = 5, InProgress = 8, Closed = 6, Impact = 78.9 },
            ["Potash"] = new GroupMetrics { Total = 14, High = 2, InProgress = 9, Closed = 3, Impact = 45.2 }
        };

   protected string GetCaptionText(object container)
{
    // Safely extract GroupText using reflection only
    string groupText = "Unknown";
    
    try
    {
        var prop = container.GetType().GetProperty("GroupText");
        if (prop != null)
            groupText = prop.GetValue(container, null) as string ?? "Unknown";
    }
    catch
    {
        groupText = "Unknown";
    }
    
    // Subtitle mapping
    var subtitles = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase)
    {
        ["Iron Ore"] = "Pilbara Operations",
        ["Copper"] = "Escondida & Spence",
        ["Coal"] = "Queensland & NSW",
        ["Petroleum"] = "Gulf of Mexico",
        ["Potash"] = "Jansen Project"
    };
    
    return subtitles.ContainsKey(groupText) ? subtitles[groupText] : "Operations";
}
        protected string GetHighPriority(object container)
        {
            string groupText = ExtractGroupText(container);
            return SampleData.ContainsKey(groupText) ? SampleData[groupText].High.ToString() : "0";
        }

        protected string GetInProgress(object container)
        {
            string groupText = ExtractGroupText(container);
            return SampleData.ContainsKey(groupText) ? SampleData[groupText].InProgress.ToString() : "0";
        }

        protected string GetClosed(object container)
        {
            string groupText = ExtractGroupText(container);
            return SampleData.ContainsKey(groupText) ? SampleData[groupText].Closed.ToString() : "0";
        }

        protected string GetImpactSum(object container)
        {
            string groupText = ExtractGroupText(container);
            return SampleData.ContainsKey(groupText) ? SampleData[groupText].Impact.ToString("F1") : "0.0";
        }

        protected string GetCompletionRate(object container)
        {
            string groupText = ExtractGroupText(container);
            if (!SampleData.ContainsKey(groupText)) return "0";

            var data = SampleData[groupText];
            if (data.Total == 0) return "0";

            double rate = ((double)data.Closed / data.Total) * 100;
            return rate.ToString("F0");
        }

        protected string GetCompactStatusStyle(object container)
        {
            double rate = Convert.ToDouble(GetCompletionRate(container));

            if (rate >= 80)
                return "background: #d4edda; color: #155724; padding: 2px 8px; border-radius: 10px; font-size: 10px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.3px;";
            if (rate >= 50)
                return "background: #fff3cd; color: #856404; padding: 2px 8px; border-radius: 10px; font-size: 10px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.3px;";

            return "background: #f8d7da; color: #721c24; padding: 2px 8px; border-radius: 10px; font-size: 10px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.3px;";
        }

        protected string GetCompactStatusLabel(object container)
        {
            double rate = Convert.ToDouble(GetCompletionRate(container));

            if (rate >= 80) return "On Track";
            if (rate >= 50) return "Review";
            return "At Risk";
        }

      private string ExtractGroupText(object container)
{
    try
    {
        var prop = container.GetType().GetProperty("GroupText");
        if (prop != null)
            return prop.GetValue(container, null) as string ?? "Iron Ore";
    }
    catch { }
    
    return "Iron Ore";
}
    }
    // Data model
public class GroupMetrics
{
    public int Total { get; set; }
    public int High { get; set; }
    public int InProgress { get; set; }
    public int Closed { get; set; }
    public double Impact { get; set; }
}
}