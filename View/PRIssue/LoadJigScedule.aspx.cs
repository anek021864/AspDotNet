using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Configuration;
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
    public partial class LoadJigScedule : System.Web.UI.Page
    {
        public static string temfile;
        public static string temfileUploadChamp1;
        public static string temfileUploadChamp2;
        DataTable dtApprove = new DataTable();
        DataTable dtTest = new DataTable();
        public static DataTable dtCopy = new DataTable();
        public static DataTable dtCopyMod = new DataTable();
        public static DataTable dtCopySpare = new DataTable();
        public static DataTable dtCopySpareZOrder = new DataTable();
        public static DataTable dtCopySpareAbroad = new DataTable();
        protected void Page_Load(object sender, EventArgs e)
        {
            temfile = Server.MapPath("~/content/FileTemplete/upload_21.xls");
            temfileUploadChamp1 = Server.MapPath("~/content/FileTemplete/UploadChamp1.xls");
            temfileUploadChamp2 = Server.MapPath("~/content/FileTemplete/UploadChamp2.xls");
        }

        [WebMethod]
        public static String AjaxGetDataWaitIssuePRSpareZOrder(String RowsNum, String CateOrder)
        {
            Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
            var data = JsonConvert.SerializeObject(GetWaitPR.WaitIssuePRSpareZOrder(RowsNum, CateOrder), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataWaitIssuePRSpare(String RowsNum, String CateOrder)
        {
            Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
            var data = JsonConvert.SerializeObject(GetWaitPR.WaitIssuePRSpare(RowsNum, CateOrder), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataWaitIssuePRModify(String RowsNum, String CateOrder)
        {
            Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
            var data = JsonConvert.SerializeObject(GetWaitPR.WaitIssuePRModify(RowsNum, CateOrder), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataWaitIssuePR(String RowsNum, String CateOrder)
        {

            Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
            var data = JsonConvert.SerializeObject(GetWaitPR.WaitIssuePRNew(RowsNum, CateOrder), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataWaitIssuePRAllNew(String RowsNum, String CateOrder, String Type)
        {

            Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
            var data = JsonConvert.SerializeObject(GetWaitPR.WaitIssueAllPRNew(RowsNum, CateOrder, Type), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String Step1(String RowsNum, String CateOrder, String OrderType)
        {

            try
            {
                DataTable dt = new DataTable();
                Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
                // string strFileName = "UploadChamp1.xls";
                // var newfile = new FileInfo(System.Web.HttpContext.Current.Server.MapPath("~/Myfiles/" + strFileName));
                //  string strfile = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/" + strFileName);
                // string strfile = @"\\pde-db-test\IT_Project\JigControlOnline_RA_Ver2\content\UploadChamp1.xls";
                // string strfile = @"\\jn-sv\Jig_Schedule\JigControlOnline\RA\UploadChamp1.xls";
                // string strfile = @"" + ConfigurationManager.ConnectionStrings["SaveFile"].ToString() + "UploadChamp1.xls";
                dt = GetWaitPR.WaitIssueAllPRNew(RowsNum, CateOrder, OrderType);
                dtCopy = dt;
                Excel.Application xlApp;
                Excel.Workbook xlWorkBook;
                Excel.Worksheet xlWorkSheet;
                object mis = Type.Missing;
                // string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/upload_21.xls");
                File.Delete(temfileUploadChamp1);

                xlApp = new Excel.Application();
                xlWorkBook = xlApp.Workbooks.Open(temfile, 0, true, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);

                xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(2);
                xlWorkSheet.Name = "work sheet";

                if (dt.Rows.Count > 0)
                {
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        //string jigname = dt.Rows[i]["JIG_NAME"].ToString().Replace("-", "");  skeep for order 24-08-2021 comfirm by Mr.Somyos
                        string jigname = dt.Rows[i]["JIG_NAME"].ToString();
                        xlWorkSheet.Cells[i + 2, 1] = i + 1;
                        // xlWorkSheet.Cells[i + 2, 2] = jigname.Trim() + "              " + dt.Rows[i]["JIG_CODE"].ToString();
                        xlWorkSheet.Cells[i + 2, 2] = jigname.Trim();
                        if (dt.Rows[i]["CURRENCY"].ToString() == "THB")
                        {

                            xlWorkSheet.Cells[i + 2, 18] = "Z0115789";
                            //if (dt.Rows[i]["TYPE"].ToString() == "NEW")
                            //{
                            //    if (dt.Rows[i]["DESIGN_COST"].ToString() != string.Empty)
                            //    {
                                     
                            //        xlWorkSheet.Cells[i + 2, 34] = (Convert.ToDouble(dt.Rows[i]["PRICE"]) + Convert.ToDouble(dt.Rows[i]["DESIGN_COST"])) * 1000;
                            //    }
                            //    else
                            //    {
                            //        xlWorkSheet.Cells[i + 2, 34] = Convert.ToDouble(dt.Rows[i]["PRICE"]) * 1000;
                            //    }

                            //}
                            //else
                            //{
                            //    xlWorkSheet.Cells[i + 2, 34] = Convert.ToDouble(dt.Rows[i]["PRICE"]) * 1000;
                            //}

                        }
                        else
                        {

                            if (dt.Rows[i]["DEP"].ToString().ToUpper().Contains('N'))
                            {
                                xlWorkSheet.Cells[i + 2, 18] = "Z0117943";

                            }
                            else
                            {
                                xlWorkSheet.Cells[i + 2, 18] = "Z0118088";

                            }


                            xlWorkSheet.Cells[i + 2, 4] = dt.Rows[i]["TRANSPORT"].ToString(); ;
                            xlWorkSheet.Cells[i + 2, 5] = dt.Rows[i]["CURRENCY"].ToString();
                            xlWorkSheet.Cells[i + 2, 6] = "chargeable";
                            xlWorkSheet.Cells[i + 2, 34] = dt.Rows[i]["PRICE"].ToString();
                        }

                        xlWorkSheet.Cells[i + 2, 19] = dt.Rows[i]["QTY"].ToString();
                        xlWorkSheet.Cells[i + 2, 20] = dt.Rows[i]["CLASSIFIER"].ToString();
                        xlWorkSheet.Cells[i + 2, 21] = dt.Rows[i]["CURRENCY"].ToString();
                        xlWorkSheet.Cells[i + 2, 22] = dt.Rows[i]["PAY"].ToString();
                        if (dt.Rows[i]["PAY"].ToString() == "5100")
                        {
                            xlWorkSheet.Cells[i + 2, 23] = "2170";
                            xlWorkSheet.Cells[i + 2, 51] = dt.Rows[i]["MODIFYFIX"].ToString();
                        }
                        else
                        {
                            xlWorkSheet.Cells[i + 2, 23] = "1530";
                        }


                        xlWorkSheet.Cells[i + 2, 24] = dt.Rows[i]["SUBLEDGER"].ToString();

                        if (dt.Rows[i]["SUBLEDGER"].ToString() == "001000")
                        {
                            xlWorkSheet.Cells[i + 2, 25] = "*";
                            xlWorkSheet.Cells[i + 2, 51] = dt.Rows[i]["BUDGET"].ToString();
                            string type = dt.Rows[i]["TYPE"].ToString();
                            if (type == "REP" || type == "SPACAIL")
                            {
                                xlWorkSheet.Cells[i + 2, 42] = "NEW";


                            }
                            else
                            {
                                xlWorkSheet.Cells[i + 2, 42] = dt.Rows[i]["TYPE"].ToString();

                            }
                        }
                        else
                        {
                            xlWorkSheet.Cells[i + 2, 25] = "2";
                        }

                        if (dt.Rows[i]["TYPE"].ToString() == "REP")
                        {
                            if (dt.Rows[i]["TYPE_ATTACH"].ToString() == "3")
                            {
                                xlWorkSheet.Cells[i + 2, 48] = dt.Rows[i]["SUP_NAME1"].ToString();
                            }
                            else
                            {
                                xlWorkSheet.Cells[i + 2, 48] = "*";
                            }
                        }
                        //if (dt.Rows[i]["INSPECTION"].ToString().ToLower() == "y")
                        //{
                        //    xlWorkSheet.Cells[i + 2, 49] = "Yes";
                        //    xlWorkSheet.Cells[i + 2, 50] = dt.Rows[i]["REQ"].ToString();
                        //}


                        xlWorkSheet.Cells[i + 2, 26] = "AGY";
                        if (dt.Rows[i]["USE"].ToString().ToUpper().Contains('N'))
                        //if (ConfigurationManager.ConnectionStrings["CHT"].ToString().ToString().ToUpper().Contains('N'))
                        {
                            xlWorkSheet.Cells[i + 2, 27] = "RA-Factory Receiving";
                        }
                        else
                        {
                            xlWorkSheet.Cells[i + 2, 27] = "HT-Factory 90 Building";
                        }

                        xlWorkSheet.Cells[i + 2, 28] = Convert.ToDateTime(dt.Rows[i]["DELDATE"]).ToString("yyyy/MM/dd");



                        xlWorkSheet.Cells[i + 2, 29] = "N";
                        xlWorkSheet.Cells[i + 2, 31] = "No";
                        // xlWorkSheet.Cells[i + 2, 32] = jigname.Trim() + "              " + dt.Rows[i]["JIG_CODE"].ToString();

                        xlWorkSheet.Cells[i + 2, 32] = jigname.Trim();
                        xlWorkSheet.Cells[i + 2, 33] = dt.Rows[i]["CLASSIFIER"].ToString();
                        if (dt.Rows[i]["CURRENCY"].ToString() == "THB")
                        {
                            xlWorkSheet.Cells[i + 2, 34] = Convert.ToDouble(dt.Rows[i]["PRICE"]) * 1000;
                        }
                        else
                        {
                            xlWorkSheet.Cells[i + 2, 34] = dt.Rows[i]["PRICE"].ToString();
                        }
                        xlWorkSheet.Cells[i + 2, 39] = dt.Rows[i]["USE"].ToString();
                        xlWorkSheet.Cells[i + 2, 46] = dt.Rows[i]["JIG_CODE"].ToString();




                        if (dt.Rows[i]["INSPECTION"].ToString().ToLower() == "y")
                        {
                            xlWorkSheet.Cells[i + 2, 49] = "Yes";
                            xlWorkSheet.Cells[i + 2, 50] = dt.Rows[i]["REQ"].ToString();
                        }
                        else
                        {
                            xlWorkSheet.Cells[i + 2, 49] = "No";
                            xlWorkSheet.Cells[i + 2, 50] = "";
                        }

                        xlWorkSheet.Cells[i + 2, 55] = "No";
                        xlWorkSheet.Cells[i + 2, 58] = "No";


                    }

                }
                xlWorkBook.Saved = true;
                xlWorkBook.SaveAs(temfileUploadChamp1);
                xlWorkBook.Close();

                //xlWorkBook.SaveAs(strFileName,
                //    mis, mis, mis, mis, mis, Excel.XlSaveAsAccessMode.xlExclusive, mis, mis, mis, mis, mis);
                //xlWorkBook.Close(true, mis, mis);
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
        public static String Step2()
        {
            try
            {
                DataTable dt = new DataTable();
                Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
                string strFileName = "UploadChamp2.xls";
                var newfile = new FileInfo(System.Web.HttpContext.Current.Server.MapPath("~/Myfiles/" + strFileName));
                //  string strfile = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/" + strFileName);
                string strfile = @"" + ConfigurationManager.ConnectionStrings["SaveFile"].ToString() + "UploadChamp2.xls";
                File.Delete(temfileUploadChamp2);
                dt = dtCopy;

                Excel.Application xlApp;
                Excel.Workbook xlWorkBook;
                Excel.Worksheet xlWorkSheet;
                object mis = Type.Missing;
                string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/PR_NumberNew.xls");

                xlApp = new Excel.Application();
                xlWorkBook = xlApp.Workbooks.Open(strTemplate, 0, false, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);
                xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(5);
                xlWorkSheet.Name = "Master";

                if (dt.Rows.Count > 0)
                {
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        xlWorkSheet.Cells[i + 20, 1] = i + 1;
                        xlWorkSheet.Cells[i + 20, 3] = dt.Rows[i]["JIG_NAME"].ToString();
                        xlWorkSheet.Cells[i + 20, 4] = dt.Rows[i]["JIG_CODE"].ToString();
                        if (dt.Rows[i]["PHASE"].ToString() == "MT1")
                        {
                            xlWorkSheet.Cells[i + 20, 9] = dt.Rows[i]["TYPE"].ToString();
                            xlWorkSheet.Cells[i + 20, 10] = dt.Rows[i]["QTY"].ToString();
                            xlWorkSheet.Cells[i + 20, 11] = dt.Rows[i]["COUNTRY"].ToString();
                            xlWorkSheet.Cells[i + 20, 12] = dt.Rows[i]["SUBLEDGER"].ToString();
                            xlWorkSheet.Cells[i + 20, 13] = dt.Rows[i]["PRICE"].ToString();
                            xlWorkSheet.Cells[i + 20, 14] = dt.Rows[i]["AMOUNT"].ToString();
                            xlWorkSheet.Cells[i + 20, 15] = Convert.ToDateTime(dt.Rows[i]["DATEORDER"]).ToString("MM/dd/yy");
                            xlWorkSheet.Cells[i + 20, 16] = dt.Rows[i]["DELDATE"].ToString();
                            xlWorkSheet.Cells[i + 20, 17] = dt.Rows[i]["DEBUGDATE"].ToString();
                            xlWorkSheet.Cells[i + 20, 18] = dt.Rows[i]["SENDINGDATE"].ToString();
                        }
                        else if (dt.Rows[i]["PHASE"].ToString() == "MT2")
                        {
                            xlWorkSheet.Cells[i + 20, 23] = dt.Rows[i]["TYPE"].ToString();
                            xlWorkSheet.Cells[i + 20, 24] = dt.Rows[i]["QTY"].ToString();
                            xlWorkSheet.Cells[i + 20, 25] = dt.Rows[i]["COUNTRY"].ToString();
                            xlWorkSheet.Cells[i + 20, 26] = dt.Rows[i]["SUBLEDGER"].ToString();
                            xlWorkSheet.Cells[i + 20, 27] = dt.Rows[i]["PRICE"].ToString();
                            xlWorkSheet.Cells[i + 20, 28] = dt.Rows[i]["AMOUNT"].ToString();
                            xlWorkSheet.Cells[i + 20, 29] = Convert.ToDateTime(dt.Rows[i]["DATEORDER"]).ToString("MM/dd/yy");
                            xlWorkSheet.Cells[i + 20, 30] = dt.Rows[i]["DELDATE"].ToString();
                            xlWorkSheet.Cells[i + 20, 31] = dt.Rows[i]["DEBUGDATE"].ToString();
                            xlWorkSheet.Cells[i + 20, 32] = dt.Rows[i]["SENDINGDATE"].ToString();
                        }
                        else if (dt.Rows[i]["PHASE"].ToString() == "MP")
                        {
                            xlWorkSheet.Cells[i + 20, 37] = dt.Rows[i]["TYPE"].ToString();
                            xlWorkSheet.Cells[i + 20, 38] = dt.Rows[i]["QTY"].ToString();
                            xlWorkSheet.Cells[i + 20, 39] = dt.Rows[i]["COUNTRY"].ToString();
                            xlWorkSheet.Cells[i + 20, 40] = dt.Rows[i]["SUBLEDGER"].ToString();
                            xlWorkSheet.Cells[i + 20, 41] = dt.Rows[i]["PRICE"].ToString();
                            xlWorkSheet.Cells[i + 20, 42] = dt.Rows[i]["AMOUNT"].ToString();
                            xlWorkSheet.Cells[i + 20, 43] = Convert.ToDateTime(dt.Rows[i]["DATEORDER"]).ToString("MM/dd/yy");
                            xlWorkSheet.Cells[i + 20, 44] = dt.Rows[i]["DELDATE"].ToString();
                            xlWorkSheet.Cells[i + 20, 45] = dt.Rows[i]["DEBUGDATE"].ToString();
                            xlWorkSheet.Cells[i + 20, 46] = dt.Rows[i]["SENDINGDATE"].ToString();
                        }
                        xlWorkSheet.Cells[i + 20, 49] = dt.Rows[i]["REQ"].ToString();
                        xlWorkSheet.Cells[i + 20, 50] = dt.Rows[i]["USE"].ToString();
                        xlWorkSheet.Cells[i + 20, 51] = dt.Rows[i]["PAY"].ToString();
                        if (dt.Rows[i]["TYPE"].ToString() == "SPACAIL")
                        {

                            //xlWorkSheet.Cells[i + 20, 56] = dt.Rows[i]["S1"].ToString();
                        }
                        else
                        {
                            //xlWorkSheet.Cells[i + 20, 52] = dt.Rows[i]["SUP_NAME2"].ToString();
                            //xlWorkSheet.Cells[i + 20, 53] = dt.Rows[i]["SUP_NAME3"].ToString();
                            //xlWorkSheet.Cells[i + 20, 54] = dt.Rows[i]["SUP_NAME4"].ToString();
                            //xlWorkSheet.Cells[i + 20, 56] = dt.Rows[i]["SUP_NAME1"].ToString();
                        }

                        xlWorkSheet.Cells[i + 20, 57] = dt.Rows[i]["FREE"].ToString();
                        xlWorkSheet.Cells[i + 20, 59] = dt.Rows[i]["MODIFYFIX"].ToString();
                        xlWorkSheet.Cells[i + 20, 65] = dt.Rows[i]["REMARK"].ToString();
                        xlWorkSheet.Cells[i + 20, 74] = dt.Rows[i]["ORDER_ID"].ToString();
                        xlWorkSheet.Cells[i + 20, 75] = dt.Rows[i]["PHASE"].ToString();
                        xlWorkSheet.Cells[i + 20, 78] = dt.Rows[i]["FIRST_NAME"].ToString();
                        xlWorkSheet.Cells[i + 20, 80] = dt.Rows[i]["CHT"].ToString();
                    }

                }
                xlWorkBook.Saved = true;
                xlWorkBook.SaveAs(temfileUploadChamp2);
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
        public static String Step3()
        {

            Model.IssuePR.UpdateStatus UpdateStatus = new Model.IssuePR.UpdateStatus();
            return UpdateStatus.Step3(dtCopy).ToString();
        }

        [WebMethod]
        public static String Step1Modify1(String RowsNum, String CateOrder)
        {
            DataTable dt = new DataTable();
            Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
            string strFileName = "UploadChamp1.xls";
            var newfile = new FileInfo(System.Web.HttpContext.Current.Server.MapPath("~/Myfiles/" + strFileName));
            string strfile = @"" + ConfigurationManager.ConnectionStrings["SaveFile"].ToString() + "UploadChamp1.xls";
            File.Delete(temfileUploadChamp1);
            dt = GetWaitPR.WaitIssuePRModify(RowsNum, CateOrder);
            dtCopyMod = dt;
            Excel.Application xlApp;
            Excel.Workbook xlWorkBook;
            Excel.Worksheet xlWorkSheet;
            object mis = Type.Missing;
            string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/upload_21.xls");
            DateTime fileCreatedDate = File.GetCreationTime(strTemplate);
            xlApp = new Excel.Application();
            xlWorkBook = xlApp.Workbooks.Open(strTemplate, 0, true, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);

            xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(2);
            xlWorkSheet.Name = "work sheet";

            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    string jigname = dt.Rows[i]["JIG_NAME"].ToString().Replace("-", "");

                    xlWorkSheet.Cells[i + 2, 1] = i + 1;
                    xlWorkSheet.Cells[i + 2, 2] = "Modify " + jigname.Trim() + "  " + dt.Rows[i]["PARTLIST_MODIFY"].ToString() + " ( " + dt.Rows[i]["JIG_CODE"].ToString() + " )";
                    if (dt.Rows[i]["CURRENCY"].ToString() == "THB")
                    {
                        xlWorkSheet.Cells[i + 2, 18] = "Z0115789";
                        xlWorkSheet.Cells[i + 2, 34] = Convert.ToDouble(dt.Rows[i]["PRICE"]) * 1000;
                    }
                    else
                    {
                        //xlWorkSheet.Cells[i + 2, 18] = "Z0117943";
                        if (dt.Rows[i]["DEP"].ToString().ToUpper().Contains('N'))
                        {
                            xlWorkSheet.Cells[i + 2, 18] = "Z0117943";

                        }
                        else
                        {
                            xlWorkSheet.Cells[i + 2, 18] = "Z0118088";

                        }
                        xlWorkSheet.Cells[i + 2, 4] = "AIR";
                        xlWorkSheet.Cells[i + 2, 5] = dt.Rows[i]["CURRENCY"].ToString();
                        xlWorkSheet.Cells[i + 2, 6] = "chargeable";
                        xlWorkSheet.Cells[i + 2, 34] = dt.Rows[i]["PRICE"].ToString();
                    }


                    xlWorkSheet.Cells[i + 2, 19] = dt.Rows[i]["QTY"].ToString();
                    xlWorkSheet.Cells[i + 2, 20] = dt.Rows[i]["CLASSIFIER"].ToString();
                    xlWorkSheet.Cells[i + 2, 21] = dt.Rows[i]["CURRENCY"].ToString();
                    xlWorkSheet.Cells[i + 2, 22] = dt.Rows[i]["PAY"].ToString();
                    if (dt.Rows[i]["PAY"].ToString() == "5100")
                    {
                        xlWorkSheet.Cells[i + 2, 23] = "2170";
                        xlWorkSheet.Cells[i + 2, 51] = dt.Rows[i]["MODIFYFIX"].ToString();

                    }
                    else
                    {
                        xlWorkSheet.Cells[i + 2, 23] = "1530";
                    }


                    xlWorkSheet.Cells[i + 2, 24] = dt.Rows[i]["SUBLEDGER"].ToString();
                    if (dt.Rows[i]["SUBLEDGER"].ToString() == "001000")
                    {
                        xlWorkSheet.Cells[i + 2, 25] = "*";
                        xlWorkSheet.Cells[i + 2, 51] = dt.Rows[i]["BUDGET"].ToString();
                        xlWorkSheet.Cells[i + 2, 42] = dt.Rows[i]["TYPE"].ToString();

                    }
                    else
                    {
                        xlWorkSheet.Cells[i + 2, 25] = "2";
                    }
                    xlWorkSheet.Cells[i + 2, 26] = "AGY";
                    if (dt.Rows[i]["USE"].ToString().ToUpper().Contains('N'))
                    //if (ConfigurationManager.ConnectionStrings["CHT"].ToString().ToString().ToUpper().Contains('N'))
                    {

                        xlWorkSheet.Cells[i + 2, 27] = "RA-Factory Receiving";
                    }
                    else
                    {

                        xlWorkSheet.Cells[i + 2, 27] = "HT-Factory 90 Building";
                    }
                    xlWorkSheet.Cells[i + 2, 28] = Convert.ToDateTime(dt.Rows[i]["DELDATE"]).ToString("yyyy/MM/dd");


                    xlWorkSheet.Cells[i + 2, 29] = "N";
                    xlWorkSheet.Cells[i + 2, 31] = "No";
                    xlWorkSheet.Cells[i + 2, 32] = "Modify " + jigname.Trim() + " " + dt.Rows[i]["PARTLIST_MODIFY"].ToString() + " ( " + dt.Rows[i]["JIG_CODE"].ToString() + " )";
                    xlWorkSheet.Cells[i + 2, 33] = dt.Rows[i]["CLASSIFIER"].ToString();
                    if (dt.Rows[i]["CURRENCY"].ToString() == "THB")
                    {
                        xlWorkSheet.Cells[i + 2, 34] = Convert.ToDouble(dt.Rows[i]["PRICE"]) * 1000;
                    }
                    else
                    {
                        xlWorkSheet.Cells[i + 2, 34] = dt.Rows[i]["PRICE"].ToString();
                    }


                    xlWorkSheet.Cells[i + 2, 39] = dt.Rows[i]["USE"].ToString();



                    // xlWorkSheet.Cells[i + 2, 46] = dt.Rows[i]["MODEL"].ToString();
                    xlWorkSheet.Cells[i + 2, 46] = dt.Rows[i]["PARTLIST_MODIFY"].ToString();
                    xlWorkSheet.Cells[i + 2, 48] = "*";
                    xlWorkSheet.Cells[i + 2, 49] = "No";
                    xlWorkSheet.Cells[i + 2, 55] = "No";
                    xlWorkSheet.Cells[i + 2, 58] = "No";


                }

            }
            xlWorkBook.Saved = true;
            xlWorkBook.SaveAs(temfileUploadChamp1);
            xlWorkBook.Close();

            //xlWorkBook.SaveAs(strFileName,
            //    mis, mis, mis, mis, mis, Excel.XlSaveAsAccessMode.xlExclusive, mis, mis, mis, mis, mis);
            //xlWorkBook.Close(true, mis, mis);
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

        [WebMethod]
        public static String Step1Modify(String RowsNum, String CateOrder)
        {
            DataTable dt = new DataTable();
            Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
            string strFileName = "UploadChamp1.xls";
            var newfile = new FileInfo(System.Web.HttpContext.Current.Server.MapPath("~/Myfiles/" + strFileName));
            string strfile = @"" + ConfigurationManager.ConnectionStrings["SaveFile"].ToString() + "UploadChamp1.xls";
            File.Delete(temfileUploadChamp1);
            dt = GetWaitPR.WaitIssuePRModify(RowsNum, CateOrder);
            dtCopyMod = dt;
            Excel.Application xlApp;
            Excel.Workbook xlWorkBook;
            Excel.Worksheet xlWorkSheet;
            object mis = Type.Missing;
            string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/upload_21.xls");
            DateTime fileCreatedDate = File.GetCreationTime(strTemplate);
            xlApp = new Excel.Application();
            xlWorkBook = xlApp.Workbooks.Open(strTemplate, 0, true, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);

            xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(2);
            xlWorkSheet.Name = "work sheet";



            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    //string jigname = dt.Rows[i]["JIG_NAME"].ToString().Replace("-", "");
                    string jigname = dt.Rows[i]["JIG_NAME"].ToString();
                    xlWorkSheet.Cells[i + 2, 1] = i + 1;


                    if (dt.Rows[i]["TYPE"].ToString() == "MODIFY" || dt.Rows[i]["TYPE"].ToString() == "MODIFYCOMPARE")
                    {
                        #region modify
                        if (dt.Rows[i]["TYPE_SUB"].ToString() == "MOD_NEW")
                        {
                            //xlWorkSheet.Cells[i + 2, 2] = "(Modify)" + jigname.Trim() + "(" + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + ")" + dt.Rows[i]["JIG_CODE"].ToString() + " ";
                            //xlWorkSheet.Cells[i + 2, 32] = "(Modify)" + jigname.Trim() + "(" + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + ")" + dt.Rows[i]["JIG_CODE"].ToString() + " ";
                            xlWorkSheet.Cells[i + 2, 2] = "(Modify)" + jigname.Trim() + "(" + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + ")";
                            xlWorkSheet.Cells[i + 2, 32] = "(Modify)" + jigname.Trim() + "(" + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + ")";
                        }
                        else if (dt.Rows[i]["TYPE_SUB"].ToString() == "MOD_NEW_CHT")
                        {
                            //xlWorkSheet.Cells[i + 2, 2] = jigname.Trim() + "(" + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + ")" + dt.Rows[i]["JIG_CODE"].ToString() + " ";
                            //xlWorkSheet.Cells[i + 2, 32] = jigname.Trim() + "(" + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + ")" + dt.Rows[i]["JIG_CODE"].ToString() + " ";
                            xlWorkSheet.Cells[i + 2, 2] = jigname.Trim() + "(" + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + ")";
                            xlWorkSheet.Cells[i + 2, 32] = jigname.Trim() + "(" + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + ")";
                        }
                        //else if (dt.Rows[i]["TYPE_SUB"].ToString() == "MOD_REPAIR_SUP")
                        //{
                        //    xlWorkSheet.Cells[i + 2, 2] = "(Repair)" + jigname.Trim() + "(" + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + ")" + dt.Rows[i]["JIG_CODE"].ToString() + " ";
                        //    xlWorkSheet.Cells[i + 2, 32] = "(Repair)" + jigname.Trim() + "(" + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + ")" + dt.Rows[i]["JIG_CODE"].ToString() + " ";
                        //}
                        //else if (dt.Rows[i]["TYPE_SUB"].ToString() == "MOD_REPAIR_CHT")
                        //{
                        //    xlWorkSheet.Cells[i + 2, 2] = jigname.Trim() + "(" + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + ")";
                        //    xlWorkSheet.Cells[i + 2, 32] = jigname.Trim() + "(" + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + ")";
                        //}
                        else if (dt.Rows[i]["TYPE_SUB"].ToString() == "MOD_COMPARE_SUP")
                        {
                            xlWorkSheet.Cells[i + 2, 2] = "(Modify)" + jigname.Trim() + "(" + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + ")";
                            xlWorkSheet.Cells[i + 2, 32] = "(Modify)" + jigname.Trim() + "(" + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + ")";
                        }
                        else if (dt.Rows[i]["TYPE_SUB"].ToString() == "MOD_COMPARE_CHT")
                        {
                            xlWorkSheet.Cells[i + 2, 2] = jigname.Trim() + "(" + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + ")";
                            xlWorkSheet.Cells[i + 2, 32] = jigname.Trim() + "(" + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + ")";
                        }
                        else if (dt.Rows[i]["TYPE_SUB"].ToString() == "MOD_MODIFY")
                        {
                            xlWorkSheet.Cells[i + 2, 2] = "(Modify)" + jigname.Trim();
                            xlWorkSheet.Cells[i + 2, 32] = "(Modify)" + jigname.Trim();
                        }
                        //else if (dt.Rows[i]["TYPE_SUB"].ToString() == "MOD_SPARE")
                        //{
                        //    xlWorkSheet.Cells[i + 2, 2] = jigname.Trim() + "( " + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + " )" + " " + dt.Rows[i]["JIG_CODE"].ToString() + " ";
                        //    xlWorkSheet.Cells[i + 2, 32] = jigname.Trim() + "( " + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + " )" + " " + dt.Rows[i]["JIG_CODE"].ToString() + " ";
                        //}
                        #endregion
                    }
                    else if (dt.Rows[i]["TYPE"].ToString() == "REPAIR" || dt.Rows[i]["TYPE"].ToString() == "REPAIRCOMPARE")
                    {
                        #region Repair
                        if (dt.Rows[i]["TYPE_SUB"].ToString() == "REPAIR_CHT")
                        {
                            //xlWorkSheet.Cells[i + 2, 2] =  jigname.Trim();
                            //xlWorkSheet.Cells[i + 2, 32] = jigname.Trim();
                            xlWorkSheet.Cells[i + 2, 2] = jigname.Trim() + "(" + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + ")";
                            xlWorkSheet.Cells[i + 2, 32] = jigname.Trim() + "(" + dt.Rows[i]["PARTLIST_MODIFY"].ToString().Replace("\n", " ") + ")";

                        }
                        else
                        {
                            xlWorkSheet.Cells[i + 2, 2] = "(Repair)" + jigname.Trim();
                            xlWorkSheet.Cells[i + 2, 32] = "(Repair)" + jigname.Trim();

                        }


                        #endregion
                    }



                    if (dt.Rows[i]["CURRENCY"].ToString() == "THB")
                    {
                        xlWorkSheet.Cells[i + 2, 18] = "Z0115789";
                        xlWorkSheet.Cells[i + 2, 34] = Convert.ToDouble(dt.Rows[i]["PRICE"]) * 1000;
                    }
                    else
                    {

                        if (dt.Rows[i]["DEP"].ToString().ToUpper().Contains('N'))
                        {
                            xlWorkSheet.Cells[i + 2, 18] = "Z0117943";

                        }
                        else
                        {
                            xlWorkSheet.Cells[i + 2, 18] = "Z0118088";

                        }
                        //xlWorkSheet.Cells[i + 2, 18] = "Z0117943";
                        xlWorkSheet.Cells[i + 2, 4] = dt.Rows[i]["TRANSPORT"].ToString();
                        xlWorkSheet.Cells[i + 2, 5] = dt.Rows[i]["CURRENCY"].ToString();
                        xlWorkSheet.Cells[i + 2, 6] = "chargeable";
                        xlWorkSheet.Cells[i + 2, 34] = dt.Rows[i]["PRICE"].ToString();
                    }


                    xlWorkSheet.Cells[i + 2, 19] = dt.Rows[i]["QTY"].ToString();
                    xlWorkSheet.Cells[i + 2, 20] = dt.Rows[i]["CLASSIFIER"].ToString();
                    xlWorkSheet.Cells[i + 2, 21] = dt.Rows[i]["CURRENCY"].ToString();
                    xlWorkSheet.Cells[i + 2, 22] = dt.Rows[i]["PAY"].ToString();
                    if (dt.Rows[i]["PAY"].ToString() == "5100")
                    {
                        xlWorkSheet.Cells[i + 2, 23] = "2170";
                        xlWorkSheet.Cells[i + 2, 51] = dt.Rows[i]["MODIFYFIX"].ToString();
                    }
                    else
                    {
                        xlWorkSheet.Cells[i + 2, 23] = "1530";
                    }


                    xlWorkSheet.Cells[i + 2, 24] = dt.Rows[i]["SUBLEDGER"].ToString();
                    if (dt.Rows[i]["SUBLEDGER"].ToString() == "001000")
                    {
                        xlWorkSheet.Cells[i + 2, 25] = "*";
                        xlWorkSheet.Cells[i + 2, 51] = dt.Rows[i]["BUDGET"].ToString();
                        xlWorkSheet.Cells[i + 2, 42] = dt.Rows[i]["TYPE"].ToString();

                    }
                    else
                    {
                        xlWorkSheet.Cells[i + 2, 25] = "2";
                        // xlWorkSheet.Cells[i + 2, 42] = dt.Rows[i]["TYPE"].ToString();
                    }
                    xlWorkSheet.Cells[i + 2, 26] = "AGY";
                    //xlWorkSheet.Cells[i + 2, 27] = "RA-Factory Receiving";


                    if (dt.Rows[i]["USE"].ToString().ToUpper().Contains('N'))
                    //if (ConfigurationManager.ConnectionStrings["CHT"].ToString().ToString().ToUpper().Contains('N'))
                    {

                        xlWorkSheet.Cells[i + 2, 27] = "RA-Factory Receiving";
                    }
                    else
                    {

                        xlWorkSheet.Cells[i + 2, 27] = "HT-Factory 90 Building";
                    }
                    xlWorkSheet.Cells[i + 2, 28] = Convert.ToDateTime(dt.Rows[i]["DELDATE"]).ToString("yyyy/MM/dd");


                    xlWorkSheet.Cells[i + 2, 29] = "N";


                    xlWorkSheet.Cells[i + 2, 31] = "No";

                    xlWorkSheet.Cells[i + 2, 33] = dt.Rows[i]["CLASSIFIER"].ToString();
                    if (dt.Rows[i]["CURRENCY"].ToString() == "THB")
                    {
                        xlWorkSheet.Cells[i + 2, 34] = Convert.ToDouble(dt.Rows[i]["PRICE"]) * 1000;
                    }
                    else
                    {
                        xlWorkSheet.Cells[i + 2, 34] = dt.Rows[i]["PRICE"].ToString();
                    }
                    xlWorkSheet.Cells[i + 2, 39] = dt.Rows[i]["USE"].ToString();

                    // xlWorkSheet.Cells[i + 2, 46] = dt.Rows[i]["MODEL"].ToString();
                    xlWorkSheet.Cells[i + 2, 46] = dt.Rows[i]["JIG_CODE"].ToString();


                    if (dt.Rows[i]["TYPE"].ToString() == "REPAIR" || dt.Rows[i]["TYPE"].ToString() == "MODIFY")
                    {
                        if (dt.Rows[i]["TYPE_ATTACH"].ToString() == "3")
                        {
                            xlWorkSheet.Cells[i + 2, 48] = dt.Rows[i]["SUP_NAME1"].ToString();
                        }
                        else
                        {
                            xlWorkSheet.Cells[i + 2, 48] = "*";
                        }

                    }


                    if (dt.Rows[i]["INSPECTION"].ToString().ToLower() == "y")
                    {
                        xlWorkSheet.Cells[i + 2, 49] = "Yes";
                        xlWorkSheet.Cells[i + 2, 50] = dt.Rows[i]["REQ"].ToString();
                    }
                    else
                    {
                        xlWorkSheet.Cells[i + 2, 49] = "No";
                        xlWorkSheet.Cells[i + 2, 50] = "";
                    }
                    xlWorkSheet.Cells[i + 2, 55] = "No";
                    xlWorkSheet.Cells[i + 2, 58] = "No";


                }

            }
            xlWorkBook.Saved = true;
            xlWorkBook.SaveAs(temfileUploadChamp1);
            xlWorkBook.Close();

            //xlWorkBook.SaveAs(strFileName,
            //    mis, mis, mis, mis, mis, Excel.XlSaveAsAccessMode.xlExclusive, mis, mis, mis, mis, mis);
            //xlWorkBook.Close(true, mis, mis);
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
        [WebMethod]
        public static String Step2Modify()
        {
            DataTable dt = new DataTable();
            Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
            string strFileName = "UploadChamp2.xls";
            var newfile = new FileInfo(System.Web.HttpContext.Current.Server.MapPath("~/Myfiles/" + strFileName));
            //  string strfile = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/" + strFileName);
            string strfile = @"" + ConfigurationManager.ConnectionStrings["SaveFile"].ToString() + "UploadChamp2.xls";
            File.Delete(temfileUploadChamp2);

            dt = dtCopyMod;

            Excel.Application xlApp;
            Excel.Workbook xlWorkBook;
            Excel.Worksheet xlWorkSheet;
            object mis = Type.Missing;
            string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/PR_NumberNew.xls");

            xlApp = new Excel.Application();
            xlWorkBook = xlApp.Workbooks.Open(strTemplate, 0, false, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);
            xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(5);
            xlWorkSheet.Name = "Master";

            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    xlWorkSheet.Cells[i + 20, 1] = i + 1;
                    xlWorkSheet.Cells[i + 20, 3] = dt.Rows[i]["JIG_NAME"].ToString();
                    xlWorkSheet.Cells[i + 20, 4] = dt.Rows[i]["JIG_CODE"].ToString();

                    if (dt.Rows[i]["PHASE"].ToString() == "MT1")
                    {
                        xlWorkSheet.Cells[i + 20, 9] = dt.Rows[i]["TYPE"].ToString();
                        xlWorkSheet.Cells[i + 20, 10] = dt.Rows[i]["QTY"].ToString();
                        xlWorkSheet.Cells[i + 20, 11] = dt.Rows[i]["COUNTRY"].ToString();
                        xlWorkSheet.Cells[i + 20, 12] = dt.Rows[i]["SUBLEDGER"].ToString();
                        xlWorkSheet.Cells[i + 20, 13] = dt.Rows[i]["PRICE"].ToString();
                        xlWorkSheet.Cells[i + 20, 14] = dt.Rows[i]["AMOUNT"].ToString();
                        xlWorkSheet.Cells[i + 20, 15] = Convert.ToDateTime(dt.Rows[i]["DATEORDER"]).ToString("MM/dd/yy");
                        xlWorkSheet.Cells[i + 20, 16] = dt.Rows[i]["DELDATE"].ToString();
                        xlWorkSheet.Cells[i + 20, 17] = dt.Rows[i]["DEBUGDATE"].ToString();
                        xlWorkSheet.Cells[i + 20, 18] = dt.Rows[i]["SENDINGDATE"].ToString();
                    }
                    else if (dt.Rows[i]["PHASE"].ToString() == "MT2")
                    {
                        xlWorkSheet.Cells[i + 20, 23] = dt.Rows[i]["TYPE"].ToString();
                        xlWorkSheet.Cells[i + 20, 24] = dt.Rows[i]["QTY"].ToString();
                        xlWorkSheet.Cells[i + 20, 25] = dt.Rows[i]["COUNTRY"].ToString();
                        xlWorkSheet.Cells[i + 20, 26] = dt.Rows[i]["SUBLEDGER"].ToString();
                        xlWorkSheet.Cells[i + 20, 27] = dt.Rows[i]["PRICE"].ToString();
                        xlWorkSheet.Cells[i + 20, 28] = dt.Rows[i]["AMOUNT"].ToString();
                        xlWorkSheet.Cells[i + 20, 29] = Convert.ToDateTime(dt.Rows[i]["DATEORDER"]).ToString("MM/dd/yy");
                        xlWorkSheet.Cells[i + 20, 30] = dt.Rows[i]["DELDATE"].ToString();
                        xlWorkSheet.Cells[i + 20, 31] = dt.Rows[i]["DEBUGDATE"].ToString();
                        xlWorkSheet.Cells[i + 20, 32] = dt.Rows[i]["SENDINGDATE"].ToString();
                    }
                    else if (dt.Rows[i]["PHASE"].ToString() == "MP")
                    {
                        xlWorkSheet.Cells[i + 20, 37] = dt.Rows[i]["TYPE"].ToString();
                        xlWorkSheet.Cells[i + 20, 38] = dt.Rows[i]["QTY"].ToString();
                        xlWorkSheet.Cells[i + 20, 39] = dt.Rows[i]["COUNTRY"].ToString();
                        xlWorkSheet.Cells[i + 20, 40] = dt.Rows[i]["SUBLEDGER"].ToString();
                        xlWorkSheet.Cells[i + 20, 41] = dt.Rows[i]["PRICE"].ToString();
                        xlWorkSheet.Cells[i + 20, 42] = dt.Rows[i]["AMOUNT"].ToString();
                        xlWorkSheet.Cells[i + 20, 43] = Convert.ToDateTime(dt.Rows[i]["DATEORDER"]).ToString("MM/dd/yy");
                        xlWorkSheet.Cells[i + 20, 44] = dt.Rows[i]["DELDATE"].ToString();
                        xlWorkSheet.Cells[i + 20, 45] = dt.Rows[i]["DEBUGDATE"].ToString();
                        xlWorkSheet.Cells[i + 20, 46] = dt.Rows[i]["SENDINGDATE"].ToString();
                    }
                    xlWorkSheet.Cells[i + 20, 49] = dt.Rows[i]["REQ"].ToString();
                    xlWorkSheet.Cells[i + 20, 50] = dt.Rows[i]["USE"].ToString();
                    xlWorkSheet.Cells[i + 20, 51] = dt.Rows[i]["PAY"].ToString();
                    //xlWorkSheet.Cells[i + 20, 52] = dt.Rows[i]["SUP_NAME2"].ToString();
                    //xlWorkSheet.Cells[i + 20, 53] = dt.Rows[i]["SUP_NAME3"].ToString();
                    //xlWorkSheet.Cells[i + 20, 54] = dt.Rows[i]["SUP_NAME4"].ToString();
                    //xlWorkSheet.Cells[i + 20, 56] = dt.Rows[i]["SUP_NAME1"].ToString();
                    xlWorkSheet.Cells[i + 20, 57] = dt.Rows[i]["FREE"].ToString();
                    //57
                    xlWorkSheet.Cells[i + 20, 59] = dt.Rows[i]["MODIFYFIX"].ToString();
                    xlWorkSheet.Cells[i + 20, 65] = dt.Rows[i]["REMARK"].ToString();
                    xlWorkSheet.Cells[i + 20, 74] = dt.Rows[i]["ORDER_ID"].ToString();
                    xlWorkSheet.Cells[i + 20, 75] = dt.Rows[i]["PHASE"].ToString();
                    xlWorkSheet.Cells[i + 20, 78] = dt.Rows[i]["FIRST_NAME"].ToString();
                    xlWorkSheet.Cells[i + 20, 80] = dt.Rows[i]["CHT"].ToString();
                }

            }
            xlWorkBook.Saved = true;
            xlWorkBook.SaveAs(temfileUploadChamp2);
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
        [WebMethod]
        public static String Step3Modify()
        {
            Model.IssuePR.UpdateStatus UpdateStatus = new Model.IssuePR.UpdateStatus();
            return UpdateStatus.Step3Modify(dtCopyMod).ToString();
        }

        [WebMethod]
        public static String Step1Spare(String RowsNum, String CateOrder)
        {
            DataTable dt = new DataTable();
            Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
            string strFileName = "UploadChamp2.xls";
            var newfile = new FileInfo(System.Web.HttpContext.Current.Server.MapPath("~/Myfiles/" + strFileName));
            //  string strfile = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/" + strFileName);
            string strfile = @"" + ConfigurationManager.ConnectionStrings["SaveFile"].ToString() + "UploadChamp2.xls";
            File.Delete(temfileUploadChamp2);
            dt = GetWaitPR.WaitIssuePRSpare(RowsNum, CateOrder);
            dtCopySpare = dt;

            Excel.Application xlApp;
            Excel.Workbook xlWorkBook;
            Excel.Worksheet xlWorkSheet;
            object mis = Type.Missing;
            string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/TempletSparePart.xls");

            xlApp = new Excel.Application();
            xlWorkBook = xlApp.Workbooks.Open(strTemplate, 0, false, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);
            xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(5);
            xlWorkSheet.Name = "Master";

            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    xlWorkSheet.Cells[i + 20, 1] = i + 1;
                    xlWorkSheet.Cells[i + 20, 3] = dt.Rows[i]["JIGNAME"].ToString();
                    xlWorkSheet.Cells[i + 20, 4] = dt.Rows[i]["JIGCODE"].ToString();
                    xlWorkSheet.Cells[i + 20, 5] = dt.Rows[i]["SUB_QTY"].ToString();

                    xlWorkSheet.Cells[i + 20, 9] = dt.Rows[i]["TYPE"].ToString();
                    xlWorkSheet.Cells[i + 20, 10] = dt.Rows[i]["QTY"].ToString();
                    xlWorkSheet.Cells[i + 20, 11] = dt.Rows[i]["COUNTRY"].ToString();
                    xlWorkSheet.Cells[i + 20, 12] = dt.Rows[i]["SUBLEDGER"].ToString();
                    xlWorkSheet.Cells[i + 20, 13] = dt.Rows[i]["PRICE"].ToString();
                    xlWorkSheet.Cells[i + 20, 14] = dt.Rows[i]["AMOUNT"].ToString();
                    xlWorkSheet.Cells[i + 20, 15] = Convert.ToDateTime(dt.Rows[i]["DATEORDER"]).ToString("MM/dd/yy");
                    xlWorkSheet.Cells[i + 20, 16] = dt.Rows[i]["DELDATE"].ToString();
                    xlWorkSheet.Cells[i + 20, 17] = dt.Rows[i]["DEBUGDATE"].ToString();
                    xlWorkSheet.Cells[i + 20, 18] = dt.Rows[i]["SENDINGDATE"].ToString();


                    //if (dt.Rows[i]["PHASE"].ToString() == "MT1")
                    //{
                    //    xlWorkSheet.Cells[i + 20, 9] = dt.Rows[i]["TYPE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 10] = dt.Rows[i]["QTY"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 11] = dt.Rows[i]["COUNTRY"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 12] = dt.Rows[i]["SUBLEDGER"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 13] = dt.Rows[i]["PRICE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 14] = dt.Rows[i]["AMOUNT"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 15] = Convert.ToDateTime(dt.Rows[i]["DATEORDER"]).ToString("MM/dd/yy");
                    //    xlWorkSheet.Cells[i + 20, 16] = dt.Rows[i]["DELDATE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 17] = dt.Rows[i]["DEBUGDATE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 18] = dt.Rows[i]["SENDINGDATE"].ToString();
                    //}
                    //else if (dt.Rows[i]["PHASE"].ToString() == "MT2")
                    //{
                    //    xlWorkSheet.Cells[i + 20, 23] = dt.Rows[i]["TYPE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 24] = dt.Rows[i]["QTY"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 25] = dt.Rows[i]["COUNTRY"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 26] = dt.Rows[i]["SUBLEDGER"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 27] = dt.Rows[i]["PRICE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 28] = dt.Rows[i]["AMOUNT"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 29] = Convert.ToDateTime(dt.Rows[i]["DATEORDER"]).ToString("MM/dd/yy");
                    //    xlWorkSheet.Cells[i + 20, 30] = dt.Rows[i]["DELDATE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 31] = dt.Rows[i]["DEBUGDATE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 32] = dt.Rows[i]["SENDINGDATE"].ToString();
                    //}
                    //else if (dt.Rows[i]["PHASE"].ToString() == "MP")
                    //{
                    //    xlWorkSheet.Cells[i + 20, 37] = dt.Rows[i]["TYPE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 38] = dt.Rows[i]["QTY"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 39] = dt.Rows[i]["COUNTRY"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 40] = dt.Rows[i]["SUBLEDGER"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 41] = dt.Rows[i]["PRICE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 42] = dt.Rows[i]["AMOUNT"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 43] = Convert.ToDateTime(dt.Rows[i]["DATEORDER"]).ToString("MM/dd/yy");
                    //    xlWorkSheet.Cells[i + 20, 44] = dt.Rows[i]["DELDATE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 45] = dt.Rows[i]["DEBUGDATE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 46] = dt.Rows[i]["SENDINGDATE"].ToString();
                    //}
                    xlWorkSheet.Cells[i + 20, 49] = dt.Rows[i]["REQ"].ToString();
                    xlWorkSheet.Cells[i + 20, 50] = dt.Rows[i]["USE"].ToString();
                    xlWorkSheet.Cells[i + 20, 51] = dt.Rows[i]["PAY"].ToString();
                    // xlWorkSheet.Cells[i + 20, 52] = dt.Rows[i]["SUP_NAME2"].ToString();
                    // xlWorkSheet.Cells[i + 20, 53] = dt.Rows[i]["SUP_NAME3"].ToString();
                    // xlWorkSheet.Cells[i + 20, 54] = dt.Rows[i]["SUP_NAME4"].ToString();
                    xlWorkSheet.Cells[i + 20, 56] = dt.Rows[i]["ACTUALSUP"].ToString();
                    xlWorkSheet.Cells[i + 20, 57] = dt.Rows[i]["FREE"].ToString();
                    xlWorkSheet.Cells[i + 20, 58] = dt.Rows[i]["CLASSIFIER"].ToString();
                    //57
                    xlWorkSheet.Cells[i + 20, 59] = dt.Rows[i]["MODIFYFIX"].ToString();
                    xlWorkSheet.Cells[i + 20, 65] = dt.Rows[i]["REMARK"].ToString();
                    xlWorkSheet.Cells[i + 20, 74] = dt.Rows[i]["ORDER_ID"].ToString();
                    xlWorkSheet.Cells[i + 20, 75] = dt.Rows[i]["PHASE"].ToString();
                    xlWorkSheet.Cells[i + 20, 78] = dt.Rows[i]["FIRST_NAME"].ToString();
                    xlWorkSheet.Cells[i + 20, 80] = dt.Rows[i]["CHT"].ToString();
                }

            }
            xlWorkBook.Saved = true;
            xlWorkBook.SaveAs(temfileUploadChamp2);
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
        [WebMethod]
        public static String Step2Spare()
        {
            Model.IssuePR.UpdateStatus UpdateStatus = new Model.IssuePR.UpdateStatus();
            return UpdateStatus.Step2Spare(dtCopySpare).ToString();
        }

        [WebMethod]
        public static String Step1SpareZOrder(String RowsNum, String CateOrder)
        {

            try
            {
                DataTable dt = new DataTable();
                Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
                dt = GetWaitPR.WaitIssuePRSpareZOrder(RowsNum, CateOrder);
                dtCopySpareZOrder = dt;
                Excel.Application xlApp;
                Excel.Workbook xlWorkBook;
                Excel.Worksheet xlWorkSheet;
                object mis = Type.Missing;
                File.Delete(temfileUploadChamp1);

                xlApp = new Excel.Application();
                xlWorkBook = xlApp.Workbooks.Open(temfile, 0, true, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);
                xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(2);
                xlWorkSheet.Name = "work sheet";

                if (dt.Rows.Count > 0)
                {
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        //string jigname = dt.Rows[i]["JIG_NAME"].ToString().Replace("-", "");  skeep for order 24-08-2021 comfirm by Mr.Somyos
                        string jigname = dt.Rows[i]["JIGNAME"].ToString();
                        xlWorkSheet.Cells[i + 2, 1] = i + 1;
                        xlWorkSheet.Cells[i + 2, 2] = jigname.Trim();
                        if (dt.Rows[i]["CURRENCY"].ToString() == "THB")
                        {

                            xlWorkSheet.Cells[i + 2, 18] = "Z0115819";
                            xlWorkSheet.Cells[i + 2, 34] = Convert.ToDouble(dt.Rows[i]["PRICE"]) * 1000;
                        }
                        else
                        {

                            if (dt.Rows[i]["DEP"].ToString().ToUpper().Contains('N'))
                            {
                                xlWorkSheet.Cells[i + 2, 18] = "Z0117943";

                            }
                            else
                            {
                                xlWorkSheet.Cells[i + 2, 18] = "Z0118088";

                            }


                            xlWorkSheet.Cells[i + 2, 4] = dt.Rows[i]["TRANSPORT"].ToString(); ;
                            xlWorkSheet.Cells[i + 2, 5] = dt.Rows[i]["CURRENCY"].ToString();
                            xlWorkSheet.Cells[i + 2, 6] = "chargeable";
                            xlWorkSheet.Cells[i + 2, 34] = dt.Rows[i]["PRICE"].ToString();
                        }


                        xlWorkSheet.Cells[i + 2, 19] = dt.Rows[i]["QTY"].ToString();
                        xlWorkSheet.Cells[i + 2, 20] = dt.Rows[i]["CLASSIFIER"].ToString();
                        xlWorkSheet.Cells[i + 2, 21] = dt.Rows[i]["CURRENCY"].ToString();
                        xlWorkSheet.Cells[i + 2, 22] = dt.Rows[i]["PAY"].ToString();
                        if (dt.Rows[i]["PAY"].ToString() == "5100")
                        {
                            xlWorkSheet.Cells[i + 2, 23] = "2170";
                            xlWorkSheet.Cells[i + 2, 51] = dt.Rows[i]["MODIFYFIX"].ToString();
                        }
                        else
                        {
                            xlWorkSheet.Cells[i + 2, 23] = "1530";
                        }


                        xlWorkSheet.Cells[i + 2, 24] = dt.Rows[i]["SUBLEDGER"].ToString();
                        if (dt.Rows[i]["SUBLEDGER"].ToString() == "001000")
                        {
                            xlWorkSheet.Cells[i + 2, 25] = "*";
                            xlWorkSheet.Cells[i + 2, 51] = dt.Rows[i]["BUDGET"].ToString();
                            string type = dt.Rows[i]["TYPE"].ToString();
                            if (type == "REP" || type == "SPACAIL")
                            {
                                xlWorkSheet.Cells[i + 2, 42] = "NEW";
                                xlWorkSheet.Cells[i + 2, 48] = "*";
                            }
                            else
                            {
                                xlWorkSheet.Cells[i + 2, 42] = dt.Rows[i]["TYPE"].ToString();
                                xlWorkSheet.Cells[i + 2, 48] = "*";
                            }
                        }
                        else
                        {
                            xlWorkSheet.Cells[i + 2, 25] = "2";
                        }
                        xlWorkSheet.Cells[i + 2, 26] = "AGY";
                        if (dt.Rows[i]["USE"].ToString().ToUpper().Contains('N'))
                        //if (ConfigurationManager.ConnectionStrings["CHT"].ToString().ToString().ToUpper().Contains('N'))
                        {

                            xlWorkSheet.Cells[i + 2, 27] = "RA-Factory Receiving";
                        }
                        else
                        {

                            xlWorkSheet.Cells[i + 2, 27] = "HT-Factory 90 Building";
                        }

                        xlWorkSheet.Cells[i + 2, 28] = Convert.ToDateTime(dt.Rows[i]["DELDATE"]).ToString("yyyy/MM/dd");
                        xlWorkSheet.Cells[i + 2, 29] = "N";
                        xlWorkSheet.Cells[i + 2, 31] = "No";
                        // xlWorkSheet.Cells[i + 2, 32] = jigname.Trim() + "              " + dt.Rows[i]["JIG_CODE"].ToString();

                        xlWorkSheet.Cells[i + 2, 32] = jigname.Trim();
                        xlWorkSheet.Cells[i + 2, 33] = dt.Rows[i]["CLASSIFIER"].ToString();
                        if (dt.Rows[i]["CURRENCY"].ToString() == "THB")
                        {
                            xlWorkSheet.Cells[i + 2, 34] = Convert.ToDouble(dt.Rows[i]["PRICE"]) * 1000;
                        }
                        else
                        {
                            xlWorkSheet.Cells[i + 2, 34] = dt.Rows[i]["PRICE"].ToString();
                        }
                        xlWorkSheet.Cells[i + 2, 39] = dt.Rows[i]["USE"].ToString();
                        xlWorkSheet.Cells[i + 2, 46] = dt.Rows[i]["JIGCODE"].ToString();
                        xlWorkSheet.Cells[i + 2, 48] = dt.Rows[i]["ACTUALSUP"].ToString();
                        xlWorkSheet.Cells[i + 2, 49] = "No";
                        xlWorkSheet.Cells[i + 2, 55] = "No";
                        xlWorkSheet.Cells[i + 2, 58] = "No";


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
        public static String Step2SpareZOrder()
        {
            DataTable dt = new DataTable();
            Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
            string strFileName = "UploadChamp2.xls";
            var newfile = new FileInfo(System.Web.HttpContext.Current.Server.MapPath("~/Myfiles/" + strFileName));
            //  string strfile = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/" + strFileName);
            string strfile = @"" + ConfigurationManager.ConnectionStrings["SaveFile"].ToString() + "UploadChamp2.xls";
            File.Delete(temfileUploadChamp2);

            dt = dtCopySpareZOrder;

            Excel.Application xlApp;
            Excel.Workbook xlWorkBook;
            Excel.Worksheet xlWorkSheet;
            object mis = Type.Missing;
            string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/TempletSparePart.xls");

            xlApp = new Excel.Application();
            xlWorkBook = xlApp.Workbooks.Open(strTemplate, 0, false, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);
            xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(5);
            xlWorkSheet.Name = "Master";

            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    xlWorkSheet.Cells[i + 20, 1] = i + 1;
                    xlWorkSheet.Cells[i + 20, 3] = dt.Rows[i]["JIGNAME"].ToString();
                    xlWorkSheet.Cells[i + 20, 4] = dt.Rows[i]["JIGCODE"].ToString();
                    xlWorkSheet.Cells[i + 20, 5] = dt.Rows[i]["SUB_QTY"].ToString();

                    xlWorkSheet.Cells[i + 20, 9] = dt.Rows[i]["TYPE"].ToString();
                    xlWorkSheet.Cells[i + 20, 10] = dt.Rows[i]["QTY"].ToString();
                    xlWorkSheet.Cells[i + 20, 11] = dt.Rows[i]["COUNTRY"].ToString();
                    xlWorkSheet.Cells[i + 20, 12] = dt.Rows[i]["SUBLEDGER"].ToString();
                    xlWorkSheet.Cells[i + 20, 13] = dt.Rows[i]["PRICE"].ToString();
                    xlWorkSheet.Cells[i + 20, 14] = dt.Rows[i]["AMOUNT"].ToString();
                    xlWorkSheet.Cells[i + 20, 15] = Convert.ToDateTime(dt.Rows[i]["DATEORDER"]).ToString("MM/dd/yy");
                    xlWorkSheet.Cells[i + 20, 16] = dt.Rows[i]["DELDATE"].ToString();
                    xlWorkSheet.Cells[i + 20, 17] = dt.Rows[i]["DEBUGDATE"].ToString();
                    xlWorkSheet.Cells[i + 20, 18] = dt.Rows[i]["SENDINGDATE"].ToString();


                    //if (dt.Rows[i]["PHASE"].ToString() == "MT1")
                    //{
                    //    xlWorkSheet.Cells[i + 20, 9] = dt.Rows[i]["TYPE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 10] = dt.Rows[i]["QTY"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 11] = dt.Rows[i]["COUNTRY"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 12] = dt.Rows[i]["SUBLEDGER"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 13] = dt.Rows[i]["PRICE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 14] = dt.Rows[i]["AMOUNT"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 15] = Convert.ToDateTime(dt.Rows[i]["DATEORDER"]).ToString("MM/dd/yy");
                    //    xlWorkSheet.Cells[i + 20, 16] = dt.Rows[i]["DELDATE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 17] = dt.Rows[i]["DEBUGDATE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 18] = dt.Rows[i]["SENDINGDATE"].ToString();
                    //}
                    //else if (dt.Rows[i]["PHASE"].ToString() == "MT2")
                    //{
                    //    xlWorkSheet.Cells[i + 20, 23] = dt.Rows[i]["TYPE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 24] = dt.Rows[i]["QTY"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 25] = dt.Rows[i]["COUNTRY"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 26] = dt.Rows[i]["SUBLEDGER"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 27] = dt.Rows[i]["PRICE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 28] = dt.Rows[i]["AMOUNT"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 29] = Convert.ToDateTime(dt.Rows[i]["DATEORDER"]).ToString("MM/dd/yy");
                    //    xlWorkSheet.Cells[i + 20, 30] = dt.Rows[i]["DELDATE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 31] = dt.Rows[i]["DEBUGDATE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 32] = dt.Rows[i]["SENDINGDATE"].ToString();
                    //}
                    //else if (dt.Rows[i]["PHASE"].ToString() == "MP")
                    //{
                    //    xlWorkSheet.Cells[i + 20, 37] = dt.Rows[i]["TYPE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 38] = dt.Rows[i]["QTY"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 39] = dt.Rows[i]["COUNTRY"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 40] = dt.Rows[i]["SUBLEDGER"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 41] = dt.Rows[i]["PRICE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 42] = dt.Rows[i]["AMOUNT"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 43] = Convert.ToDateTime(dt.Rows[i]["DATEORDER"]).ToString("MM/dd/yy");
                    //    xlWorkSheet.Cells[i + 20, 44] = dt.Rows[i]["DELDATE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 45] = dt.Rows[i]["DEBUGDATE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 46] = dt.Rows[i]["SENDINGDATE"].ToString();
                    //}
                    xlWorkSheet.Cells[i + 20, 49] = dt.Rows[i]["REQ"].ToString();
                    xlWorkSheet.Cells[i + 20, 50] = dt.Rows[i]["USE"].ToString();
                    xlWorkSheet.Cells[i + 20, 51] = dt.Rows[i]["PAY"].ToString();
                    // xlWorkSheet.Cells[i + 20, 52] = dt.Rows[i]["SUP_NAME2"].ToString();
                    // xlWorkSheet.Cells[i + 20, 53] = dt.Rows[i]["SUP_NAME3"].ToString();
                    // xlWorkSheet.Cells[i + 20, 54] = dt.Rows[i]["SUP_NAME4"].ToString();
                    //xlWorkSheet.Cells[i + 20, 56] = dt.Rows[i]["ACTUALSUP"].ToString();
                    xlWorkSheet.Cells[i + 20, 57] = dt.Rows[i]["FREE"].ToString();
                    xlWorkSheet.Cells[i + 20, 58] = dt.Rows[i]["CLASSIFIER"].ToString();
                    //57
                    xlWorkSheet.Cells[i + 20, 59] = dt.Rows[i]["MODIFYFIX"].ToString();
                    xlWorkSheet.Cells[i + 20, 65] = dt.Rows[i]["REMARK"].ToString();
                    xlWorkSheet.Cells[i + 20, 74] = dt.Rows[i]["ORDER_ID"].ToString();
                    xlWorkSheet.Cells[i + 20, 75] = dt.Rows[i]["PHASE"].ToString();
                    xlWorkSheet.Cells[i + 20, 78] = dt.Rows[i]["FIRST_NAME"].ToString();
                    xlWorkSheet.Cells[i + 20, 80] = dt.Rows[i]["CHT"].ToString();
                }

            }
            xlWorkBook.Saved = true;
            xlWorkBook.SaveAs(temfileUploadChamp2);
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
        [WebMethod]
        public static String Step3SpareZOrder()
        {
            Model.IssuePR.UpdateStatus UpdateStatus = new Model.IssuePR.UpdateStatus();
            return UpdateStatus.Step2Spare(dtCopySpareZOrder).ToString();
        }

        [WebMethod]
        public static String Step1SpareAbroad(String RowsNum, String CateOrder)
        {

            try
            {
                DataTable dt = new DataTable();
                Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
                dt = GetWaitPR.WaitIssuePRSpare(RowsNum, CateOrder);
                dtCopySpareAbroad = dt;
                Excel.Application xlApp;
                Excel.Workbook xlWorkBook;
                Excel.Worksheet xlWorkSheet;
                object mis = Type.Missing;
                File.Delete(temfileUploadChamp1);

                xlApp = new Excel.Application();
                xlWorkBook = xlApp.Workbooks.Open(temfile, 0, true, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);
                xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(2);
                xlWorkSheet.Name = "work sheet";

                if (dt.Rows.Count > 0)
                {
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        //string jigname = dt.Rows[i]["JIG_NAME"].ToString().Replace("-", "");  skeep for order 24-08-2021 comfirm by Mr.Somyos
                        string jigname = dt.Rows[i]["JIGNAME"].ToString();
                        xlWorkSheet.Cells[i + 2, 1] = i + 1;
                        xlWorkSheet.Cells[i + 2, 2] = jigname.Trim();
                        if (dt.Rows[i]["CURRENCY"].ToString() == "THB")
                        {

                            xlWorkSheet.Cells[i + 2, 18] = "Z0115789";
                            xlWorkSheet.Cells[i + 2, 34] = Convert.ToDouble(dt.Rows[i]["PRICE"]) * 1000;
                        }
                        else
                        {

                            if (dt.Rows[i]["DEP"].ToString().ToUpper().Contains('N'))
                            {
                                xlWorkSheet.Cells[i + 2, 18] = "Z0117943";

                            }
                            else
                            {
                                xlWorkSheet.Cells[i + 2, 18] = "Z0118088";

                            }


                            xlWorkSheet.Cells[i + 2, 4] = dt.Rows[i]["TRANSPORT"].ToString(); ;
                            xlWorkSheet.Cells[i + 2, 5] = dt.Rows[i]["CURRENCY"].ToString();
                            xlWorkSheet.Cells[i + 2, 6] = "chargeable";
                            xlWorkSheet.Cells[i + 2, 34] = dt.Rows[i]["PRICE"].ToString();
                        }


                        xlWorkSheet.Cells[i + 2, 19] = dt.Rows[i]["QTY"].ToString();
                        xlWorkSheet.Cells[i + 2, 20] = dt.Rows[i]["CLASSIFIER"].ToString();
                        xlWorkSheet.Cells[i + 2, 21] = dt.Rows[i]["CURRENCY"].ToString();
                        xlWorkSheet.Cells[i + 2, 22] = dt.Rows[i]["PAY"].ToString();
                        if (dt.Rows[i]["PAY"].ToString() == "5100")
                        {
                            xlWorkSheet.Cells[i + 2, 23] = "2170";
                            xlWorkSheet.Cells[i + 2, 51] = dt.Rows[i]["MODIFYFIX"].ToString();
                        }
                        else
                        {
                            xlWorkSheet.Cells[i + 2, 23] = "1530";
                        }


                        xlWorkSheet.Cells[i + 2, 24] = dt.Rows[i]["SUBLEDGER"].ToString();
                        if (dt.Rows[i]["SUBLEDGER"].ToString() == "001000")
                        {
                            xlWorkSheet.Cells[i + 2, 25] = "*";
                            xlWorkSheet.Cells[i + 2, 51] = dt.Rows[i]["BUDGET"].ToString();
                            string type = dt.Rows[i]["TYPE"].ToString();
                            if (type == "REP" || type == "SPACAIL")
                            {
                                xlWorkSheet.Cells[i + 2, 42] = "NEW";
                                xlWorkSheet.Cells[i + 2, 48] = "*";
                            }
                            else
                            {
                                xlWorkSheet.Cells[i + 2, 42] = dt.Rows[i]["TYPE"].ToString();
                                xlWorkSheet.Cells[i + 2, 48] = "*";
                            }
                        }
                        else
                        {
                            xlWorkSheet.Cells[i + 2, 25] = "2";
                        }
                        xlWorkSheet.Cells[i + 2, 26] = "AGY";
                        if (dt.Rows[i]["USE"].ToString().ToUpper().Contains('N'))
                        //if (ConfigurationManager.ConnectionStrings["CHT"].ToString().ToString().ToUpper().Contains('N'))
                        {

                            xlWorkSheet.Cells[i + 2, 27] = "RA-Factory Receiving";
                        }
                        else
                        {

                            xlWorkSheet.Cells[i + 2, 27] = "HT-Factory 90 Building";
                        }

                        xlWorkSheet.Cells[i + 2, 28] = Convert.ToDateTime(dt.Rows[i]["DELDATE"]).ToString("yyyy/MM/dd");
                        xlWorkSheet.Cells[i + 2, 29] = "N";
                        xlWorkSheet.Cells[i + 2, 31] = "No";
                        // xlWorkSheet.Cells[i + 2, 32] = jigname.Trim() + "              " + dt.Rows[i]["JIG_CODE"].ToString();

                        xlWorkSheet.Cells[i + 2, 32] = jigname.Trim();
                        xlWorkSheet.Cells[i + 2, 33] = dt.Rows[i]["CLASSIFIER"].ToString();
                        if (dt.Rows[i]["CURRENCY"].ToString() == "THB")
                        {
                            xlWorkSheet.Cells[i + 2, 34] = Convert.ToDouble(dt.Rows[i]["PRICE"]) * 1000;
                        }
                        else
                        {
                            xlWorkSheet.Cells[i + 2, 34] = dt.Rows[i]["PRICE"].ToString();
                        }
                        xlWorkSheet.Cells[i + 2, 39] = dt.Rows[i]["USE"].ToString();
                        xlWorkSheet.Cells[i + 2, 46] = dt.Rows[i]["JIGCODE"].ToString();
                        xlWorkSheet.Cells[i + 2, 48] = dt.Rows[i]["ACTUALSUP"].ToString();
                        xlWorkSheet.Cells[i + 2, 49] = "No";
                        xlWorkSheet.Cells[i + 2, 55] = "No";
                        xlWorkSheet.Cells[i + 2, 58] = "No";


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
        public static String Step2SpareAbroad()
        {
            DataTable dt = new DataTable();
            Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
            string strFileName = "UploadChamp2.xls";
            var newfile = new FileInfo(System.Web.HttpContext.Current.Server.MapPath("~/Myfiles/" + strFileName));
            //  string strfile = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/" + strFileName);
            string strfile = @"" + ConfigurationManager.ConnectionStrings["SaveFile"].ToString() + "UploadChamp2.xls";
            File.Delete(temfileUploadChamp2);

            dt = dtCopySpareAbroad;

            Excel.Application xlApp;
            Excel.Workbook xlWorkBook;
            Excel.Worksheet xlWorkSheet;
            object mis = Type.Missing;
            string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/TempletSparePart.xls");

            xlApp = new Excel.Application();
            xlWorkBook = xlApp.Workbooks.Open(strTemplate, 0, false, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);
            xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(5);
            xlWorkSheet.Name = "Master";

            if (dt.Rows.Count > 0)
            {
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    xlWorkSheet.Cells[i + 20, 1] = i + 1;
                    xlWorkSheet.Cells[i + 20, 3] = dt.Rows[i]["JIGNAME"].ToString();
                    xlWorkSheet.Cells[i + 20, 4] = dt.Rows[i]["JIGCODE"].ToString();
                    xlWorkSheet.Cells[i + 20, 5] = dt.Rows[i]["SUB_QTY"].ToString();

                    xlWorkSheet.Cells[i + 20, 9] = dt.Rows[i]["TYPE"].ToString();
                    xlWorkSheet.Cells[i + 20, 10] = dt.Rows[i]["QTY"].ToString();
                    xlWorkSheet.Cells[i + 20, 11] = dt.Rows[i]["COUNTRY"].ToString();
                    xlWorkSheet.Cells[i + 20, 12] = dt.Rows[i]["SUBLEDGER"].ToString();
                    xlWorkSheet.Cells[i + 20, 13] = dt.Rows[i]["PRICE"].ToString();
                    xlWorkSheet.Cells[i + 20, 14] = dt.Rows[i]["AMOUNT"].ToString();
                    xlWorkSheet.Cells[i + 20, 15] = Convert.ToDateTime(dt.Rows[i]["DATEORDER"]).ToString("MM/dd/yy");
                    xlWorkSheet.Cells[i + 20, 16] = dt.Rows[i]["DELDATE"].ToString();
                    xlWorkSheet.Cells[i + 20, 17] = dt.Rows[i]["DEBUGDATE"].ToString();
                    xlWorkSheet.Cells[i + 20, 18] = dt.Rows[i]["SENDINGDATE"].ToString();


                    //if (dt.Rows[i]["PHASE"].ToString() == "MT1")
                    //{
                    //    xlWorkSheet.Cells[i + 20, 9] = dt.Rows[i]["TYPE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 10] = dt.Rows[i]["QTY"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 11] = dt.Rows[i]["COUNTRY"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 12] = dt.Rows[i]["SUBLEDGER"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 13] = dt.Rows[i]["PRICE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 14] = dt.Rows[i]["AMOUNT"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 15] = Convert.ToDateTime(dt.Rows[i]["DATEORDER"]).ToString("MM/dd/yy");
                    //    xlWorkSheet.Cells[i + 20, 16] = dt.Rows[i]["DELDATE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 17] = dt.Rows[i]["DEBUGDATE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 18] = dt.Rows[i]["SENDINGDATE"].ToString();
                    //}
                    //else if (dt.Rows[i]["PHASE"].ToString() == "MT2")
                    //{
                    //    xlWorkSheet.Cells[i + 20, 23] = dt.Rows[i]["TYPE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 24] = dt.Rows[i]["QTY"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 25] = dt.Rows[i]["COUNTRY"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 26] = dt.Rows[i]["SUBLEDGER"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 27] = dt.Rows[i]["PRICE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 28] = dt.Rows[i]["AMOUNT"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 29] = Convert.ToDateTime(dt.Rows[i]["DATEORDER"]).ToString("MM/dd/yy");
                    //    xlWorkSheet.Cells[i + 20, 30] = dt.Rows[i]["DELDATE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 31] = dt.Rows[i]["DEBUGDATE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 32] = dt.Rows[i]["SENDINGDATE"].ToString();
                    //}
                    //else if (dt.Rows[i]["PHASE"].ToString() == "MP")
                    //{
                    //    xlWorkSheet.Cells[i + 20, 37] = dt.Rows[i]["TYPE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 38] = dt.Rows[i]["QTY"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 39] = dt.Rows[i]["COUNTRY"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 40] = dt.Rows[i]["SUBLEDGER"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 41] = dt.Rows[i]["PRICE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 42] = dt.Rows[i]["AMOUNT"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 43] = Convert.ToDateTime(dt.Rows[i]["DATEORDER"]).ToString("MM/dd/yy");
                    //    xlWorkSheet.Cells[i + 20, 44] = dt.Rows[i]["DELDATE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 45] = dt.Rows[i]["DEBUGDATE"].ToString();
                    //    xlWorkSheet.Cells[i + 20, 46] = dt.Rows[i]["SENDINGDATE"].ToString();
                    //}
                    xlWorkSheet.Cells[i + 20, 49] = dt.Rows[i]["REQ"].ToString();
                    xlWorkSheet.Cells[i + 20, 50] = dt.Rows[i]["USE"].ToString();
                    xlWorkSheet.Cells[i + 20, 51] = dt.Rows[i]["PAY"].ToString();
                    // xlWorkSheet.Cells[i + 20, 52] = dt.Rows[i]["SUP_NAME2"].ToString();
                    // xlWorkSheet.Cells[i + 20, 53] = dt.Rows[i]["SUP_NAME3"].ToString();
                    // xlWorkSheet.Cells[i + 20, 54] = dt.Rows[i]["SUP_NAME4"].ToString();
                    //xlWorkSheet.Cells[i + 20, 56] = dt.Rows[i]["ACTUALSUP"].ToString();
                    xlWorkSheet.Cells[i + 20, 57] = dt.Rows[i]["FREE"].ToString();
                    xlWorkSheet.Cells[i + 20, 58] = dt.Rows[i]["CLASSIFIER"].ToString();
                    //57
                    xlWorkSheet.Cells[i + 20, 59] = dt.Rows[i]["MODIFYFIX"].ToString();
                    xlWorkSheet.Cells[i + 20, 65] = dt.Rows[i]["REMARK"].ToString();
                    xlWorkSheet.Cells[i + 20, 74] = dt.Rows[i]["ORDER_ID"].ToString();
                    xlWorkSheet.Cells[i + 20, 75] = dt.Rows[i]["PHASE"].ToString();
                    xlWorkSheet.Cells[i + 20, 78] = dt.Rows[i]["FIRST_NAME"].ToString();
                    xlWorkSheet.Cells[i + 20, 80] = dt.Rows[i]["CHT"].ToString();
                }

            }
            xlWorkBook.Saved = true;
            xlWorkBook.SaveAs(temfileUploadChamp2);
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
        [WebMethod]
        public static String Step3SpareAbroad()
        {
            Model.IssuePR.UpdateStatus UpdateStatus = new Model.IssuePR.UpdateStatus();
            return UpdateStatus.Step2Spare(dtCopySpareAbroad).ToString();
        }
    }
}