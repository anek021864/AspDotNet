using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Sumary
{
    public partial class ReportBudget : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetBudget(String budgetYear)
        {
            Model.Report.GetBudget GetBudget = new Model.Report.GetBudget();
            var data = JsonConvert.SerializeObject(GetBudget.sumaryBudget(budgetYear), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetYearBudget()
        {
            Model.Report.GetBudget GetBudget = new Model.Report.GetBudget();
            var data = JsonConvert.SerializeObject(GetBudget.YearBudget(), Formatting.Indented);
            return data;
        }
    }
}