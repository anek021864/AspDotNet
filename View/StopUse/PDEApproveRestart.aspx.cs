using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.StopUse
{
    public partial class PDEApproveRestart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetPDEApproveRestart()
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data = JsonConvert.SerializeObject(StopRestart.GetJ3UpPDEApproveRestart(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxSetPDEApproveRestart(Entitry.StopUse StopUse)
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data = StopRestart.J3UpPDEApproveRestart(StopUse);
            return data;
        }
        [WebMethod]
        public static String AjaxJ3UpPDERejectRestart(Entitry.StopUse StopUse)
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data = StopRestart.J3UpPDERejectRestart(StopUse);
            return data;
        }
    }
}