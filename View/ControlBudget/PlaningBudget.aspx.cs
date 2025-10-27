using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.ControlBudget
{
    public partial class PlaningBudget : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //foreach (string s in Request.Files)
            //{
            //    HttpPostedFile file = Request.Files[s];

            //    int fileSizeInBytes = file.ContentLength;
            //    string fileName = Request.Headers["X-File-Name"];
            //    string fileExtension = "";

            //}
          
        }
       
        

        [WebMethod]
        public static string Ajaxtest() 
        {
            return "";
        }


        [WebMethod]
        public static String AjaxGetPay()
        {
            Model.Register.GetWorkCenter GetWC = new Model.Register.GetWorkCenter();
            var data = JsonConvert.SerializeObject(GetWC.PayWorkcenter(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetBudget(String _Model)
        {
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            var data = JsonConvert.SerializeObject(GetModel.Budget(_Model), Formatting.Indented);
            return data;
        } 



        [WebMethod]
        public static String AjaxGetModel()
        {
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            var data = JsonConvert.SerializeObject(GetModel.Model(), Formatting.Indented);
            return data;
        }


        [WebMethod]
        public static String AjaxSetBudgetCode(String _Model,String BudgedCode,String Year)
        {
            Model.ControlBudget.Budget Budget = new Model.ControlBudget.Budget();
            var data = Budget.InsertBudgetEquipment(_Model, BudgedCode, Year);
            return data;
        }
        [WebMethod]
        public static String AjaxSetBudgetCodeEP(String _Model, String BudgedCode, String Year)
        {
            Model.ControlBudget.Budget Budget = new Model.ControlBudget.Budget();
            var data = Budget.InsertBudgetExpend(_Model, BudgedCode, Year);
            return data;
        }


        [WebMethod]
        public static String AjaxPlaningBudgetExpend(Model.ControlBudget.EntityBudget EntityBudget)
        {
            Model.ControlBudget.Budget Budget = new Model.ControlBudget.Budget();
            var data = Budget.PlaningBudgetExpend(EntityBudget);
            return data;
        }

        [WebMethod]
        public static String AjaxPlaningBudgetEquipment(Model.ControlBudget.EntityBudget EntityBudget)
        {
            Model.ControlBudget.Budget Budget = new Model.ControlBudget.Budget();
            var data = Budget.PlaningBudgetEquipment(EntityBudget);
            return data;
        }

        [WebMethod]
        public static String AjaxDeleteBudgetExpend(String Model, String BG, String Year)
        {
            Model.ControlBudget.Budget Budget = new Model.ControlBudget.Budget();
            var data = Budget.DeleteBudgetExpend(Model, BG, Year);
            return data;
        }
        [WebMethod]
        public static String AjaxDeleteBudgetEqiptment(String Model, String BG)
        {
            Model.ControlBudget.Budget Budget = new Model.ControlBudget.Budget();
            var data = Budget.DeleteBudgetEquipment(Model, BG, "");
            return data;
        }

    }
}