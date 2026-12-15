using System;
using System.Configuration;
using System.Data;
using System.Web;
using System.Web.UI;
using HancevilleParksRec.Models;
using SCWebsiteContent2012;

namespace HancevilleParksRec
{
    public partial class Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;

            string jarvis = ConfigurationManager.AppSettings["JarvisRegisterUrl"];
            lnkHeroRegister.NavigateUrl = jarvis;
            lnkRentOnline.NavigateUrl = jarvis;

            GetHomePageContent();

            rptPrograms.DataSource = SiteData.GetPrograms();
            rptPrograms.DataBind();

            BindContact();
            BindFacebook();
        }

        /// <summary>
        /// Loads the "Home Page" content area from the Jarvis database
        /// (webhomepagecontent_bycontentarea via SCWebsiteContent2012), the same
        /// way the other Jarvis sites do. If the org key isn't set, nothing comes
        /// back, or the database can't be reached, the built-in text in
        /// Default.aspx stays so the home page never breaks.
        /// </summary>
        private void GetHomePageContent()
        {
            int organizationKey;
            if (!int.TryParse(ConfigurationManager.AppSettings["Organization"], out organizationKey) || organizationKey <= 0)
                return;

            try
            {
                var dal = new WebHomePageContentDAL();
                using (IDataReader reader = dal.GetWebHomePageContent(organizationKey, ""))
                {
                    while (reader.Read())
                    {                        if (Convert.ToString(reader["HomePageContentArea"]) == "Home Page")
                        {
                            string html = Convert.ToString(reader["HomePageContentText"]);
                            if (!string.IsNullOrWhiteSpace(html))
                                homeContent.InnerHtml = html;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError("Home page content could not be loaded: " + ex);
            }
        }

        private void BindContact()
        {
            litAddress1.Text = ConfigurationManager.AppSettings["DepartmentAddress1"];
            litAddress2.Text = ConfigurationManager.AppSettings["DepartmentAddress2"];
            lnkPhone.Text = ConfigurationManager.AppSettings["DepartmentPhone"];
            lnkPhone.NavigateUrl = "tel:" + ConfigurationManager.AppSettings["DepartmentPhoneTel"];

            litDirector.Text = ConfigurationManager.AppSettings["ParksDirectorName"];
            string email = ConfigurationManager.AppSettings["ParksDirectorEmail"];
            lnkDirectorEmail.Text = email;
            lnkDirectorEmail.NavigateUrl = "mailto:" + email;
        }

        /// <summary>
        /// Builds the Facebook Page Plugin iframe from the URL in Web.config
        /// so the embed and the fallback link never drift apart.
        /// </summary>
        private void BindFacebook()
        {
            string pageUrl = ConfigurationManager.AppSettings["FacebookPageUrl"];
            lnkFacebook.NavigateUrl = pageUrl;

            string encoded = HttpUtility.UrlEncode(pageUrl);
            litFacebookEmbed.Text =
                "<iframe title=\"Hanceville Parks & Recreation on Facebook\" " +
                "src=\"https://www.facebook.com/plugins/page.php?href=" + encoded +
                "&tabs=timeline&width=500&height=600&small_header=false&adapt_container_width=true&hide_cover=false&show_facepile=true\" " +
                "height=\"600\" style=\"border:none;overflow:hidden\" scrolling=\"no\" frameborder=\"0\" " +
                "allowfullscreen=\"true\" allow=\"autoplay; clipboard-write; encrypted-media; picture-in-picture; web-share\"></iframe>";
        }
    }
}
