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
    public partial class MasterManualOrder : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataManualOrder(String Column, String Keyword)
        {
            Model.Master.Order.Order Order = new Model.Master.Order.Order();
            var data = JsonConvert.SerializeObject(Order.selectManualOrder(Column, Keyword), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDeleteOrder(String Column, String Keyword)
        {
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock();
            var data = JsonConvert.SerializeObject(GetStock.Stock(Column, Keyword), Formatting.Indented);
            return data;
        }
    }
}