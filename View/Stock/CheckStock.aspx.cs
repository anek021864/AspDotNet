using JIGCTRLONLINE_PHASE2_NEW.Model.ExcelExport;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Runtime.Remoting.Contexts;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace JIGCTRLONLINE_PHASE2_NEW.View.Stock
{
    public partial class CheckStock : System.Web.UI.Page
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
        public static String AjaxGetDataStockReadmore(String Column, String Keyword)
        {
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock();  
            var data = JsonConvert.SerializeObject(GetStock.ReadmoreStock(Column, Keyword), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataUpdateBy()
        {
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock(); 
            var data = JsonConvert.SerializeObject(GetStock.UpdateBy(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxTest(String STOCK_ID, String FIXASSET_OFFICIAL, String FIXASSET_TEMP, String JIG_NAME, String JIG_CODE, String REV_INSTOCK, String JIGRANK, String STATUS_STOCK, String STATUSLABEL
            ,String MODEL_INSTOCK,String CELL_INSTOCK,String WCCODE) 
        {
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock();
          
            GridView gv = new GridView();

            try
            {
                DataTable dt = new DataTable();
                dtExport = GetStock.ExportStock(STOCK_ID, FIXASSET_OFFICIAL, FIXASSET_TEMP, JIG_NAME, JIG_CODE, REV_INSTOCK, JIGRANK, STATUS_STOCK, STATUSLABEL, MODEL_INSTOCK, CELL_INSTOCK, WCCODE);
                //gv.DataSource = dtExport;
                //gv.DataBind();
                //Excel.Export("DataStock.xls", gv);

                
            }
            catch (Exception ex)
            { 
            
            }
            return "";
        }
      

        public static void ExportToExcel(DataTable dt)
        {
            if (dt.Rows.Count > 0)
            {
                string filename = "DownloadMobileNoExcel.xls";
                System.IO.StringWriter tw = new System.IO.StringWriter();
                System.Web.UI.HtmlTextWriter hw = new System.Web.UI.HtmlTextWriter(tw);
                DataGrid dgGrid = new DataGrid();
                dgGrid.DataSource = dt;
                dgGrid.DataBind();

                //Get the HTML for the control.
                dgGrid.RenderControl(hw);
                //Write the HTML back to the browser.
                //Response.ContentType = application/vnd.ms-excel;

                HttpContext.Current.Response.Clear();
                HttpContext.Current.Response.Buffer = true;
                HttpContext.Current.Response.ContentType = "application/vnd.ms-excel";
                HttpContext.Current.Response.AppendHeader("Content-Disposition", "attachment; filename=" + filename + "");
               // HttpContext.Current.EnableViewState = false;
                HttpContext.Current.Response.Write(tw.ToString());
                HttpContext.Current.Response.Flush();
                HttpContext.Current.Response.End();
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        { 
           

        }

        protected void LinkButtonExcel_Click(object sender, EventArgs e)
        {
            GridView1.DataSource = dtExport;
            GridView1.DataBind();

            Excel.Export("DataStock.xls", GridView1);
        }
    }

           
}