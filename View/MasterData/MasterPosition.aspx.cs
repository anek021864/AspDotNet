using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.MasterData
{
    public partial class MasterPosition : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataPosition(String Column, String Keyword)
        {
            Model.Master.Position.Position Position = new Model.Master.Position.Position(); 
            var data = JsonConvert.SerializeObject(Position.selectPosition(Column, Keyword), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxUpdatePosition(Entitry.Master.Position Position)
        {
            Model.Master.Position.Position _Position = new Model.Master.Position.Position();
            var data = _Position.UpdatePosition(Position);
            return data;
        }
        [WebMethod]
        public static String AjaxInsertPosition(Entitry.Master.Position Position)
        {
            Model.Master.Position.Position _Position = new Model.Master.Position.Position();
            var data = _Position.InsertPosition(Position);
            return data;
        }

        [WebMethod]
        public static String AjaxDeletePosition(String ID)
        {
            Model.Master.Position.Position _Position = new Model.Master.Position.Position();
            var data = _Position.DeletePosition(ID);
            return data;
        }
    }
}