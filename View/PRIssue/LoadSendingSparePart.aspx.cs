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
    public partial class LoadSendingSparePart : System.Web.UI.Page
    {
        public static string temPletefileSending;
        public static string temPletefileSendingNonfix;
        public static string temfileSendin;
        public static string temfileSendinNonfix;
        //public static string temfileTDM;
        // public static string temfileUploadTDM;
        public static DataTable dtSending = new DataTable();

        public static String _Number;
        public static String _PrNumber;
        public static String _P1;
        public static String _P2;
        public static String _P3;
        public static String _SendingNumber;
        public static String _Model;
        protected void Page_Load(object sender, EventArgs e)
        {
            temPletefileSending = Server.MapPath("~/content/FileTemplete/PDE-021_SendingForm.xlsx");
            temPletefileSendingNonfix = Server.MapPath("~/content/FileTemplete/PDE-021_SendingFormNonFix.xlsx");
            temfileSendin = Server.MapPath("~/content/TempFile/");
            temfileSendinNonfix = Server.MapPath("~/content/TempFile/SendingPDEPNonFix.xlsx");
            //temfileTDM = Server.MapPath("~/content/FileTemplete/TDM_Templete.xlsx");
            // temfileUploadTDM = Server.MapPath("~/content/TempFile/TDM.xlsx");
        }




        [WebMethod]
        public static String AjaxGetDataWaitLoadSending(String Column, String Keyword)
        {
            Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
            var data = JsonConvert.SerializeObject(DocSending.selectSendingPDEPSparePart(Column, Keyword), Formatting.Indented);
            return data;

        }

        [WebMethod]
        public static String exportSending(String OrderID)
        {

            String ret = string.Empty;
            String P1 = string.Empty;
            String P2 = string.Empty;
            String P3 = string.Empty;
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            Model.Master.Sending.Sendinig Sendinig = new Model.Master.Sending.Sendinig();
            DataTable dt = new DataTable();
            Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
            try
            {
                string[] filePaths = Directory.GetFiles(temfileSendin);
                foreach (string filePath in filePaths)
                    File.Delete(filePath);


                int i = 0;
                int l = 0;
                //  foreach (var Value in PRNumber)
                // {
                dtSending = DocSending.selectSendingPDEPSparePart("ORDER_ID", OrderID);
                double Rate = Convert.ToDouble(GetModel.ExchangeRate(dtSending.Rows[0]["CURRENCY_ACTUAL"].ToString()).Rows[0]["EXCHANGE_RATE"]);
                DataTable dtFormatSending = new DataTable();
                if (dtSending.Rows[0]["MODEL_ID"].ToString() == string.Empty)
                {
                     dtFormatSending = Sendinig.GetDataSendingFormat(dtSending.Rows[0]["MODEL"].ToString());
                }
                else
                {
                     dtFormatSending = Sendinig.GetDataSendingFormat(dtSending.Rows[0]["MODEL_ID"].ToString());
                }
             

                if (dtSending.Rows.Count > 0)
                {
                    try
                    {
                        if (dtFormatSending.Rows.Count > 0)
                        {
                            Excel.Application xlApp;
                            Excel.Workbook xlWorkBook;
                            Excel.Worksheet xlWorkSheet;
                            object mis = Type.Missing;
                            // string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/PDE-021 Sending of PDE-J.xlsx");
                            // string strTemplate = System.Web.HttpContext.Current.Server.MapPath("~/content/FileTemplete/upload_21.xls");
                            String ActualPrice = "";
                            if (dtSending.Rows[0]["CURRENCY_ACTUAL"].ToString() == "THB")
                            {
                                ActualPrice = dtSending.Rows[0]["ACTUC_PRICE"].ToString();
                            }
                            else if (dtSending.Rows[0]["CURRENCY_ACTUAL"].ToString() == "JPY")
                            {
                                ActualPrice = (Convert.ToDouble(dtSending.Rows[0]["ACTUC_PRICE"].ToString()) / Rate).ToString();
                            }
                            else if (dtSending.Rows[0]["CURRENCY_ACTUAL"].ToString() == "USD")
                            {
                                ActualPrice = (Convert.ToDouble(dtSending.Rows[0]["ACTUC_PRICE"].ToString()) * Rate).ToString();
                            }
                            xlApp = new Excel.Application();

                            if (Convert.ToDouble(ActualPrice) >= 20000)
                            {
                                xlWorkBook = xlApp.Workbooks.Open(temPletefileSending, 0, false, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);
                            }
                            else
                            {
                                xlWorkBook = xlApp.Workbooks.Open(temPletefileSendingNonfix, 0, false, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);
                            }

                            xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(1);
                            xlWorkSheet.Name = "SENDING";


                            P1 = dtFormatSending.Rows[0]["POSITION1"].ToString();
                            P2 = dtFormatSending.Rows[0]["POSITION2"].ToString();
                            P3 = dtFormatSending.Rows[0]["POSITION3"].ToString();
                            DataTable dtNumber = Sendinig.GetDataRunNumberSending(P1, P2, P3);
                            if (dtNumber.Rows.Count > 0)
                            {
                                xlWorkSheet.Cells[3, 16] = P1;
                                xlWorkSheet.Cells[3, 17] = P2;
                                xlWorkSheet.Cells[3, 18] = P3.Substring(0, 1);
                                xlWorkSheet.Cells[3, 19] = P3.Substring(1, 1);
                                xlWorkSheet.Cells[3, 20] = DateTime.Now.ToString("yy").Substring(0, 1);
                                xlWorkSheet.Cells[3, 21] = DateTime.Now.ToString("yy").Substring(1, 1);
                                xlWorkSheet.Cells[3, 22] = DateTime.Now.ToString("MM").Substring(0, 1);
                                xlWorkSheet.Cells[3, 23] = DateTime.Now.ToString("MM").Substring(1, 1);
                                String LastNumber = (Convert.ToInt32(dtNumber.Rows[0]["RUN_NUMBER"].ToString()) + 1).ToString("D3");
                                xlWorkSheet.Cells[3, 24] = LastNumber.Substring(0, 1);
                                xlWorkSheet.Cells[3, 25] = LastNumber.Substring(1, 1);
                                xlWorkSheet.Cells[3, 26] = LastNumber.Substring(2);
                                _Number = LastNumber;
                                _PrNumber = dtSending.Rows[0]["PRNUMBER"].ToString();
                                _P1 = P1;
                                _P2 = P2;
                                _P3 = P3;
                                _SendingNumber = P1 + P2 + P3 + DateTime.Now.ToString("yyMM") + LastNumber;
                                if (dtSending.Rows[0]["MODEL_ID"].ToString() == string.Empty)
                                {

                                    _Model = dtSending.Rows[0]["MODEL"].ToString();
                                }
                                else
                                {

                                    _Model = dtSending.Rows[0]["MODEL_ID"].ToString();
                                }

                            }
                            else
                            {
                                xlWorkSheet.Cells[3, 16] = P1;
                                xlWorkSheet.Cells[3, 17] = P2;
                                xlWorkSheet.Cells[3, 18] = P3.Substring(0, 1);
                                xlWorkSheet.Cells[3, 19] = P3.Substring(1, 1);
                                xlWorkSheet.Cells[3, 20] = DateTime.Now.ToString("yy").Substring(0, 1);
                                xlWorkSheet.Cells[3, 21] = DateTime.Now.ToString("yy").Substring(1, 1);
                                xlWorkSheet.Cells[3, 22] = DateTime.Now.ToString("MM").Substring(0, 1);
                                xlWorkSheet.Cells[3, 23] = DateTime.Now.ToString("MM").Substring(1, 1);
                                String LastNumber = "001";
                                xlWorkSheet.Cells[3, 24] = LastNumber.Substring(0, 1);
                                xlWorkSheet.Cells[3, 25] = LastNumber.Substring(1, 1);
                                xlWorkSheet.Cells[3, 26] = LastNumber.Substring(2);

                                _Number = LastNumber;
                                _PrNumber = dtSending.Rows[0]["PRNUMBER"].ToString();
                                _P1 = P1;
                                _P2 = P2;
                                _P3 = P3;
                                _SendingNumber = P1 + P2 + P3 + DateTime.Now.ToString("yyMM") + LastNumber;
                                if (dtSending.Rows[0]["MODEL_ID"].ToString() == string.Empty)
                                {

                                    _Model = dtSending.Rows[0]["MODEL"].ToString();
                                }
                                else
                                {

                                    _Model = dtSending.Rows[0]["MODEL_ID"].ToString();
                                }
                            }

                            #region
                            xlWorkSheet.Cells[4, 2] = dtSending.Rows[0]["MODEL"];
                            xlWorkSheet.Cells[4, 3] = dtSending.Rows[0]["USE"];
                            //xlWorkSheet.Cells[4, 5] = dtSending.Rows[0]["SENDINGDATE"];


                            for (i = 0; i < Convert.ToInt32(dtSending.Rows[0]["QTY"]); i++)
                            {
                                xlWorkSheet.Cells[i + l + 8, 1] = i + l + 1;

                                if (dtSending.Rows[0]["TYPE"].ToString() == "MODIFY" || dtSending.Rows[0]["TYPE"].ToString() == "MODIFYCOMPARE")
                                {
                                    string jigname = dtSending.Rows[0]["JIGNAME"].ToString().Replace("-", "");
                                    xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " " + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + " ( " + dtSending.Rows[0]["JIG_CODE"].ToString() + " )";
                                }
                                else
                                {
                                    xlWorkSheet.Cells[i + l + 8, 2] = dtSending.Rows[0]["JIGNAME"] + "     " + dtSending.Rows[0]["JIGCODE"];
                                }

                                xlWorkSheet.Cells[i + l + 8, 4] = dtSending.Rows[0]["PRNUMBER"];

                                if (Convert.ToDouble(ActualPrice) < 20000)
                                {
                                    xlWorkSheet.Cells[i + l + 8, 8] = "NONFIXED ASSET";
                                    xlWorkSheet.Cells[i + l + 8, 9] = "NONFIXED ASSET";
                                }
                                else
                                {
                                    xlWorkSheet.Cells[i + l + 8,8] = dtSending.Rows[0]["MODIFYFIX"];
                                }
                                xlWorkSheet.Cells[i + l + 8, 10] = dtSending.Rows[0]["UPDRAWING"];
                                xlWorkSheet.Cells[i + l + 8, 11] = "1";

                                Double DesignCost = 0;
                                //if (dtSending.Rows[0]["DESIGN_COST"].ToString() != string.Empty)
                                //{
                                //    DesignCost = Convert.ToDouble(dtSending.Rows[0]["DESIGN_COST"]) * 1000;
                                //}
                                xlWorkSheet.Cells[i + l + 8, 12] = ActualPrice;
                                xlWorkSheet.Cells[i + l + 8, 13] = DesignCost;
                                xlWorkSheet.Cells[i + l + 8, 14] = Convert.ToDouble(ActualPrice) + DesignCost;
                                xlWorkSheet.Cells[i + l + 8, 15] = dtSending.Rows[0]["ACTUC_SUPP_CODE"];

                            }
                            l = i + l;

                            // DocSending.LoadSending(Value.PRNumber);// Update status download sending
                            xlWorkBook.Saved = true;
                            xlWorkBook.SaveAs(temfileSendin + dtSending.Rows[0]["PRNUMBER"] + ".xlsx");
                            xlWorkBook.Close();
                            xlApp.Quit();
                            System.Runtime.InteropServices.Marshal.ReleaseComObject(xlApp);
                            System.Runtime.InteropServices.Marshal.ReleaseComObject(xlWorkBook);
                            System.Runtime.InteropServices.Marshal.ReleaseComObject(xlWorkSheet);

                            xlApp = null;
                            xlWorkBook = null;
                            xlWorkSheet = null;
                            GC.Collect();
                            #endregion

                            ret = "True";
                        }
                        else
                        {
                            ret = "ยังไม่ได้ลง Format Number Sending";
                        }

                    }
                    catch (Exception ex)
                    {
                        ret = ex.Message.ToString();
                    }



                }

                // }

                return ret;
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }

        }

        [WebMethod]
        public static String exportConfirm(String OrderID)
        {

            Entitry.Master.SendingRunNumber SendingRunNumber = new Entitry.Master.SendingRunNumber();
            Model.Master.Sending.Sendinig Sendinig = new Model.Master.Sending.Sendinig();
            SendingRunNumber.MODEL = _Model;
            SendingRunNumber.POSITION1 = _P1;
            SendingRunNumber.POSITION2 = _P2;
            SendingRunNumber.POSITION3 = _P3;
            SendingRunNumber.PR_NUMBER = _PrNumber;
            SendingRunNumber.RUN_NUMBER = _Number;
            SendingRunNumber.SENDING_NUMBER = _SendingNumber;
            SendingRunNumber.ORDER_ID = OrderID;


            DataTable dt = new DataTable();
            Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
            try
            {
                dtSending = DocSending.selectSendingPDEPSparePart("ORDER_ID", OrderID);
                if (dtSending.Rows.Count > 0)
                {
                    DocSending.LoadSendingSpartPart(OrderID);// Update status download sending
                    Sendinig.InsertSendingNumber(SendingRunNumber);

                }
                return "True";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }

        }
    }
}