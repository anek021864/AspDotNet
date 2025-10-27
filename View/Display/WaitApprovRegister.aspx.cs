using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Display
{
    public partial class WaitApprovRegister : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDatWaitApproveRegister(String Dep, String WC)
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetWaitApproveRegister(Dep, WC), Formatting.Indented);
            return data;
        }
        //[WebMethod]
        //public static String AjaxApproveRegister(String JigCode, String Status, String ApproveBy)
        //{
        //    Model.Register.ApproveRegister ApproveRegister = new Model.Register.ApproveRegister();
        //    var data = JsonConvert.SerializeObject(ApproveRegister.Approve(JigCode, Status, ApproveBy), Formatting.Indented);
        //    return data;
        //}
        [WebMethod]
        public static String AjaxRejectRegister(String JigCode, String Status, String Remark)
        {
            Model.Register.RejectRegister RejectRegister = new Model.Register.RejectRegister();
            return RejectRegister.Reject(JigCode, Status, Remark);
        }
    }
}