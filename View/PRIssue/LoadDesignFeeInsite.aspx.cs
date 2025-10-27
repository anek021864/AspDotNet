using Newtonsoft.Json;
using OfficeOpenXml;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using Excel = Microsoft.Office.Interop.Excel;

namespace JIGCTRLONLINE_PHASE2_NEW.View.PRIssue
{
    public partial class LoadDesignFeeInsite : System.Web.UI.Page
    {
        public static string templeteFile;
        public static string tempFile;
        public static string orderID;
        public static string poNumber;

        protected void Page_Load(object sender, EventArgs e)
        {
            templeteFile = HttpContext.Current.Server.MapPath("~/content/FileTemplete/DESIGN_FEE_(DETAIL).xlsx");
            tempFile = HttpContext.Current.Server.MapPath("~/content/TempFile/");
        }

        [WebMethod]
        public static String AjaxGetDataWaitDesignFreeInsite(String Column, String Keyword)
        { 
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
            var data = JsonConvert.SerializeObject(DocSending.selectDesignFeeInsite(Column, Keyword), Formatting.Indented);
            return data;

        }
        //[WebMethod]
        //public static String exportDesignFee(String OrderID,string PONumber)
        //{
        //    try
        //    {
        //        // DataTable dt = new DataTable();
        //        Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
        //        Model.Master.Sending.Sendinig Sendinig = new Model.Master.Sending.Sendinig();
        //        DataTable dtDesignFee = DocSending.selectSendingPDEP("ORDER_ID", OrderID);
        //        Model.ControlBudget.DesignCost DesignCost = new Model.ControlBudget.DesignCost();
        //        DataTable dtDesign = DesignCost.GetDesignCost();
        //        poNumber = PONumber;
        //        orderID = OrderID;
        //        string[] filePaths = Directory.GetFiles(tempFile);
        //        foreach (string filePath in filePaths)
        //            File.Delete(filePath);
        //        //Excel.Application xlApp;
        //        //Excel.Workbook xlWorkBook;
        //        //Excel.Worksheet xlWorkSheet;
        //        //object mis = Type.Missing;
        //        //// string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/upload_21.xls");
        //        //// File.Delete(temfileTDM);

        //        //xlApp = new Excel.Application();
        //        //xlWorkBook = xlApp.Workbooks.Open(templeteFile, 0, true, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);

        //        //xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(1);
        //        //xlWorkSheet.Name = "DESIGN FEE";

        //        ExcelPackage.LicenseContext = LicenseContext.NonCommercial;
        //        // สร้าง ExcelPackage และเปิดไฟล์
        //        using (ExcelPackage package = new ExcelPackage(new FileInfo(templeteFile)))
        //        {
        //            // เลือก Worksheet แรก
        //            ExcelWorksheet worksheet = package.Workbook.Worksheets.First();
        //            worksheet.Cells[4, 3].Value = dtDesignFee.Rows[0]["PRNUMBER"].ToString();
        //            worksheet.Cells[5, 3].Value = PONumber;
        //            worksheet.Cells[5, 11].Value = Convert.ToDouble(dtDesignFee.Rows[0]["DESIGN_COST"].ToString()) * 1000;
        //            worksheet.Cells[6, 3].Value = dtDesignFee.Rows[0]["JIG_NAME"].ToString();
        //            worksheet.Cells[7, 3].Value = dtDesignFee.Rows[0]["JIG_CODE"].ToString();
        //            worksheet.Cells[8, 3].Value = dtDesignFee.Rows[0]["MODEL_ID"].ToString();
        //            worksheet.Cells[9, 3].Value = Convert.ToDouble(dtDesign.Rows[0]["DESIGN_COST_RATE"].ToString()) * 1000;
        //        }


