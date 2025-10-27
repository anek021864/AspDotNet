using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Location
{
    public partial class ConfirmUsing : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetWaitConfirmUsing()
        {
            Model.Location.GetLocation GetLocation = new Model.Location.GetLocation();
            var data = JsonConvert.SerializeObject(GetLocation.GetDataWaitConfirmUsing(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxConfirmUsing(String stockID, String status)
        {
            Model.Location.UpdateLocation UpdateLocation = new Model.Location.UpdateLocation();
            var data = UpdateLocation.ConfirmStatusUsing(stockID, status);
            return data;
        }
    }
}