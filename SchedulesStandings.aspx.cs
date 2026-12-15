using System;
using System.Configuration;
using System.Web.UI;

namespace HancevilleParksRec
{
    public partial class SchedulesStandings : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;

            lnkAccount.NavigateUrl = ConfigurationManager.AppSettings["JarvisRegisterUrl"];

            // Spring season runs roughly March through May. Show the live
            // panel in that window and the off-season message otherwise.
            DateTime now = DateTime.Now;
            bool inSeason = now.Month >= 3 && now.Month <= 5;

            pnlInSeason.Visible = inSeason;
            pnlOffSeason.Visible = !inSeason;

            int nextSeasonYear = now.Month > 5 ? now.Year + 1 : now.Year;
            litNextSeason.Text = nextSeasonYear.ToString();

            if (inSeason)
            {
                // Replace with the Jarvis embed once the org's schedule URL is confirmed.
                litScheduleEmbed.Text = "<p class=\"text-secondary\">Schedules and standings embed goes here.</p>";
            }
        }
    }
}
