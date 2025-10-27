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
    public partial class ManagementLocation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetLocation(String _Model)
        {
            Model.Location.GetLocation GetLocation = new Model.Location.GetLocation();
            var data = JsonConvert.SerializeObject(GetLocation.GetDataLocation(_Model), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String InsertLocation(String Model,String Cell)
        {

            Model.Location.AddLocation AddLocation = new Model.Location.AddLocation();
            var data = JsonConvert.SerializeObject(AddLocation.Location(Model, Cell), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String DeleteLocation(String Model, String Cell)
        {

            Model.Location.DeleteLocation DeleteLocation = new Model.Location.DeleteLocation();
            var data = JsonConvert.SerializeObject(DeleteLocation.Delete(Model, Cell), Formatting.Indented);
            return data;
        }
    }
}