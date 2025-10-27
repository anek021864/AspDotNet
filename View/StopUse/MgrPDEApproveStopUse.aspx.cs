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
    public partial class MgrPDEApproveStopUse : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetAllStopUse(String stockID, String times)
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data = JsonConvert.SerializeObject(StopRestart.GetAllStopUse(stockID, times), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetWaitPDEApproveStopUse()
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data = JsonConvert.SerializeObject(StopRestart.GetMgrPDEApproveStopUse(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxMrgPDEApproveStopUse(Entitry.StopUse StopUse)
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data = StopRestart.MgrPEDApproveStopUse(StopUse);
            return data;
        }
        [WebMethod]
        public static String AjaxMgrPPEDRejectStopUse(Entitry.StopUse StopUse)
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data = StopRestart.MgrPPEDRejectStopUse(StopUse);
            return data;
        }
    }
}