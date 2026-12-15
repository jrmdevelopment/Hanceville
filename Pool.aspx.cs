using System;
using System.Configuration;
using System.Web.UI;

namespace HancevilleParksRec
{
    public partial class Pool : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            lnkSeasonPass.NavigateUrl = ConfigurationManager.AppSettings["JarvisRegisterUrl"];

            // Show the upcoming season once the current one has closed (mid-August).
            DateTime now = DateTime.Now;
            int seasonYear = now.Month > 8 ? now.Year + 1 : now.Year;
            litSeasonYear.Text = seasonYear.ToString();
        }
    }
}
