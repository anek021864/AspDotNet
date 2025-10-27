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
    public partial class UserCheckRestart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetUserCheckRestart()
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data = JsonConvert.SerializeObject(StopRestart.GetUserCheckRestart(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxSetUserCheckRestart(Entitry.StopUse StopUse)
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data =StopRestart.J3UpUserCheckRestart(StopUse);
            return data;
        }

        [WebMethod]
        public static String AjaxRejectCheckRestart(Entitry.StopUse StopUse)
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data = StopRestart.J3UpUserRejectRestart(StopUse);
            return data;
        }
    }
}