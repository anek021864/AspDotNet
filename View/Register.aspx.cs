using JIGCTRLONLINE_PHASE2_NEW.Model.Mail;
using System;
using System.Collections.Generic;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Net.Mail;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View
{
    public partial class Register1 : System.Web.UI.Page
    {

        Model.Member.GetBrand GetBrand = new Model.Member.GetBrand();
        Model.Register.GetWorkCenter GetWorkCenter = new Model.Register.GetWorkCenter();
        Model.Register.GetDepartment GetDepartment = new Model.Register.GetDepartment();
        Model.Login.CheckLogin CheckLogin = new Model.Login.CheckLogin();
        Model.Member.SetMember SetMember = new Model.Member.SetMember();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ddlPosition.DataSource = GetBrand.Position("0");
                ddlPosition.DataValueField = "ID";
                ddlPosition.DataTextField = "POSITION";
                ddlPosition.DataBind();
                ddlPosition.Items.Insert(0, new ListItem("-- Select --", "0"));
                ddlPosition.SelectedIndex = 0;

                ddlWC.DataSource = GetWorkCenter.Workcenter();
                ddlWC.DataValueField = "WC_CODE";
                ddlWC.DataTextField = "WC_CODE";
                ddlWC.DataBind();
                ddlWC.Items.Insert(0, new ListItem("-- Select --", "0"));
                ddlWC.SelectedIndex = 0;

                ddlDep.Items.Insert(0, new ListItem("-- Select --", "0"));
                ddlDep.SelectedIndex = 0;
            }
        }

        protected void lbtnRegist_Click(object sender, EventArgs e)
        {
            DataTable dt = new DataTable();
            dt = CheckLogin.EmpNo(txtEmpNo.Text);
            if (dt.Rows.Count > 0)
            {
                txtEmpNo.Focus();
                txtEmpNo.BackColor = Color.FromName("#ff7373");
                string script = "alert(\"This empno can not be used.!\");";
                ScriptManager.RegisterStartupScript(this, GetType(),
                                      "ServerControlScript", script, true);
            }
            else
            {
                string PictureName = String.Empty;

                Entitry.Master.Member Member = new Entitry.Master.Member();
                Member.EMPNO = txtEmpNo.Text;
                Member.FIRST_NAME = txtFirstName.Text.ToUpper();
                Member.LAST_NAME = txtLastName.Text.ToUpper();
                Member.EMAIL = txtEmail.Text.ToLower();
                Member.PASSWORD = txtEmpNo.Text;
                Member.POSITION_ID = ddlPosition.SelectedValue;
                Member.DEP = ddlDep.SelectedValue;

                if (this.FileUpload1.HasFile)
                {
                    String[] arrTypr = FileUpload1.PostedFile.ContentType.Split('/');
                    PictureName = txtEmpNo.Text + "." + arrTypr[1];
                    Member.PICTURE = PictureName;
                    this.FileUpload1.SaveAs(Server.MapPath("~/images/Member/" + PictureName));
                }
                Member.PHONNUMBER = txtPhon.Text;
                Member.SALUTATION = ddlSalutation.SelectedValue.ToString();
                Member.CHT = "RA";
                Member.WC = ddlWC.SelectedValue;
                Member.STATUS = "Wait";
                if (txtEmail.Text.ToLower().Contains("@mail.canon"))
                {
                    if (SetMember.CreateMember(Member))
                    {
                        sendEmail();
                        string script = "alert(\"Create User/Pass เรียบร้อย กรูณารอการพิจารจาก จากแผนก PDE ครับ\");";
                        ScriptManager.RegisterStartupScript(this, GetType(),
                                              "ServerControlScript", script, true);

                        //Server.Transfer("Login.aspx");
                    }
                    else
                    {
                        string script = "alert(\"Can not create user\");";
                        ScriptManager.RegisterStartupScript(this, GetType(),
                                              "ServerControlScript", script, true);

                    }
                }
                else
                {
                    string script = "alert(\"Email ไม่ถูกต้อง\");";
                    ScriptManager.RegisterStartupScript(this, GetType(),
                                          "ServerControlScript", script, true);
                    txtEmail.Focus();
                    txtEmail.BackColor = Color.FromName("#ff7373");
                }
            }


        }

        protected void lbtnCancel_Click(object sender, EventArgs e)
        {
            Server.Transfer("Login.aspx");


        }

        protected void ddlWC_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlDep.DataSource = GetDepartment.Department(ddlWC.SelectedValue);
            ddlDep.DataValueField = "DEPT_CODE";
            ddlDep.DataTextField = "DEPT_ABB_NAME";
            ddlDep.DataBind();
            ddlDep.Items.Insert(0, new ListItem("-- Select --", "0"));
            ddlDep.SelectedIndex = 0;
        }

        private void sendEmail()
        {
            Mail _MAILBODY = new Mail();
            MailMessage mail = new MailMessage();
          //  SmtpClient SmtpServer = new SmtpClient(_MAILBODY.Host_SMTP_Server);
            SmtpClient SmtpServer = new SmtpClient(_MAILBODY.Host_POP3_Server); //OnServer
            SmtpServer.DeliveryMethod = SmtpDeliveryMethod.Network;
            mail.From = new MailAddress("IT_PROJECT_PDE@mail.canon");

            DataTable dt = new DataTable();
            Model.Member.GetMember GetMember = new Model.Member.GetMember();
            dt = GetMember.MemberAdmin();
            try
            {
                String strMail = String.Empty;
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    try
                    {
                        strMail += dt.Rows[i]["EMAIL"].ToString();
                        if (i != dt.Rows.Count - 1)
                        {
                            strMail += ",";
                        }
                    }
                    catch (Exception ex)
                    {

                    }
                }
                mail.To.Add(strMail);
                mail.Subject = "[JigIDControl] Uesr request access system  ";
                mail.Body = _MAILBODY.Head;
                mail.Body += " User:" + txtEmpNo.Text;
                mail.Body += "\n" + " Name :" + txtFirstName.Text + "/" + txtLastName.Text;
                mail.Body += "\n" + " Dep :" + ddlDep.SelectedItem + "      WC" + ddlWC.SelectedItem;
                mail.Body += _MAILBODY.Signature;
                SmtpServer.Send(mail);

            }
            catch
            { 
            
            }
        }
    }
}