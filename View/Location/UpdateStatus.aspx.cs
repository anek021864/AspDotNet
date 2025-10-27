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
    public partial class UpdateStatus : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String setUpdateLocation(List<Entitry.Location> Location)
        {
            Model.Location.UpdateLocation UpdateLocation = new Model.Location.UpdateLocation();
            var data = JsonConvert.SerializeObject(UpdateLocation.StatusUsing(Location), Formatting.Indented);
            return data;
        }
    }
}