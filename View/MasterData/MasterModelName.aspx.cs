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
    public partial class MasterModelName : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataModel()
        {
            Model.Master.Model.ModelOrder ModelOrder = new Model.Master.Model.ModelOrder();
            var data = JsonConvert.SerializeObject(ModelOrder.selectModelNew("",""), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxUpdateDataModel(String ModelID, String ModelName)
        {
            Model.Master.Model.ModelOrder ModelOrder = new Model.Master.Model.ModelOrder();
            var data = ModelOrder.UpdateModelNew(ModelID, ModelName);
            return data;
        }

        [WebMethod]
        public static String AjaxSetDataModel(String ModelID, String ModelName)
        {
            Model.Master.Model.ModelOrder ModelOrder = new Model.Master.Model.ModelOrder();
            var data = ModelOrder.SetModel(ModelID, ModelName);
            return data;
        }

        [WebMethod]
        public static String AjaxDeleteDataModel(String ModelID)
        {
            Model.Master.Model.ModelOrder ModelOrder = new Model.Master.Model.ModelOrder();
            var data = ModelOrder.DeleteModel(ModelID);
            return data; 
        }
    }
}