using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.PRIssue
{
    public partial class MasterCurrency : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataCurrency()
        {

            Model.IssuePR.GetDataCurrency GetDataCurrency = new Model.IssuePR.GetDataCurrency();
            var data = JsonConvert.SerializeObject(GetDataCurrency.Currency(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String UpdateCurrency(String Currency, String ExchangeRate)
        { 
            Model.IssuePR.UpdateCurrency UpdateCurrency = new Model.IssuePR.UpdateCurrency();
            var data = JsonConvert.SerializeObject(UpdateCurrency.Currency(Currency, ExchangeRate), Formatting.Indented);
            return data;
        }
    }
}