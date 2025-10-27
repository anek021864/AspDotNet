using JIGCTRLONLINE_PHASE2_NEW.Model.ExcelExport;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Repair
{
    public partial class CheckRepair : System.Web.UI.Page
    {
        public static DataTable dtExport;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String UpdateHistory(Entitry.RepairHistory RepairHistory)
        {
            String date_repair = DateTime.Now.ToString("yyyy-MM-dd hh:mm:ss");
            String filenameImg = string.Empty, filenamePdf = string.Empty;
            String pathImage = HttpContext.Current.Server.MapPath("~/content/RepairHistory/IMG");
            String pathPdf = HttpContext.Current.Server.MapPath("~/content/RepairHistory/PDF");

            try
            {
                if (RepairHistory.IMGFILE != "0")
                {
                    filenameImg = RepairHistory.STOCK_ID.Replace('-', '_') + ((date_repair.Replace('-', '_')).Replace(' ', '_')).Replace(':', '_');
                    filenameImg = filenameImg + "." + RepairHistory.TYPEIMG;
                    String[] arrBase64 = RepairHistory.IMGFILE.Split(',');
                    File.WriteAllBytes(pathImage + "/" + filenameImg, Convert.FromBase64String(arrBase64[1]));
                }

                if (RepairHistory.PDFFILE != "0")
                {
                    filenamePdf = RepairHistory.STOCK_ID.Replace('-', '_') + ((date_repair.Replace('-', '_')).Replace(' ', '_')).Replace(':', '_');
                    filenamePdf = filenamePdf + "." + RepairHistory.TYPEPDF;
                    String[] arrBase64PDF = RepairHistory.PDFFILE.Split(',');
                    File.WriteAllBytes(pathPdf + "/" + filenamePdf, Convert.FromBase64String(arrBase64PDF[1]));
                }
                Model.RepairHistory.Repair Repair = new Model.RepairHistory.Repair();
                var data = Repair.UpdateHistory(RepairHistory, filenameImg, filenamePdf, date_repair);
                return data;
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }
        }

        public static void ExportToExcel(DataTable dt)
        {
            if (dt.Rows.Count > 0)
            {
                string filename = "RepairData.xls";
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
        [WebMethod]
        public static String AjaxGetDataRepair(String Column, String Keyword)
        {
            Model.RepairHistory.Repair Repair = new Model.RepairHistory.Repair();
            dtExport = Repair.DataRepair(Column, Keyword);
            var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
            return data;
        }
        protected void lbtnExport_Click(object sender, EventArgs e)
        {
            GridView1.DataSource = dtExport;
            GridView1.DataBind();

            Excel.Export("DataStock.xls", GridView1);
        }
    }
}