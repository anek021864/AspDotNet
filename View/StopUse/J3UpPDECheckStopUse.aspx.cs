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
    public partial class J3UpPDECheckStopUse : System.Web.UI.Page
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
        public static String AjaxGetWaitPDECheckStopUse()
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data = JsonConvert.SerializeObject(StopRestart.GetJ3UpPDECheckStopUse(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxPDECheckStopUse(Entitry.StopUse StopUse)
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data = StopRestart.J3UPPEDCheckStopUse(StopUse);
            return data;
        }
        [WebMethod]
        public static String AjaxJ3UPPEDRejectStopUse(Entitry.StopUse StopUse)
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data = StopRestart.J3UPPEDRejectStopUse(StopUse);
            return data;
        }
    }
}