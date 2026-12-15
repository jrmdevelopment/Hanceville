using System;
using System.Configuration;
using System.Web.UI;

namespace HancevilleParksRec
{
    public partial class SpecialEvents : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            lnkVendorApply.NavigateUrl = ConfigurationManager.AppSettings["JarvisRegisterUrl"];
        }
    }
}
