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

namespace JIGCTRLONLINE_PHASE2_NEW.View.Stock
{
    public partial class RevNotComplete : System.Web.UI.Page
    {
        public static DataTable dtExport;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxTest(String STOCK_ID, String JIG_NAME, String JIG_CODE, String REV_INSTOCK, String JIGRANK, String STATUS_STOCK, String STATUSLABEL
            , String MODEL_INSTOCK, String CELL_INSTOCK, String WCCODE)
        {
            Model.Stock.RevisionNotComplete RevisionNotComplete = new Model.Stock.RevisionNotComplete();

            GridView gv = new GridView();

            try
            {
                DataTable dt = new DataTable();
                dtExport = RevisionNotComplete.ExportStock(STOCK_ID, JIG_NAME, JIG_CODE, REV_INSTOCK, JIGRANK, STATUS_STOCK, STATUSLABEL, MODEL_INSTOCK, CELL_INSTOCK, WCCODE);
                //gv.DataSource = dtExport;
                //gv.DataBind();
                //Excel.Export("DataStock.xls", gv);


            }
            catch (Exception ex)
            {

            }
            return "";
        }

        [WebMethod]
        public static String AjaxGetDataRevNotComplete(String Column, String Keyword)
        {
            Model.Stock.RevisionNotComplete RevisionNotComplete = new Model.Stock.RevisionNotComplete();
            dtExport = new DataTable();
            dtExport = RevisionNotComplete.RevivsionNotComplete(Column, Keyword);
            var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
            return data;
        }

        protected void LinkButtonExcel_Click(object sender, EventArgs e)
        {
            GridView1.DataSource = dtExport;
            GridView1.DataBind();

            Excel.Export("DataStockRevNotComplete.xls", GridView1);
        }

        protected void LinkButtonExcel_Click1(object sender, EventArgs e)
        {

        }
    }
}