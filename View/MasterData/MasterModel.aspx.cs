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
    public partial class MasterModel : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataModelOrder(String Column, String Keyword)
        {
            Model.Master.Model.ModelOrder ModelOrder = new Model.Master.Model.ModelOrder();
            var data = JsonConvert.SerializeObject(ModelOrder.selectModelOrder(Column, Keyword), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataBudget(String ModelOrder)
        {
            Model.Master.Model.ModelOrder _ModelOrder = new Model.Master.Model.ModelOrder();
            var data = JsonConvert.SerializeObject(_ModelOrder.selectBG(ModelOrder), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String InsertBudget(Entitry.Master.Budget Budget)
        {

            if (Budget.MODEL.Contains(" "))
            {
                return "MODEL ห้ามมี SpacBar หรืออักขระผิเศษ ";
            }
            else
            {
                Model.Master.Model.ModelOrder _ModelOrder = new Model.Master.Model.ModelOrder();
                var data = _ModelOrder.InsertBudget(Budget);
                return data;
            }

            
        }


         
    }
}