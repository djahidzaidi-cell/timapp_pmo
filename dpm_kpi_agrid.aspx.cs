using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.Services;
using System.Web.Script.Services;
using System.Web.UI; 
namespace TIM_App
{
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [ScriptService]
    public partial class dpm_kpi_agrid : System.Web.UI.Page
    {
        // SQL Server Connection String - Update with your credentials
        private static string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["dpm_db"].ConnectionString;
        
        protected void Page_Load(object sender, EventArgs e)
        {
            // Enable WebMethods - this is required
            if (ScriptManager.GetCurrent(this) != null)
            {
                ScriptManager.GetCurrent(this).EnablePageMethods = true;
            }
        }
        
        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static object GetAllRecords()
        {
            try
            {
                List<Dictionary<string, object>> records = new List<Dictionary<string, object>>();
                
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    string query = @"SELECT [Id], [Entite], [DPM_KPI_Id], [Date], 
                                    [Scheduled_Progress_PV], [Actual_Progress_EV], 
                                    [Budget_BAC], [Costs_AC], [Recorded_By], [Recorded_Date] 
                                    FROM [DB_A65362_qcdb].[dbo].[DPM_KPI_Details] 
                                    ORDER BY [Id]";
                    
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            Dictionary<string, object> record = new Dictionary<string, object>();
                            for (int i = 0; i < reader.FieldCount; i++)
                            {
                                string columnName = reader.GetName(i);
                                object value = reader.GetValue(i);
                                record[columnName] = (value == DBNull.Value) ? null : value;
                            }
                            records.Add(record);
                        }
                    }
                }
                
                return new { success = true, data = records };
            }
            catch (Exception ex)
            {
                return new { success = false, message = ex.Message, stackTrace = ex.StackTrace };
            }
        }
        
        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static object InsertRecord(object recordObject)
        {
            try
            {
                // Convert the object to dictionary
                Dictionary<string, object> record = ConvertToDictionary(recordObject);
                
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    string query = @"INSERT INTO [DB_A65362_qcdb].[dbo].[DPM_KPI_Details] 
                                    ([Entite], [DPM_KPI_Id], [Date], [Scheduled_Progress_PV], 
                                     [Actual_Progress_EV], [Budget_BAC], [Costs_AC], [Recorded_By], [Recorded_Date])
                                    VALUES (@Entite, @DPM_KPI_Id, @Date, @Scheduled_Progress_PV, 
                                            @Actual_Progress_EV, @Budget_BAC, @Costs_AC, @Recorded_By, @Recorded_Date)";
                    
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Entite", GetValueAsString(record, "Entite"));
                        cmd.Parameters.AddWithValue("@DPM_KPI_Id", GetValueAsString(record, "DPM_KPI_Id"));
                        cmd.Parameters.AddWithValue("@Date", GetValueAsDateTime(record, "Date"));
                        cmd.Parameters.AddWithValue("@Scheduled_Progress_PV", GetValueAsDecimal(record, "Scheduled_Progress_PV"));
                        cmd.Parameters.AddWithValue("@Actual_Progress_EV", GetValueAsDecimal(record, "Actual_Progress_EV"));
                        cmd.Parameters.AddWithValue("@Budget_BAC", GetValueAsDecimal(record, "Budget_BAC"));
                        cmd.Parameters.AddWithValue("@Costs_AC", GetValueAsDecimal(record, "Costs_AC"));
                        cmd.Parameters.AddWithValue("@Recorded_By", GetValueAsString(record, "Recorded_By"));
                        cmd.Parameters.AddWithValue("@Recorded_Date", GetValueAsDateTime(record, "Recorded_Date"));
                        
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
        public static object UpdateRecord(int id, object recordObject)
        {
            try
            {
                Dictionary<string, object> record = ConvertToDictionary(recordObject);
                List<string> setClauses = new List<string>();
                List<SqlParameter> parameters = new List<SqlParameter>();
                
                foreach (KeyValuePair<string, object> kvp in record)
                {
                    setClauses.Add(string.Format("[{0}] = @{0}", kvp.Key));
                    
                    SqlParameter param = new SqlParameter("@" + kvp.Key, SqlDbType.NVarChar);
                    
                    if (kvp.Value == null || kvp.Value.ToString() == "")
                    {
                        param.Value = DBNull.Value;
                    }
                    else
                    {
                        // Handle different types
                        if (kvp.Key == "Date" || kvp.Key == "Recorded_Date")
                        {
                            param.SqlDbType = SqlDbType.DateTime;
                            param.Value = Convert.ToDateTime(kvp.Value);
                        }
                        else if (kvp.Key == "Scheduled_Progress_PV" || kvp.Key == "Actual_Progress_EV" || 
                                 kvp.Key == "Budget_BAC" || kvp.Key == "Costs_AC")
                        {
                            param.SqlDbType = SqlDbType.Decimal;
                            param.Value = Convert.ToDecimal(kvp.Value);
                        }
                        else
                        {
                            param.Value = kvp.Value.ToString();
                        }
                    }
                    parameters.Add(param);
                }
                
                parameters.Add(new SqlParameter("@Id", id));
                string query = string.Format("UPDATE [DB_A65362_qcdb].[dbo].[DPM_KPI_Details] SET {0} WHERE [Id] = @Id", 
                    string.Join(", ", setClauses));
                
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
        public static object DeleteMultipleRecords(List<int> ids)
        {
            try
            {
                if (ids == null || ids.Count == 0)
                    return new { success = false, message = "No records to delete" };
                
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    string query = "DELETE FROM [DB_A65362_qcdb].[dbo].[DPM_KPI_Details] WHERE [Id] IN (";
                    
                    for (int i = 0; i < ids.Count; i++)
                    {
                        query += "@id" + i;
                        if (i < ids.Count - 1) query += ",";
                    }
                    query += ")";
                    
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        for (int i = 0; i < ids.Count; i++)
                        {
                            cmd.Parameters.AddWithValue("@id" + i, ids[i]);
                        }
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
        
        // Helper methods - .NET 4.0 compatible
        private static Dictionary<string, object> ConvertToDictionary(object obj)
        {
            Dictionary<string, object> dict = new Dictionary<string, object>();
            if (obj == null) return dict;
            
            // Use reflection for older .NET versions
            Type type = obj.GetType();
            var properties = type.GetProperties();
            
            foreach (var property in properties)
            {
                object value = property.GetValue(obj, null);
                dict[property.Name] = value;
            }
            
            return dict;
        }
        
        private static string GetValueAsString(Dictionary<string, object> dict, string key)
        {
            if (dict != null && dict.ContainsKey(key) && dict[key] != null)
            {
                return dict[key].ToString().Trim();
            }
            return null;
        }
        
        private static decimal? GetValueAsDecimal(Dictionary<string, object> dict, string key)
        {
            if (dict != null && dict.ContainsKey(key) && dict[key] != null)
            {
                decimal result;
                if (decimal.TryParse(dict[key].ToString(), out result))
                {
                    return result;
                }
            }
            return null;
        }
        
        private static DateTime? GetValueAsDateTime(Dictionary<string, object> dict, string key)
        {
            if (dict != null && dict.ContainsKey(key) && dict[key] != null)
            {
                DateTime result;
                if (DateTime.TryParse(dict[key].ToString(), out result))
                {
                    return result;
                }
            }
            return null;
        }
    }
}