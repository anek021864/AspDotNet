using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.ControlBudget
{
    public partial class ViewBudget : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataBudgetControl()
        {
            Model.ControlBudget.Budget Budget = new Model.ControlBudget.Budget();
            var data = JsonConvert.SerializeObject(Budget.SelectDataBudgetControl(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataBudgetControlEP()
        {
            Model.ControlBudget.Budget Budget = new Model.ControlBudget.Budget();
            var data = JsonConvert.SerializeObject(Budget.SelectDataBudgetControlEP(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataPlaningBudgetControl(String Model,String BG)
        {
            Model.ControlBudget.Budget Budget = new Model.ControlBudget.Budget();
            var data = JsonConvert.SerializeObject(Budget.SelectDataPlaningBudgetControl(Model, BG), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataPlaningBudgetEPControl(String Year, String BG,String Model)
        {
            Model.ControlBudget.Budget Budget = new Model.ControlBudget.Budget();
            var data = JsonConvert.SerializeObject(Budget.SelectDataPlaningBudgetEPControl(Year, BG,Model), Formatting.Indented);
            return data;
        }
    }
}