using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.Services;
using System.Web.Script.Services;
using Newtonsoft.Json;

namespace TIM_App
{
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [ScriptService]
    public partial class dpm_kpi_masterdetail : System.Web.UI.Page
    {
        // Connection string - Update with your SQL Server credentials
        private static string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["dpm_db"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e) { }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static object GetAllKpiRecords()
        {
            try
            {
                var records = new List<Dictionary<string, object>>();

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    string query = @"
                        SELECT TOP (1000) 
                            [Id], 
                            [Entite], 
                            [DPM_KPI_Id], 
                            [Date], 
                            [Scheduled_Progress_PV], 
                            [Actual_Progress_EV], 
                            [Budget_BAC], 
                            [Costs_AC], 
                            [Recorded_By], 
                            [Recorded_Date]
                        FROM [DB_A65362_qcdb].[dbo].[DPM_KPI_Details]
                        ORDER BY [Id] DESC";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            var record = new Dictionary<string, object>();
                            for (int i = 0; i < reader.FieldCount; i++)
                            {
                                string colName = reader.GetName(i);
                                object value = reader.GetValue(i);
                                record[colName] = (value == DBNull.Value) ? null : value;
                            }
                            records.Add(record);
                        }
                    }
                }

                return new { success = true, data = records, count = records.Count };
            }
            catch (Exception ex)
            {
                return new { success = false, message = ex.Message, stackTrace = ex.StackTrace };
            }
        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static object InsertKpiRecord(object recordObject)
        {
            try
            {
                var record = JsonConvert.DeserializeObject<Dictionary<string, object>>(
                    JsonConvert.SerializeObject(recordObject));

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    string query = @"
                        INSERT INTO [DB_A65362_qcdb].[dbo].[DPM_KPI_Details] 
                            ([Entite], [DPM_KPI_Id], [Date], [Scheduled_Progress_PV], 
                             [Actual_Progress_EV], [Budget_BAC], [Costs_AC], [Recorded_By], [Recorded_Date])
                        VALUES 
                            (@Entite, @DPM_KPI_Id, @Date, @Scheduled_Progress_PV, 
                             @Actual_Progress_EV, @Budget_BAC, @Costs_AC, @Recorded_By, @Recorded_Date)";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Entite", GetValue(record, "Entite") ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@DPM_KPI_Id", GetValue(record, "DPM_KPI_Id") ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@Date", GetDateValue(record, "Date"));
                        cmd.Parameters.AddWithValue("@Scheduled_Progress_PV", GetDecimalValue(record, "Scheduled_Progress_PV"));
                        cmd.Parameters.AddWithValue("@Actual_Progress_EV", GetDecimalValue(record, "Actual_Progress_EV"));
                        cmd.Parameters.AddWithValue("@Budget_BAC", GetDecimalValue(record, "Budget_BAC"));
                        cmd.Parameters.AddWithValue("@Costs_AC", GetDecimalValue(record, "Costs_AC"));
                        cmd.Parameters.AddWithValue("@Recorded_By", GetValue(record, "Recorded_By") ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@Recorded_Date", GetDateValue(record, "Recorded_Date") ?? DateTime.Now);

                        cmd.ExecuteNonQuery();
                    }
                }

                return new { success = true };
            }
            catch (Exception ex)
            {
                return new { success = false, message = ex.Message };
            }
        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static object UpdateKpiRecord(int id, object recordObject)
        {
            try
            {
                var record = JsonConvert.DeserializeObject<Dictionary<string, object>>(
                    JsonConvert.SerializeObject(recordObject));

                var setClauses = new List<string>();
                var parameters = new List<SqlParameter>();

                foreach (var kvp in record)
                {
                    setClauses.Add($"[{kvp.Key}] = @{kvp.Key}");
                    
                    if (kvp.Key == "Date" || kvp.Key == "Recorded_Date")
                        parameters.Add(new SqlParameter($"@{kvp.Key}", GetDateValue(record, kvp.Key) ?? DBNull.Value));
                    else if (kvp.Key == "Scheduled_Progress_PV" || kvp.Key == "Actual_Progress_EV" || 
                             kvp.Key == "Budget_BAC" || kvp.Key == "Costs_AC")
                        parameters.Add(new SqlParameter($"@{kvp.Key}", GetDecimalValue(record, kvp.Key) ?? DBNull.Value));
                    else
                        parameters.Add(new SqlParameter($"@{kvp.Key}", GetValue(record, kvp.Key) ?? DBNull.Value));
                }

                parameters.Add(new SqlParameter("@Id", id));
                string query = $"UPDATE [DB_A65362_qcdb].[dbo].[DPM_KPI_Details] SET {string.Join(", ", setClauses)} WHERE [Id] = @Id";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddRange(parameters.ToArray());
                        cmd.ExecuteNonQuery();
                    }
                }

                return new { success = true };
            }
            catch (Exception ex)
            {
                return new { success = false, message = ex.Message };
            }
        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static object DeleteKpiRecords(List<int> ids)
        {
            try
            {
                if (ids == null || ids.Count == 0)
                    return new { success = false, message = "No records to delete" };

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    var idList = new List<string>();
                    for (int i = 0; i < ids.Count; i++)
                        idList.Add($"@id{i}");

                    string query = $"DELETE FROM [DB_A65362_qcdb].[dbo].[DPM_KPI_Details] WHERE [Id] IN ({string.Join(",", idList)})";
                    
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        for (int i = 0; i < ids.Count; i++)
                            cmd.Parameters.AddWithValue($"@id{i}", ids[i]);
                        cmd.ExecuteNonQuery();
                    }
                }

                return new { success = true };
            }
            catch (Exception ex)
            {
                return new { success = false, message = ex.Message };
            }
        }

        // Helper methods
        private static object GetValue(Dictionary<string, object> dict, string key)
        {
            if (dict != null && dict.ContainsKey(key) && dict[key] != null)
            {
                string val = dict[key].ToString().Trim();
                return string.IsNullOrEmpty(val) ? null : val;
            }
            return null;
        }

        private static object GetDecimalValue(Dictionary<string, object> dict, string key)
        {
            if (dict != null && dict.ContainsKey(key) && dict[key] != null)
            {
                decimal result;
                if (decimal.TryParse(dict[key].ToString(), out result))
                    return result;
            }
            return null;
        }

        private static object GetDateValue(Dictionary<string, object> dict, string key)
        {
            if (dict != null && dict.ContainsKey(key) && dict[key] != null && !string.IsNullOrEmpty(dict[key].ToString()))
            {
                DateTime result;
                if (DateTime.TryParse(dict[key].ToString(), out result))
                    return result;
            }
            return null;
        }
    }
}