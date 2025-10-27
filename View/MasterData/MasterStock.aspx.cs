using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.MasterData
{
    public partial class MasterStock : System.Web.UI.Page
    {
        public static DataTable dtExport;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataStock(String Column, String Keyword)
        {
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock();
            dtExport = new DataTable();
            dtExport = GetStock.Stock(Column, Keyword);
            var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String DeleteDataStock(List<Entitry.CheckScrap> STOCK_ID)
        {
            Model.Master.Stock.Stock Stock = new Model.Master.Stock.Stock();
            var data = Stock.DeleteStock(STOCK_ID); 
            return data;
        }
    }
}