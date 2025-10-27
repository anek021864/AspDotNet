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
    public partial class ExportSending : System.Web.UI.Page
    {
        public static string temfile;
        public static string temfileUploadChamp1;
        public static string temfileTDM;
        public static string temfileUploadTDM;
        public static DataTable dtSending = new DataTable();
        protected void Page_Load(object sender, EventArgs e)
        {
            temfile = Server.MapPath("~/content/FileTemplete/PDE-021 Sending of PDE-J.xlsx");
            temfileUploadChamp1 = Server.MapPath("~/content/TempFile/Sending.xlsx");
            temfileTDM = Server.MapPath("~/content/FileTemplete/TDM_Templete.xlsx");
            temfileUploadTDM = Server.MapPath("~/content/TempFile/TDM.xlsx");
        }

        [WebMethod]
        public static String AjaxGetDataWaitIssuePRModify(String Column,String Keyword)
        {
            Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
            var data = JsonConvert.SerializeObject(DocSending.selectSending(Column, Keyword), Formatting.Indented);
            return data;

        }

        [WebMethod]
        public static String exportSending(List<Entitry.DocSending> PRNumber)
        {
            DataTable dt = new DataTable();
            Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
            try
            {
                File.Delete(temfileUploadChamp1);
                Excel.Application xlApp;
                Excel.Workbook xlWorkBook;
                Excel.Worksheet xlWorkSheet;
                object mis = Type.Missing;
                // string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/PDE-021 Sending of PDE-J.xlsx");
                // string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/upload_21.xls");

                xlApp = new Excel.Application();
                xlWorkBook = xlApp.Workbooks.Open(temfile, 0, false, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);
                xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(1);
                xlWorkSheet.Name = "format";
                int i = 0;
                int l = 0;
                foreach (var Value in PRNumber)
                {
                    dtSending = DocSending.selectSending("ORDER_ID", Value.PRNumber);
                    if (dtSending.Rows.Count > 0)
                    {
                        //string strfile = @"\\jn-sv\Jig_Schedule\JigControlOnline\Sending\Sending_" + "" + ".xlsx";

                       

                        xlWorkSheet.Cells[4, 2] = dtSending.Rows[0]["MODEL"];
                        xlWorkSheet.Cells[4, 3] = dtSending.Rows[0]["USE"];
                        xlWorkSheet.Cells[4, 6] = dtSending.Rows[0]["SENDINGDATE"];




                        for (i = 0; i < Convert.ToInt32(dtSending.Rows[0]["QTY"]); i++)
                        {
                            xlWorkSheet.Cells[i+l + 8, 1] = i+l + 1;


                            if (dtSending.Rows[0]["TYPE"].ToString().Contains("MODIFY"))
                            {
                                xlWorkSheet.Cells[i + l + 8, 2] = dtSending.Rows[0]["JIG_NAME"] + "     " + dtSending.Rows[0]["JIG_CODE"] + "[ " + dtSending.Rows[0]["PARTLIST_MODIFY"] + " ]";
                            }
                            else
                            {
                                xlWorkSheet.Cells[i + l + 8, 2] = dtSending.Rows[0]["JIG_NAME"] + "     " + dtSending.Rows[0]["JIG_CODE"];
                            }
                            
                               
                            xlWorkSheet.Cells[i + l + 8, 4] = dtSending.Rows[0]["PRNUMBER"];
                            xlWorkSheet.Cells[i + l + 8, 8] = dtSending.Rows[0]["UPDRAWING"];
                            xlWorkSheet.Cells[i + l + 8, 9] = "1";
                            xlWorkSheet.Cells[i + l + 8, 10] = dtSending.Rows[0]["PRICE"];
                            xlWorkSheet.Cells[i + l + 8, 11] = dtSending.Rows[0]["TYPE"];

                        }
                        l = i+l;
                       
                       // DocSending.LoadSending(Value.PRNumber);// Update status download sending
                    }
                  
                }
                xlWorkBook.Saved = true;
                xlWorkBook.SaveAs(temfileUploadChamp1);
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
        public static String exportTDM(List<Entitry.DocSending> PRNumber)
        {
            DataTable dt = new DataTable();
            Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
            try
            {
                File.Delete(temfileUploadTDM);
                Excel.Application xlApp;
                Excel.Workbook xlWorkBook;
                Excel.Worksheet xlWorkSheet;
                object mis = Type.Missing;
                // string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/PDE-021 Sending of PDE-J.xlsx");
                // string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/upload_21.xls");

                xlApp = new Excel.Application();
                xlWorkBook = xlApp.Workbooks.Open(temfileTDM, 0, false, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);
                xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(1);
                xlWorkSheet.Name = "PDE-J";
                int i = 0;
                int l = 0;
                foreach (var Value in PRNumber)
                {
                    dtSending = DocSending.selectTDM("ORDER_ID", Value.PRNumber);
                    if (dtSending.Rows.Count > 0)
                    {
                        //string strfile = @"\\jn-sv\Jig_Schedule\JigControlOnline\Sending\Sending_" + "" + ".xlsx";



                        //xlWorkSheet.Cells[4, 2] = dtSending.Rows[0]["MODEL"];
                        //xlWorkSheet.Cells[4, 3] = dtSending.Rows[0]["USE"];
                        //xlWorkSheet.Cells[4, 6] = dtSending.Rows[0]["SENDINGDATE"];




                        for (i = 0; i < Convert.ToInt32(dtSending.Rows[0]["QTY"]); i++)
                        {
                            xlWorkSheet.Cells[i + l + 12, 2] = i + l + 1;
                            xlWorkSheet.Cells[i + l + 12, 4] = dtSending.Rows[0]["JIG_NAME"];
                            xlWorkSheet.Cells[i + l + 12, 5] = dtSending.Rows[0]["JIG_CODE"];
                            xlWorkSheet.Cells[i + l + 12, 6] = dtSending.Rows[0]["MODEL"];
                            xlWorkSheet.Cells[i + l + 12, 7] = "1";
                            xlWorkSheet.Cells[i + l + 12, 8] = dtSending.Rows[0]["PRICE"];
                            xlWorkSheet.Cells[i + l + 12, 10] = dtSending.Rows[0]["DATEORDER"];
                            xlWorkSheet.Cells[i + l + 12, 11] = dtSending.Rows[0]["DELDATE"];
                            xlWorkSheet.Cells[i + l + 12, 13] = dtSending.Rows[0]["BUDGET"];
                            xlWorkSheet.Cells[i + l + 12, 14] = dtSending.Rows[0]["REQ"];
                            xlWorkSheet.Cells[i + l + 12, 15] = dtSending.Rows[0]["USE"];


                            //xlWorkSheet.Cells[i + l + 13, 4] = dtSending.Rows[0]["PRNUMBER"];
                            //xlWorkSheet.Cells[i + l + 13, 8] = dtSending.Rows[0]["UPDRAWING"];
                          
                            //xlWorkSheet.Cells[i + l + 13, 10] = dtSending.Rows[0]["PRICE"];
                           

                        }
                        l = i + l;

                       // DocSending.LoadSending(Value.PRNumber);// Update status download sending
                    }

                }
                xlWorkBook.Saved = true;
                xlWorkBook.SaveAs(temfileUploadTDM);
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
        public static String exportConfirm(List<Entitry.DocSending> PRNumber)
        {
            DataTable dt = new DataTable();
            Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
            try
            {
                //File.Delete(temfileUploadTDM);
                //Excel.Application xlApp;
                //Excel.Workbook xlWorkBook;
                //Excel.Worksheet xlWorkSheet;
                //object mis = Type.Missing;
                //// string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/PDE-021 Sending of PDE-J.xlsx");
                //// string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/upload_21.xls");

                //xlApp = new Excel.Application();
                //xlWorkBook = xlApp.Workbooks.Open(temfileTDM, 0, false, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);
                //xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(1);
                //xlWorkSheet.Name = "PDE-J";
                //int i = 0;
                //int l = 0;
                foreach (var Value in PRNumber)
                {
                    dtSending = DocSending.selectSending("ORDER_ID", Value.PRNumber);
                    if (dtSending.Rows.Count > 0)
                    {
                        //string strfile = @"\\jn-sv\Jig_Schedule\JigControlOnline\Sending\Sending_" + "" + ".xlsx";



                        //xlWorkSheet.Cells[4, 2] = dtSending.Rows[0]["MODEL"];
                        //xlWorkSheet.Cells[4, 3] = dtSending.Rows[0]["USE"];
                        //xlWorkSheet.Cells[4, 6] = dtSending.Rows[0]["SENDINGDATE"];




                        //for (i = 0; i < Convert.ToInt32(dtSending.Rows[0]["QTY"]); i++)
                        //{
                        //    xlWorkSheet.Cells[i + l + 12, 2] = i + l + 1;
                        //    xlWorkSheet.Cells[i + l + 12, 4] = dtSending.Rows[0]["JIG_NAME"];
                        //    xlWorkSheet.Cells[i + l + 12, 5] = dtSending.Rows[0]["JIG_CODE"];
                        //    xlWorkSheet.Cells[i + l + 12, 6] = dtSending.Rows[0]["MODEL"];
                        //    xlWorkSheet.Cells[i + l + 12, 7] = "1";
                        //    xlWorkSheet.Cells[i + l + 12, 8] = dtSending.Rows[0]["PRICE"];
                        //    xlWorkSheet.Cells[i + l + 12, 10] = dtSending.Rows[0]["DATEORDER"];
                        //    xlWorkSheet.Cells[i + l + 12, 11] = dtSending.Rows[0]["DELDATE"];
                        //    xlWorkSheet.Cells[i + l + 12, 13] = dtSending.Rows[0]["BUDGET"];
                        //    xlWorkSheet.Cells[i + l + 12, 14] = dtSending.Rows[0]["REQ"];
                        //    xlWorkSheet.Cells[i + l + 12, 15] = dtSending.Rows[0]["USE"];


                        //    //xlWorkSheet.Cells[i + l + 13, 4] = dtSending.Rows[0]["PRNUMBER"];
                        //    //xlWorkSheet.Cells[i + l + 13, 8] = dtSending.Rows[0]["UPDRAWING"];

                        //    //xlWorkSheet.Cells[i + l + 13, 10] = dtSending.Rows[0]["PRICE"];


                        //}
                        //l = i + l;

                         DocSending.LoadSending(Value.PRNumber);// Update status download sending
                    }

                }
                //xlWorkBook.Saved = true;
                //xlWorkBook.SaveAs(temfileUploadTDM);
                //xlWorkBook.Close();
                //xlApp.Quit();
                //System.Runtime.InteropServices.Marshal.ReleaseComObject(xlApp);
                //System.Runtime.InteropServices.Marshal.ReleaseComObject(xlWorkBook);
                //System.Runtime.InteropServices.Marshal.ReleaseComObject(xlWorkSheet);

                //xlApp = null;
                //xlWorkBook = null;
                //xlWorkSheet = null;
                //GC.Collect();
                return "True";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }

        }
    }
}