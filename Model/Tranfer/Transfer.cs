using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Net.Mail;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Tranfer
{
    public class Transfer
    {

        private StringBuilder sb = new StringBuilder();
        Model.BindData BindData = new BindData();
        DataTable dt = new DataTable();


        public DataTable GetDataStock(String StockID)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT * FROM t_stjig_stock left join v_join on t_stjig_stock.order_id = v_join.order_id left join t_stjig_member on t_stjig_stock.USERRECEIVE = t_stjig_member.empno");
            sb.Append(" left join v306_pde on t_stjig_stock.WC_INSTOCK = v306_pde.wc_code and t_stjig_stock.DEP_INSTOCK=v306_pde.dept_code ");
            sb.Append(" where t_stjig_stock.stock_id = '" + StockID + "'  and t_stjig_stock.DEP_INSTOCK = '" + HttpContext.Current.Session["DEP"] + "' ");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetDetailTransfer(String stockID,String times)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT v2.DEPT_ABB_NAME AS FROM_NAME_DEPT,v2.WC_ABB_NAME AS FROM_NAME_WC,v1.DEPT_ABB_NAME AS TO_NAME_DEPT,v1.WC_ABB_NAME AS TO_NAME_WC,T_STJIG_TRANSFER.TIMES,T_STJIG_TRANSFER.STATUS_TRANSFER,T_STJIG_TRANSFER.FROM_WC,T_STJIG_TRANSFER.FROM_DEPT,T_STJIG_TRANSFER.TO_WC,T_STJIG_TRANSFER.TO_DEPT,");
            sb.Append(" T_STJIG_TRANSFER.REASON,T_STJIG_TRANSFER.REASON_CANCEL,");
            sb.Append(" V_STOCK.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,V_STOCK.IMAGE,");
            sb.Append(" T_STJIG_STATUS_TRANSFER.STATUS_TRANSFER_NAME,");
            sb.Append(" T1.FIRST_NAME AS FROM_REQUEST_BY,T_STJIG_TRANSFER.FROM_REQUEST_DATE,");
            sb.Append(" T2.FIRST_NAME AS FROM_CHECK_BY,T_STJIG_TRANSFER.FROM_CHECK_DATE,");
            sb.Append(" T3.FIRST_NAME AS FROM_APPROVE_BY,T_STJIG_TRANSFER.FROM_APPROVE_DATE,");
            sb.Append(" T4.FIRST_NAME AS TO_CHECK_BY,T_STJIG_TRANSFER.TO_CHECK_DATE,");
            sb.Append(" T5.FIRST_NAME AS TO_APPROVE_BY,T_STJIG_TRANSFER.TO_APPROVE_DATE,");
            sb.Append(" T6.FIRST_NAME AS TO_RECEIVE_BY,T_STJIG_TRANSFER.TO_RECEIVE_DATE");
            sb.Append(" FROM  T_STJIG_TRANSFER");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T1 ON T_STJIG_TRANSFER.FROM_REQUEST_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T2 ON T_STJIG_TRANSFER.FROM_CHECK_BY = T2.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T3 ON T_STJIG_TRANSFER.FROM_APPROVE_BY = T3.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T4 ON T_STJIG_TRANSFER.TO_CHECK_BY = T4.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T5 ON T_STJIG_TRANSFER.TO_APPROVE_BY = T5.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T6 ON T_STJIG_TRANSFER.TO_RECEIVE_BY = T6.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_TRANSFER ON T_STJIG_TRANSFER.STATUS_TRANSFER = T_STJIG_STATUS_TRANSFER.STATUS_TRANSFER");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_TRANSFER.STOCK_ID = V_STOCK.STOCK_ID");
            sb.Append(" left join v306_pde v1  on t_stjig_transfer.to_wc = v1.wc_code and t_stjig_transfer.to_dept = v1.dept_code");
            sb.Append(" left join v306_pde v2  on t_stjig_transfer.from_wc = v2.wc_code and t_stjig_transfer.from_dept = v2.dept_code");
            sb.Append(" WHERE T_STJIG_TRANSFER.STOCK_ID = '" + stockID + "' AND T_STJIG_TRANSFER.TIMES = '" + times + "'");
            sb.Append(" ORDER BY  TO_NUMBER(T_STJIG_TRANSFER.TIMES, '9G999D99') DESC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetDataHistoryTransfer(String stockID)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT T_STJIG_TRANSFER.STATUS_TRANSFER,T_STJIG_TRANSFER.FROM_WC,T_STJIG_TRANSFER.FROM_DEPT,T_STJIG_TRANSFER.TO_WC,T_STJIG_TRANSFER.TO_DEPT,");
            sb.Append(" T_STJIG_TRANSFER.REASON,T_STJIG_TRANSFER.REASON_CANCEL,");
            sb.Append(" V_STOCK.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,V_STOCK.IMAGE,");
            sb.Append(" T_STJIG_STATUS_TRANSFER.STATUS_TRANSFER_NAME,");
            sb.Append(" T1.FIRST_NAME AS FROM_REQUEST_BY,T_STJIG_TRANSFER.FROM_REQUEST_DATE,");
            sb.Append(" T2.FIRST_NAME AS FROM_CHECK_BY,T_STJIG_TRANSFER.FROM_CHECK_DATE,");
            sb.Append(" T3.FIRST_NAME AS FROM_APPROVE_BY,T_STJIG_TRANSFER.FROM_APPROVE_DATE,");
            sb.Append(" T4.FIRST_NAME AS TO_CHECK_BY,T_STJIG_TRANSFER.TO_CHECK_DATE,");
            sb.Append(" T5.FIRST_NAME AS TO_APPROVE_BY,T_STJIG_TRANSFER.FROM_APPROVE_DATE,");
            sb.Append(" T6.FIRST_NAME AS TO_RECEIVE_BY,T_STJIG_TRANSFER.TO_RECEIVE_DATE,T_STJIG_TRANSFER.TIMES");
            sb.Append(" FROM  T_STJIG_TRANSFER");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T1 ON T_STJIG_TRANSFER.FROM_REQUEST_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T2 ON T_STJIG_TRANSFER.FROM_CHECK_BY = T2.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T3 ON T_STJIG_TRANSFER.FROM_APPROVE_BY = T3.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T4 ON T_STJIG_TRANSFER.TO_CHECK_BY = T4.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T5 ON T_STJIG_TRANSFER.TO_APPROVE_BY = T5.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T6 ON T_STJIG_TRANSFER.TO_RECEIVE_BY = T6.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_TRANSFER ON T_STJIG_TRANSFER.STATUS_TRANSFER = T_STJIG_STATUS_TRANSFER.STATUS_TRANSFER");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_TRANSFER.STOCK_ID = V_STOCK.STOCK_ID");
            sb.Append(" WHERE T_STJIG_TRANSFER.STOCK_ID = '"+stockID+ "' AND V_STOCK.DEP_INSTOCK = '"+ HttpContext.Current.Session["DEP"] + "'");
            sb.Append(" ORDER BY  TO_NUMBER(T_STJIG_TRANSFER.TIMES, '9G999D99') DESC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }


        // Request transfer --> from dept. ---------------------------------------------------------
        public string RequestTransfer(List<Entitry.Tranfer> Tranfer)
        {
            Int32 countRequestTransfer = 0;
            OracleTransaction tran = null;
            string strReturn = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in Tranfer)
            {
                DataTable dt = GetDataHistoryTransfer(Value.STOCK_ID);
                if (dt.Rows.Count > 0)
                {
                    Value.TIMES = (Convert.ToInt32(dt.Rows[0]["TIMES"]) + 1).ToString();
                }
                else
                {
                    Value.TIMES = "1";
                }
                string strSQL = null;
                strSQL = @"INSERT INTO T_STJIG_TRANSFER (STOCK_ID,TIMES,STATUS_TRANSFER,FROM_REQUEST_BY,FROM_REQUEST_DATE,FROM_DEPT,FROM_WC,TO_DEPT,TO_WC,REASON) 
                        VALUES (:STOCK_ID,:TIMES,:STATUS_TRANSFER,:FROM_REQUEST_BY,:FROM_REQUEST_DATE,:FROM_DEPT,:FROM_WC,:TO_DEPT,:TO_WC,:REASON)";
                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":STOCK_ID", OracleDbType.Varchar2).Value = Value.STOCK_ID;
                        com.Parameters.Add(":TIMES", OracleDbType.Varchar2).Value = Value.TIMES;
                        com.Parameters.Add(":STATUS_TRANSFER", OracleDbType.Varchar2).Value =Value.STATUS_TRANSFER;
                        com.Parameters.Add(":FROM_REQUEST_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                        com.Parameters.Add(":FROM_REQUEST_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyyy");
                        com.Parameters.Add(":FROM_DEPT", OracleDbType.Varchar2).Value = HttpContext.Current.Session["DEP"];
                        com.Parameters.Add(":FROM_WC", OracleDbType.Varchar2).Value = HttpContext.Current.Session["WC"];
                        com.Parameters.Add(":TO_DEPT", OracleDbType.Varchar2).Value = Value.TO_DEPT;
                        com.Parameters.Add(":TO_WC", OracleDbType.Varchar2).Value = Value.TO_WC;
                        com.Parameters.Add(":REASON", OracleDbType.Varchar2).Value = Value.REASON;
                        com.ExecuteNonQuery();
                        countRequestTransfer++;
                    };
                }
                catch (Exception ex)
                {
                    strReturn = ex.Message.ToString();
                    break;
                }

            }
            if (strReturn == "true")
            {
                tran.Commit();
                sendEmailAdviser("[JigID] Request Check Transfer", Tranfer[0].FROM_DEPT);
            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return strReturn;
        }
        // -----------------------------------------------------------------------------------------

        // Check transfer --> from dept ------------------------------------------------------------
        public DataTable GetDataFromDeptCheckTransfer()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT T_STJIG_TRANSFER.TIMES,T_STJIG_TRANSFER.STATUS_TRANSFER,T_STJIG_TRANSFER.FROM_WC,T_STJIG_TRANSFER.FROM_DEPT,T_STJIG_TRANSFER.TO_WC,T_STJIG_TRANSFER.TO_DEPT,");
            sb.Append(" T_STJIG_TRANSFER.REASON,T_STJIG_TRANSFER.REASON_CANCEL,");
            sb.Append(" V_STOCK.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,V_STOCK.IMAGE,");
            sb.Append(" T_STJIG_STATUS_TRANSFER.STATUS_TRANSFER_NAME,");
            sb.Append(" T1.FIRST_NAME AS FROM_REQUEST_BY,T_STJIG_TRANSFER.FROM_REQUEST_DATE,");
            sb.Append(" T2.FIRST_NAME AS FROM_CHECK_BY,T_STJIG_TRANSFER.FROM_CHECK_DATE,");
            sb.Append(" T3.FIRST_NAME AS FROM_APPROVE_BY,T_STJIG_TRANSFER.FROM_APPROVE_DATE,");
            sb.Append(" T4.FIRST_NAME AS TO_CHECK_BY,T_STJIG_TRANSFER.TO_CHECK_DATE,");
            sb.Append(" T5.FIRST_NAME AS TO_APPROVE_BY,T_STJIG_TRANSFER.FROM_APPROVE_DATE,");
            sb.Append(" T6.FIRST_NAME AS TO_RECEIVE_BY,T_STJIG_TRANSFER.TO_RECEIVE_DATE");
            sb.Append(" FROM  T_STJIG_TRANSFER");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T1 ON T_STJIG_TRANSFER.FROM_REQUEST_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T2 ON T_STJIG_TRANSFER.FROM_CHECK_BY = T2.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T3 ON T_STJIG_TRANSFER.FROM_APPROVE_BY = T3.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T4 ON T_STJIG_TRANSFER.TO_CHECK_BY = T4.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T5 ON T_STJIG_TRANSFER.TO_APPROVE_BY = T5.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T6 ON T_STJIG_TRANSFER.TO_RECEIVE_BY = T6.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_TRANSFER ON T_STJIG_TRANSFER.STATUS_TRANSFER = T_STJIG_STATUS_TRANSFER.STATUS_TRANSFER");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_TRANSFER.STOCK_ID = V_STOCK.STOCK_ID");
            sb.Append(" WHERE T_STJIG_TRANSFER.FROM_DEPT = '" + HttpContext.Current.Session["DEP"] + "' AND T_STJIG_TRANSFER.STATUS_TRANSFER = '1'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public string FromDeptCheckTransfer(Entitry.Tranfer Tranfer)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_TRANSFER SET FROM_CHECK_BY=:FROM_CHECK_BY,FROM_CHECK_DATE=:FROM_CHECK_DATE
,STATUS_TRANSFER=:STATUS_TRANSFER WHERE STOCK_ID = '" + Tranfer.STOCK_ID + "' AND TIMES = '" + Tranfer.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":FROM_CHECK_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":FROM_CHECK_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = Tranfer.STATUS_TRANSFER;
                    com.ExecuteNonQuery();
                };
            }
            catch (Exception ex)
            {
                CheckReceive = ex.Message;

            }


            if (CheckReceive == "true")
            {
                tran.Commit();
                sendEmailAdviser("[JigID] Request Check Transfer", Tranfer.FROM_DEPT);
            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckReceive;
        }
        public string FromDeptCancelCheckTransfer(Entitry.Tranfer Tranfer)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_TRANSFER SET FROM_CHECK_BY=:FROM_CHECK_BY,FROM_CHECK_DATE=:FROM_CHECK_DATE
