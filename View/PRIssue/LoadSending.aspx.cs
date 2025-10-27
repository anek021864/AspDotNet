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
using System.Windows;
using Excel = Microsoft.Office.Interop.Excel;

namespace JIGCTRLONLINE_PHASE2_NEW.View.PRIssue
{
    public partial class LoadSending : System.Web.UI.Page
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
            //temfileUploadTDM = Server.MapPath("~/content/TempFile/TDM.xlsx");
        }

        [WebMethod]
        public static String AjaxGetDataWaitLoadSending(String Column, String Keyword)
        {
            Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
            var data = JsonConvert.SerializeObject(DocSending.selectSendingPDEP(Column, Keyword), Formatting.Indented);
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
                dtSending = DocSending.selectSendingPDEP("ORDER_ID", OrderID);
                double Rate = 0;

                if (dtSending.Rows[0]["TYPE"].ToString() == "INHOUSE")
                {
                    //Rate = Convert.ToDouble(GetModel.ExchangeRate(dtSending.Rows[0]["CURRENCY"].ToString()).Rows[0]["EXCHANGE_RATE"]);
                }
                else
                {
                    Rate = Convert.ToDouble(GetModel.ExchangeRate(dtSending.Rows[0]["CURRENCY_ACTUAL"].ToString()).Rows[0]["EXCHANGE_RATE"]);
                }
                DataTable dtFormatSending = new DataTable();
                DataTable dtFormatSendingNew = new DataTable();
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
                            String ActualPrice = "0";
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
                            if (dtSending.Rows[0]["TYPE"].ToString() == "NEW")
                            {
                                if (Convert.ToDouble(ActualPrice) + (Convert.ToDouble(dtSending.Rows[0]["DESIGN_COST"]) * 1000) >= 20000)
                                {
                                    xlWorkBook = xlApp.Workbooks.Open(temPletefileSending, 0, false, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);
                                }
                                else
                                {
                                    xlWorkBook = xlApp.Workbooks.Open(temPletefileSendingNonfix, 0, false, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);
                                }

                            }
                            else
                            {
                                if (Convert.ToDouble(ActualPrice) >= 20000)
                                {
                                    xlWorkBook = xlApp.Workbooks.Open(temPletefileSending, 0, false, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);
                                }
                                else
                                {

                                    xlWorkBook = xlApp.Workbooks.Open(temPletefileSendingNonfix, 0, false, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);
                                }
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
                            // xlWorkSheet.Cells[4, 2] = dtSending.Rows[0]["MODEL"];
                            xlWorkSheet.Cells[4, 2] = _Model;
                            xlWorkSheet.Cells[4, 3] = dtSending.Rows[0]["USE"];
                            //xlWorkSheet.Cells[4, 5] = Convert.ToDateTime(dtSending.Rows[0]["SENDINGDATE"]).ToString("dd-MMM-yyyy");


                            xlWorkSheet.Cells[9, 17] = dtSending.Rows[0]["REQUESTBY"];
                            xlWorkSheet.Cells[9, 19] = dtSending.Rows[0]["USERORDER"];

                            if (dtSending.Rows[0]["TYPE"].ToString() == "MODIFY" || dtSending.Rows[0]["TYPE"].ToString() == "MODIFYCOMPARE" || dtSending.Rows[0]["TYPE"].ToString() == "INHOUSE")
                            {
                                dtFormatSendingNew = DocSending.selectSendingPDEPNewFormat("T_STJIG_STOCK.REMARK_MODIFYJIG", OrderID);
                                if (dtFormatSendingNew.Rows.Count > 0)
                                {
                                    for (i = 0; i < dtFormatSendingNew.Rows.Count; i++)
                                    {
                                        xlWorkSheet.Cells[i + l + 8, 1] = i + l + 1;
                                        if (dtSending.Rows[0]["TYPE"].ToString() == "MODIFY" || dtSending.Rows[0]["TYPE"].ToString() == "MODIFYCOMPARE")
                                        {
                                            string jigname = dtSending.Rows[0]["JIG_NAME"].ToString();
                                            if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_NEW")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                            else if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_NEW_CHT")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                            else if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_COMPARE_SUP")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                            else if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_COMPARE_CHT")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                            else if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_MODIFY")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                        }
                                        else
                                        {
                                            xlWorkSheet.Cells[i + l + 8, 2] = dtSending.Rows[0]["JIG_NAME"] + "     " + dtSending.Rows[0]["JIG_CODE"];
                                        }

                                        xlWorkSheet.Cells[i + l + 8, 4] = dtSending.Rows[0]["PRNUMBER"];
                                        xlWorkSheet.Cells[i + l + 8, 5] = dtFormatSendingNew.Rows[i]["STOCK_ID"];
                                        xlWorkSheet.Cells[i + l + 8, 6] = dtFormatSendingNew.Rows[i]["REV_INSTOCK"];
                                        xlWorkSheet.Cells[i + l + 8, 7] = dtFormatSendingNew.Rows[i]["REV"];

                                        xlWorkSheet.Cells[i + l + 8, 10] = dtSending.Rows[0]["UPDRAWING"];
                                        xlWorkSheet.Cells[i + l + 8, 11] = "1";

                                        Double DesignCost = 0;
                                        if (dtSending.Rows[0]["DESIGN_COST"].ToString() != string.Empty)
                                        {
                                            DesignCost = Convert.ToDouble(dtSending.Rows[0]["DESIGN_COST"]) * 1000;
                                        }

                                        if (Convert.ToDouble(ActualPrice) + Convert.ToDouble(DesignCost) < 20000)
                                        {
                                            xlWorkSheet.Cells[i + l + 8, 8] = "NONFIXED ASSET";
                                            xlWorkSheet.Cells[i + l + 8, 9] = "NONFIXED ASSET";
                                            DesignCost = 0;
                                        }
                                        else
                                        {
                                            xlWorkSheet.Cells[i + l + 8, 9] = dtSending.Rows[0]["MODIFYFIX"];
                                        }
                                        xlWorkSheet.Cells[i + l + 8, 12] = Convert.ToDouble(ActualPrice);
                                        xlWorkSheet.Cells[i + l + 8, 13] = DesignCost;
                                        xlWorkSheet.Cells[i + l + 8, 14] = Convert.ToDouble(ActualPrice) + DesignCost;
                                        xlWorkSheet.Cells[i + l + 8, 15] = dtSending.Rows[0]["SUP_NAME_SUB"];

                                    }
                                }
                                else
                                {
                                    for (i = 0; i < Convert.ToInt32(dtSending.Rows[0]["QTY"]); i++)
                                    {
                                        xlWorkSheet.Cells[i + l + 8, 1] = i + l + 1;

                                        if (dtSending.Rows[0]["TYPE"].ToString() == "MODIFY" || dtSending.Rows[0]["TYPE"].ToString() == "MODIFYCOMPARE")
                                        {
                                            string jigname = dtSending.Rows[0]["JIG_NAME"].ToString();
                                            if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_NEW")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                            else if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_NEW_CHT")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                            else if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_COMPARE_SUP")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                            else if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_COMPARE_CHT")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                            else if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_MODIFY")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                        }
                                        else
                                        {
                                            xlWorkSheet.Cells[i + l + 8, 2] = dtSending.Rows[0]["JIG_NAME"] + "     " + dtSending.Rows[0]["JIG_CODE"];
                                        }

                                        xlWorkSheet.Cells[i + l + 8, 4] = dtSending.Rows[0]["PRNUMBER"];
                                        //   xlWorkSheet.Cells[i + l + 8, 5] = dtSending.Rows[0]["STOCK_ID"];

                                        xlWorkSheet.Cells[i + l + 8, 10] = dtSending.Rows[0]["UPDRAWING"];
                                        xlWorkSheet.Cells[i + l + 8, 11] = "1";

                                        Double DesignCost = 0;
                                        if (dtSending.Rows[0]["DESIGN_COST"].ToString() != string.Empty)
                                        {
                                            DesignCost = Convert.ToDouble(dtSending.Rows[0]["DESIGN_COST"]) * 1000;
                                        }

                                        if (Convert.ToDouble(ActualPrice) + Convert.ToDouble(DesignCost) < 20000)
                                        {
                                            xlWorkSheet.Cells[i + l + 8, 8] = "NONFIXED ASSET";
                                            xlWorkSheet.Cells[i + l + 8, 9] = "NONFIXED ASSET";
                                            DesignCost = 0;
                                        }
                                        else
                                        {
                                            xlWorkSheet.Cells[i + l + 8, 9] = dtSending.Rows[0]["MODIFYFIX"];
                                        }
                                        xlWorkSheet.Cells[i + l + 8, 12] = Convert.ToDouble(ActualPrice);
                                        xlWorkSheet.Cells[i + l + 8, 13] = DesignCost;
                                        xlWorkSheet.Cells[i + l + 8, 14] = Convert.ToDouble(ActualPrice) + DesignCost;
                                        xlWorkSheet.Cells[i + l + 8, 15] = dtSending.Rows[0]["SUP_NAME_SUB"];

                                    }
                                }
                            }
                            else
                            {
                                dtFormatSendingNew = DocSending.selectSendingPDEPNewFormat("T_STJIG_STOCK.ORDER_ID", OrderID);

                                if (dtFormatSendingNew.Rows.Count > 0)
                                {
                                    for (i = 0; i < dtFormatSendingNew.Rows.Count; i++)
                                    {
                                        xlWorkSheet.Cells[i + l + 8, 1] = i + l + 1;

                                        if (dtSending.Rows[0]["TYPE"].ToString() == "MODIFY" || dtSending.Rows[0]["TYPE"].ToString() == "MODIFYCOMPARE")
                                        {
                                            string jigname = dtSending.Rows[0]["JIG_NAME"].ToString();
                                            if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_NEW")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                            else if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_NEW_CHT")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                            else if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_COMPARE_SUP")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                            else if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_COMPARE_CHT")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                            else if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_MODIFY")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                        }
                                        else
                                        {
                                            xlWorkSheet.Cells[i + l + 8, 2] = dtSending.Rows[0]["JIG_NAME"] + "     " + dtSending.Rows[0]["JIG_CODE"];
                                        }

                                        xlWorkSheet.Cells[i + l + 8, 4] = dtSending.Rows[0]["PRNUMBER"];
                                        xlWorkSheet.Cells[i + l + 8, 5] = dtFormatSendingNew.Rows[i]["STOCK_ID"];
                                        xlWorkSheet.Cells[i + l + 8, 7] = dtFormatSendingNew.Rows[i]["REV_INSTOCK"];
                                        // xlWorkSheet.Cells[i + l + 8, 7] = "'" + dtFormatSendingNew.Rows[i]["REV"];


                                        xlWorkSheet.Cells[i + l + 8, 10] = dtSending.Rows[0]["UPDRAWING"];
                                        xlWorkSheet.Cells[i + l + 8, 11] = "1";

                                        Double DesignCost = 0;
                                        if (dtSending.Rows[0]["DESIGN_COST"].ToString() != string.Empty)
                                        {
                                            DesignCost = Convert.ToDouble(dtSending.Rows[0]["DESIGN_COST"]) * 1000;
                                        }

                                        if (Convert.ToDouble(ActualPrice) + Convert.ToDouble(DesignCost) < 20000)
                                        {
                                            xlWorkSheet.Cells[i + l + 8, 8] = "NONFIXED ASSET";
                                            xlWorkSheet.Cells[i + l + 8, 9] = "NONFIXED ASSET";
                                            DesignCost = 0;
                                        }
                                        else
                                        {
                                            xlWorkSheet.Cells[i + l + 8, 8] = dtSending.Rows[0]["MODIFYFIX"];
                                        }
                                        xlWorkSheet.Cells[i + l + 8, 12] = Convert.ToDouble(ActualPrice);
                                        xlWorkSheet.Cells[i + l + 8, 13] = DesignCost;
                                        xlWorkSheet.Cells[i + l + 8, 14] = Convert.ToDouble(ActualPrice) + DesignCost;
                                        xlWorkSheet.Cells[i + l + 8, 15] = dtSending.Rows[0]["SUP_NAME_SUB"];

                                    }
                                }
                                else
                                {
                                    for (i = 0; i < Convert.ToInt32(dtSending.Rows[0]["QTY"]); i++)
                                    {
                                        xlWorkSheet.Cells[i + l + 8, 1] = i + l + 1;

                                        if (dtSending.Rows[0]["TYPE"].ToString() == "MODIFY" || dtSending.Rows[0]["TYPE"].ToString() == "MODIFYCOMPARE")
                                        {
                                            string jigname = dtSending.Rows[0]["JIG_NAME"].ToString();
                                            if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_NEW")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                            else if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_NEW_CHT")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                            else if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_COMPARE_SUP")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                            else if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_COMPARE_CHT")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                            else if (dtSending.Rows[i]["TYPE_SUB"].ToString() == "MOD_MODIFY")
                                            {
                                                xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + "";
                                            }
                                        }
                                        else
                                        {
                                            xlWorkSheet.Cells[i + l + 8, 2] = dtSending.Rows[0]["JIG_NAME"] + "     " + dtSending.Rows[0]["JIG_CODE"];
                                        }

                                        xlWorkSheet.Cells[i + l + 8, 4] = dtSending.Rows[0]["PRNUMBER"];
                                        //   xlWorkSheet.Cells[i + l + 8, 5] = dtSending.Rows[0]["STOCK_ID"];

                                        xlWorkSheet.Cells[i + l + 8, 10] = dtSending.Rows[0]["UPDRAWING"];
                                        xlWorkSheet.Cells[i + l + 8, 11] = "1";

                                        Double DesignCost = 0;
                                        if (dtSending.Rows[0]["DESIGN_COST"].ToString() != string.Empty)
                                        {
                                            DesignCost = Convert.ToDouble(dtSending.Rows[0]["DESIGN_COST"]) * 1000;
                                        }

                                        if (Convert.ToDouble(ActualPrice) + Convert.ToDouble(DesignCost) < 20000)
                                        {
                                            xlWorkSheet.Cells[i + l + 8, 8] = "NONFIXED ASSET";
                                            xlWorkSheet.Cells[i + l + 8, 9] = "NONFIXED ASSET";
                                            DesignCost = 0;
                                        }
                                        else
                                        {
                                            xlWorkSheet.Cells[i + l + 8, 8] = dtSending.Rows[0]["MODIFYFIX"];
                                        }
                                        xlWorkSheet.Cells[i + l + 8, 12] = Convert.ToDouble(ActualPrice);
                                        xlWorkSheet.Cells[i + l + 8, 13] = DesignCost;
                                        xlWorkSheet.Cells[i + l + 8, 14] = Convert.ToDouble(ActualPrice) + DesignCost;
                                        xlWorkSheet.Cells[i + l + 8, 15] = dtSending.Rows[0]["SUP_NAME_SUB"];

                                    }
                                }
                            }

                            xlWorkBook.Saved = true;
                            if (dtSending.Rows[0]["PRNUMBER"].ToString() == string.Empty)
                            {
                                xlWorkBook.SaveAs(temfileSendin + dtSending.Rows[0]["ORDER_ID"].ToString() + ".xlsx");
                            }
                            else
                            {
                                xlWorkBook.SaveAs(temfileSendin + dtSending.Rows[0]["PRNUMBER"] + ".xlsx");
                            }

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
                    finally
                    {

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
        public static String exportSendingEpplus_Old(String OrderID)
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
                dtSending = DocSending.selectSendingPDEP("ORDER_ID", OrderID);
                double Rate = 0;
                if (dtSending.Rows[0]["TYPE"].ToString() != "INHOUSE")
                    Rate = Convert.ToDouble(GetModel.ExchangeRate(dtSending.Rows[0]["CURRENCY_ACTUAL"].ToString()).Rows[0]["EXCHANGE_RATE"]);
                DataTable dtFormatSending = new DataTable();
                DataTable dtFormatSendingNew = new DataTable();
                if (dtSending.Rows[0]["MODEL_ID"].ToString() == string.Empty)
                {
                    dtFormatSending = Sendinig.GetDataSendingFormat(dtSending.Rows[0]["MODEL"].ToString());
                }
                else
                {
                    dtFormatSending = Sendinig.GetDataSendingFormat(dtSending.Rows[0]["MODEL_ID"].ToString());
                }


                if (dtFormatSending.Rows.Count > 0)
                {
                    String ActualPrice = "0";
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


                    string[] filePaths = Directory.GetFiles(temfileSendin);
                    foreach (string filePathDelete in filePaths)
                        File.Delete(filePathDelete);

                    // ระบุ Path ของไฟล์ Excel ที่ต้องการแก้ไข
                    string filePath = @"";
                    if (dtSending.Rows[0]["TYPE"].ToString() == "NEW")
                    {
                        if (Convert.ToDouble(ActualPrice) + (Convert.ToDouble(dtSending.Rows[0]["DESIGN_COST"]) * 1000) >= 20000)
                        {
                            filePath = temPletefileSending;
                        }
                        else
                        {
                            filePath = temPletefileSendingNonfix;
                        }
                    }
                    else
                    {
                        // subledger = 001000 send to FAM
                        if (dtSending.Rows[0]["SUBLEDGER"].ToString() == "001000")
                        {
                            filePath = temPletefileSending;
                        }
                        else
                        {
                            if (Convert.ToDouble(ActualPrice) >= 20000)
                            {
                                filePath = temPletefileSending;
                            }
                            else
                            {
                                filePath = temPletefileSendingNonfix;
                            }
                        }
                    }
                    ExcelPackage.LicenseContext = LicenseContext.NonCommercial;
                    // สร้าง ExcelPackage และเปิดไฟล์
                    using (ExcelPackage package = new ExcelPackage(new FileInfo(filePath)))
                    {
                        // เลือก Worksheet แรก
                        ExcelWorksheet worksheet = package.Workbook.Worksheets.First();
                        P1 = dtFormatSending.Rows[0]["POSITION1"].ToString();
                        P2 = dtFormatSending.Rows[0]["POSITION2"].ToString();
                        P3 = dtFormatSending.Rows[0]["POSITION3"].ToString();
                        DataTable dtNumber = Sendinig.GetDataRunNumberSending(P1, P2, P3);
                        if (dtNumber.Rows.Count > 0)
                        {
                            worksheet.Cells[3, 16].Value = P1;
                            worksheet.Cells[3, 17].Value = P2;
                            worksheet.Cells[3, 18].Value = P3.Substring(0, 1);
                            worksheet.Cells[3, 19].Value = P3.Substring(1, 1);
                            worksheet.Cells[3, 20].Value = DateTime.Now.ToString("yy").Substring(0, 1);
                            worksheet.Cells[3, 21].Value = DateTime.Now.ToString("yy").Substring(1, 1);
                            worksheet.Cells[3, 22].Value = DateTime.Now.ToString("MM").Substring(0, 1);
                            worksheet.Cells[3, 23].Value = DateTime.Now.ToString("MM").Substring(1, 1);
                            String LastNumber = (Convert.ToInt32(dtNumber.Rows[0]["RUN_NUMBER"].ToString()) + 1).ToString("D3");
                            worksheet.Cells[3, 24].Value = LastNumber.Substring(0, 1);
                            worksheet.Cells[3, 25].Value = LastNumber.Substring(1, 1);
                            worksheet.Cells[3, 26].Value = LastNumber.Substring(2);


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
                            worksheet.Cells[3, 16].Value = P1;
                            worksheet.Cells[3, 17].Value = P2;
                            worksheet.Cells[3, 18].Value = P3.Substring(0, 1);
                            worksheet.Cells[3, 19].Value = P3.Substring(1, 1);
                            worksheet.Cells[3, 20].Value = DateTime.Now.ToString("yy").Substring(0, 1);
                            worksheet.Cells[3, 21].Value = DateTime.Now.ToString("yy").Substring(1, 1);
                            worksheet.Cells[3, 22].Value = DateTime.Now.ToString("MM").Substring(0, 1);
                            worksheet.Cells[3, 23].Value = DateTime.Now.ToString("MM").Substring(1, 1);
                            String LastNumber = "001";
                            worksheet.Cells[3, 24].Value = LastNumber.Substring(0, 1);
                            worksheet.Cells[3, 25].Value = LastNumber.Substring(1, 1);
                            worksheet.Cells[3, 26].Value = LastNumber.Substring(2);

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

                        worksheet.Cells[4, 2].Value = _Model;
                        worksheet.Cells[4, 3].Value = dtSending.Rows[0]["USE"];
                        // worksheet.Cells[4, 5].Value = Convert.ToDateTime(dtSending.Rows[0]["SENDINGDATE"]).ToString("dd-MMM-yyyy");


                        worksheet.Cells[9, 17].Value = dtSending.Rows[0]["REQUESTBY"].ToString();
                        worksheet.Cells[9, 19].Value = dtSending.Rows[0]["USERORDER"].ToString();

                        int i = 0;
                        int l = 0;
                        if (dtSending.Rows[0]["TYPE"].ToString() == "MODIFY" || dtSending.Rows[0]["TYPE"].ToString() == "MODIFYCOMPARE" || dtSending.Rows[0]["TYPE"].ToString() == "INHOUSE")
                        {
                            dtFormatSendingNew = DocSending.selectSendingPDEPNewFormat("T_STJIG_STOCK.REMARK_MODIFYJIG", OrderID);
                            if (dtFormatSendingNew.Rows.Count > 0)
                            {
                                for (i = 0; i < dtFormatSendingNew.Rows.Count; i++)
                                {
                                    worksheet.Cells[i + l + 8, 1].Value = i + l + 1;
                                    if (dtSending.Rows[0]["TYPE"].ToString() == "MODIFY" || dtSending.Rows[0]["TYPE"].ToString() == "MODIFYCOMPARE")
                                    {
                                        string jigname = dtSending.Rows[0]["JIG_NAME"].ToString().Replace("-", "");
                                        // xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " " + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + " ( " + dtSending.Rows[0]["JIG_CODE"].ToString() + " )";
                                        worksheet.Cells[i + l + 8, 2].Value = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + ""; //new request
                                    }
                                    else
                                    {
                                        worksheet.Cells[i + l + 8, 2].Value = dtSending.Rows[0]["JIG_NAME"] + "     " + dtSending.Rows[0]["JIG_CODE"];
                                    }

                                    worksheet.Cells[i + l + 8, 4].Value = dtSending.Rows[0]["PRNUMBER"];
                                    worksheet.Cells[i + l + 8, 5].Value = dtFormatSendingNew.Rows[i]["STOCK_ID"];
                                    worksheet.Cells[i + l + 8, 6].Value = dtFormatSendingNew.Rows[i]["REV_INSTOCK"];
                                    worksheet.Cells[i + l + 8, 7].Value = dtFormatSendingNew.Rows[i]["REV"];

                                    worksheet.Cells[i + l + 8, 10].Value = dtSending.Rows[0]["UPDRAWING"];
                                    worksheet.Cells[i + l + 8, 11].Value = "1";

                                    Double DesignCost = 0;
                                    if (dtSending.Rows[0]["DESIGN_COST"].ToString() != string.Empty)
                                    {
                                        DesignCost = Convert.ToDouble(dtSending.Rows[0]["DESIGN_COST"]) * 1000;
                                    }
                                    if (dtSending.Rows[0]["SUBLEDGER"].ToString() == "001000")
                                    {
                                        worksheet.Cells[i + l + 8, 8].Value = "";
                                        worksheet.Cells[i + l + 8, 9].Value = dtSending.Rows[0]["MODIFYFIX"];
                                    }
                                    else
                                    {
                                        if (Convert.ToDouble(ActualPrice) + Convert.ToDouble(DesignCost) < 20000)
                                        {
                                            worksheet.Cells[i + l + 8, 8].Value = "NONFIXED ASSET";
                                            worksheet.Cells[i + l + 8, 9].Value = "NONFIXED ASSET";
                                            DesignCost = 0;
                                        }
                                        else
                                        {
                                            worksheet.Cells[i + l + 8, 9].Value = dtSending.Rows[0]["MODIFYFIX"];
                                        }
                                    }
                                    worksheet.Cells[i + l + 8, 12].Value = Convert.ToDouble(ActualPrice);
                                    worksheet.Cells[i + l + 8, 13].Value = DesignCost;
                                    worksheet.Cells[i + l + 8, 14].Value = Convert.ToDouble(ActualPrice) + DesignCost;
                                    worksheet.Cells[i + l + 8, 15].Value = dtSending.Rows[0]["SUP_NAME_SUB"];
                                }
                            }
                            else
                            {
                                for (i = 0; i < Convert.ToInt32(dtSending.Rows[0]["QTY"]); i++)
                                {
                                    worksheet.Cells[i + l + 8, 1].Value = i + l + 1;

                                    if (dtSending.Rows[0]["TYPE"].ToString() == "MODIFY" || dtSending.Rows[0]["TYPE"].ToString() == "MODIFYCOMPARE")
                                    {
                                        string jigname = dtSending.Rows[0]["JIG_NAME"].ToString().Replace("-", "");
                                        //xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " " + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + " ( " + dtSending.Rows[0]["JIG_CODE"].ToString() + " )";
                                        worksheet.Cells[i + l + 8, 2].Value = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + ""; //new request
                                    }
                                    else
                                    {
                                        worksheet.Cells[i + l + 8, 2].Value = dtSending.Rows[0]["JIG_NAME"] + "     " + dtSending.Rows[0]["JIG_CODE"];
                                    }

                                    worksheet.Cells[i + l + 8, 4].Value = dtSending.Rows[0]["PRNUMBER"];
                                    //   xlWorkSheet.Cells[i + l + 8, 5] = dtSending.Rows[0]["STOCK_ID"];

                                    worksheet.Cells[i + l + 8, 10].Value = dtSending.Rows[0]["UPDRAWING"];
                                    worksheet.Cells[i + l + 8, 11].Value = "1";

                                    Double DesignCost = 0;
                                    if (dtSending.Rows[0]["DESIGN_COST"].ToString() != string.Empty)
                                    {
                                        DesignCost = Convert.ToDouble(dtSending.Rows[0]["DESIGN_COST"]) * 1000;
                                    }

                                    if (dtSending.Rows[0]["SUBLEDGER"].ToString() == "001000")
                                    {
                                        worksheet.Cells[i + l + 8, 8].Value = "";
                                        worksheet.Cells[i + l + 8, 9].Value = dtSending.Rows[0]["MODIFYFIX"];
                                    }
                                    else
                                    {

                                        if (Convert.ToDouble(ActualPrice) + Convert.ToDouble(DesignCost) < 20000)
                                        {
                                            worksheet.Cells[i + l + 8, 8].Value = "NONFIXED ASSET";
                                            worksheet.Cells[i + l + 8, 9].Value = "NONFIXED ASSET";
                                            DesignCost = 0;
                                        }
                                        else
                                        {
                                            worksheet.Cells[i + l + 8, 8].Value = dtSending.Rows[0]["MODIFYFIX"];
                                        }
                                    }
                                    worksheet.Cells[i + l + 8, 12].Value = Convert.ToDouble(ActualPrice);
                                    worksheet.Cells[i + l + 8, 13].Value = DesignCost;
                                    worksheet.Cells[i + l + 8, 14].Value = Convert.ToDouble(ActualPrice) + DesignCost;
                                    worksheet.Cells[i + l + 8, 15].Value = dtSending.Rows[0]["SUP_NAME_SUB"];

                                }
                            }

                        }
                        else
                        {
                            dtFormatSendingNew = DocSending.selectSendingPDEPNewFormat("T_STJIG_STOCK.ORDER_ID", OrderID);

                            if (dtFormatSendingNew.Rows.Count > 0)
                            {
                                for (i = 0; i < dtFormatSendingNew.Rows.Count; i++)
                                {
                                    worksheet.Cells[i + l + 8, 1].Value = i + l + 1;

                                    if (dtSending.Rows[0]["TYPE"].ToString() == "MODIFY" || dtSending.Rows[0]["TYPE"].ToString() == "MODIFYCOMPARE")
                                    {
                                        string jigname = dtSending.Rows[0]["JIG_NAME"].ToString().Replace("-", "");
                                        // xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " " + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + " ( " + dtSending.Rows[0]["JIG_CODE"].ToString() + " )";
                                        worksheet.Cells[i + l + 8, 2].Value = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + ""; //new request
                                    }
                                    else
                                    {
                                        worksheet.Cells[i + l + 8, 2].Value = dtSending.Rows[0]["JIG_NAME"] + "     " + dtSending.Rows[0]["JIG_CODE"];
                                    }

                                    worksheet.Cells[i + l + 8, 4].Value = dtSending.Rows[0]["PRNUMBER"];
                                    worksheet.Cells[i + l + 8, 5].Value = dtFormatSendingNew.Rows[i]["STOCK_ID"];
                                    // xlWorkSheet.Cells[i + l + 8, 6] = "'"+dtFormatSendingNew.Rows[i]["REV_INSTOCK"];
                                    worksheet.Cells[i + l + 8, 7].Value = dtFormatSendingNew.Rows[i]["REV"];


                                    worksheet.Cells[i + l + 8, 10].Value = dtSending.Rows[0]["UPDRAWING"];
                                    worksheet.Cells[i + l + 8, 11].Value = "1";

                                    Double DesignCost = 0;
                                    if (dtSending.Rows[0]["DESIGN_COST"].ToString() != string.Empty)
                                    {
                                        DesignCost = Convert.ToDouble(dtSending.Rows[0]["DESIGN_COST"]) * 1000;
                                    }
                                    if (dtSending.Rows[0]["SUBLEDGER"].ToString() == "001000")
                                    {
                                        worksheet.Cells[i + l + 8, 8].Value = "";
                                        worksheet.Cells[i + l + 8, 9].Value = dtSending.Rows[0]["MODIFYFIX"];
                                    }
                                    else
                                    {
                                        if (Convert.ToDouble(ActualPrice) + Convert.ToDouble(DesignCost) < 20000)
                                        {
                                            worksheet.Cells[i + l + 8, 8].Value = "NONFIXED ASSET";
                                            worksheet.Cells[i + l + 8, 9].Value = "NONFIXED ASSET";
                                            DesignCost = 0;
                                        }
                                        else
                                        {
                                            worksheet.Cells[i + l + 8, 8].Value = dtSending.Rows[0]["MODIFYFIX"];
                                        }
                                    }
                                    worksheet.Cells[i + l + 8, 12].Value = Convert.ToDouble(ActualPrice);
                                    worksheet.Cells[i + l + 8, 13].Value = DesignCost;
                                    worksheet.Cells[i + l + 8, 14].Value = Convert.ToDouble(ActualPrice) + DesignCost;
                                    worksheet.Cells[i + l + 8, 15].Value = dtSending.Rows[0]["SUP_NAME_SUB"];

                                }
                            }
                            else
                            {
                                for (i = 0; i < Convert.ToInt32(dtSending.Rows[0]["QTY"]); i++)
                                {
                                    worksheet.Cells[i + l + 8, 1].Value = i + l + 1;

                                    if (dtSending.Rows[0]["TYPE"].ToString() == "MODIFY" || dtSending.Rows[0]["TYPE"].ToString() == "MODIFYCOMPARE")
                                    {
                                        string jigname = dtSending.Rows[0]["JIG_NAME"].ToString().Replace("-", "");
                                        //xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " " + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + " ( " + dtSending.Rows[0]["JIG_CODE"].ToString() + " )";
                                        worksheet.Cells[i + l + 8, 2].Value = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + ""; //new request
                                    }
                                    else
                                    {
                                        worksheet.Cells[i + l + 8, 2].Value = dtSending.Rows[0]["JIG_NAME"] + "     " + dtSending.Rows[0]["JIG_CODE"];
                                    }

                                    worksheet.Cells[i + l + 8, 4].Value = dtSending.Rows[0]["PRNUMBER"];
                                    //   xlWorkSheet.Cells[i + l + 8, 5] = dtSending.Rows[0]["STOCK_ID"];

                                    worksheet.Cells[i + l + 8, 10].Value = dtSending.Rows[0]["UPDRAWING"];
                                    worksheet.Cells[i + l + 8, 11].Value = "1";

                                    Double DesignCost = 0;
                                    if (dtSending.Rows[0]["DESIGN_COST"].ToString() != string.Empty)
                                    {
                                        DesignCost = Convert.ToDouble(dtSending.Rows[0]["DESIGN_COST"]) * 1000;
                                    }
                                    if (dtSending.Rows[0]["SUBLEDGER"].ToString() == "001000")
                                    {
                                        worksheet.Cells[i + l + 8, 8].Value = "";
                                        worksheet.Cells[i + l + 8, 9].Value = dtSending.Rows[0]["MODIFYFIX"];
                                    }
                                    else
                                    {
                                        if (Convert.ToDouble(ActualPrice) + Convert.ToDouble(DesignCost) < 20000)
                                        {
                                            worksheet.Cells[i + l + 8, 8].Value = "NONFIXED ASSET";
                                            worksheet.Cells[i + l + 8, 9].Value = "NONFIXED ASSET";
                                            DesignCost = 0;
                                        }
                                        else
                                        {
                                            worksheet.Cells[i + l + 8, 8].Value = dtSending.Rows[0]["MODIFYFIX"];
                                        }
                                    }
                                    worksheet.Cells[i + l + 8, 12].Value = Convert.ToDouble(ActualPrice);
                                    worksheet.Cells[i + l + 8, 13].Value = DesignCost;
                                    worksheet.Cells[i + l + 8, 14].Value = Convert.ToDouble(ActualPrice) + DesignCost;
                                    worksheet.Cells[i + l + 8, 15].Value = dtSending.Rows[0]["SUP_NAME_SUB"];

                                }
                            }
                        }


                        // บันทึกไฟล์ (จะเขียนทับไฟล์เดิม)
                        if (dtSending.Rows[0]["PRNUMBER"].ToString() != string.Empty)
                        {
                            package.SaveAs(temfileSendin + dtSending.Rows[0]["PRNUMBER"] + ".xlsx");
                        }
                        else
                        {
                            package.SaveAs(temfileSendin + dtSending.Rows[0]["ORDER_ID"] + ".xlsx");
                        }
                    }

                    return "True";

                }
                else
                {
                    ret = "ยังไม่ได้ลง Format Number Sending";
                }
                return ret;
            }
            catch (Exception ex)
            {
                return ex.Message;
            }
        }
        [WebMethod]
        public static String exportSendingEpplus(String OrderID)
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
                dtSending = DocSending.selectSendingPDEP("ORDER_ID", OrderID);
                double Rate = 0;
                if (dtSending.Rows[0]["TYPE"].ToString() != "INHOUSE")
                    Rate = Convert.ToDouble(GetModel.ExchangeRate(dtSending.Rows[0]["CURRENCY_ACTUAL"].ToString()).Rows[0]["EXCHANGE_RATE"]);
                DataTable dtFormatSending = new DataTable();
                DataTable dtFormatSendingNew = new DataTable();
                if (dtSending.Rows[0]["MODEL_ID"].ToString() == string.Empty)
                {
                    dtFormatSending = Sendinig.GetDataSendingFormat(dtSending.Rows[0]["MODEL"].ToString());
                }
                else
                {
                    dtFormatSending = Sendinig.GetDataSendingFormat(dtSending.Rows[0]["MODEL_ID"].ToString());
                }


                if (dtFormatSending.Rows.Count > 0)
                {
                    String ActualPrice = "0";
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


                    string[] filePaths = Directory.GetFiles(temfileSendin);
                    foreach (string filePathDelete in filePaths)
                        File.Delete(filePathDelete);

                    // ระบุ Path ของไฟล์ Excel ที่ต้องการแก้ไข
                    string filePath = @"";
                    if (dtSending.Rows[0]["TYPE"].ToString() == "NEW" || dtSending.Rows[0]["TYPE"].ToString() == "REP")
                    {
                        if (Convert.ToDouble(ActualPrice) + (Convert.ToDouble(dtSending.Rows[0]["DESIGN_COST"]) * 1000) >= 20000)
                        {
                            filePath = temPletefileSending;
                        }
                        else
                        {
                            filePath = temPletefileSendingNonfix;
                        }
                    }
                    else
                    {
                        // subledger = 001000 send to FAM
                        if (dtSending.Rows[0]["SUBLEDGER"].ToString() == "001000")
                        {
                            filePath = temPletefileSending;
                        }
                        else
                        {
                            filePath = temPletefileSendingNonfix;
                        }
                    }
                    ExcelPackage.LicenseContext = LicenseContext.NonCommercial;
                    // สร้าง ExcelPackage และเปิดไฟล์
                    using (ExcelPackage package = new ExcelPackage(new FileInfo(filePath)))
                    {
                        // เลือก Worksheet แรก
                        ExcelWorksheet worksheet = package.Workbook.Worksheets.First();
                        P1 = dtFormatSending.Rows[0]["POSITION1"].ToString();
                        P2 = dtFormatSending.Rows[0]["POSITION2"].ToString();
                        P3 = dtFormatSending.Rows[0]["POSITION3"].ToString();
                        DataTable dtNumber = Sendinig.GetDataRunNumberSending(P1, P2, P3);
                        if (dtNumber.Rows.Count > 0)
                        {
                            worksheet.Cells[3, 16].Value = P1;
                            worksheet.Cells[3, 17].Value = P2;
                            worksheet.Cells[3, 18].Value = P3.Substring(0, 1);
                            worksheet.Cells[3, 19].Value = P3.Substring(1, 1);
                            worksheet.Cells[3, 20].Value = DateTime.Now.ToString("yy").Substring(0, 1);
                            worksheet.Cells[3, 21].Value = DateTime.Now.ToString("yy").Substring(1, 1);
                            worksheet.Cells[3, 22].Value = DateTime.Now.ToString("MM").Substring(0, 1);
                            worksheet.Cells[3, 23].Value = DateTime.Now.ToString("MM").Substring(1, 1);
                            String LastNumber = (Convert.ToInt32(dtNumber.Rows[0]["RUN_NUMBER"].ToString()) + 1).ToString("D3");
                            worksheet.Cells[3, 24].Value = LastNumber.Substring(0, 1);
                            worksheet.Cells[3, 25].Value = LastNumber.Substring(1, 1);
                            worksheet.Cells[3, 26].Value = LastNumber.Substring(2);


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
                            worksheet.Cells[3, 16].Value = P1;
                            worksheet.Cells[3, 17].Value = P2;
                            worksheet.Cells[3, 18].Value = P3.Substring(0, 1);
                            worksheet.Cells[3, 19].Value = P3.Substring(1, 1);
                            worksheet.Cells[3, 20].Value = DateTime.Now.ToString("yy").Substring(0, 1);
                            worksheet.Cells[3, 21].Value = DateTime.Now.ToString("yy").Substring(1, 1);
                            worksheet.Cells[3, 22].Value = DateTime.Now.ToString("MM").Substring(0, 1);
                            worksheet.Cells[3, 23].Value = DateTime.Now.ToString("MM").Substring(1, 1);
                            String LastNumber = "001";
                            worksheet.Cells[3, 24].Value = LastNumber.Substring(0, 1);
                            worksheet.Cells[3, 25].Value = LastNumber.Substring(1, 1);
                            worksheet.Cells[3, 26].Value = LastNumber.Substring(2);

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

                        worksheet.Cells[4, 2].Value = _Model;
                        worksheet.Cells[4, 3].Value = dtSending.Rows[0]["USE"];
                        // worksheet.Cells[4, 5].Value = Convert.ToDateTime(dtSending.Rows[0]["SENDINGDATE"]).ToString("dd-MMM-yyyy");


                        worksheet.Cells[9, 17].Value = dtSending.Rows[0]["REQUESTBY"].ToString();
                        worksheet.Cells[9, 19].Value = dtSending.Rows[0]["USERORDER"].ToString();

                        int i = 0;
                        int l = 0;
                        if (dtSending.Rows[0]["TYPE"].ToString() == "MODIFY" || dtSending.Rows[0]["TYPE"].ToString() == "MODIFYCOMPARE" || dtSending.Rows[0]["TYPE"].ToString() == "INHOUSE" || dtSending.Rows[0]["TYPE_SUB"].ToString() == "INHOUSE_MODIFY")
                        {
                            dtFormatSendingNew = DocSending.selectSendingPDEPNewFormat("T_STJIG_STOCK.REMARK_MODIFYJIG", OrderID);
                            if (dtFormatSendingNew.Rows.Count > 0)
                            {
                                for (i = 0; i < dtFormatSendingNew.Rows.Count; i++)
                                {
                                    worksheet.Cells[i + l + 8, 1].Value = i + l + 1;
                                    if (dtSending.Rows[0]["TYPE"].ToString() == "MODIFY" || dtSending.Rows[0]["TYPE"].ToString() == "MODIFYCOMPARE")
                                    {
                                        string jigname = dtSending.Rows[0]["JIG_NAME"].ToString();
                                        // xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " " + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + " ( " + dtSending.Rows[0]["JIG_CODE"].ToString() + " )";
                                        worksheet.Cells[i + l + 8, 2].Value = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + ""; //new request
                                    }
                                    else
                                    {
                                        worksheet.Cells[i + l + 8, 2].Value = dtSending.Rows[0]["JIG_NAME"] + "     " + dtSending.Rows[0]["JIG_CODE"];
                                    }

                                    worksheet.Cells[i + l + 8, 4].Value = dtSending.Rows[0]["PRNUMBER"];
                                    worksheet.Cells[i + l + 8, 5].Value = dtFormatSendingNew.Rows[i]["STOCK_ID"];
                                    worksheet.Cells[i + l + 8, 6].Value = dtFormatSendingNew.Rows[i]["REV_INSTOCK"];
                                    worksheet.Cells[i + l + 8, 7].Value = dtFormatSendingNew.Rows[i]["REV"];

                                    worksheet.Cells[i + l + 8, 10].Value = dtSending.Rows[0]["UPDRAWING"];
                                    worksheet.Cells[i + l + 8, 11].Value = "1";

                                    Double DesignCost = 0;
                                    if (dtSending.Rows[0]["DESIGN_COST"].ToString() != string.Empty)
                                    {
                                        DesignCost = Convert.ToDouble(dtSending.Rows[0]["DESIGN_COST"]) * 1000;
                                    }


                                    if (dtSending.Rows[0]["SUBLEDGER"].ToString() == "001000")
                                    {
                                        worksheet.Cells[i + l + 8, 8].Value = "";
                                        worksheet.Cells[i + l + 8, 9].Value = dtSending.Rows[0]["MODIFYFIX"];
                                    }
                                    else
                                    {


                                        if (Convert.ToDouble(ActualPrice) + Convert.ToDouble(DesignCost) < 20000)
                                        {
                                            worksheet.Cells[i + l + 8, 8].Value = "NONFIXED ASSET";
                                            worksheet.Cells[i + l + 8, 9].Value = "NONFIXED ASSET";
                                            DesignCost = 0;
                                        }
                                        else
                                        {
                                            worksheet.Cells[i + l + 8, 9].Value = dtSending.Rows[0]["MODIFYFIX"];
                                        }
                                    }
                                    worksheet.Cells[i + l + 8, 12].Value = Convert.ToDouble(ActualPrice);
                                    worksheet.Cells[i + l + 8, 13].Value = DesignCost;
                                    worksheet.Cells[i + l + 8, 14].Value = Convert.ToDouble(ActualPrice) + DesignCost;
                                    worksheet.Cells[i + l + 8, 15].Value = dtSending.Rows[0]["SUP_NAME_SUB"];

                                }
                            }
                            else
                            {
                                for (i = 0; i < Convert.ToInt32(dtSending.Rows[0]["QTY"]); i++)
                                {
                                    worksheet.Cells[i + l + 8, 1].Value = i + l + 1;

                                    if (dtSending.Rows[0]["TYPE"].ToString() == "MODIFY" || dtSending.Rows[0]["TYPE"].ToString() == "MODIFYCOMPARE")
                                    {
                                        string jigname = dtSending.Rows[0]["JIG_NAME"].ToString();
                                        //xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " " + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + " ( " + dtSending.Rows[0]["JIG_CODE"].ToString() + " )";
                                        worksheet.Cells[i + l + 8, 2].Value = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + ""; //new request
                                    }
                                    else
                                    {
                                        worksheet.Cells[i + l + 8, 2].Value = dtSending.Rows[0]["JIG_NAME"] + "     " + dtSending.Rows[0]["JIG_CODE"];
                                    }

                                    worksheet.Cells[i + l + 8, 4].Value = dtSending.Rows[0]["PRNUMBER"];
                                    //   xlWorkSheet.Cells[i + l + 8, 5] = dtSending.Rows[0]["STOCK_ID"];

                                    worksheet.Cells[i + l + 8, 10].Value = dtSending.Rows[0]["UPDRAWING"];
                                    worksheet.Cells[i + l + 8, 11].Value = "1";

                                    Double DesignCost = 0;
                                    if (dtSending.Rows[0]["DESIGN_COST"].ToString() != string.Empty)
                                    {
                                        DesignCost = Convert.ToDouble(dtSending.Rows[0]["DESIGN_COST"]) * 1000;
                                    }

                                    if (dtSending.Rows[0]["SUBLEDGER"].ToString() == "001000")
                                    {
                                        worksheet.Cells[i + l + 8, 8].Value = "";
                                        worksheet.Cells[i + l + 8, 9].Value = dtSending.Rows[0]["MODIFYFIX"];
                                    }
                                    else
                                    {

                                        if (Convert.ToDouble(ActualPrice) + Convert.ToDouble(DesignCost) < 20000)
                                        {
                                            worksheet.Cells[i + l + 8, 8].Value = "NONFIXED ASSET";
                                            worksheet.Cells[i + l + 8, 9].Value = "NONFIXED ASSET";
                                            DesignCost = 0;
                                        }
                                        else
                                        {
                                            worksheet.Cells[i + l + 8, 8].Value = dtSending.Rows[0]["MODIFYFIX"];
                                        }
                                    }
                                    worksheet.Cells[i + l + 8, 12].Value = Convert.ToDouble(ActualPrice);
                                    worksheet.Cells[i + l + 8, 13].Value = DesignCost;
                                    worksheet.Cells[i + l + 8, 14].Value = Convert.ToDouble(ActualPrice) + DesignCost;
                                    worksheet.Cells[i + l + 8, 15].Value = dtSending.Rows[0]["SUP_NAME_SUB"];

                                }
                            }

                        }
                        else
                        {
                            dtFormatSendingNew = DocSending.selectSendingPDEPNewFormat("T_STJIG_STOCK.ORDER_ID", OrderID);

                            if (dtFormatSendingNew.Rows.Count > 0)
                            {
                                for (i = 0; i < dtFormatSendingNew.Rows.Count; i++)
                                {
                                    worksheet.Cells[i + l + 8, 1].Value = i + l + 1;

                                    if (dtSending.Rows[0]["TYPE"].ToString() == "MODIFY" || dtSending.Rows[0]["TYPE"].ToString() == "MODIFYCOMPARE")
                                    {
                                        string jigname = dtSending.Rows[0]["JIG_NAME"].ToString();
                                        // xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " " + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + " ( " + dtSending.Rows[0]["JIG_CODE"].ToString() + " )";
                                        worksheet.Cells[i + l + 8, 2].Value = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + ""; //new request
                                    }
                                    else
                                    {
                                        worksheet.Cells[i + l + 8, 2].Value = dtSending.Rows[0]["JIG_NAME"] + "     " + dtSending.Rows[0]["JIG_CODE"];
                                    }

                                    worksheet.Cells[i + l + 8, 4].Value = dtSending.Rows[0]["PRNUMBER"];
                                    worksheet.Cells[i + l + 8, 5].Value = dtFormatSendingNew.Rows[i]["STOCK_ID"];
                                    // xlWorkSheet.Cells[i + l + 8, 6] = "'"+dtFormatSendingNew.Rows[i]["REV_INSTOCK"];
                                    worksheet.Cells[i + l + 8, 7].Value = dtFormatSendingNew.Rows[i]["REV"];


                                    worksheet.Cells[i + l + 8, 10].Value = dtSending.Rows[0]["UPDRAWING"];
                                    worksheet.Cells[i + l + 8, 11].Value = "1";

                                    Double DesignCost = 0;
                                    if (dtSending.Rows[0]["DESIGN_COST"].ToString() != string.Empty)
                                    {
                                        DesignCost = Convert.ToDouble(dtSending.Rows[0]["DESIGN_COST"]) * 1000;
                                    }

                                    // Skip date 26-03-25 print sending mistake
                                    //if (dtSending.Rows[0]["SUBLEDGER"].ToString() == "001000")
                                    //{
                                    //    worksheet.Cells[i + l + 8, 8].Value = "";
                                    //    worksheet.Cells[i + l + 8, 9].Value = dtSending.Rows[0]["MODIFYFIX"];
                                    //}
                                    //else
                                    //{
                                    if (Convert.ToDouble(ActualPrice) + Convert.ToDouble(DesignCost) < 20000)
                                    {
                                        worksheet.Cells[i + l + 8, 8].Value = "NONFIXED ASSET";
                                        worksheet.Cells[i + l + 8, 9].Value = "NONFIXED ASSET";
                                        DesignCost = 0;
                                    }
                                    else
                                    {
                                        // worksheet.Cells[i + l + 8, 8].Value = dtSending.Rows[0]["MODIFYFIX"];
                                    }
                                    //}
                                    worksheet.Cells[i + l + 8, 12].Value = Convert.ToDouble(ActualPrice);
                                    worksheet.Cells[i + l + 8, 13].Value = DesignCost;
                                    worksheet.Cells[i + l + 8, 14].Value = Convert.ToDouble(ActualPrice) + DesignCost;
                                    worksheet.Cells[i + l + 8, 15].Value = dtSending.Rows[0]["SUP_NAME_SUB"];

                                }
                            }
                            else
                            {
                                for (i = 0; i < Convert.ToInt32(dtSending.Rows[0]["QTY"]); i++)
                                {
                                    worksheet.Cells[i + l + 8, 1].Value = i + l + 1;

                                    if (dtSending.Rows[0]["TYPE"].ToString() == "MODIFY" || dtSending.Rows[0]["TYPE"].ToString() == "MODIFYCOMPARE")
                                    {
                                        string jigname = dtSending.Rows[0]["JIG_NAME"].ToString();
                                        //xlWorkSheet.Cells[i + l + 8, 2] = "Modify " + jigname.Trim() + " " + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + " ( " + dtSending.Rows[0]["JIG_CODE"].ToString() + " )";
                                        worksheet.Cells[i + l + 8, 2].Value = "Modify " + jigname.Trim() + " (" + dtSending.Rows[0]["PARTLIST_MODIFY"].ToString() + ") " + dtSending.Rows[0]["JIG_CODE"].ToString() + ""; //new request
                                    }
                                    else
                                    {
                                        worksheet.Cells[i + l + 8, 2].Value = dtSending.Rows[0]["JIG_NAME"] + "     " + dtSending.Rows[0]["JIG_CODE"];
                                    }

                                    worksheet.Cells[i + l + 8, 4].Value = dtSending.Rows[0]["PRNUMBER"];
                                    //   xlWorkSheet.Cells[i + l + 8, 5] = dtSending.Rows[0]["STOCK_ID"];

                                    worksheet.Cells[i + l + 8, 10].Value = dtSending.Rows[0]["UPDRAWING"];
                                    worksheet.Cells[i + l + 8, 11].Value = "1";

                                    Double DesignCost = 0;
                                    if (dtSending.Rows[0]["DESIGN_COST"].ToString() != string.Empty)
                                    {
                                        DesignCost = Convert.ToDouble(dtSending.Rows[0]["DESIGN_COST"]) * 1000;
                                    }
                                    //if (dtSending.Rows[0]["SUBLEDGER"].ToString() == "001000")
                                    //{
                                    //    worksheet.Cells[i + l + 8, 8].Value = "";
                                    //    worksheet.Cells[i + l + 8, 9].Value = dtSending.Rows[0]["MODIFYFIX"];
                                    //}
                                    //else
                                    //{
                                    if (Convert.ToDouble(ActualPrice) + Convert.ToDouble(DesignCost) < 20000)
                                    {
                                        worksheet.Cells[i + l + 8, 8].Value = "NONFIXED ASSET";
                                        worksheet.Cells[i + l + 8, 9].Value = "NONFIXED ASSET";
                                        DesignCost = 0;
                                    }
                                    else
                                    {
                                        //worksheet.Cells[i + l + 8, 8].Value = dtSending.Rows[0]["MODIFYFIX"];
                                    }
                                    //}
                                    worksheet.Cells[i + l + 8, 12].Value = Convert.ToDouble(ActualPrice);
                                    worksheet.Cells[i + l + 8, 13].Value = DesignCost;
                                    worksheet.Cells[i + l + 8, 14].Value = Convert.ToDouble(ActualPrice) + DesignCost;
                                    worksheet.Cells[i + l + 8, 15].Value = dtSending.Rows[0]["SUP_NAME_SUB"];

                                }
                            }
                        }


                        // บันทึกไฟล์ (จะเขียนทับไฟล์เดิม)
                        if (dtSending.Rows[0]["PRNUMBER"].ToString() != string.Empty)
                        {
                            package.SaveAs(temfileSendin + dtSending.Rows[0]["PRNUMBER"].ToString().Replace('/','_') + ".xlsx");
                        }
                        else
                        {
                            package.SaveAs(temfileSendin + dtSending.Rows[0]["ORDER_ID"] + ".xlsx");
                        }
                    }

                    return "True";

                }
                else
                {
                    ret = "ยังไม่ได้ลง Format Number Sending";
                }
                return ret;
            }
            catch (Exception ex)
            {
                return ex.Message;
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
                dtSending = DocSending.selectSendingPDEP("ORDER_ID", OrderID);
                if (dtSending.Rows.Count > 0)
                {
                    DocSending.LoadSending(OrderID);// Update status download sending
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