using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.FixAsset
{
    public partial class FixAssetOfficial : System.Web.UI.Page
    {
        public static DataTable dtExport;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        //[WebMethod]
        //public static String AjaxGetDataStock(String Column, String Keyword)
        //{
        //    Model.Stock.GetStock GetStock = new Model.Stock.GetStock();
        //    dtExport = new DataTable();
        //    dtExport = GetStock.StockForFixasset(Column, Keyword);
        //    var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
        //    return data;
        //}

        [WebMethod]
        public static String AjaxGetDataStock(String Column, String Keyword)
        {
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock();
            dtExport = new DataTable();
            dtExport = GetStock.StockForFixasset(Column, Keyword);
            var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataWaitInputFATemp(String Column, String Keyword)
        {
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock();
            dtExport = new DataTable();
            dtExport = GetStock.StockForFixassetNew(Column, Keyword);
            var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataStockReadmore(String Column, String Keyword)
        {
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock();
            var data = JsonConvert.SerializeObject(GetStock.ReadmoreStock(Column, Keyword), Formatting.Indented);
            return data;
        }


        [WebMethod]
        public static String AjaxSetDataFixAssetOfficial(String StockID, String OfficialFix, String TempFix)
        {
            Model.Stock.Receive Receive = new Model.Stock.Receive();
            return Receive.SetOfficialFixAsset(StockID, OfficialFix, TempFix);
        }
    }
}