,STATUS_TRANSFER=:STATUS_TRANSFER,REASON_CANCEL=:REASON_CANCEL WHERE STOCK_ID = '" + Tranfer.STOCK_ID + "' AND TIMES = '" + Tranfer.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":FROM_CHECK_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":FROM_CHECK_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = Tranfer.STATUS_TRANSFER;
                    com.Parameters.Add(":REASON_CANCEL", OracleDbType.Varchar2).Value = Tranfer.REASON_CANCEL;
                    com.ExecuteNonQuery();
                };
            }
            catch (Exception ex)
            {
                CheckReceive = ex.Message;

            }


            if (CheckReceive == "true")
            {
                tran.Commit();
                sendEmailCancel(Tranfer.FROM_REQUEST_BY, Tranfer.REASON_CANCEL, "[JigID] Cancel Transfer");
            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckReceive;
        }
        //------------------------------------------------------------------------------------------

        // Approve transfer --> from dept-----------------------------------------------------------
        public DataTable GetDataFromDeptApproveTransfer()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT T_STJIG_TRANSFER.TIMES,T_STJIG_TRANSFER.STATUS_TRANSFER,T_STJIG_TRANSFER.FROM_WC,T_STJIG_TRANSFER.FROM_DEPT,T_STJIG_TRANSFER.TO_WC,T_STJIG_TRANSFER.TO_DEPT,");
            sb.Append(" T_STJIG_TRANSFER.REASON,T_STJIG_TRANSFER.REASON_CANCEL,");
            sb.Append(" V_STOCK.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,V_STOCK.IMAGE,");
            sb.Append(" T_STJIG_STATUS_TRANSFER.STATUS_TRANSFER_NAME,");
            sb.Append(" T1.FIRST_NAME AS FROM_REQUEST_BY,T_STJIG_TRANSFER.FROM_REQUEST_DATE,");
            sb.Append(" T2.FIRST_NAME AS FROM_CHECK_BY,T_STJIG_TRANSFER.FROM_CHECK_DATE,");
            sb.Append(" T3.FIRST_NAME AS FROM_APPROVE_BY,T_STJIG_TRANSFER.FROM_APPROVE_DATE,");
            sb.Append(" T4.FIRST_NAME AS TO_CHECK_BY,T_STJIG_TRANSFER.TO_CHECK_DATE,");
            sb.Append(" T5.FIRST_NAME AS TO_APPROVE_BY,T_STJIG_TRANSFER.FROM_APPROVE_DATE,");
            sb.Append(" T6.FIRST_NAME AS TO_RECEIVE_BY,T_STJIG_TRANSFER.TO_RECEIVE_DATE");
            sb.Append(" FROM  T_STJIG_TRANSFER");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T1 ON T_STJIG_TRANSFER.FROM_REQUEST_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T2 ON T_STJIG_TRANSFER.FROM_CHECK_BY = T2.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T3 ON T_STJIG_TRANSFER.FROM_APPROVE_BY = T3.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T4 ON T_STJIG_TRANSFER.TO_CHECK_BY = T4.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T5 ON T_STJIG_TRANSFER.TO_APPROVE_BY = T5.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T6 ON T_STJIG_TRANSFER.TO_RECEIVE_BY = T6.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_TRANSFER ON T_STJIG_TRANSFER.STATUS_TRANSFER = T_STJIG_STATUS_TRANSFER.STATUS_TRANSFER");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_TRANSFER.STOCK_ID = V_STOCK.STOCK_ID");
            sb.Append(" WHERE T_STJIG_TRANSFER.FROM_DEPT = '" + HttpContext.Current.Session["DEP"] + "' AND T_STJIG_TRANSFER.STATUS_TRANSFER = '2'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public string FromDeptApproveTransfer(Entitry.Tranfer Tranfer)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_TRANSFER SET FROM_APPROVE_BY=:FROM_APPROVE_BY,FROM_APPROVE_DATE=:FROM_APPROVE_DATE
,STATUS_TRANSFER=:STATUS_TRANSFER WHERE STOCK_ID = '" + Tranfer.STOCK_ID + "' AND TIMES = '" + Tranfer.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":FROM_APPROVE_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":FROM_APPROVE_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = Tranfer.STATUS_TRANSFER;
                    com.ExecuteNonQuery();
                };
            }
            catch (Exception ex)
            {
                CheckReceive = ex.Message;

            }


            if (CheckReceive == "true")
            {
                tran.Commit();
                sendEmailMgr("[JigID] Request Approve Transfer", Tranfer.FROM_DEPT);
            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckReceive;
        }
        public string FromDeptCancelApproveTransfer(Entitry.Tranfer Tranfer)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_TRANSFER SET FROM_APPROVE_BY=:FROM_APPROVE_BY,FROM_APPROVE_DATE=:FROM_APPROVE_DATE
