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
    public partial class OverAllStopUse : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetOverAllStopUse()
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            var data = JsonConvert.SerializeObject(StopRestart.GetOverAllStopUse(), Formatting.Indented);
            return data;
        }
    }
}