        //        //    xlWorkSheet.Cells[4, 3] = dtDesignFee.Rows[0]["PRNUMBER"].ToString();
        //        //xlWorkSheet.Cells[5, 3] = PONumber;
        //        //xlWorkSheet.Cells[5, 11] = Convert.ToDouble(dtDesignFee.Rows[0]["DESIGN_COST"].ToString()) * 1000;
        //        //xlWorkSheet.Cells[6, 3] = dtDesignFee.Rows[0]["JIG_NAME"].ToString();
        //        //xlWorkSheet.Cells[7, 3] = dtDesignFee.Rows[0]["JIG_CODE"].ToString();
        //        //xlWorkSheet.Cells[8, 3] = dtDesignFee.Rows[0]["MODEL_ID"].ToString();
        //        //xlWorkSheet.Cells[9, 3] = Convert.ToDouble(dtDesign.Rows[0]["DESIGN_COST_RATE"].ToString()) * 1000;
        //        //xlWorkBook.Saved = true;
        //        //xlWorkBook.SaveAs(tempFile +"DesignFee.xlsx");
        //        //xlWorkBook.Close();
        //        //xlApp.Quit();
        //        //System.Runtime.InteropServices.Marshal.ReleaseComObject(xlApp);
        //        //System.Runtime.InteropServices.Marshal.ReleaseComObject(xlWorkBook);
        //        //System.Runtime.InteropServices.Marshal.ReleaseComObject(xlWorkSheet);
        //        //xlApp = null;
        //        //xlWorkBook = null;
        //        //xlWorkSheet = null;
        //        //GC.Collect();
        //        return "True";
        //    }
        //    catch (Exception ex)
        //    {
        //        return ex.Message.ToString();
        //    }
        //}
      
        [WebMethod]
        public static String exportDesignFee(String OrderID, string PONumber)
        {
            try
            {
                // DataTable dt = new DataTable();
                Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
                Model.Master.Sending.Sendinig Sendinig = new Model.Master.Sending.Sendinig();
                DataTable dtDesignFee = DocSending.selectSendingPDEP("ORDER_ID", OrderID);
                Model.ControlBudget.DesignCost DesignCost = new Model.ControlBudget.DesignCost();
                DataTable dtDesign = DesignCost.GetDesignCost();
                poNumber = PONumber;
                orderID = OrderID;
                string[] filePaths = Directory.GetFiles(tempFile);
                foreach (string filePath in filePaths)
                    File.Delete(filePath);
                
                ExcelPackage.LicenseContext = LicenseContext.NonCommercial;
                // สร้าง ExcelPackage และเปิดไฟล์
                using (ExcelPackage package = new ExcelPackage(new FileInfo(templeteFile)))
                {
                    // เลือก Worksheet แรก
                    ExcelWorksheet worksheet = package.Workbook.Worksheets.First();
                    worksheet.Cells[4, 3].Value = dtDesignFee.Rows[0]["PRNUMBER"].ToString();
                    worksheet.Cells[5, 3].Value = PONumber;
                    worksheet.Cells[5, 11].Value = Convert.ToDouble(dtDesignFee.Rows[0]["DESIGN_COST"].ToString()) * 1000;
                    worksheet.Cells[6, 3].Value = dtDesignFee.Rows[0]["JIG_NAME"].ToString();
                    worksheet.Cells[7, 3].Value = dtDesignFee.Rows[0]["JIG_CODE"].ToString();
                    worksheet.Cells[8, 3].Value = dtDesignFee.Rows[0]["MODEL_ID"].ToString();
                    worksheet.Cells[9, 3].Value = Convert.ToDouble(dtDesign.Rows[0]["DESIGN_COST_RATE"].ToString()) * 1000;

                    package.SaveAs(tempFile + dtDesignFee.Rows[0]["PRNUMBER"].ToString().Replace("/", "_") + "_DesignFee.xlsx");
                }
                return "True";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }
        }
        [WebMethod]
        public static String exportConfirm(String OrderID)
        {
            DataTable dt = new DataTable();
            Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
            try
            {
                return DocSending.LoadDesignFeeTDM(OrderID,poNumber);
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }

        }
    }
}