,STATUS_TRANSFER=:STATUS_TRANSFER,REASON_CANCEL=:REASON_CANCEL WHERE STOCK_ID = '" + Tranfer.STOCK_ID + "' AND TIMES = '" + Tranfer.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":FROM_APPROVE_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":FROM_APPROVE_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = Tranfer.STATUS_TRANSFER;
                    com.Parameters.Add(":REASON_CANCEL", OracleDbType.Varchar2).Value = Tranfer.REASON_CANCEL;
                    com.ExecuteNonQuery();
                };
            }
            catch (Exception ex)
            {
                CheckReceive = ex.Message;

            }


            if (CheckReceive == "true")
            {
                tran.Commit();
                sendEmailCancel(Tranfer.FROM_REQUEST_BY, Tranfer.REASON_CANCEL, "[JigID] Cancel Transfer");
            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckReceive;
        }
        //------------------------------------------------------------------------------------------

        // Check transfer --> To dept --------------------------------------------------------------
        public DataTable GetDataToDeptCheckTransfer()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT T_STJIG_TRANSFER.TIMES,T_STJIG_TRANSFER.STATUS_TRANSFER,T_STJIG_TRANSFER.FROM_WC,T_STJIG_TRANSFER.FROM_DEPT,T_STJIG_TRANSFER.TO_WC,T_STJIG_TRANSFER.TO_DEPT,");
            sb.Append(" T_STJIG_TRANSFER.REASON,T_STJIG_TRANSFER.REASON_CANCEL,");
            sb.Append(" V_STOCK.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,V_STOCK.IMAGE,");
            sb.Append(" T_STJIG_STATUS_TRANSFER.STATUS_TRANSFER_NAME,");
            sb.Append(" T1.FIRST_NAME AS FROM_REQUEST_BY,T_STJIG_TRANSFER.FROM_REQUEST_DATE,");
            sb.Append(" T2.FIRST_NAME AS FROM_CHECK_BY,T_STJIG_TRANSFER.FROM_CHECK_DATE,");
            sb.Append(" T3.FIRST_NAME AS FROM_APPROVE_BY,T_STJIG_TRANSFER.FROM_APPROVE_DATE,");
            sb.Append(" T4.FIRST_NAME AS TO_CHECK_BY,T_STJIG_TRANSFER.TO_CHECK_DATE,");
            sb.Append(" T5.FIRST_NAME AS TO_APPROVE_BY,T_STJIG_TRANSFER.FROM_APPROVE_DATE,");
            sb.Append(" T6.FIRST_NAME AS TO_RECEIVE_BY,T_STJIG_TRANSFER.TO_RECEIVE_DATE");
            sb.Append(" FROM  T_STJIG_TRANSFER");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T1 ON T_STJIG_TRANSFER.FROM_REQUEST_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T2 ON T_STJIG_TRANSFER.FROM_CHECK_BY = T2.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T3 ON T_STJIG_TRANSFER.FROM_APPROVE_BY = T3.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T4 ON T_STJIG_TRANSFER.TO_CHECK_BY = T4.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T5 ON T_STJIG_TRANSFER.TO_APPROVE_BY = T5.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T6 ON T_STJIG_TRANSFER.TO_RECEIVE_BY = T6.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_TRANSFER ON T_STJIG_TRANSFER.STATUS_TRANSFER = T_STJIG_STATUS_TRANSFER.STATUS_TRANSFER");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_TRANSFER.STOCK_ID = V_STOCK.STOCK_ID");
            sb.Append(" WHERE T_STJIG_TRANSFER.TO_DEPT = '" + HttpContext.Current.Session["DEP"] + "' AND T_STJIG_TRANSFER.STATUS_TRANSFER = '3'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public string ToDeptCheckTransfer(Entitry.Tranfer Tranfer)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_TRANSFER SET TO_CHECK_BY=:TO_CHECK_BY,TO_CHECK_DATE=:TO_CHECK_DATE
,STATUS_TRANSFER=:STATUS_TRANSFER WHERE STOCK_ID = '" + Tranfer.STOCK_ID + "' AND TIMES = '" + Tranfer.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":TO_CHECK_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":TO_CHECK_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = Tranfer.STATUS_TRANSFER;
                    com.ExecuteNonQuery();
                };
            }
            catch (Exception ex)
            {
                CheckReceive = ex.Message;

            }


            if (CheckReceive == "true")
            {
                tran.Commit();
                sendEmailAdviser("[JigID] Request Approve Transfer", Tranfer.TO_DEPT);
            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckReceive;
        }
        public string ToDeptCancelCheckTransfer(Entitry.Tranfer Tranfer)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_TRANSFER SET TO_CHECK_BY=:TO_CHECK_BY,TO_CHECK_DATE=:TO_CHECK_DATE
