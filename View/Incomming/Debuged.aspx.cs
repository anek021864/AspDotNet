using JIGCTRLONLINE_PHASE2_NEW.Model.ExcelExport;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Incomming
{
    public partial class Debuged : System.Web.UI.Page
    {
        public static DataTable dtExport;
        protected void Page_Load(object sender, EventArgs e)
        {


        }
        [WebMethod]
        public static String AjaxGetDataStock(String Column, String Keyword)
        {
            Model.Stock.Debug Debug = new Model.Stock.Debug();
            dtExport = new DataTable();
            dtExport = Debug.Stock(Column, Keyword);
            var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static Boolean AjaxSetDebuged(List<Entitry.Debug> Debug) 
        {
            Model.Stock.Debug _Debug = new Model.Stock.Debug();
            return _Debug.Debuged(Debug);
        }

        protected void lbtnExport_Click(object sender, EventArgs e)
        {
            GridView1.DataSource = dtExport;
            GridView1.DataBind();

            Excel.Export("DataReceive.xls", GridView1);
        }
    }
}