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
using Excel = Microsoft.Office.Interop.Excel;
namespace JIGCTRLONLINE_PHASE2_NEW.View.PRIssue
{
    public partial class DownloadPartRequest : System.Web.UI.Page
    {
        public static string templeteFile;
        public static string templeteFileOver;
        public static string tempFile;
        public static string orderID;
        public static string poNumber;
        protected void Page_Load(object sender, EventArgs e)
        {
            templeteFile = HttpContext.Current.Server.MapPath("~/content/FileTemplete/PART_REQUEST_TEMPLATE.xlsx");
            templeteFileOver = HttpContext.Current.Server.MapPath("~/content/FileTemplete/PART_REQUEST_TEMPLATE_OVER.xlsx");
            tempFile = HttpContext.Current.Server.MapPath("~/content/TempFile/");
        }
        [WebMethod]
        public static String AjaxGetDataWaitDownloadFile()
        {
            Model.Order.PartRequest _PartRequest = new Model.Order.PartRequest();
            var data = JsonConvert.SerializeObject(_PartRequest.GetDataDownloadFilePartRequest(), Formatting.Indented);
            return data;

        }

        [WebMethod]
        public static String exportPartRequest(String IssueNumber)
        {

            try
            {
                // DataTable dt = new DataTable();
                Model.Order.PartRequest _PartRequest = new Model.Order.PartRequest();
                DataTable dtCoverPartRequest = _PartRequest.GetCoverPartRequest(IssueNumber);
                DataTable dtListPartRequest = _PartRequest.GetRequestPartListOver(IssueNumber);

                string[] filePaths = Directory.GetFiles(tempFile);
                foreach (string filePath in filePaths)
                    File.Delete(filePath);

                Excel.Application xlApp;
                Excel.Workbook xlWorkBook;
                Excel.Worksheet xlWorkSheet;
                object mis = Type.Missing;
                // string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/upload_21.xls");
                // File.Delete(temfileTDM);

                xlApp = new Excel.Application();


                if (dtListPartRequest.Rows.Count > 0)
                {
                    xlWorkBook = xlApp.Workbooks.Open(templeteFileOver, 0, true, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);
                }
                else
                {
                    xlWorkBook = xlApp.Workbooks.Open(templeteFile, 0, true, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);
                }


                xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(1);
                xlWorkSheet.Name = "REV.06";

                xlWorkSheet.Cells[5, 3] = dtCoverPartRequest.Rows[0]["APPROVE2_BY"].ToString()+ "\r\n" + dtCoverPartRequest.Rows[0]["APPROVE2_DATE"];
                xlWorkSheet.Cells[5, 4] = dtCoverPartRequest.Rows[0]["APPROVE1_BY"].ToString() + "\r\n" + dtCoverPartRequest.Rows[0]["APPROVE1_DATE"];
                xlWorkSheet.Cells[5, 5] = dtCoverPartRequest.Rows[0]["CHECK_BY"].ToString() + "\r\n" + dtCoverPartRequest.Rows[0]["CHECK_DATE"];
                xlWorkSheet.Cells[5, 6] = dtCoverPartRequest.Rows[0]["PREPARE_BY"].ToString() + "\r\n" + dtCoverPartRequest.Rows[0]["PREPARE_DATE"];


                xlWorkSheet.Cells[7, 3] = dtCoverPartRequest.Rows[0]["ISSUE_NUMBER"].ToString();
                xlWorkSheet.Cells[7, 5] = dtCoverPartRequest.Rows[0]["MODEL"].ToString();
                xlWorkSheet.Cells[8, 3] = dtCoverPartRequest.Rows[0]["DEPT_ABB_NAME"].ToString();
                xlWorkSheet.Cells[8, 5] = dtCoverPartRequest.Rows[0]["PAY_WC"].ToString();
                xlWorkSheet.Cells[8, 12] = dtCoverPartRequest.Rows[0]["SUPP_ID"].ToString();
                xlWorkSheet.Cells[9, 3] = dtCoverPartRequest.Rows[0]["PURPOSE"].ToString();

                string []arrDis = dtCoverPartRequest.Rows[0]["DISTRIBUTION"].ToString().Split(',');

                for (int i = 0; i < arrDis.Length; i++)
                {
                    if (arrDis[i].ToString().ToUpper() == "PAD-HT")
                    {
                        xlWorkSheet.Cells[42, 12] = "TRUE";
                    }
                    else if (arrDis[i].ToString().ToUpper() == "ITC-HT") 
                    {
                        xlWorkSheet.Cells[42, 13] = "TRUE";
                    }
                    else if (arrDis[i].ToString().ToUpper() == "DBC-HT")
                    {
                        xlWorkSheet.Cells[42, 14] = "TRUE";
                    }
                    else if (arrDis[i].ToString().ToUpper() == "PUR-1")
                    {
                        xlWorkSheet.Cells[42, 15] = "TRUE";
                    }
                    else if (arrDis[i].ToString().ToUpper() == "MO-HT")
                    {
                        xlWorkSheet.Cells[42, 16] = "TRUE";
                    }
                    else if (arrDis[i].ToString().ToUpper() == "MFG1-HT")
                    {
                        xlWorkSheet.Cells[42, 17] = "TRUE";
                    }
                    else if (arrDis[i].ToString().ToUpper() == "PAD-RA")
                    {
                        xlWorkSheet.Cells[43, 12] = "TRUE";
                    }
                    else if (arrDis[i].ToString().ToUpper() == "ITC-RA")
                    {
                        xlWorkSheet.Cells[43, 13] = "TRUE";
                    }
                    else if (arrDis[i].ToString().ToUpper() == "DBC-RA")
                    {
                        xlWorkSheet.Cells[43, 14] = "TRUE";
                    }
                    else if (arrDis[i].ToString().ToUpper() == "PUR-2")
                    {
                        xlWorkSheet.Cells[43, 15] = "TRUE";
                    }
                    else if (arrDis[i].ToString().ToUpper() == "MO-RA")
                    {
                        xlWorkSheet.Cells[43, 16] = "TRUE";
                    }
                    else if (arrDis[i].ToString().ToUpper() == "MFG1-RA")
                    {
                        xlWorkSheet.Cells[43, 17] = "TRUE";
                    }
                    else if (arrDis[i].ToString().ToUpper() == "PC")
                    {
                        xlWorkSheet.Cells[44, 12] = "TRUE";
                    }
                    else if (arrDis[i].ToString().ToUpper() == "PUR-3")
                    {
                        xlWorkSheet.Cells[44, 15] = "TRUE";
                    }
                    else if (arrDis[i].ToString().ToUpper() == "OTHER")
                    {
                        xlWorkSheet.Cells[44, 16] = "TRUE";
                    }

                }


                DataTable dtPartlistRequest = _PartRequest.GetRequestPartList(IssueNumber);

                if (dtPartlistRequest.Rows.Count > 0)
                {
                    for (int i = 0; i < dtPartlistRequest.Rows.Count; i++)
                    {
                        xlWorkSheet.Cells[11 + i, 2] = "'" + dtPartlistRequest.Rows[i]["PART_NAME"].ToString();
                        xlWorkSheet.Cells[11 + i, 4] = "'" + dtPartlistRequest.Rows[i]["PART_NO"].ToString();
                        xlWorkSheet.Cells[11 + i, 5] = "'" + dtPartlistRequest.Rows[i]["DIM"].ToString();
                        xlWorkSheet.Cells[11 + i, 6] = "'" + dtPartlistRequest.Rows[i]["PROCESS"].ToString();
                        xlWorkSheet.Cells[11 + i, 7] = "'"+dtPartlistRequest.Rows[i]["QTY"].ToString();
                        xlWorkSheet.Cells[11 + i, 8] = "'" + dtPartlistRequest.Rows[i]["UNIT_PRICE"].ToString();
                        xlWorkSheet.Cells[11 + i, 9] = dtPartlistRequest.Rows[i]["AMOUNT"].ToString();
                        xlWorkSheet.Cells[11 + i,10] = "'" + dtCoverPartRequest.Rows[0]["NEED_DATE"].ToString();


                    }
                      
                }
                xlWorkSheet.Cells[36, 4] = dtCoverPartRequest.Rows[0]["PREPARE_BY"].ToString();
                xlWorkSheet.Cells[37, 4] = "'" + dtCoverPartRequest.Rows[0]["TELL"].ToString();
                xlWorkSheet.Cells[30 , 9] = dtCoverPartRequest.Rows[0]["AMOUNT"].ToString();
                xlWorkBook.Saved = true;
                xlWorkBook.SaveAs(tempFile + IssueNumber + "_PartRequest.xlsx");
                xlWorkBook.Close();
                xlApp.Quit();
                System.Runtime.InteropServices.Marshal.ReleaseComObject(xlApp);
                System.Runtime.InteropServices.Marshal.ReleaseComObject(xlWorkBook);
                System.Runtime.InteropServices.Marshal.ReleaseComObject(xlWorkSheet);

                xlApp = null;
                xlWorkBook = null;
                xlWorkSheet = null;
                GC.Collect();
                return "True";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }

        }


        [WebMethod]
        public static String exportConfirm(String IssueNumber)
        {
            DataTable dt = new DataTable();
            Model.Order.PartRequest _PartRequest = new Model.Order.PartRequest();
            try
            {
                return _PartRequest.DownloadFilePartRequest(IssueNumber);
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }

        }
    }
}