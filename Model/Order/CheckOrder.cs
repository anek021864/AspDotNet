using JIGCTRLONLINE_PHASE2_NEW.Model.Master.Order;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Order
{
    public class CheckOrder
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        BindData BindData = new BindData();

        public DataTable selectOrderID(String JigCode)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" select  order_id from v_stock where jig_code = '" + JigCode + "'  group by order_id order by order_id asc");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public bool CheckedOrderJig(String ORDERID,String Comment)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = "UPDATE T_STJIG_ORDERJIG SET  STATUS =:STATUS,CHECKORDERDATE=:CHECKORDERDATE,CHT =:CHT WHERE T_STJIG_ORDERJIG.ORDER_ID='" + ORDERID + "'";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "J4Checked";
                    com.Parameters.Add(":CHECKORDERDATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":CHT", OracleDbType.Varchar2).Value = Comment;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex)
            {
                return false;
            }
            finally { con.Close(); }

        }

        public bool CheckedOrderJigSpare(String ORDERID, String Comment)
        {

            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = "UPDATE T_STJIG_ORDERJIG_SPARE SET  STATUS =:STATUS,CHECKORDERDATE=:CHECKORDERDATE WHERE T_STJIG_ORDERJIG_SPARE.ORDER_ID='" + ORDERID + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "J4Checked";
                    com.Parameters.Add(":CHECKORDERDATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                  //  com.Parameters.Add(":CHT", OracleDbType.Varchar2).Value = Comment;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }

        }
        public string CheckedOrderInstrumentTool(List<string> listOrderId)
        {
            OracleTransaction tran = null;
            var checkCommit = true;
            var ret = "OK";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (string orderID in listOrderId)
            {
                try
                {
                    string strSQL = null;
                    strSQL = "UPDATE T_STJIG_ORDERJIG_SPARE SET STATUS =:STATUS,CHECKORDERDATE=:CHECKORDERDATE WHERE T_STJIG_ORDERJIG_SPARE.ORDER_ID='" + orderID + "'";
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "J4Checked";
                        com.Parameters.Add(":CHECKORDERDATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                        com.ExecuteNonQuery();
                    };
                }
                catch (Exception ex)
                {
                    checkCommit = false;
                    ret = ex.Message.ToString();
                }
            }
            if (checkCommit)
            {
                tran.Commit();
            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return ret;
        }
        public string MgrApproveOrderJig(String ORDERID, String ApproveBy)
        {

            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = "UPDATE T_STJIG_ORDERJIG SET STATUS =:STATUS,APPROVE2_DATE=:APPROVE2_DATE,APPROVE2=:APPROVE2  WHERE T_STJIG_ORDERJIG.ORDER_ID='" + ORDERID + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "MgrCheck";
                    com.Parameters.Add(":APPROVE2_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":APPROVE2", OracleDbType.Varchar2).Value = ApproveBy;
                   
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }

        }

        public string MgrApproveOrderJigSpare(String ORDERID, String ApproveBy)
        {

            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = "UPDATE T_STJIG_ORDERJIG_SPARE SET  STATUS =:STATUS,APPROVE2_DATE=:APPROVE2_DATE,APPROVE2=:APPROVE2 WHERE T_STJIG_ORDERJIG_SPARE.ORDER_ID='" + ORDERID + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "MgrCheck";
                    com.Parameters.Add(":APPROVE2_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":APPROVE2", OracleDbType.Varchar2).Value = ApproveBy;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }

        }

        public string MgrApproveOrderInstrumentTool(List<string> listOrderId)
        {
            OracleTransaction tran = null;
            var checkCommit = true;
            var ret = "OK";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (string orderID in listOrderId)
            {
                try
                {
                    string strSQL = null;
                    strSQL = "UPDATE T_STJIG_ORDERJIG_SPARE SET  STATUS =:STATUS,APPROVE2_DATE=:APPROVE2_DATE,APPROVE2=:APPROVE2 WHERE T_STJIG_ORDERJIG_SPARE.ORDER_ID='" + orderID + "'";
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "MgrCheck";
                        com.Parameters.Add(":APPROVE2_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                        com.Parameters.Add(":APPROVE2", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                        com.ExecuteNonQuery();
                    };
                }
                catch (Exception ex)
                {
                    checkCommit = false;
                    ret = ex.Message.ToString();
                }
            }
            if (checkCommit)
            {
                tran.Commit();
            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return ret;
        }





        public bool ApproveOrderJig(String ORDERID,String ApproveBy,String SendingStatus)
        {

            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = "UPDATE T_STJIG_ORDERJIG SET  STATUS =:STATUS,DATEAPPROVEORDER=:DATEAPPROVEORDER,APPROVEORDER=:APPROVEORDER,SENDING_DOCUMENT=:SENDING_DOCUMENT,DOC_DESIGN_FEE=:DOC_DESIGN_FEE WHERE T_STJIG_ORDERJIG.ORDER_ID='" + ORDERID + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "Approve";
                    com.Parameters.Add(":DATEAPPROVEORDER", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":APPROVEORDER", OracleDbType.Varchar2).Value = ApproveBy;
                    com.Parameters.Add(":SENDING_DOCUMENT", OracleDbType.Varchar2).Value = SendingStatus;
                    com.Parameters.Add(":DOC_DESIGN_FEE", OracleDbType.Varchar2).Value = "0";
                    
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally {
                con.Close(); }

        }

        public bool ApproveOrderJigSpare(String ORDERID, String ApproveBy)
        {

            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = "UPDATE T_STJIG_ORDERJIG_SPARE SET  STATUS =:STATUS,DATEAPPROVEORDER=:DATEAPPROVEORDER,APPROVEORDER=:APPROVEORDER,SENDING_DOCUMENT=:SENDING_DOCUMENT WHERE T_STJIG_ORDERJIG_SPARE.ORDER_ID='" + ORDERID + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "Approve";
                    com.Parameters.Add(":DATEAPPROVEORDER", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":APPROVEORDER", OracleDbType.Varchar2).Value = ApproveBy;
                    com.Parameters.Add(":SENDING_DOCUMENT", OracleDbType.Varchar2).Value = "0";
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }

        }
        public string ApproveOrderInstrumentTool(List<string> listOrderId)
        {
            OracleTransaction tran = null;
            var checkCommit = true;
            var ret = "OK";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (string orderID in listOrderId)
            {
                try
                {
                    string strSQL = null;
                    strSQL = "UPDATE T_STJIG_ORDERJIG_SPARE SET  STATUS =:STATUS,DATEAPPROVEORDER=:DATEAPPROVEORDER,APPROVEORDER=:APPROVEORDER,SENDING_DOCUMENT=:SENDING_DOCUMENT WHERE T_STJIG_ORDERJIG_SPARE.ORDER_ID='" + orderID + "'";

                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "Approve";
                        com.Parameters.Add(":DATEAPPROVEORDER", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                        com.Parameters.Add(":APPROVEORDER", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"]; ;
                        com.Parameters.Add(":SENDING_DOCUMENT", OracleDbType.Varchar2).Value = "0";
                        com.ExecuteNonQuery();
                    };
                }
                catch (Exception ex)
                {
                    checkCommit = false;
                    ret = ex.Message.ToString();
                }
            }
            if (checkCommit)
            {
                tran.Commit();
            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return ret;
        }

        public string RejectOrder(String ORDERID,String Comment,String Type)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            string strSQL1 = null;
            strSQL = "UPDATE T_STJIG_ORDERJIG SET  DATEAPPROVEORDER=:DATEAPPROVEORDER,APPROVEORDER=:APPROVEORDER,APPROVE2=:APPROVE2,APPROVE2_DATE=:APPROVE2_DATE,REV_ORDER=:REV_ORDER,CHECKORDERDATE =:CHECKORDERDATE,STATUS=:STATUS,SENDING_DOCUMENT=:SENDING_DOCUMENT WHERE T_STJIG_ORDERJIG.ORDER_ID='" + ORDERID + "'";
            strSQL1 = @"UPDATE T_STJIG_STOCK SET  MODIFYJIG =:MODIFYJIG,REMARK_MODIFYJIG=:REMARK_MODIFYJIG WHERE REMARK_MODIFYJIG = '" + ORDERID + "'";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":DATEAPPROVEORDER", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":APPROVEORDER", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":APPROVE2", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":APPROVE2_DATE", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":REV_ORDER", OracleDbType.Varchar2).Value = Comment;
                    com.Parameters.Add(":CHECKORDERDATE", OracleDbType.Varchar2).Value =string.Empty;
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "Rejected";
                    com.Parameters.Add(":SENDING_DOCUMENT", OracleDbType.Varchar2).Value = "";
                    com.ExecuteNonQuery();
                };
                if (Type == "MODIFY" || Type == "MODIFYCOMPARE" || Type == "INHOUSE" )
                {
                    using (OracleCommand com = new OracleCommand(strSQL1, con))
                    {

                        com.Parameters.Add(":MODIFYJIG", OracleDbType.Varchar2).Value = string.Empty;
                        com.Parameters.Add(":REMARK_MODIFYJIG", OracleDbType.Varchar2).Value = string.Empty;
                        com.ExecuteNonQuery();
                    };
                }
                Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
                DataTable dt = NewOrder.DetailOrder(ORDERID);
                if (Type == "TDM")
                {
                    if (dt.Rows.Count > 0)
                    {
                        if (dt.Rows[0]["TYPE_SUB"].ToString() == "INHOUSE_MODIFY")
                        {
                            using (OracleCommand com = new OracleCommand(strSQL1, con))
                            {

                                com.Parameters.Add(":MODIFYJIG", OracleDbType.Varchar2).Value = string.Empty;
                                com.Parameters.Add(":REMARK_MODIFYJIG", OracleDbType.Varchar2).Value = string.Empty;
                                com.ExecuteNonQuery();
                            };
                        }
                    }
                }
                tran.Commit();
                return "true";
            }
            catch (Exception ex)
            {
               return ex.Message.ToString();
            }
            finally { con.Close(); }
        }
        public string RejectOrderSpare(String ORDERID, String Comment)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = "UPDATE T_STJIG_ORDERJIG_SPARE SET  DATEAPPROVEORDER=:DATEAPPROVEORDER,APPROVEORDER=:APPROVEORDER,APPROVE2=:APPROVE2,APPROVE2_DATE=:APPROVE2_DATE,REV_ORDER=:REV_ORDER,CHECKORDERDATE =:CHECKORDERDATE,STATUS=:STATUS,SENDING_DOCUMENT=:SENDING_DOCUMENT WHERE T_STJIG_ORDERJIG_SPARE.ORDER_ID='" + ORDERID + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":DATEAPPROVEORDER", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":APPROVEORDER", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":APPROVE2", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":APPROVE2_DATE", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":REV_ORDER", OracleDbType.Varchar2).Value = Comment;
                    com.Parameters.Add(":CHECKORDERDATE", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "Rejected";
                    com.Parameters.Add(":SENDING_DOCUMENT", OracleDbType.Varchar2).Value = "";
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }
        }
    }
}