,STATUS_TRANSFER=:STATUS_TRANSFER,REASON_CANCEL=:REASON_CANCEL WHERE STOCK_ID = '" + Tranfer.STOCK_ID + "' AND TIMES = '" + Tranfer.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":TO_CHECK_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":TO_CHECK_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = Tranfer.STATUS_TRANSFER;
                    com.Parameters.Add(":REASON_CANCEL", OracleDbType.Varchar2).Value = Tranfer.REASON_CANCEL;
                    com.ExecuteNonQuery();
                };
            }
            catch (Exception ex)
            {
                CheckReceive = ex.Message;

            }


            if (CheckReceive == "true")
            {
                tran.Commit();
                sendEmailCancel(Tranfer.FROM_REQUEST_BY, Tranfer.REASON_CANCEL, "[JigID] Cancel Transfer");
            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckReceive;
        }
        //------------------------------------------------------------------------------------------


        // Approve transfer --> To dept ------------------------------------------------------------
        public DataTable GetDataToDeptApproveTransfer()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT T_STJIG_TRANSFER.TIMES,T_STJIG_TRANSFER.STATUS_TRANSFER,T_STJIG_TRANSFER.FROM_WC,T_STJIG_TRANSFER.FROM_DEPT,T_STJIG_TRANSFER.TO_WC,T_STJIG_TRANSFER.TO_DEPT,");
            sb.Append(" T_STJIG_TRANSFER.REASON,T_STJIG_TRANSFER.REASON_CANCEL,");
            sb.Append(" V_STOCK.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,V_STOCK.IMAGE,");
            sb.Append(" T_STJIG_STATUS_TRANSFER.STATUS_TRANSFER_NAME,");
            sb.Append(" T1.FIRST_NAME AS FROM_REQUEST_BY,T_STJIG_TRANSFER.FROM_REQUEST_DATE,");
            sb.Append(" T2.FIRST_NAME AS FROM_CHECK_BY,T_STJIG_TRANSFER.FROM_CHECK_DATE,");
            sb.Append(" T3.FIRST_NAME AS FROM_APPROVE_BY,T_STJIG_TRANSFER.FROM_APPROVE_DATE,");
            sb.Append(" T4.FIRST_NAME AS TO_CHECK_BY,T_STJIG_TRANSFER.TO_CHECK_DATE,");
            sb.Append(" T5.FIRST_NAME AS TO_APPROVE_BY,T_STJIG_TRANSFER.FROM_APPROVE_DATE,");
            sb.Append(" T6.FIRST_NAME AS TO_RECEIVE_BY,T_STJIG_TRANSFER.TO_RECEIVE_DATE");
            sb.Append(" FROM  T_STJIG_TRANSFER");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T1 ON T_STJIG_TRANSFER.FROM_REQUEST_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T2 ON T_STJIG_TRANSFER.FROM_CHECK_BY = T2.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T3 ON T_STJIG_TRANSFER.FROM_APPROVE_BY = T3.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T4 ON T_STJIG_TRANSFER.TO_CHECK_BY = T4.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T5 ON T_STJIG_TRANSFER.TO_APPROVE_BY = T5.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T6 ON T_STJIG_TRANSFER.TO_RECEIVE_BY = T6.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_TRANSFER ON T_STJIG_TRANSFER.STATUS_TRANSFER = T_STJIG_STATUS_TRANSFER.STATUS_TRANSFER");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_TRANSFER.STOCK_ID = V_STOCK.STOCK_ID");
            sb.Append(" WHERE T_STJIG_TRANSFER.TO_DEPT = '" + HttpContext.Current.Session["DEP"] + "' AND T_STJIG_TRANSFER.STATUS_TRANSFER = '4'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public string ToDeptApproveTransfer(Entitry.Tranfer Tranfer)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_TRANSFER SET TO_APPROVE_BY=:TO_APPROVE_BY,TO_APPROVE_DATE=:TO_APPROVE_DATE
,STATUS_TRANSFER=:STATUS_TRANSFER WHERE STOCK_ID = '" + Tranfer.STOCK_ID + "' AND TIMES = '" + Tranfer.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":TO_APPROVE_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":TO_APPROVE_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = Tranfer.STATUS_TRANSFER;
                    com.ExecuteNonQuery();
                };
            }
            catch (Exception ex)
            {
                CheckReceive = ex.Message;

            }


            if (CheckReceive == "true")
            {
                tran.Commit();

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckReceive;
        }
        public string ToDeptCancelApproveTransfer(Entitry.Tranfer Tranfer)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_TRANSFER SET TO_APPROVE_BY=:TO_APPROVE_BY,TO_APPROVE_DATE=:TO_APPROVE_DATE
