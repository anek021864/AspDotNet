using JIGCTRLONLINE_PHASE2_NEW.Model.Mail;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Net.Mail;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View
{
    public partial class Login : System.Web.UI.Page
    { 
        protected void Page_Load(object sender, EventArgs e)
        { 
             
        }
        [WebMethod]
        public static String AjaxCheckLogin(String Empno, String Password)
        { 
            Model.Login.CheckLogin CheckLogin = new Model.Login.CheckLogin(); 
            DataTable dtMember = new DataTable(); 
            dtMember =CheckLogin.Login(Empno, Password);
            if (dtMember.Rows.Count > 0)
            {
                HttpContext.Current.Session["EMPNO"] = dtMember.Rows[0]["EMPNO"].ToString();
                HttpContext.Current.Session["WC"] = dtMember.Rows[0]["WC"].ToString();
                HttpContext.Current.Session["DEP"] = dtMember.Rows[0]["DEP"].ToString();
                HttpContext.Current.Session["Brand"] = dtMember.Rows[0]["POSITION_ID"].ToString();
            }
            var data = JsonConvert.SerializeObject(dtMember, Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxForgetPassword(String EmpNo)
        {
            DataTable dt = new DataTable();
            Model.Login.CheckLogin CheckLogin = new Model.Login.CheckLogin();
            dt = CheckLogin.ForgetPassword(EmpNo);
            string ret;
            if (dt.Rows.Count > 0)
            {
                ret = sendEmail(dt.Rows[0]["EMAIL"].ToString(), dt.Rows[0]["PASSWORD"].ToString(), dt.Rows[0]["EMPNO"].ToString());
            }
            else
            {
                ret = "ไม่มีรหัสพนักงาน ในระบบ";
            }


            return ret;
        }


        private static string sendEmail(string Email, string pass,string user)
        {
            try
            {
                Mail _MAILBODY = new Mail();
                MailMessage mail = new MailMessage();

                SmtpClient SmtpServer = new SmtpClient(_MAILBODY.Host_POP3_Server);
                //SmtpClient SmtpServer = new SmtpClient("10.129.15.201"); //OnServer
                SmtpServer.DeliveryMethod = SmtpDeliveryMethod.Network;
                mail.From = new MailAddress("IT_PROJECT_PDE@cht.canon.co.th");
                mail.To.Add(Email);
                mail.Subject = "Email forgot user/password system JigControlOnline";
                mail.Body = _MAILBODY.Head;
                mail.Body += " User :" + user;
                mail.Body += "\n Password :" + pass;
                mail.Body += "\n E-Mail :" + Email;

                mail.Body += _MAILBODY.Signature;
                SmtpServer.Send(mail);
                return "True";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }


        }
    }
}