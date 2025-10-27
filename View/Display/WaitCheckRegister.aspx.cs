using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Display
{
    public partial class WaitCheckRegister : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        

        [WebMethod]
        public static string AjaxRejectRegister(String JigCode,String Status,String Remark)
        {
            Model.Register.RejectRegister RejectRegister = new Model.Register.RejectRegister();
            return RejectRegister.Reject(JigCode, Status,Remark);
        }
        //[WebMethod]
        //public static string AjaxCheckRegister(String JigCode, String Status)
        //{
        //    Model.Register.CheckRegister CheckRegister = new Model.Register.CheckRegister();
        //    return CheckRegister.Check(JigCode, Status);
        //}
        [WebMethod]
        public static String AjaxGetDatWaitCheckRegister(String CheckBy)
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetWaitCheckRegister(CheckBy), Formatting.Indented);
          
            return data;
        }
        [WebMethod]
        public static String AjaxGetDatPrapareRegister(String Dep, String WC)
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetPrepareRegister(Dep, WC), Formatting.Indented);
            return data;
        }
    }
}