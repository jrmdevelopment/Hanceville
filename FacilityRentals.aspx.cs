using System;
using System.Configuration;
using System.Web.UI;
using HancevilleParksRec.Models;

namespace HancevilleParksRec
{
    public partial class FacilityRentals : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;

            string jarvis = ConfigurationManager.AppSettings["JarvisRegisterUrl"];
            lnkReserve.NavigateUrl = jarvis;
            lnkReserveSide.NavigateUrl = jarvis;

            lnkPhone.Text = ConfigurationManager.AppSettings["DepartmentPhone"];
            lnkPhone.NavigateUrl = "tel:" + ConfigurationManager.AppSettings["DepartmentPhoneTel"];
            litAddress1.Text = ConfigurationManager.AppSettings["DepartmentAddress1"];
            litAddress2.Text = ConfigurationManager.AppSettings["DepartmentAddress2"];

            rptFacilities.DataSource = SiteData.GetFacilities();
            rptFacilities.DataBind();
        }
    }
}
