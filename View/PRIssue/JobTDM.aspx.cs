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
    public partial class JobTDM : System.Web.UI.Page
    {
        public static string temfile;
        public static string temfileTDM;
        public static string temfileUploadTDM;
        public static DataTable dtCopy = new DataTable();

        public static string _TDMMo;
        public static string _MODEL;
        public static string _ORDER_ID;
        public static string _RUN_NUMBER;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
               
            }
        }

        [WebMethod]
        public static String AjaxGetDataWaitIssueTDM(String Column, String Keyword,String Count)
        {
            Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
            dtCopy = DocSending.selectTDMNew(Column, Keyword);
            var data = JsonConvert.SerializeObject(dtCopy, Formatting.Indented);
            return data;

        }

        [WebMethod]
        public static String exportTDM____(String Order_ID)
        {
            try
            {
                DataTable dt = new DataTable();
                Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
                Model.Master.Sending.Sendinig Sendinig = new Model.Master.Sending.Sendinig();

                //string strFileName = "UploadChamp1.xls";
                //var newfile = new FileInfo(System.Web.HttpContext.Current.Server.MapPath("~/Myfiles/" + strFileName));
                //string strfile = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/" + strFileName);
                //string strfile = @"\\pde-db-test\IT_Project\JigControlOnline_RA_Ver2\content\UploadChamp1.xls";
                //string strfile = @"\\jn-sv\Jig_Schedule\JigControlOnline\RA\UploadChamp1.xls";
                //string strfile = @"" + ConfigurationManager.ConnectionStrings["SaveFile"].ToString() + "UploadChamp1.xls";


                dt = DocSending.selectTDMNew("ORDER_ID", Order_ID);
                if (dt.Rows.Count > 0)
                {
                    temfileUploadTDM = HttpContext.Current.Server.MapPath("~/content/TempFile/TDM.xlsx");
                    temfileTDM = HttpContext.Current.Server.MapPath("~/content/TempFile/TDM.xlsx");
                    temfile = HttpContext.Current.Server.MapPath("~/content/FileTemplete/TDM/TDM_NEW.xlsx");

                }
                Excel.Application xlApp;
                Excel.Workbook xlWorkBook;
                Excel.Worksheet xlWorkSheet;
                object mis = Type.Missing;
                // string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/upload_21.xls");
                File.Delete(temfileTDM);

                xlApp = new Excel.Application();
                xlWorkBook = xlApp.Workbooks.Open(temfile, 0, true, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);

                xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(2);
                xlWorkSheet.Name = "Fomat_ (Rev.005)";

                if (dt.Rows.Count > 0)
                {

                    if (dt.Rows[0]["TYPE_SUB"].ToString() == "INHOUSE_NEW" || dt.Rows[0]["TYPE_SUB"].ToString() == "INHOUSE_REP")
                    {
                        xlWorkSheet.Cells[6, 28] = "TRUE";
                        xlWorkSheet.Cells[6, 29] = "FALSE";
                        xlWorkSheet.Cells[6, 30] = "FALSE";
                        ////temfile = Server.MapPath("~/content/FileTemplete/TDM_Templete.xlsx");
                        //temfileTDM = HttpContext.Current.Server.MapPath("~/content/TempFile/TDM.xlsx");
                        //temfileUploadTDM = HttpContext.Current.Server.MapPath("~/content/TempFile/TDM.xlsx");
                    }
                    else if (dt.Rows[0]["TYPE_SUB"].ToString() == "INHOUSE_REPAIR")
                    {
                        xlWorkSheet.Cells[6, 28] = "FALSE";
                        xlWorkSheet.Cells[6, 29] = "TRUE";
                        xlWorkSheet.Cells[6, 30] = "FALSE";
                        //temfile = HttpContext.Current.Server.MapPath("~/content/FileTemplete/TDM/TDM_REPAIR.xlsx");
                        //temfile = Server.MapPath("~/content/FileTemplete/TDM_Templete.xlsx");
                        //temfileTDM = HttpContext.Current.Server.MapPath("~/content/TempFile/TDM.xlsx");
                        //temfileUploadTDM = HttpContext.Current.Server.MapPath("~/content/TempFile/TDM.xlsx");
                    }
                    else if (dt.Rows[0]["TYPE_SUB"].ToString() == "INHOUSE_MODIFY")
                    {

                        xlWorkSheet.Cells[6, 28] = "FALSE";
                        xlWorkSheet.Cells[6, 29] = "FALSE";
                        xlWorkSheet.Cells[6, 30] = "TRUE";
                        //temfile = HttpContext.Current.Server.MapPath("~/content/FileTemplete/TDM/TDM_MOD.xlsx");
                        //temfile = Server.MapPath("~/content/FileTemplete/TDM_Templete.xlsx");
                        //temfileTDM = HttpContext.Current.Server.MapPath("~/content/TempFile/TDM.xlsx");
                        //temfileUploadTDM = HttpContext.Current.Server.MapPath("~/content/TempFile/TDM.xlsx");
                    }

                    xlWorkSheet.Cells[6, 11] = dt.Rows[0]["DEP"].ToString();
                    xlWorkSheet.Cells[6, 14] = dt.Rows[0]["PAY"].ToString();

                    if (dt.Rows[0]["SUBLEDGER"].ToString() == "001000")
                    {
                        xlWorkSheet.Cells[9, 11] = dt.Rows[0]["BUDGET"].ToString();
                        xlWorkSheet.Cells[7, 11] = "2170";
                    }
                    else
                    {
                        xlWorkSheet.Cells[7, 11] = "1530";
                    }

                    xlWorkSheet.Cells[8, 11] = "'" + dt.Rows[0]["SUBLEDGER"].ToString();

                    if (dt.Rows[0]["PRIC_OF_SUP"].ToString() == "true")
                    {
                        xlWorkSheet.Cells[8, 28] = "TRUE";
                        xlWorkSheet.Cells[8, 29] = "FALSE";
                    }
                    else
                    {
                        xlWorkSheet.Cells[8, 28] = "FALSE";
                        xlWorkSheet.Cells[8, 29] = "TRUE";
                    }

                    if (dt.Rows[0]["MODEL_3D"].ToString() == "true")
                    {
                        xlWorkSheet.Cells[8, 30] = "TRUE";
                        xlWorkSheet.Cells[8, 31] = "FALSE";
                    }
                    else
                    {
                        xlWorkSheet.Cells[8, 30] = "FALSE";
                        xlWorkSheet.Cells[8, 31] = "TRUE";
                    }


                    if (dt.Rows[0]["DEP"].ToString().ToUpper().Contains('N'))
                    {
                        xlWorkSheet.Cells[6, 18] = "RA PHASE1";
                    }
                    else
                    {
                        xlWorkSheet.Cells[6, 18] = "HT-95";
                    }

                    xlWorkSheet.Cells[7, 18] = dt.Rows[0]["FIRST_NAME"].ToString();
                    xlWorkSheet.Cells[8, 15] = dt.Rows[0]["REMARK"].ToString();

                    DataTable dtTDMNo = Sendinig.GetDataRunNumberTDM();
                    String TDMNo = "0001";
                    if (dtTDMNo.Rows.Count > 0)
                    {
                        TDMNo = (Convert.ToInt32(dtTDMNo.Rows[0]["RUN_NUMBER"]) + 1).ToString("D4");
                    }

                    _TDMMo = dt.Rows[0]["DEP"].ToString() + "/" + DateTime.Now.ToString("yyMMdd") + "-" + TDMNo;

                    _MODEL = dt.Rows[0]["MODEL"].ToString();
                    _ORDER_ID = Order_ID;
                    _RUN_NUMBER = TDMNo;

                    xlWorkSheet.Cells[3, 20] = _TDMMo;
                    xlWorkSheet.Cells[6, 21] = "'" + dt.Rows[0]["PHONNUMBER"].ToString();
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        string jigname = dt.Rows[i]["JIG_NAME"].ToString().Replace("-", "");

                        xlWorkSheet.Cells[i + 13, 4] = dt.Rows[i]["MODEL"].ToString();
                        xlWorkSheet.Cells[i + 13, 5] = jigname.Trim();

                        if (dt.Rows[i]["TYPE_SUB"].ToString() != "INHOUSE_NEW")
                        {
                            xlWorkSheet.Cells[i + 13, 7] = dt.Rows[i]["JIG_CODE"].ToString();

                            xlWorkSheet.Cells[18, 6] = dt.Rows[i]["PARTLIST_MODIFY"].ToString();
                        }
                        else
                        {
                            xlWorkSheet.Cells[i + 13, 7] = dt.Rows[i]["JIG_CODE"].ToString();
                            xlWorkSheet.Cells[18, 6] = "[Design cost = " + (Convert.ToDouble(dt.Rows[0]["DESIGN_COST"]) * 1000).ToString() + " THB]  " + dt.Rows[i]["PARTLIST_MODIFY"].ToString();

                        }


                        xlWorkSheet.Cells[i + 13, 8] = dt.Rows[i]["QTY"].ToString();
                        xlWorkSheet.Cells[i + 13, 9] = dt.Rows[i]["CLASSIFIER"].ToString();
                        xlWorkSheet.Cells[i + 13, 10] = (Convert.ToDouble(dt.Rows[i]["PRICE"]) * 1000).ToString();
                        xlWorkSheet.Cells[i + 13, 15] = dt.Rows[i]["DELDATE"].ToString();

                    }
                    xlWorkSheet.Cells[19, 3] = "ประเภทสินค้า :" + dt.Rows[0]["CATEGORY_NAME"].ToString();
                    xlWorkSheet.Cells[20, 3] = "รายละเอียดสินค้า :" + dt.Rows[0]["DETAIL_NAME"].ToString();
                    xlWorkSheet.Cells[21, 3] = "หน้าที่ของสินค้า :" + dt.Rows[0]["FUNCTION_NAME"].ToString();
                    xlWorkSheet.Cells[22, 3] = "ขั้นตอนการใช้งาน :" + dt.Rows[0]["STEP_NAME"].ToString();

                    xlWorkSheet.Cells[19, 13] = dt.Rows[0]["FIRST_NAME"].ToString() + "\r\n" + dt.Rows[0]["DATEORDER"].ToString();
                    xlWorkSheet.Cells[19, 14] = dt.Rows[0]["CHECK_BY"].ToString() + "\r\n" + dt.Rows[0]["CHECKORDERDATE"].ToString();
                    xlWorkSheet.Cells[19, 15] = dt.Rows[0]["APPROVE_BY"].ToString() + "\r\n" + dt.Rows[0]["DATEAPPROVEORDER"].ToString();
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
        public static String exportTDM(String Order_ID)
        {
            try
            {
                DataTable dt = new DataTable();
                Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
                Model.Master.Sending.Sendinig Sendinig = new Model.Master.Sending.Sendinig();

               //string strFileName = "UploadChamp1.xls";
               //var newfile = new FileInfo(System.Web.HttpContext.Current.Server.MapPath("~/Myfiles/" + strFileName));
               //string strfile = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/" + strFileName);
               //string strfile = @"\\pde-db-test\IT_Project\JigControlOnline_RA_Ver2\content\UploadChamp1.xls";
               //string strfile = @"\\jn-sv\Jig_Schedule\JigControlOnline\RA\UploadChamp1.xls";
               //string strfile = @"" + ConfigurationManager.ConnectionStrings["SaveFile"].ToString() + "UploadChamp1.xls";


                dt = DocSending.selectTDMNew("ORDER_ID", Order_ID);
                if (dt.Rows.Count > 0)
                {
                    temfileUploadTDM = HttpContext.Current.Server.MapPath("~/content/TempFile/TDM.xlsx");
                    temfileTDM = HttpContext.Current.Server.MapPath("~/content/TempFile/TDM.xlsx");
                    temfile = HttpContext.Current.Server.MapPath("~/content/FileTemplete/TDM/TDM_NEW.xlsx");
                    
                }
                Excel.Application xlApp;
                Excel.Workbook xlWorkBook;
                Excel.Worksheet xlWorkSheet;
                object mis = Type.Missing;
                // string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/upload_21.xls");
                File.Delete(temfileTDM);

                xlApp = new Excel.Application();
                xlWorkBook = xlApp.Workbooks.Open(temfile, 0, true, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);

                xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(2);
                xlWorkSheet.Name = "Fomat_(Rev.008)";

                if (dt.Rows.Count > 0)
                {
                    if (dt.Rows[0]["TDM_TYPE_JIG"].ToString() == "1")
                    {
                        xlWorkSheet.Cells[6, 28] = "TRUE";                     
                    }
                    else if (dt.Rows[0]["TDM_TYPE_JIG"].ToString() == "2")
                    {
                        xlWorkSheet.Cells[7, 28] = "TRUE";                     
                    }
                    else if (dt.Rows[0]["TDM_TYPE_JIG"].ToString() == "3")
                    {
                        xlWorkSheet.Cells[8, 28] = "TRUE";                       
                    }
                    else if (dt.Rows[0]["TDM_TYPE_JIG"].ToString() == "4")
                    {
                        xlWorkSheet.Cells[9, 28] = "TRUE";                      
                    }
                    else if (dt.Rows[0]["TDM_TYPE_JIG"].ToString() == "5")
                    {
                        xlWorkSheet.Cells[10, 28] = "TRUE";
                    }
                    else if (dt.Rows[0]["TDM_TYPE_JIG"].ToString() == "6")
                    {
                        xlWorkSheet.Cells[6, 29] = "TRUE";                      
                    }
                    else if (dt.Rows[0]["TDM_TYPE_JIG"].ToString() == "7")
                    {
                        xlWorkSheet.Cells[7, 29] = "TRUE";                      
                    }
                    else if (dt.Rows[0]["TDM_TYPE_JIG"].ToString() == "8")
                    {
                        xlWorkSheet.Cells[8, 29] = "TRUE";                     
                    }
                    else if (dt.Rows[0]["TDM_TYPE_JIG"].ToString() == "9")
                    {
                        xlWorkSheet.Cells[9, 29] = "TRUE";                     
                    }



                    if (dt.Rows[0]["TYPE_SUB"].ToString() == "INHOUSE_NEW" || dt.Rows[0]["TYPE_SUB"].ToString() == "INHOUSE_REP")
                    {
                        xlWorkSheet.Cells[6, 30] = "TRUE";
                        xlWorkSheet.Cells[7, 30] = "FALSE";
                        xlWorkSheet.Cells[8, 30] = "FALSE";
                        ////temfile = Server.MapPath("~/content/FileTemplete/TDM_Templete.xlsx");
                        //temfileTDM = HttpContext.Current.Server.MapPath("~/content/TempFile/TDM.xlsx");
                        //temfileUploadTDM = HttpContext.Current.Server.MapPath("~/content/TempFile/TDM.xlsx");
                    }
                    else if (dt.Rows[0]["TYPE_SUB"].ToString() == "INHOUSE_REPAIR")
                    {
                        xlWorkSheet.Cells[6, 30] = "FALSE";
                        xlWorkSheet.Cells[7, 30] = "TRUE";
                        xlWorkSheet.Cells[8, 30] = "FALSE";
                        //temfile = HttpContext.Current.Server.MapPath("~/content/FileTemplete/TDM/TDM_REPAIR.xlsx");
                        //temfile = Server.MapPath("~/content/FileTemplete/TDM_Templete.xlsx");
                        //temfileTDM = HttpContext.Current.Server.MapPath("~/content/TempFile/TDM.xlsx");
                        //temfileUploadTDM = HttpContext.Current.Server.MapPath("~/content/TempFile/TDM.xlsx");
                    }
                    else if (dt.Rows[0]["TYPE_SUB"].ToString() == "INHOUSE_MODIFY")
                    {

                        xlWorkSheet.Cells[6, 30] = "FALSE";
                        xlWorkSheet.Cells[7, 30] = "FALSE";
                        xlWorkSheet.Cells[8, 30] = "TRUE";
                        //temfile = HttpContext.Current.Server.MapPath("~/content/FileTemplete/TDM/TDM_MOD.xlsx");
                        //temfile = Server.MapPath("~/content/FileTemplete/TDM_Templete.xlsx");
                        //temfileTDM = HttpContext.Current.Server.MapPath("~/content/TempFile/TDM.xlsx");
                        //temfileUploadTDM = HttpContext.Current.Server.MapPath("~/content/TempFile/TDM.xlsx");
                    }

                    xlWorkSheet.Cells[7, 11] = dt.Rows[0]["DEP"].ToString();
                    xlWorkSheet.Cells[7, 14] = dt.Rows[0]["PAY"].ToString();
                    if (dt.Rows[0]["DEP"].ToString().ToUpper().Contains('N'))
                    {
                        xlWorkSheet.Cells[7, 18] = "RA PHASE1";
                    }
                    else
                    {
                        xlWorkSheet.Cells[7, 18] = "HT-95";
                    }


                    if (dt.Rows[0]["SUBLEDGER"].ToString() == "001000")
                    {
                        xlWorkSheet.Cells[10, 11] = dt.Rows[0]["BUDGET"].ToString();
                        xlWorkSheet.Cells[8, 11] = "2170";
                    }
                    else
                    {
                        xlWorkSheet.Cells[8, 11] = "1530";
                    }

                    xlWorkSheet.Cells[9, 11] = "'" + dt.Rows[0]["SUBLEDGER"].ToString();

                    if (dt.Rows[0]["PRIC_OF_SUP"].ToString() == "true")
                    {
                        xlWorkSheet.Cells[13, 28] = "TRUE";
                        xlWorkSheet.Cells[13, 29] = "FALSE";
                    }
                    else
                    {
                        xlWorkSheet.Cells[13, 28] = "FALSE";
                        xlWorkSheet.Cells[13, 29] = "TRUE";
                    }

                    if (dt.Rows[0]["MODEL_3D"].ToString() == "true")
                    {
                        xlWorkSheet.Cells[13, 30] = "TRUE";
                        xlWorkSheet.Cells[13, 31] = "FALSE";
                    }
                    else
                    {
                        xlWorkSheet.Cells[13, 30] = "FALSE";
                        xlWorkSheet.Cells[13, 31] = "TRUE";
                    }

 
                  
                       
                    xlWorkSheet.Cells[8, 18] = dt.Rows[0]["FIRST_NAME"].ToString();
                    xlWorkSheet.Cells[9, 15] =dt.Rows[0]["REMARK"].ToString();

                    DataTable dtTDMNo = Sendinig.GetDataRunNumberTDM();
                    String TDMNo = "0001";
                    if (dtTDMNo.Rows.Count > 0)
                    {
                        TDMNo = (Convert.ToInt32(dtTDMNo.Rows[0]["RUN_NUMBER"])+1).ToString("D4");
                    }

                    _TDMMo = dt.Rows[0]["DEP"].ToString() + "/" + DateTime.Now.ToString("yyMMdd") + "-" + TDMNo;

                    _MODEL = dt.Rows[0]["MODEL_ID"].ToString();
                    _ORDER_ID = Order_ID;
                    _RUN_NUMBER = TDMNo; 

                    xlWorkSheet.Cells[3, 21] =_TDMMo;
                    xlWorkSheet.Cells[7, 21] ="'"+ dt.Rows[0]["PHONNUMBER"].ToString();
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        string jigname = dt.Rows[i]["JIG_NAME"].ToString().Replace("-", ""); 
                     
                        xlWorkSheet.Cells[i + 14, 4] = dt.Rows[i]["MODEL_ID"].ToString();
                        xlWorkSheet.Cells[i + 14, 5] = jigname.Trim();

                        if (dt.Rows[i]["TYPE_SUB"].ToString() != "INHOUSE_NEW")
                        {
                            xlWorkSheet.Cells[i + 14, 7] = dt.Rows[i]["JIG_CODE"].ToString();

                            xlWorkSheet.Cells[19, 6] = dt.Rows[i]["PARTLIST_MODIFY"].ToString();
                        }
                        else {
                            xlWorkSheet.Cells[i + 14, 7] = dt.Rows[i]["JIG_CODE"].ToString() ;
                            xlWorkSheet.Cells[19, 6] = "[Design cost = " + (Convert.ToDouble(dt.Rows[0]["DESIGN_COST"]) * 1000).ToString() + " THB]  " + dt.Rows[i]["PARTLIST_MODIFY"].ToString();

                        }

                     
                        xlWorkSheet.Cells[i + 14, 8] = dt.Rows[i]["QTY"].ToString();
                        xlWorkSheet.Cells[i + 14, 9] = dt.Rows[i]["CLASSIFIER"].ToString();
                        xlWorkSheet.Cells[i + 14, 10] =(Convert.ToDouble( dt.Rows[i]["PRICE"])*1000).ToString();
                        xlWorkSheet.Cells[i + 14, 15] = dt.Rows[i]["DELDATE"].ToString();

                    }
                    xlWorkSheet.Cells[20, 3] = "ประเภทสินค้า :" + dt.Rows[0]["CATEGORY_NAME"].ToString();
                    xlWorkSheet.Cells[21, 3] = "รายละเอียดสินค้า :" + dt.Rows[0]["DETAIL_NAME"].ToString();
                    xlWorkSheet.Cells[22, 3] = "หน้าที่ของสินค้า :" + dt.Rows[0]["FUNCTION_NAME"].ToString();
                    xlWorkSheet.Cells[23, 3] = "ขั้นตอนการใช้งาน :" + dt.Rows[0]["STEP_NAME"].ToString();

                    xlWorkSheet.Cells[21, 13] = dt.Rows[0]["FIRST_NAME"].ToString()+"\r\n" + dt.Rows[0]["DATEORDER"].ToString();
                    xlWorkSheet.Cells[21, 14] = dt.Rows[0]["CHECK_BY"].ToString() + "\r\n" + dt.Rows[0]["CHECKORDERDATE"].ToString();
                    xlWorkSheet.Cells[21, 15] = dt.Rows[0]["APPROVE_BY"].ToString() + "\r\n" + dt.Rows[0]["DATEAPPROVEORDER"].ToString();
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
        public static String AjaxSetDataConfirmLoadTDM(String OrderID)
        {
            Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
            Model.Master.Sending.Sendinig Sendinig = new Model.Master.Sending.Sendinig();
            Entitry.Master.TDMRunNumber TDMRunNumber = new Entitry.Master.TDMRunNumber();
            TDMRunNumber.MODEL = _MODEL;
            TDMRunNumber.ORDER_ID = _ORDER_ID;
            TDMRunNumber.RUN_NUMBER = _RUN_NUMBER;
            TDMRunNumber.TDM_NO = _TDMMo;
            var data = DocSending.LoadTDM(TDMRunNumber); 
            return data;
        }

    }
}