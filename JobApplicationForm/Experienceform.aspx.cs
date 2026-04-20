using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JobApplicationForm
{
    public partial class Experienceform : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            lblpdd.Visible = false;
            lbledd.Visible = false;
            lblssd.Visible = false;
            comdetails.Visible = false;
        }
        protected void cvgender_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (rbfemale.Checked || rbmale.Checked || rbothers.Checked)
                args.IsValid = true;
            else
                args.IsValid = false;

        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            lblpdd.Visible = true;
            lbledd.Visible = true;
            lblssd.Visible = true;
            comdetails.Visible = true;
            string ans = "";
            if (rbfemale.Checked == true)
                ans = "Female";
            else if (rbmale.Checked == true)
                ans = "Male";
            else if (rbothers.Checked == true)
                ans = "Others";

            string inter = ddlinter.SelectedValue;
            string degree = ddldegree.SelectedValue;
            string pg = ddlpg.SelectedValue;

            lblmsg.Text = "Regestration Successful for Fresher IT Job And You Entered the following Details: ";
            lblfnamed.Text = "First Name:" + txtfname.Text;
            lbllnamed.Text = "Last Name:" + txtlname.Text;
            lbldobd.Text = "Date Of Birth:" + txtdob.Text;
            lblgenderd.Text = "Gender:" + ans;
            lblphnod.Text = "Contact NO:" + txtphno.Text;
            lblmaild.Text = "Email ID:" + txtemail.Text;
            lbladdressd.Text = "Address:" + txtaddress.Text;
            lblsscd.Text = txtssc.Text;
            lblshoolnd.Text = txtshname.Text;
            lblpyd.Text = txtpy.Text;
            lblpmd.Text = txtpom.Text;
            lblinterd.Text = inter;
            lblinterclgnamed.Text = txtinterclgname.Text;
            lblinterpyd.Text = txtinterpy.Text;
            lblinterpmd.Text = txtinterpom.Text;
            lbldegreed.Text = degree;
            lbldcld.Text = txtdegreeclgname.Text + " Under " + txtdegreeuname.Text;
            lbldpyd.Text = txtdegreepy.Text;
            lbldpmd.Text = txtdegreepom.Text;
            lblpgd.Text = pg;
            lblpgclnd.Text = txtpgclgname.Text + " Under " + txtpguname.Text;
            lblpgpyd.Text = txtpgpy.Text;
            lblpgpmd.Text = txtpgpom.Text;
            lblosd.Text = "Skill Set: ";
            lblopd.Text = "Operating System: " + txtos.Text;
            lblpld.Text = "Programming Languages: " + txtpl.Text;
            lbldatabd.Text = "Database: " + txtdb.Text;
            lblnetwd.Text = "Networks: " + txtnet.Text;
            lblothersd.Text = "OtherSkills: " + txtosk.Text;
            lblcnd.Text = txtcopname.Text;
            lblcaddd.Text = txtcopadd.Text;
            lblcphnod.Text = txtcopphno.Text;
            lblcwebd.Text = txtcopwebsite.Text;
            lblcdesigd.Text = txtdesig.Text;
            lblcrard.Text = txtrar.Text;
            lblcctcd.Text = txtctc.Text;

        }

        protected void btnreset_Click(object sender, EventArgs e)
        {
            lblpdd.Visible = false;
            lbledd.Visible = false;
            lblssd.Visible = false;
            comdetails.Visible = false;
            ddlinter.SelectedValue = "";
            ddldegree.SelectedValue = "";
            ddlpg.SelectedValue = "";
            txtfname.Text = "";
            txtlname.Text = "";
            txtdob.Text = "";
            txtphno.Text = "";
            txtemail.Text = "";
            txtaddress.Text = "";
            txtssc.Text = "";
            txtshname.Text = "";
            txtpy.Text = "";
            txtpom.Text = "";
            txtinterclgname.Text = "";
            txtinterpy.Text = "";
            txtinterpom.Text = "";
            txtdegreeclgname.Text = ""; txtdegreeuname.Text = "";
            txtdegreepy.Text = "";
            txtdegreepom.Text = "";

            txtpgclgname.Text = ""; txtpguname.Text = "";
            txtpgpy.Text = "";
            txtpgpom.Text = "";

            txtos.Text = "";
            txtpl.Text = "";
            txtdb.Text = "";
            lblnetwd.Text = "";
            txtosk.Text = "";

            txtcopname.Text="";
            txtcopadd.Text="";
             txtcopphno.Text="";
             txtcopwebsite.Text="";
            txtcopwebsite.Text="";
           txtdesig.Text="";
             txtrar.Text="";
            txtctc.Text = "";
        }  
    }
}