,STATUS_TRANSFER=:STATUS_TRANSFER,REASON_CANCEL=:REASON_CANCEL WHERE STOCK_ID = '" + Tranfer.STOCK_ID + "' AND TIMES = '" + Tranfer.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":TO_APPROVE_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":TO_APPROVE_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = Tranfer.STATUS_TRANSFER;
                    com.Parameters.Add(":REASON_CANCEL", OracleDbType.Varchar2).Value = Tranfer.REASON_CANCEL;
                    com.ExecuteNonQuery();
                };
            }
            catch (Exception ex)
            {
                CheckReceive = ex.Message;

            }


            if (CheckReceive == "true")
            {
                tran.Commit();
               // sendEmailCancel(Tranfer.FROM_REQUEST_BY, Tranfer.REASON_CANCEL, "[JigID] Cancel Transfer");
            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckReceive;
        }
        //------------------------------------------------------------------------------------------

        // Approve transfer --> To dept ------------------------------------------------------------
        public DataTable GetDataToDeptReceiveTransfer()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT T_STJIG_TRANSFER.TIMES,T_STJIG_TRANSFER.STATUS_TRANSFER,T_STJIG_TRANSFER.FROM_WC,T_STJIG_TRANSFER.FROM_DEPT,T_STJIG_TRANSFER.TO_WC,T_STJIG_TRANSFER.TO_DEPT,");
            sb.Append(" T_STJIG_TRANSFER.REASON,T_STJIG_TRANSFER.REASON_CANCEL,");
            sb.Append(" V_STOCK.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,V_STOCK.IMAGE,");
            sb.Append(" T_STJIG_STATUS_TRANSFER.STATUS_TRANSFER_NAME,");
            sb.Append(" T1.FIRST_NAME AS FROM_REQUEST_BY,T_STJIG_TRANSFER.FROM_REQUEST_DATE,");
            sb.Append(" T2.FIRST_NAME AS FROM_CHECK_BY,T_STJIG_TRANSFER.FROM_CHECK_DATE,");
            sb.Append(" T3.FIRST_NAME AS FROM_APPROVE_BY,T_STJIG_TRANSFER.FROM_APPROVE_DATE,");
            sb.Append(" T4.FIRST_NAME AS TO_CHECK_BY,T_STJIG_TRANSFER.TO_CHECK_DATE,");
            sb.Append(" T5.FIRST_NAME AS TO_APPROVE_BY,T_STJIG_TRANSFER.FROM_APPROVE_DATE,");
            sb.Append(" T6.FIRST_NAME AS TO_RECEIVE_BY,T_STJIG_TRANSFER.TO_RECEIVE_DATE");
            sb.Append(" FROM  T_STJIG_TRANSFER");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T1 ON T_STJIG_TRANSFER.FROM_REQUEST_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T2 ON T_STJIG_TRANSFER.FROM_CHECK_BY = T2.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T3 ON T_STJIG_TRANSFER.FROM_APPROVE_BY = T3.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T4 ON T_STJIG_TRANSFER.TO_CHECK_BY = T4.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T5 ON T_STJIG_TRANSFER.TO_APPROVE_BY = T5.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T6 ON T_STJIG_TRANSFER.TO_RECEIVE_BY = T6.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_TRANSFER ON T_STJIG_TRANSFER.STATUS_TRANSFER = T_STJIG_STATUS_TRANSFER.STATUS_TRANSFER");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_TRANSFER.STOCK_ID = V_STOCK.STOCK_ID");
            sb.Append(" WHERE T_STJIG_TRANSFER.TO_DEPT = '" + HttpContext.Current.Session["DEP"] + "' AND T_STJIG_TRANSFER.STATUS_TRANSFER = '5'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public string ToDeptReceiveTransfer(Entitry.Tranfer Tranfer)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_TRANSFER SET TO_RECEIVE_BY=:TO_RECEIVE_BY,TO_RECEIVE_DATE=:TO_RECEIVE_DATE
,STATUS_TRANSFER=:STATUS_TRANSFER WHERE STOCK_ID = '" + Tranfer.STOCK_ID + "' AND TIMES = '" + Tranfer.TIMES + "'";

            string strSQL1 = null;
            strSQL1 = @"UPDATE T_STJIG_STOCK SET DEP_INSTOCK=:DEP_INSTOCK,WC_INSTOCK=:WC_INSTOCK
    WHERE STOCK_ID = '" + Tranfer.STOCK_ID + "'";

            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":TO_RECEIVE_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":TO_RECEIVE_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_TRANSFER", OracleDbType.Varchar2).Value = Tranfer.STATUS_TRANSFER;
                    com.ExecuteNonQuery();
                };

                using (OracleCommand com = new OracleCommand(strSQL1, con))
                {
                    com.Parameters.Add(":DEP_INSTOCK", OracleDbType.Varchar2).Value = Tranfer.TO_DEPT;
                    com.Parameters.Add(":WC_INSTOCK", OracleDbType.Varchar2).Value = Tranfer.TO_DEPT;
                    com.ExecuteNonQuery();
                };

            }
            catch (Exception ex)
            {
                CheckReceive = ex.Message;

            }


            if (CheckReceive == "true")
            {
                tran.Commit();

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckReceive;
        }
        public string ToDeptCancelReceiveTransfer(Entitry.Tranfer Tranfer)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_TRANSFER SET TO_RECEIVE_BY=:TO_RECEIVE_BY,TO_RECEIVE_DATE=:TO_RECEIVE_DATE
