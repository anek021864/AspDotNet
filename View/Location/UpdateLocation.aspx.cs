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
    public partial class UpdateLocation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataUpdateLocation(String Column, String Keyword)
        {
            Model.Stock.MoveLocation MoveLocation = new Model.Stock.MoveLocation();
            var data = JsonConvert.SerializeObject(MoveLocation.SendingStatus(Column, Keyword), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String setUpdateLocation(List<Entitry.Location> Location)
        {
            Model.Location.UpdateLocation UpdateLocation = new Model.Location.UpdateLocation();
            var data = JsonConvert.SerializeObject(UpdateLocation.UserUpdateLocation(Location), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetModel()
        {
            Model.Location.GetLocation GetLocation = new Model.Location.GetLocation();
            var data = JsonConvert.SerializeObject(GetLocation.Model(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetCell(String Model)
        {
            Model.Location.GetLocation GetLocation = new Model.Location.GetLocation();
            var data = JsonConvert.SerializeObject(GetLocation.Cell(Model), Formatting.Indented);
            return data;
        }
    }
}