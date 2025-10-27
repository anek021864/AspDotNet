using JIGCTRLONLINE_PHASE2_NEW.Model.ExcelExport;
using JIGCTRLONLINE_PHASE2_NEW.Model.Mail;
using JIGCTRLONLINE_PHASE2_NEW.Model.Master.Order;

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
    public partial class CheckOrder : System.Web.UI.Page
    {

        public static DataTable dtExport;
        public static DataTable dtExportSparePart;
        #region 
        protected void Page_Load(object sender, EventArgs e)
        {
            //sendEmail("","","","","");


        }
        [WebMethod]
        public static String AjaxGetDataWaitCheckOrder(String Empno, String JigCode)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            dtExport = NewOrder.CheckOrder(Empno, JigCode);
            var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataWaitCheckOrderSpare(String Empno, String JigCode)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            dtExportSparePart = NewOrder.CheckOrderSpare(Empno, JigCode);
            var data = JsonConvert.SerializeObject(dtExportSparePart, Formatting.Indented);
            return data;
        }
       


        [WebMethod]
        public static String AjaxGetDetailOrder(String OrderID)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.DetailOrder(OrderID), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDetailOrderSpare(String OrderID)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.DetailOrderSpare(OrderID), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static Boolean AjaxSetOrder1(String OrderID, String Qty, String JigCode, String RevInStock, String Type,String Comment)
        {
            Boolean Ret = true;
            string runbarcode = null;
            string[] runnumber;
            String jigCode = JigCode.Replace("-", "");
            DataTable dtRunbarcode = new DataTable();
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock();
            dtRunbarcode = GetStock.AutoRunBarcode(JigCode);

            if (Type == "0")
            {
                #region new&replace
                if (dtRunbarcode.Rows.Count > 0)
                {
                    runbarcode = dtRunbarcode.Rows[dtRunbarcode.Rows.Count - 1]["jignumber"].ToString();
                    runnumber = runbarcode.Split('-');
                    OracleTransaction tran = null;
                    string strSQL = null;
                    strSQL = @"INSERT INTO t_stjig_stock (STOCK_ID,JIGNUMBER,ORDER_ID,REV_INSTOCK,DATEINSTOCK,STATUS_STOCK,STATUS_LABEL) values (:STOCK_ID,:JIGNUMBER,:ORDER_ID,:REV_INSTOCK,:DATEINSTOCK,:STATUS_STOCK,:STATUS_LABEL)";
                    var con = Model.CONNECTION.ConnectionDBoracle();
                    tran = con.BeginTransaction();
                    try
                    {
                        for (int i = 1; i <= Convert.ToInt32(Qty); i++)
                        {
                            using (OracleCommand com = new OracleCommand(strSQL, con))
                            {
                                com.Parameters.Add(":STOCK_ID", OracleDbType.Varchar2, 255).Value = (jigCode + "-" + (Convert.ToInt32(runnumber[runnumber.Length - 1]) + i).ToString("D2"));
                                com.Parameters.Add(":JIGNUMBER", OracleDbType.Varchar2, 255).Value = (Convert.ToInt32(runnumber[runnumber.Length - 1]) + i);
                                com.Parameters.Add(":ORDER_ID", OracleDbType.Varchar2, 255).Value = OrderID;
                                com.Parameters.Add(":REV_INSTOCK", OracleDbType.Varchar2, 255).Value = RevInStock;
                                com.Parameters.Add(":DATEINSTOCK", OracleDbType.Varchar2, 255).Value = DateTime.Now.ToString("yyyy-MM-dd");
                                com.Parameters.Add(":STATUS_STOCK", OracleDbType.Varchar2, 255).Value = "Start";
                                com.Parameters.Add(":STATUS_LABEL", OracleDbType.Varchar2, 255).Value = "0";
                                com.ExecuteNonQuery();
                            };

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
                    strSQL = @"INSERT INTO t_stjig_stock (STOCK_ID,JIGNUMBER,ORDER_ID,REV_INSTOCK,DATEINSTOCK,STATUS_STOCK,STATUS_LABEL) values (:STOCK_ID,:JIGNUMBER,:ORDER_ID,:REV_INSTOCK,:DATEINSTOCK,:STATUS_STOCK,:STATUS_LABEL)";
                    var con = Model.CONNECTION.ConnectionDBoracle();
                    tran = con.BeginTransaction();
                    try
                    {
                        for (int i = 1; i <= Convert.ToInt32(Qty); i++)
                        {
                            using (OracleCommand com = new OracleCommand(strSQL, con))
                            {
                                com.Parameters.Add(":STOCK_ID", OracleDbType.Varchar2, 255).Value = (jigCode + "-" + i.ToString("D2"));
                                com.Parameters.Add(":JIGNUMBER", OracleDbType.Varchar2, 255).Value = i;
                                com.Parameters.Add(":ORDER_ID", OracleDbType.Varchar2, 255).Value = OrderID;
                                com.Parameters.Add(":REV_INSTOCK", OracleDbType.Varchar2, 255).Value = RevInStock;
                                com.Parameters.Add(":DATEINSTOCK", OracleDbType.Varchar2, 255).Value = DateTime.Now.ToString("yyyy-MM-dd");
                                com.Parameters.Add(":STATUS_STOCK", OracleDbType.Varchar2, 255).Value = "Start";
                                com.Parameters.Add(":STATUS_LABEL", OracleDbType.Varchar2, 255).Value = "0";
                                com.ExecuteNonQuery();
                            };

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
            else if (Type == "1")
            {
                #region Modify
                DataTable dtOrderID = new DataTable();
                Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
                dtOrderID = CheckOrder.selectOrderID(JigCode);
                if (dtOrderID.Rows.Count > 0)
                {
                    OracleTransaction tran = null;

                    var con = Model.CONNECTION.ConnectionDBoracle();
                    tran = con.BeginTransaction();
                    try
                    {
                        for (int i = 0; i < dtOrderID.Rows.Count; i++)
                        {
                            string strSQL = null;
                            strSQL = @"UPDATE T_STJIG_STOCK SET  MODIFYJIG =:MODIFYJIG WHERE ORDER_ID = '" + dtOrderID.Rows[i]["order_id"] + "'";
                            using (OracleCommand com = new OracleCommand(strSQL, con))
                            {
                                com.Parameters.Add(":MODIFYJIG", OracleDbType.Varchar2, 255).Value = "Modify";
                                com.ExecuteNonQuery();
                            };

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

                }
                #endregion
            }

            //Order Checked
            if (Ret)
            {
                Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
                // CheckOrder.CheckedOrderJig(OrderID,);

            }

            return Ret;
        }


        [WebMethod]
        public static Boolean AjaxSetOrder(Entitry.NewOrder order)
        {
            Boolean Ret = true;

            if (Ret)
            {

                if (order.TYPE == "2")
                {

                    Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
                    CheckOrder.CheckedOrderJig(order.ORDER_ID, order.COMMENT);
                    CheckOrder.ApproveOrderJig(order.ORDER_ID, order.SENDINGCHECK, "0");
                    #region Inhouse
                    //DataTable dtOrderID = new DataTable(); 
                    //dtOrderID = CheckOrder.selectOrderID(JigCode);
                    //if (dtOrderID.Rows.Count > 0)
                    //{
                    OracleTransaction tran = null;

                    var con = Model.CONNECTION.ConnectionDBoracle();
                    tran = con.BeginTransaction();
                    try
                    {
                        //for (int i = 0; i < dtOrderID.Rows.Count; i++)
                        //{
                        string strSQL = null;
                        // strSQL = @"UPDATE T_STJIG_STOCK SET  MODIFYJIG =:MODIFYJIG WHERE ORDER_ID = '" + dtOrderID.Rows[i]["order_id"] + "'";
                        strSQL = @"UPDATE T_STJIG_STOCK SET  STATUS_STOCK=:STATUS_STOCK,MODIFYJIG =:MODIFYJIG,STATUS_LABEL=:STATUS_LABEL WHERE REMARK_MODIFYJIG = '" + order.ORDER_ID + "'";
                        using (OracleCommand com = new OracleCommand(strSQL, con))
                        {
                            com.Parameters.Add(":STATUS_STOCK", OracleDbType.Varchar2).Value = "Start";
                            com.Parameters.Add(":MODIFYJIG", OracleDbType.Varchar2).Value = "Modify";
                            com.Parameters.Add(":STATUS_LABEL", OracleDbType.Varchar2).Value = "0";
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
                else
                {

                    Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
                    CheckOrder.CheckedOrderJig(order.ORDER_ID, order.COMMENT);
                    sendEmail(order.ORDER_ID, order.QTY, order.CENTER_ID, order.JIG_NAME, order.REQUESTBY);
                }
            }

            return Ret;
        }
        [WebMethod]
        public static Boolean AjaxSetOrder__(String OrderID, String Qty, String JigCode, String JigName, String RevInStock, String Type, String OrderBy, String Comment, String ApproveBy)
        {
            Boolean Ret = true;

            if (Ret)
            {

                if (Type == "2")
                {

                    Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
                    CheckOrder.CheckedOrderJig(OrderID, Comment);
                    CheckOrder.ApproveOrderJig(OrderID, ApproveBy,"0");
                    #region Inhouse
                    //DataTable dtOrderID = new DataTable(); 
                    //dtOrderID = CheckOrder.selectOrderID(JigCode);
                    //if (dtOrderID.Rows.Count > 0)
                    //{
                    OracleTransaction tran = null;

                    var con = Model.CONNECTION.ConnectionDBoracle();
                    tran = con.BeginTransaction();
                    try
                    {
                        //for (int i = 0; i < dtOrderID.Rows.Count; i++)
                        //{
                        string strSQL = null;
                        // strSQL = @"UPDATE T_STJIG_STOCK SET  MODIFYJIG =:MODIFYJIG WHERE ORDER_ID = '" + dtOrderID.Rows[i]["order_id"] + "'";
                        strSQL = @"UPDATE T_STJIG_STOCK SET  STATUS_STOCK=:STATUS_STOCK,MODIFYJIG =:MODIFYJIG,STATUS_LABEL=:STATUS_LABEL WHERE REMARK_MODIFYJIG = '" + OrderID + "'";
                        using (OracleCommand com = new OracleCommand(strSQL, con))
                        {
                            com.Parameters.Add(":STATUS_STOCK", OracleDbType.Varchar2).Value = "Start";
                            com.Parameters.Add(":MODIFYJIG", OracleDbType.Varchar2).Value = "Modify";
                            com.Parameters.Add(":STATUS_LABEL", OracleDbType.Varchar2).Value = "0";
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
                else
                {

                    Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
                    CheckOrder.CheckedOrderJig(OrderID, Comment);
                    sendEmail(OrderID, Qty, JigCode, JigName, OrderBy);
                }
            }

            return Ret;
        }
        [WebMethod]
        public static Boolean AjaxSetOrderSpare(SetOrderSparePart SetOrderSparePart)
        {
            Boolean Ret = true;

            //Order Checked
            if (Ret)
            {
                Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
                CheckOrder.CheckedOrderJigSpare(SetOrderSparePart.OrderID, SetOrderSparePart.Comment);
                sendEmail(SetOrderSparePart.OrderID, SetOrderSparePart.Qty, SetOrderSparePart.JigCode, SetOrderSparePart.JigName, SetOrderSparePart.OrderBy);
            }

            return Ret;
        }
        [WebMethod]
        public static String AjaxGetRejectOrder(String OrderID, String Comment)
        {
            Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            DataTable dt = NewOrder.DetailOrder(OrderID);
            String[] Mounth = dt.Rows[0]["DELDATE"].ToString().Split('-');
            ConvertAmount ConvertAmount = new ConvertAmount();
            if (dt.Rows[0]["SUBLEDGER"].ToString() == "001000")
            {
                SetOrder.DeleteBudgetActual(dt.Rows[0]["BUDGET"].ToString(), dt.Rows[0]["MODEL"].ToString(), Mounth[1], ConvertAmount.ConAmount(dt.Rows[0]["CURRENCY"].ToString(), Convert.ToDouble(dt.Rows[0]["AMOUNT"].ToString())).ToString());
            }
            else
            {
                SetOrder.DeleteBudgetActualEP(dt.Rows[0]["SUBLEDGER"].ToString(), dt.Rows[0]["PAY"].ToString(), Mounth[1], ConvertAmount.ConAmount(dt.Rows[0]["CURRENCY"].ToString(), Convert.ToDouble(dt.Rows[0]["AMOUNT"].ToString())).ToString(), Mounth[0]);

            }

            var data = CheckOrder.RejectOrder(OrderID, Comment, dt.Rows[0]["TYPE"].ToString());

            //if (data == "ture")
            //{
            //    OracleTransaction tran = null;

            //    var con = Model.CONNECTION.ConnectionDBoracle();
            //    tran = con.BeginTransaction();
            //    try
            //    {
            //        string strSQL = null;
            //        strSQL = @"UPDATE T_STJIG_STOCK SET  MODIFYJIG =:MODIFYJIG,REMARK_MODIFYJIG=:REMARK_MODIFYJIG WHERE ORDER_ID = '" + OrderID + "'";
            //        using (OracleCommand com = new OracleCommand(strSQL, con))
            //        {
            //            com.Parameters.Add(":MODIFYJIG", OracleDbType.Varchar2).Value = string.Empty;
            //            com.Parameters.Add(":REMARK_MODIFYJIG", OracleDbType.Varchar2).Value = string.Empty;
            //            com.ExecuteNonQuery();
            //        };
            //        tran.Commit();
            //    }
            //    catch (Exception ex)
            //    {

            //        tran.Rollback();
            //    }
            //    finally
            //    {
            //        con.Close();
            //    }
            //}
            return data;
        }
        [WebMethod]
        public static String AjaxGetRejectOrderNewDesign(String OrderID, String Comment)
        {
            Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            DataTable dt = NewOrder.DetailOrder(OrderID);
            String[] Mounth = dt.Rows[0]["DELDATE"].ToString().Split('-');
            ConvertAmount ConvertAmount = new ConvertAmount();
            // Double CostDesign = Convert.ToDouble( dt.Rows[0]["DESIGN_COST"].ToString());
            Double CostMarking = ConvertAmount.ConAmount(dt.Rows[0]["CURRENCY"].ToString(), Convert.ToDouble(dt.Rows[0]["AMOUNT"]));
            Double CostOrder = CostMarking;

            if (dt.Rows[0]["SUBLEDGER"].ToString() == "001000")
            {
                SetOrder.DeleteBudgetActual(dt.Rows[0]["BUDGET"].ToString(), dt.Rows[0]["MODEL"].ToString(), Mounth[1], CostOrder.ToString());
            }
            else
            {
                SetOrder.DeleteBudgetActualEP(dt.Rows[0]["SUBLEDGER"].ToString(), dt.Rows[0]["PAY"].ToString(), Mounth[1], CostOrder.ToString(), Mounth[0]);

            }

            var data = CheckOrder.RejectOrder(OrderID, Comment, dt.Rows[0]["TYPE"].ToString());
            return data;
        }
        [WebMethod]
        public static String AjaxGetRejectOrderSpare(String OrderID, String Comment)
        {
            Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            DataTable dt = NewOrder.DetailOrderSpare(OrderID);
            String[] Mounth = dt.Rows[0]["DELDATE"].ToString().Split('-');
            ConvertAmount ConvertAmount = new ConvertAmount();
            if (dt.Rows[0]["SUBLEDGER"].ToString() == "001000")
            {
                SetOrder.DeleteBudgetActual(dt.Rows[0]["BUDGET"].ToString(), dt.Rows[0]["MODEL"].ToString(), Mounth[1], ConvertAmount.ConAmount(dt.Rows[0]["CURRENCY"].ToString(), Convert.ToDouble(dt.Rows[0]["AMOUNT"].ToString())).ToString());
            }
            else
            {
                SetOrder.DeleteBudgetActualEP(dt.Rows[0]["SUBLEDGER"].ToString(), dt.Rows[0]["PAY"].ToString(), Mounth[1], ConvertAmount.ConAmount(dt.Rows[0]["CURRENCY"].ToString(), Convert.ToDouble(dt.Rows[0]["AMOUNT"].ToString())).ToString(), Mounth[0]);

            }

            var data = CheckOrder.RejectOrderSpare(OrderID, Comment);
            return data.ToString();
        }

        [WebMethod]
        public static String RejectOrderInstrument(List<Entitry.OrderSparePart> OrderSparePart)
        {
            Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var ret = "OK";
            foreach (var value in OrderSparePart)
            {
                var dt = NewOrder.DetailOrderSpare(value.ORDER_ID);
                String[] Mounth = dt.Rows[0]["DELDATE"].ToString().Split('-');
                ConvertAmount ConvertAmount = new ConvertAmount();
                if (dt.Rows[0]["SUBLEDGER"].ToString() == "001000")
                {
                    SetOrder.DeleteBudgetActual(dt.Rows[0]["BUDGET"].ToString(), dt.Rows[0]["MODEL"].ToString(), Mounth[1], ConvertAmount.ConAmount(dt.Rows[0]["CURRENCY"].ToString(), Convert.ToDouble(dt.Rows[0]["AMOUNT"].ToString())).ToString());
                }
                else
                {
                    SetOrder.DeleteBudgetActualEP(dt.Rows[0]["SUBLEDGER"].ToString(), dt.Rows[0]["PAY"].ToString(), Mounth[1], ConvertAmount.ConAmount(dt.Rows[0]["CURRENCY"].ToString(), Convert.ToDouble(dt.Rows[0]["AMOUNT"].ToString())).ToString(), Mounth[0]);

                }

                ret = CheckOrder.RejectOrderSpare(value.ORDER_ID, value.COMMENT);
            }

           
            return ret;
        }




        private static string sendEmail(string OrderID, string Qty, string JigCode, String JigName, String OrderBy)
        {
            DataTable dt = new DataTable();
            Model.Member.GetMember GetMember = new Model.Member.GetMember();
            dt = GetMember.MemberManager();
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
                mail.Subject = "Request Order Jig/Tool";
                mail.Body = _MAILBODY.Head;
                mail.Body += " Order ID :" + OrderID;
                mail.Body += "\n Qty :" + Qty;
                mail.Body += "\n JigCode :" + JigCode + " JigName :" + JigName;
                mail.Body += "\n Order By :" + OrderBy;
                Uri url = HttpContext.Current.Request.Url;
                string _url = url.Authority;
                mail.Body += "\nLink : " + "http://" + _url;

                mail.Body += _MAILBODY.Signature;
                SmtpServer.Send(mail);
                return "True";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }


        }

        #endregion




        #region Instrument tool
        [WebMethod]
        public static String AjaxGetDataWaitCheckOrderInstrument(String Empno, String JigCode)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            dtExportSparePart = NewOrder.WaitCheckOrderInstrument(Empno, JigCode);
            var data = JsonConvert.SerializeObject(dtExportSparePart, Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDetailOrderInstrument(String OrderID)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.DetailOrderInstrument(OrderID), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static string CheckOrderInstrumentTool(List<string> listOrderId)
        {
            Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var detailOrder = NewOrder.DetailOrderInstrument(listOrderId[0]);
            var data = CheckOrder.CheckedOrderInstrumentTool(listOrderId); 

            sendEmail(
                detailOrder.Rows[0]["ORDER_ID"].ToString(),
                detailOrder.Rows[0]["QTY"].ToString(), 
                detailOrder.Rows[0]["JIGCODE"].ToString(),
                detailOrder.Rows[0]["JIGNAME"].ToString(),
                detailOrder.Rows[0]["FIRST_NAME"].ToString());


            return data;
        }

        #endregion

        #region part request 
        private static string sendEmailPartRequest(String IssueNumber)
        {
            DataTable dt = new DataTable();
            Model.Member.GetMember GetMember = new Model.Member.GetMember();
            dt = GetMember.MemberManager();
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
        public static String AjaxCheckedPartRequestCover(Model.Order.PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            var data = PartRequest.CheckedPartRequest(PropertyCoverPartRequest);
            sendEmailPartRequest(PropertyCoverPartRequest.ISSUE_NUMBER);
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
                SetOrder.DeleteBudgetActualEP(dt.Rows[0]["SUBLEDGER"].ToString(), dt.Rows[0]["PAY_WC"].ToString(), Mounth[1], ConvertAmount.ConAmount("THB", Convert.ToDouble(dt.Rows[0]["AMOUNT"].ToString()) / 1000).ToString(), Mounth[0]);

            }


            var data = PartRequest.RejectByJ3(PropertyCoverPartRequest);

            return data;
        }

        #endregion




        protected void btnExport_Click(object sender, EventArgs e)
        {
            GridViewNew.DataSource = dtExport;
            GridViewNew.DataBind();
            Excel.Export("DataOrder.xls", GridViewNew);
        }

        protected void btnExportSpare_Click(object sender, EventArgs e)
        {
            GridViewSparePart.DataSource = dtExportSparePart;
            GridViewSparePart.DataBind();
            Excel.Export("DataOrder.xls", GridViewSparePart);
        }
    }
    public class SetOrderSparePart
    {
        public string OrderID { get; set; }
        public string Qty { get; set; }
        public string JigCode { get; set; }
        public string JigName { get; set; }
        public string RevInStock { get; set; }
        public string Type { get; set; }
        public string OrderBy { get; set; }
        public string Comment { get; set; }
        public string ApproveBy { get; set; }
    }
}