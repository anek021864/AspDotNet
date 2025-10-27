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
    public partial class UserCheckStopUse : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }


        [WebMethod]
        public static String AjaxGetAllStopUse(String stockID,String timse)
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data = JsonConvert.SerializeObject(StopRestart.GetAllStopUse(stockID, timse), Formatting.Indented);
            return data;
        }



        [WebMethod]
        public static String AjaxGetWaitUserCheckStopUse()
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data = JsonConvert.SerializeObject(StopRestart.GetUserCheckStopUse(), Formatting.Indented);
            return data;
        }


        [WebMethod]
        public static String AjaxUserCheckStopUse(Entitry.StopUse StopUse)
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data = StopRestart.J3UpUserCheckStopUse(StopUse);
            return data;
        }
        [WebMethod]
        public static String AjaxUserRejectStopUse(Entitry.StopUse StopUse)
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data = StopRestart.J3UpUserRejectStopUse(StopUse);
            return data;
        }
    }
}