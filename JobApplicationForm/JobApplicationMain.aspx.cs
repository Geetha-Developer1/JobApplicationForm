using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JobApplicationForm
{
    public partial class JobApplicationMain : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnfresher_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Fresherform.aspx");
        }

        protected void btnexperience_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Experienceform.aspx");
        }
    }
}