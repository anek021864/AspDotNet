using JIGCTRLONLINE_PHASE2_NEW.Model.Mail;
using Newtonsoft.Json;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Net.Mail;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Order
{
    public partial class ApproveOrder : System.Web.UI.Page
    {
        public static string _TDMMo;
        public static string _MODEL;
        public static string _ORDER_ID;
        public static string _RUN_NUMBER;
        protected void Page_Load(object sender, EventArgs e)
        {

        }


        [WebMethod]
        public static String AjaxGetDataForTDM(String OrderID)
        {
            Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
            var data = JsonConvert.SerializeObject(DocSending.selectApiTDMNew("ORDER_ID", OrderID), Formatting.Indented);

            return data;
        }
        [WebMethod]
        public static String AjaxGetDataWaitCheckOrder(String Empno,String JigCode)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.HelperCheckOrder(Empno,JigCode), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataWaitCheckOrderSpare(String Empno, String JigCode)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.HelperCheckOrderSpare(Empno, JigCode), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static Boolean AjaxSetOrder(String OrderID, String Qty, String JigCode, String RevInStock, String Type, String ApproveBy, String Subbarcode)
        {
            Boolean Ret = true;
            string runbarcode = null;
            string[] runnumber;
            String jigCode = JigCode.Replace("-", "");
            DataTable dtRunbarcode = new DataTable();
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock();
            dtRunbarcode = GetStock.AutoRunBarcode(JigCode);
            var ArrEmpNo = OrderID.Split('-');
            var empNo = ArrEmpNo[0].ToString().Trim();
            Model.Register.GetCheckRegister GetCheckRegister = new Model.Register.GetCheckRegister();
            var DataRegister = GetCheckRegister.CheckRepleteRegister(JigCode);

            // Consumable Tool ไม่ต้องมี Barcode และ Sending
            if (DataRegister.Rows[0]["INVEN_CATG"].ToString() == "4")
            {

                Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
                CheckOrder.ApproveOrderJig(OrderID, ApproveBy,"1");
                Ret = true;
            }
            else
            {
                if (Type == "0") //Order New and Rep
                {
                    #region new&replace
                    //int subBarcode = Convert.ToInt32(Subbarcode);
                    if (dtRunbarcode.Rows.Count > 0)
                    {
                        runbarcode = dtRunbarcode.Rows[dtRunbarcode.Rows.Count - 1]["jignumber"].ToString();
                        runnumber = runbarcode.Split('-');
                        OracleTransaction tran = null;
                        string strSQL = null;
                        strSQL = @"INSERT INTO t_stjig_stock (STOCK_ID,JIGNUMBER,ORDER_ID,REV_INSTOCK,DATEINSTOCK,STATUS_STOCK,STATUS_LABEL,LOCATION,RESP_BY) values (:STOCK_ID,:JIGNUMBER,:ORDER_ID,:REV_INSTOCK,:DATEINSTOCK,:STATUS_STOCK,:STATUS_LABEL,:LOCATION,:RESP_BY)";
                        var con = Model.CONNECTION.ConnectionDBoracle();
                        tran = con.BeginTransaction();
                        try
                        {

                            for (int i = 1; i <= Convert.ToInt32(Qty); i++)
                            {
                                //for (int j = 1; j <= subBarcode; j++)
                                //{

                                //   string BarcodeID = (jigCode + "-" + (Convert.ToInt32(runnumber[runnumber.Length - 1]) + i).ToString("D2") + "-" + j.ToString() + "/" + subBarcode.ToString());
                                string BarcodeID = (jigCode + "-" + (Convert.ToInt32(runnumber[runnumber.Length - 1]) + i).ToString("D2"));
                                using (OracleCommand com = new OracleCommand(strSQL, con))
                                {
                                    com.Parameters.Add(":STOCK_ID", OracleDbType.Varchar2).Value = BarcodeID;
                                    com.Parameters.Add(":JIGNUMBER", OracleDbType.Varchar2).Value = (Convert.ToInt32(runnumber[runnumber.Length - 1]) + i);
                                    com.Parameters.Add(":ORDER_ID", OracleDbType.Varchar2).Value = OrderID;
                                    com.Parameters.Add(":REV_INSTOCK", OracleDbType.Varchar2).Value = RevInStock;
                                    com.Parameters.Add(":DATEINSTOCK", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                                    com.Parameters.Add(":STATUS_STOCK", OracleDbType.Varchar2).Value = "Start";
                                    com.Parameters.Add(":STATUS_LABEL", OracleDbType.Varchar2).Value = "0";
                                    com.Parameters.Add(":LOCATION", OracleDbType.Varchar2).Value = "Using";
                                    com.Parameters.Add(":RESP_BY", OracleDbType.Varchar2).Value = empNo;

                                    com.ExecuteNonQuery();
                                };
                                // }
                            }
                            tran.Commit();
                        }
                        catch (Exception ex)
                        {
                            Ret = false;
                            tran.Rollback();
                        }
                        finally
                        {
                            con.Close();
                        }

                    }
                    else
                    {
                        OracleTransaction tran = null;
                        string strSQL = null;
                        //strSQL = @"INSERT INTO t_stjig_stock (STOCK_ID,JIGNUMBER,ORDER_ID,REV_INSTOCK,DATEINSTOCK,STATUS_STOCK,STATUS_LABEL) values (:STOCK_ID,:JIGNUMBER,:ORDER_ID,:REV_INSTOCK,:DATEINSTOCK,:STATUS_STOCK,:STATUS_LABEL)";
                        strSQL = @"INSERT INTO t_stjig_stock (STOCK_ID,JIGNUMBER,ORDER_ID,REV_INSTOCK,DATEINSTOCK,STATUS_STOCK,STATUS_LABEL,LOCATION,RESP_BY) values (:STOCK_ID,:JIGNUMBER,:ORDER_ID,:REV_INSTOCK,:DATEINSTOCK,:STATUS_STOCK,:STATUS_LABEL,:LOCATION,:RESP_BY)";
                        var con = Model.CONNECTION.ConnectionDBoracle();
                        tran = con.BeginTransaction();
                        try
                        {
                            for (int i = 1; i <= Convert.ToInt32(Qty); i++)
                            {
                                // for (int j = 1; j <= subBarcode; j++)
                                // {

                                //  string BarcodeID = (jigCode + "-" + i.ToString("D2") + "-" + j.ToString() + "/" + subBarcode.ToString());
                                string BarcodeID = (jigCode + "-" + i.ToString("D2"));
                                using (OracleCommand com = new OracleCommand(strSQL, con))
                                {
                                    com.Parameters.Add(":STOCK_ID", OracleDbType.Varchar2).Value = BarcodeID;
                                    com.Parameters.Add(":JIGNUMBER", OracleDbType.Varchar2).Value = i;
                                    com.Parameters.Add(":ORDER_ID", OracleDbType.Varchar2).Value = OrderID;
                                    com.Parameters.Add(":REV_INSTOCK", OracleDbType.Varchar2).Value = RevInStock;
                                    com.Parameters.Add(":DATEINSTOCK", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                                    com.Parameters.Add(":STATUS_STOCK", OracleDbType.Varchar2).Value = "Start";
                                    com.Parameters.Add(":STATUS_LABEL", OracleDbType.Varchar2).Value = "0";
                                    com.Parameters.Add(":LOCATION", OracleDbType.Varchar2).Value = "Using";
                                    com.Parameters.Add(":RESP_BY", OracleDbType.Varchar2).Value = empNo;

                                    com.ExecuteNonQuery();
                                };

                                // }
                            }
                            tran.Commit();
                        }
                        catch (Exception ex)
                        {
                            Ret = false;
                            tran.Rollback();
                        }
                        finally
                        {
                            con.Close();
                        }
                    }
                    #endregion
                }
                else if (Type == "1") // Order Modify
                {
                    #region Modify
                    DataTable dtOrderID = new DataTable();
                    Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
                    // dtOrderID = CheckOrder.selectOrderID(JigCode);
                    // if (dtOrderID.Rows.Count > 0)
                    // {
                    OracleTransaction tran = null;
                    var con = Model.CONNECTION.ConnectionDBoracle();
                    tran = con.BeginTransaction();
                    try
                    {
                        // for (int i = 0; i < dtOrderID.Rows.Count; i++)
                        // {
                        string strSQL = null;
                        strSQL = @"UPDATE T_STJIG_STOCK SET  STATUS_STOCK=:STATUS_STOCK,MODIFYJIG =:MODIFYJIG,STATUS_LABEL=:STATUS_LABEL,RESP_BY=:RESP_BY WHERE REMARK_MODIFYJIG = '" + OrderID + "'";
                        using (OracleCommand com = new OracleCommand(strSQL, con))
                        {
                            com.Parameters.Add(":STATUS_STOCK", OracleDbType.Varchar2).Value = "Start";
                            com.Parameters.Add(":MODIFYJIG", OracleDbType.Varchar2).Value = "Modify";
                            com.Parameters.Add(":STATUS_LABEL", OracleDbType.Varchar2).Value = "0";
                            com.Parameters.Add(":RESP_BY", OracleDbType.Varchar2).Value = empNo;

                            com.ExecuteNonQuery();
                        };

                        //}
                        tran.Commit();
                    }
                    catch (Exception ex)
                    {
                        Ret = false;
                        tran.Rollback();
                    }
                    finally
                    {
                        con.Close();
                    }
                    //}
                    //else
                    //{

                    //}
                    #endregion
                }
                //Order Checked
                if (Ret)
                {
                    Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
                    CheckOrder.ApproveOrderJig(OrderID, ApproveBy, "0");
                }

            }
            return Ret;
        }
        [WebMethod]
        public static Boolean AjaxSetOrderSpare(SetOrderSparePart SetOrderSparePart)
        {
            Boolean Ret = true; 
            String jigCode = SetOrderSparePart.JigCode.Replace("-", "");
            DataTable dtRunbarcode = new DataTable();
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock(); 
            if (Ret)
            {
                Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
                CheckOrder.ApproveOrderJigSpare(SetOrderSparePart.OrderID, SetOrderSparePart.ApproveBy);

            }

            return Ret;
        }


        #region Instrument Toool

        [WebMethod]
        public static String AjaxGetDataWaitCheckOrderInstrument(String Empno, String JigCode)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder(); 
            var data = JsonConvert.SerializeObject(NewOrder.WaitHelperCheckOrderInstrument(Empno, JigCode), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String HelperApproveOrderInstrument(List<string> listOrderId)
        {
            Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
            var data = CheckOrder.ApproveOrderInstrumentTool(listOrderId); 
            return data;
        }
        #endregion


        #region part request 
        private static string sendEmailPartRequest(String IssueNumber)
        {
            DataTable dt = new DataTable();
            Model.Member.GetMember GetMember = new Model.Member.GetMember();
            dt = GetMember.MemberJapan();
            try
            {
                Mail _MAILBODY = new Mail();
                MailMessage mail = new MailMessage();
                SmtpClient SmtpServer = new SmtpClient(_MAILBODY.Host_POP3_Server);
                //SmtpClient SmtpServer = new SmtpClient("10.129.15.201"); //OnServer
                SmtpServer.DeliveryMethod = SmtpDeliveryMethod.Network;
                String strMail = String.Empty;
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    try
                    {
                        strMail += dt.Rows[i]["EMAIL"].ToString();
                        if (i != dt.Rows.Count - 1)
                        {
                            strMail += ",";
                        }
                    }
                    catch (Exception ex)
                    {

                    }
                }
                mail.From = new MailAddress("IT_PROJECT_PDE@mail.canon");
                mail.To.Add(strMail);
                mail.Subject = "[Jig ID Control ] Please approve the parts request. ";
                mail.Body = _MAILBODY.Head;
                mail.Body += "\r\nPlease approve the parts request.";
                mail.Body += "\r\nIssue number :" + IssueNumber;
                Uri url = HttpContext.Current.Request.Url;
                string _url = url.Authority;
                mail.Body += "\r\nLink : " + "http://" + _url;
                mail.Body += _MAILBODY.Signature;
                SmtpServer.Send(mail);
                return "true";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }


        }
        [WebMethod]
        public static String AjaxGetWaitCheckCoverDataPartRequest(String _Status, String CheckBy)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            var data = JsonConvert.SerializeObject(PartRequest.GetWaitCheckCoverPartRequest(_Status, CheckBy), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataPartRequestCover(String IssueNumber)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            var data = JsonConvert.SerializeObject(PartRequest.GetCoverPartRequest(IssueNumber), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataListPartRequest(String IssueNumber)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            var data = JsonConvert.SerializeObject(PartRequest.GetRequestPartList(IssueNumber), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxApprvedPartRequestCover(Model.Order.PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            var data = PartRequest.Approved2PartRequest(PropertyCoverPartRequest);
           // sendEmailPartRequest(PropertyCoverPartRequest.ISSUE_NUMBER);
            return data;
        }

        [WebMethod]
        public static String AjaxRejectedPartRequestCover(Model.Order.PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            DataTable dt = PartRequest.GetCoverPartRequest(PropertyCoverPartRequest.ISSUE_NUMBER);
            String[] Mounth = dt.Rows[0]["NEED_DATE"].ToString().Split('-');
            ConvertAmount ConvertAmount = new ConvertAmount();
            if (dt.Rows[0]["SUBLEDGER"].ToString() == "001000")
            {
                //SetOrder.DeleteBudgetActual(dt.Rows[0]["BUDGET"].ToString(), dt.Rows[0]["MODEL"].ToString(), Mounth[1], ConvertAmount.ConAmount(dt.Rows[0]["CURRENCY"].ToString(), Convert.ToDouble(dt.Rows[0]["AMOUNT"].ToString())).ToString());
            }
            else
            {
                SetOrder.DeleteBudgetActualEP(dt.Rows[0]["SUBLEDGER"].ToString(), dt.Rows[0]["PAY_WC"].ToString(), Mounth[1], ConvertAmount.ConAmount("THB", Convert.ToDouble(dt.Rows[0]["AMOUNT"].ToString())/1000).ToString(), Mounth[0]);

            }


            var data = PartRequest.RejectByApprove2(PropertyCoverPartRequest);
            return data;
        }

        #endregion
    }

}