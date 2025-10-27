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
    public partial class InputRestart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetRequestStopUse(String stockID)
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data = JsonConvert.SerializeObject(StopRestart.GetRequestRestart(stockID), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static string AjaxSetRequsetRestart(List<Entitry.StopUse> StopUse)
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            return StopRestart.RequestRestart(StopUse);
        }
    }
}