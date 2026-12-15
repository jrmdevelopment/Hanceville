using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.Script.Serialization;
using System.Web.UI;

namespace HancevilleParksRec
{
    /// <summary>
    /// Calendar entries come from Jarvis through dbo.web_formastercalendar, the same procedure
    /// EllisRec2026 uses. It returns 12 months back to 12 months ahead of: posted games, practices,
    /// class dates, facility reservations, and the ActivityCalendar table (manual entries and
    /// "Last day to register"). Rows are written to the page as JSON and drawn by Scripts/site.js.
    /// </summary>
    public partial class CalendarPage : Page
    {
        protected string EventsJson = "[]";

        protected void Page_Load(object sender, EventArgs e)
        {
            lnkErrorPhone.Text = ConfigurationManager.AppSettings["DepartmentPhone"];
            lnkErrorPhone.NavigateUrl = "tel:" + ConfigurationManager.AppSettings["DepartmentPhoneTel"];

            DataTable table = LoadCalendar();
            LoadError.Visible = table == null;
            if (table == null) return;

            var events = new List<object>();
            foreach (DataRow r in table.Rows)
            {
                string type = CalendarType(Text(r["AppointmentType"]));
                if (type == null) continue;
                if (!(r["StartTimeOfEvent"] is DateTime)) continue;
                var start = (DateTime)r["StartTimeOfEvent"];
                events.Add(new Dictionary<string, object>
                {
                    { "date", start.ToString("yyyy-MM-dd") },
                    { "time", type == "deadline" ? "" : TimeRange(start, r["EndTimeOfEvent"]) },
                    { "title", EntryTitle(r) },
                    { "where", Text(r["FacilityName"]) },
                    { "type", type }
                });
            }
            // JavaScriptSerializer escapes angle brackets and ampersands, so the JSON is safe inside a <script> element.
            EventsJson = new JavaScriptSerializer { MaxJsonLength = int.MaxValue }.Serialize(events);
        }

        /// <summary>Returns null if the calendar can't be loaded.</summary>
        private DataTable LoadCalendar()
        {
            ConnectionStringSettings cs = ConfigurationManager.ConnectionStrings["JarvisDB"];
            int orgKey;
            if (cs == null || string.IsNullOrWhiteSpace(cs.ConnectionString)
                || !int.TryParse(ConfigurationManager.AppSettings["Organization"], out orgKey) || orgKey <= 0)
                return null;

            try
            {
                using (var conn = new SqlConnection(cs.ConnectionString))
                using (var cmd = new SqlCommand("dbo.web_formastercalendar", conn) { CommandType = CommandType.StoredProcedure })
                using (var da = new SqlDataAdapter(cmd))
                {
                    cmd.Parameters.Add("@OrganizationKey", SqlDbType.Int).Value = orgKey;
                    cmd.Parameters.Add("@FacilitySpaceKey", SqlDbType.Int).Value = 0;   // 0 = all facilities
                    var table = new DataTable();
                    da.Fill(table);
                    return table;
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError("Calendar could not be loaded: " + ex);
                return null;
            }
        }

        /// <summary>AppointmentType -> calendar filter. Types not listed are not shown.</summary>
        private static string CalendarType(string appointmentType)
        {
            switch (appointmentType)
            {
                case "Game": return "game";
                case "Practice": return "practice";
                case "Class":
                case "Class Schedule": return "class";
                case "LastDay": return "deadline";
                case "Blocked":
                case "Individual":
                case "Business":
                case "Nonprofit": return "reserved";
                default: return null;
            }
        }

        /// <summary>
        /// FacilitySubject is the title, except on practices and facility reservations, where it holds the
        /// name of the coach or the person who booked. Those names are not published; PurposeOfUse is shown
        /// instead. The procedure sets ApplicantName to "RESERVED" on facility reservations.
        /// </summary>
        private static string EntryTitle(DataRow r)
        {
            string type = Text(r["AppointmentType"]);
            string purpose = Text(r["PurposeOfUse"]);
            // Jarvis leaves "practice for team" unfinished when the team details are missing.
            if (type == "Practice") return purpose.Length == 0 || purpose == "practice for team" ? "Practice" : purpose;
            if (Text(r["ApplicantName"]) == "RESERVED")
                return (type == "Blocked" || type == "Class") && purpose.Length > 0 ? purpose : "Reserved";
            return Text(r["FacilitySubject"]);
        }

        private static string TimeRange(DateTime start, object endValue)
        {
            string from = start.ToString("h:mm tt").ToLowerInvariant();
            if (!(endValue is DateTime) || (DateTime)endValue <= start)
                return start.TimeOfDay == TimeSpan.Zero ? "" : from;
            return from + " - " + ((DateTime)endValue).ToString("h:mm tt").ToLowerInvariant();
        }

        private static string Text(object value)
        {
            return Convert.ToString(value).Trim();
        }
    }
}
