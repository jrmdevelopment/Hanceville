using System;
using System.Web.UI;
using HancevilleParksRec.Models;

namespace HancevilleParksRec
{
    public partial class OurParks : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;
            rptParks.DataSource = SiteData.GetParks();
            rptParks.DataBind();
        }
    }
}
