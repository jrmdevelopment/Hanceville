using System;
using System.Configuration;
using System.Web.UI;

namespace HancevilleParksRec
{
    public partial class AdultSoftball : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            lnkRegister.NavigateUrl = ConfigurationManager.AppSettings["JarvisRegisterUrl"];
            lnkRegisterBottom.NavigateUrl = ConfigurationManager.AppSettings["JarvisRegisterUrl"];
        }
    }
}
