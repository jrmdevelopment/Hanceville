using System;
using System.Configuration;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HancevilleParksRec
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;

            // Jarvis link appears in the menu bar and the footer; both read one setting.
            string jarvis = ConfigurationManager.AppSettings["JarvisRegisterUrl"];
            navRegister.NavigateUrl = jarvis;
            footRegister.NavigateUrl = jarvis;

            footFacebook.NavigateUrl = ConfigurationManager.AppSettings["FacebookPageUrl"];

            litAddress1.Text = ConfigurationManager.AppSettings["DepartmentAddress1"];
            litAddress2.Text = ConfigurationManager.AppSettings["DepartmentAddress2"];
            lnkPhone.Text = ConfigurationManager.AppSettings["DepartmentPhone"];
            lnkPhone.NavigateUrl = "tel:" + ConfigurationManager.AppSettings["DepartmentPhoneTel"];

            HighlightCurrentPage();
        }

        /// <summary>
        /// Adds Bootstrap's "active" class to whichever top-level menu item
        /// owns the current page so visitors can see where they are.
        /// </summary>
        private void HighlightCurrentPage()
        {
            string current = Path.GetFileName(Request.Path).ToLowerInvariant();

            switch (current)
            {
                case "default.aspx":
                case "":
                    SetActive(navHome);
                    break;

                case "baseball.aspx":
                case "softball.aspx":
                case "tball.aspx":
                case "adultsoftball.aspx":
                case "schedulesstandings.aspx":
                    navPrograms.Attributes["class"] += " active";
                    break;

                case "facilityrentals.aspx":
                case "ourparks.aspx":
                case "pool.aspx":
                    navFacilities.Attributes["class"] += " active";
                    break;

                case "specialevents.aspx":
                    SetActive(navEvents);
                    break;

                case "calendar.aspx":
                    SetActive(navCalendar);
                    break;

                case "contact.aspx":
                    SetActive(navContact);
                    break;
            }
        }

        private static void SetActive(HyperLink link)
        {
            link.CssClass += " active";
            link.Attributes["aria-current"] = "page";
        }
    }
}
