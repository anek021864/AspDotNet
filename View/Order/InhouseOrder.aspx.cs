using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Order
{
    public partial class InhouseOrder : System.Web.UI.Page
    {
        public static DataTable dtExport;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetListOrder(String Column, String Keyword)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder(); 
            dtExport = NewOrder.ListOrderInhouse(Column, Keyword);
            var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataRevision(String JigCode)
        {
            Model.Order.SetOrder checkRev = new Model.Order.SetOrder();
            var data = JsonConvert.SerializeObject(checkRev.GetDataRevision(JigCode), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxSetOrder(Entitry.NewOrder NewOrder, List<Entitry.Modify> Modify)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            var data = SetOrder.OrderJig(NewOrder);
            if (data == "true")
            {
                SetOrder.SetModifyJjig(Modify);
            }
            return data;
        }
        [WebMethod]
        public static String AjaxGetID(string column,string jigcode)
        {
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock();
            var data = JsonConvert.SerializeObject(GetStock.ChooseStock(column, jigcode), Formatting.Indented);
            return data;
         
        }
        [WebMethod]
        public static String AjaxGetIDSpare(string column, string jigcode)
        {
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock();
            var data = JsonConvert.SerializeObject(GetStock.ChooseStockToSpare(column, jigcode), Formatting.Indented);
            return data;

        }

    }
}