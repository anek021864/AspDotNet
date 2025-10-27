using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.PRIssue
{
    public partial class SendingRoute : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxViewSendingRoute()
        {
            Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
         
            var data = JsonConvert.SerializeObject(DocSending.allSendingRoute(), Formatting.Indented);
            return data;

        }
        [WebMethod]
        public static String AjaxCheckTempFAM(String PR)
        {
            Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
            if (DocSending.checkTempFAM(PR).Rows.Count > 0)
            {
                return "true";
            }
            else
            {
                return "false";
            }

        }
        [WebMethod]
        public static String AjaxCheckLogin(String Empno)
        {
            Model.Login.CheckLogin CheckLogin = new Model.Login.CheckLogin();
            DataTable dtMember = new DataTable();
            dtMember = CheckLogin.ForgetPassword(Empno); 
            var data = JsonConvert.SerializeObject(dtMember, Formatting.Indented);
            return data;
        }


        [WebMethod]
        public static String AjaxGetSendingRoute(String Sending, String Status)
        {
            Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
            DataTable dtSendingRoute = new DataTable();
           
            if (Status == "1")
            {
                dtSendingRoute = DocSending.getSendingRoute(Sending, Status);
            }
            else if (Status == "2")
            {
                dtSendingRoute = DocSending.getSendingRoute(Sending, Status);
            }
            else if (Status == "3")
            {
                dtSendingRoute = DocSending.getSendingRoute(Sending, "4");
            }
            else if (Status == "4")
            {
                dtSendingRoute = DocSending.getSendingRoute(Sending, "3");
            }
            else if (Status == "5")
            {
                dtSendingRoute = DocSending.getSendingRoute(Sending, Status);
            }

          
            var data = JsonConvert.SerializeObject(dtSendingRoute, Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static string AjaxSetSendingRoute(List<Entitry.SendingRoute> SendingRoute, String Process)
        {
            string retData = string.Empty;
            Model.IssuePR.SendingRoute _SendingRoute = new Model.IssuePR.SendingRoute();
            if (Process == "2")
            {
                retData =_SendingRoute.Process1(SendingRoute);
            }
            else if (Process == "3")
            {
                retData = _SendingRoute.Process2(SendingRoute);
            }
            else if (Process == "4")
            {
                retData = _SendingRoute.Process3(SendingRoute);
            }
            else if (Process == "5")
            {
                retData = _SendingRoute.Process4(SendingRoute);
            }
            else if (Process == "6")
            {
                retData = _SendingRoute.Process5(SendingRoute);
            }
            else
            {
                retData = "Not found process";
            }
            

            return retData;
        }
    }
}