,STATUS_TRANSFER=:STATUS_TRANSFER,REASON_CANCEL=:REASON_CANCEL WHERE STOCK_ID = '" + Tranfer.STOCK_ID + "' AND TIMES = '" + Tranfer.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":TO_RECEIVE_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":TO_RECEIVE_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = Tranfer.STATUS_TRANSFER;
                    com.Parameters.Add(":REASON_CANCEL", OracleDbType.Varchar2).Value = Tranfer.REASON_CANCEL;
                    com.ExecuteNonQuery();
                };
            }
            catch (Exception ex)
            {
                CheckReceive = ex.Message;

            }


            if (CheckReceive == "true")
            {
                tran.Commit();

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckReceive;
        }
        //------------------------------------------------------------------------------------------

        //Over All ---------------------------------------------------------------------------------
        public DataTable GetDataOverAllTransfer()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT T_STJIG_TRANSFER.TIMES,T_STJIG_TRANSFER.STATUS_TRANSFER,T_STJIG_TRANSFER.FROM_WC,T_STJIG_TRANSFER.FROM_DEPT,T_STJIG_TRANSFER.TO_WC,T_STJIG_TRANSFER.TO_DEPT,");
            sb.Append(" T_STJIG_TRANSFER.REASON,T_STJIG_TRANSFER.REASON_CANCEL,");
            sb.Append(" V_STOCK.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,V_STOCK.IMAGE,");
            sb.Append(" T_STJIG_STATUS_TRANSFER.STATUS_TRANSFER_NAME,");
            sb.Append(" T1.FIRST_NAME AS FROM_REQUEST_BY,T_STJIG_TRANSFER.FROM_REQUEST_DATE,");
            sb.Append(" T2.FIRST_NAME AS FROM_CHECK_BY,T_STJIG_TRANSFER.FROM_CHECK_DATE,");
            sb.Append(" T3.FIRST_NAME AS FROM_APPROVE_BY,T_STJIG_TRANSFER.FROM_APPROVE_DATE,");
            sb.Append(" T4.FIRST_NAME AS TO_CHECK_BY,T_STJIG_TRANSFER.TO_CHECK_DATE,");
            sb.Append(" T5.FIRST_NAME AS TO_APPROVE_BY,T_STJIG_TRANSFER.FROM_APPROVE_DATE,");
            sb.Append(" T6.FIRST_NAME AS TO_RECEIVE_BY,T_STJIG_TRANSFER.TO_RECEIVE_DATE");
            sb.Append(" FROM  T_STJIG_TRANSFER");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T1 ON T_STJIG_TRANSFER.FROM_REQUEST_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T2 ON T_STJIG_TRANSFER.FROM_CHECK_BY = T2.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T3 ON T_STJIG_TRANSFER.FROM_APPROVE_BY = T3.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T4 ON T_STJIG_TRANSFER.TO_CHECK_BY = T4.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T5 ON T_STJIG_TRANSFER.TO_APPROVE_BY = T5.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T6 ON T_STJIG_TRANSFER.TO_RECEIVE_BY = T6.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_TRANSFER ON T_STJIG_TRANSFER.STATUS_TRANSFER = T_STJIG_STATUS_TRANSFER.STATUS_TRANSFER");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_TRANSFER.STOCK_ID = V_STOCK.STOCK_ID");
           
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        //------------------------------------------------------------------------------------------


        //for send email ---------------------------------------------------------------------------

        public string sendEmailReqTransfer(Int32 count, DataTable dtDetail, string subject,string wc)
        {
            string url = HttpContext.Current.Request.Url.AbsoluteUri;
            // http://localhost:1302/TESTERS/Default6.aspx

            string path = HttpContext.Current.Request.Url.AbsolutePath;
            // /TESTERS/Default6.aspx

            string host = HttpContext.Current.Request.Url.Host;
            // localhost

            string authority = HttpContext.Current.Request.Url.Authority;

            DataTable dt = new DataTable();
            Model.Member.GetMember GetMember = new Model.Member.GetMember();
            dt = GetJ3UpFromDep(wc);
            try
            {
                Model.Mail.Mail _MAILBODY = new Mail.Mail();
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
                mail.Subject = subject;
                mail.Body = _MAILBODY.Head;
                mail.Body += "\nRequest transfer jig/tool";
                mail.Body += "\nAction : Approve Document";
                mail.Body += "\n http://" + authority;
                mail.Body += _MAILBODY.Signature;
                SmtpServer.Send(mail);
                return "True";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }


        }
        public string sendEmail(DataTable dtSendTo,DataTable dtDetail,string subject)
        {
            DataTable dt = new DataTable();
            Model.Member.GetMember GetMember = new Model.Member.GetMember();
            dt = GetMember.MemberManager();
            try
            {
                Model.Mail.Mail _MAILBODY = new Mail.Mail();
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
                //mail.From = new MailAddress("IT_PROJECT_PDE@mail.canon");
                //mail.To.Add(strMail);
                //mail.Subject = "Request Order Jig/Tool";
                //mail.Body = _MAILBODY.Head;
                //mail.Body += " Order ID :" + OrderID;
                //mail.Body += "\n Qty :" + Qty;
                //mail.Body += "\n JigCode :" + JigCode + " JigName :" + JigName;
                //mail.Body += "\n Order By :" + OrderBy;
                mail.Body += _MAILBODY.Signature;
                SmtpServer.Send(mail);
                return "True";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }


        }
        public string sendEmailMgr(string subject,string dept)
        {
            string url = HttpContext.Current.Request.Url.AbsoluteUri;
            // http://localhost:1302/TESTERS/Default6.aspx

            string path = HttpContext.Current.Request.Url.AbsolutePath;
            // /TESTERS/Default6.aspx

            string host = HttpContext.Current.Request.Url.Host;
            // localhost

          string authority = HttpContext.Current.Request.Url.Authority;


            DataTable dt = new DataTable();
            Model.Member.GetMember GetMember = new Model.Member.GetMember();
            dt = GetMgrFromDep(dept);

            try
            {
                Model.Mail.Mail _MAILBODY = new Mail.Mail();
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
                mail.Subject = subject;
                mail.Body = _MAILBODY.Head;
                mail.Body += "\nRequest transfer jig/tool";
                mail.Body += "\nAction : Approve Document";
                mail.Body += "\n http://" + authority;
                mail.Body += _MAILBODY.Signature;
                SmtpServer.Send(mail);
                return "True";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }


        }
        public string sendEmailAdviser(string subject, string dept)
        {
            string url = HttpContext.Current.Request.Url.AbsoluteUri;
            // http://localhost:1302/TESTERS/Default6.aspx

            string path = HttpContext.Current.Request.Url.AbsolutePath;
            // /TESTERS/Default6.aspx

            string host = HttpContext.Current.Request.Url.Host;
            // localhost

            string authority = HttpContext.Current.Request.Url.Authority;


            DataTable dt = new DataTable();
            Model.Member.GetMember GetMember = new Model.Member.GetMember();
            dt = GetJ3UpFromDep(dept);

            try
            {
                Model.Mail.Mail _MAILBODY = new Mail.Mail();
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
                mail.Subject = subject;
                mail.Body = _MAILBODY.Head;
                mail.Body += "\nRequest transfer jig/tool";
                mail.Body += "\nAction : Approve Document";
                mail.Body += "\n http://" + authority;
                mail.Body += _MAILBODY.Signature;
                SmtpServer.Send(mail);
                return "True";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }


        }

        public string sendEmailCancel(string returnTo,string reason,string subject)
        {
            string url = HttpContext.Current.Request.Url.AbsoluteUri;
            // http://localhost:1302/TESTERS/Default6.aspx

            string path = HttpContext.Current.Request.Url.AbsolutePath;
            // /TESTERS/Default6.aspx

            string host = HttpContext.Current.Request.Url.Host;
            // localhost

            string authority = HttpContext.Current.Request.Url.Authority;


            DataTable dt = new DataTable(); 
            dt = GetMember(returnTo);

            try
            {
                Model.Mail.Mail _MAILBODY = new Mail.Mail();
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
                mail.Subject = subject;
                mail.Body = _MAILBODY.Head;
                mail.Body += "\nRequest transfer jig/tool";
                mail.Body += "\nAction : Cancel Document";
                mail.Body += "\nReason : "+reason;
                mail.Body += "\n http://" + authority;
                mail.Body += _MAILBODY.Signature;
                SmtpServer.Send(mail);
                return "True";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }


        }

        public DataTable GetJ3UpFromDep(string dept)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM T_STJIG_MEMBER WHERE POSITION_ID IN ('J3','J4') AND DEP = '"+dept+"'"); 
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetMgrFromDep(string dept)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM T_STJIG_MEMBER WHERE POSITION_ID IN ('M1') AND DEP = '" + dept + "'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetMember(string empNO)
        {
            sb.Remove(0, sb.Length);
           
            sb.Append("SELECT * FROM T_STJIG_MEMBER WHERE  EMPNO = '" + empNO + "'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        //-------------------------------------------------------------------------------------------


    }
}