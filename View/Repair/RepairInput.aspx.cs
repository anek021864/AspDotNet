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
    public partial class RepairInput : System.Web.UI.Page
    {
        public static DataTable dtExport;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataStock(String Column, String Keyword)
        {
            Model.RepairHistory.Repair Repair = new Model.RepairHistory.Repair();
            dtExport = new DataTable();
            dtExport = Repair.Stock(Column, Keyword);
            var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetSeemorDataStock(String STOCK_ID, String DATE_REPAIR)
        {
            Model.RepairHistory.Repair Repair = new Model.RepairHistory.Repair();
            dtExport = new DataTable();
            dtExport = Repair.DataSeemoreRepair(STOCK_ID, DATE_REPAIR);
            var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataRepair(String Column, String Keyword)
        {
            Model.RepairHistory.Repair Repair = new Model.RepairHistory.Repair();
            dtExport=Repair.DataRepair(Column,Keyword);
            var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataRepairCategory()
        {
            Model.RepairHistory.Repair Repair = new Model.RepairHistory.Repair(); 
            var data = JsonConvert.SerializeObject(Repair.CategoryRepair(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String InsertHistory(Entitry.RepairHistory RepairHistory)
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
                var data = Repair.InsertHistory(RepairHistory, filenameImg, filenamePdf, date_repair);

                // JsonConvert.SerializeObject(AttachPicture.Picture(filename, JigCode), Formatting.Indented);
                return data;
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }


            
          
             
        }
    }
}