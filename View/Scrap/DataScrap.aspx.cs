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

namespace JIGCTRLONLINE_PHASE2_NEW.View.Scrap
{
    public partial class DataScrap : System.Web.UI.Page
    {
        public static DataTable dtExport;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        

        [WebMethod]
        public static String AjaxGetDataScrap(String Column, String Keyword)
        {
            Model.Scrap.GetDataScrap GetDataScrap = new Model.Scrap.GetDataScrap();
            dtExport = new DataTable();
            dtExport =GetDataScrap.DataScrap(Column, Keyword);
            var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
            return data;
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

        protected void LinkButtonExcel_Click(object sender, EventArgs e)
        {
            GridView1.DataSource = dtExport;
            GridView1.DataBind();

            Excel.Export("DataScrap.xls", GridView1);
        }

      

        //protected void LinkButtonExcel_Click1(object sender, EventArgs e)
        //{
        //    string filename = "DataScrap.xls";
        //    System.IO.StringWriter tw = new System.IO.StringWriter();
        //    System.Web.UI.HtmlTextWriter hw = new System.Web.UI.HtmlTextWriter(tw);
        //    DataGrid dgGrid = new DataGrid();
        //    dgGrid.DataSource = dtExport;
        //    dgGrid.DataBind();

        //    //Get the HTML for the control.
        //    dgGrid.RenderControl(hw);
        //    //Write the HTML back to the browser.
        //    //Response.ContentType = application/vnd.ms-excel;
        //    Response.ContentType = "application/vnd.ms-excel";
        //    Response.AppendHeader("Content-Disposition", "attachment; filename=" + filename + "");
        //    this.EnableViewState = false;
        //    Response.Write(tw.ToString());
        //    Response.End();
        //}

        //protected void LinkButton1_Click(object sender, EventArgs e)
        //{
        //    string filename = "DataScrap.xls";
        //    System.IO.StringWriter tw = new System.IO.StringWriter();
        //    System.Web.UI.HtmlTextWriter hw = new System.Web.UI.HtmlTextWriter(tw);
        //    DataGrid dgGrid = new DataGrid();
        //    dgGrid.DataSource = dtExport;
        //    dgGrid.DataBind();

        //    //Get the HTML for the control.
        //    dgGrid.RenderControl(hw);
        //    //Write the HTML back to the browser.
        //    //Response.ContentType = application/vnd.ms-excel;
        //    Response.ContentType = "application/vnd.ms-excel";
        //    Response.AppendHeader("Content-Disposition", "attachment; filename=" + filename + "");
        //    this.EnableViewState = false;
        //    Response.Write(tw.ToString());
        //    Response.End();
        //}
    }
}