using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Using
{
    public class StopRestart
    {
        private StringBuilder sb = new StringBuilder();
        Model.BindData BindData = new BindData();
        DataTable dt = new DataTable();


        //--------------------------------------------------------------------------------------
        public DataTable GetOverAllStopUse()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT V_STOCK.IMAGE,V_STOCK.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,T_STJIG_USING.REASON,T_STJIG_STATUS_USING.USIGN_NAME,");
            sb.Append(" T1.FIRST_NAME AS STOP_BY,T_STJIG_USING.STOP_DATE,T_STJIG_USING.TIMES,");
            sb.Append(" T2.FIRST_NAME AS PDE_CHECK_STOP_BY,T_STJIG_USING.PDE_CHECK_STOP_DATE,");
            sb.Append(" T3.FIRST_NAME AS PDE_APPROVE_STOP_BY,T_STJIG_USING.PDE_APPROVE_STOP_DATE,");
            sb.Append(" T4.FIRST_NAME AS COMPLETE_STOP_BY,T_STJIG_USING.COMPLETE_STOP_DATE,");
            sb.Append(" T5.FIRST_NAME AS RESTART_BY,T_STJIG_USING.RESTART_DATE,");
            sb.Append(" T6.FIRST_NAME AS USER_CHECK_RESTART_BY,T_STJIG_USING.USER_CHECK_RESTART_DATE,");
            sb.Append(" T7.FIRST_NAME AS PDE_CHECK_RESTART_BY,T_STJIG_USING.PDE_CHECK_RESTART_DATE,");
            sb.Append(" T8.FIRST_NAME AS PDE_APPROVE_RESTART_BY,T_STJIG_USING.PDE_APPROVE_RESTART_DATE,");
            sb.Append(" T9.FIRST_NAME AS COMPLETE_RESTART_BY,T_STJIG_USING.COMPLETE_RESTART_DATE,");
            sb.Append(" T10.FIRST_NAME AS USER_CHECK_STOP_BY,T_STJIG_USING.USER_CHECK_STOP_DATE");
            sb.Append(" FROM T_STJIG_USING ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T1 ON T_STJIG_USING.STOP_BY = T1.EMPNO ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T2 ON T_STJIG_USING.PDE_CHECK_STOP_BY = T2.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T3 ON T_STJIG_USING.PDE_APPROVE_STOP_BY = T3.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T4 ON T_STJIG_USING.COMPLETE_STOP_BY = T4.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T5 ON T_STJIG_USING.RESTART_BY = T5.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T6 ON T_STJIG_USING.USER_CHECK_RESTART_BY = T6.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T7 ON T_STJIG_USING.PDE_CHECK_RESTART_BY = T7.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T8 ON T_STJIG_USING.PDE_APPROVE_RESTART_BY = T8.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T9 ON T_STJIG_USING.COMPLETE_RESTART_BY = T9.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T10 ON T_STJIG_USING.USER_CHECK_STOP_BY = T10.EMPNO");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_USING.STOCK_ID = V_STOCK.STOCK_ID LEFT JOIN T_STJIG_STATUS_USING ON  T_STJIG_USING.STATUS_USING = T_STJIG_STATUS_USING.USING_ID");
           // sb.Append(" WHERE T_STJIG_USING.STOCK_ID = '" + stockID + "' AND T_STJIG_USING.TIMES ='" + times + "'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetAllStopUse(String stockID,String times)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT T_STJIG_USING.REJECT_REASON,V_STOCK.IMAGE,V_STOCK.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,T_STJIG_USING.REASON,T_STJIG_STATUS_USING.USIGN_NAME,");
            sb.Append(" T1.FIRST_NAME AS STOP_BY,T_STJIG_USING.STOP_DATE,T_STJIG_USING.TIMES,");
            sb.Append(" T2.FIRST_NAME AS PDE_CHECK_STOP_BY,T_STJIG_USING.PDE_CHECK_STOP_DATE,");
            sb.Append(" T3.FIRST_NAME AS PDE_APPROVE_STOP_BY,T_STJIG_USING.PDE_APPROVE_STOP_DATE,");
            sb.Append(" T4.FIRST_NAME AS COMPLETE_STOP_BY,T_STJIG_USING.COMPLETE_STOP_DATE,");
            sb.Append(" T5.FIRST_NAME AS RESTART_BY,T_STJIG_USING.RESTART_DATE,");
            sb.Append(" T6.FIRST_NAME AS USER_CHECK_RESTART_BY,T_STJIG_USING.USER_CHECK_RESTART_DATE,");
            sb.Append(" T7.FIRST_NAME AS PDE_CHECK_RESTART_BY,T_STJIG_USING.PDE_CHECK_RESTART_DATE,");
            sb.Append(" T8.FIRST_NAME AS PDE_APPROVE_RESTART_BY,T_STJIG_USING.PDE_APPROVE_RESTART_DATE,");
            sb.Append(" T9.FIRST_NAME AS COMPLETE_RESTART_BY,T_STJIG_USING.COMPLETE_RESTART_DATE,");
            sb.Append(" T10.FIRST_NAME AS USER_CHECK_STOP_BY,T_STJIG_USING.USER_CHECK_STOP_DATE");
            sb.Append(" FROM T_STJIG_USING ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T1 ON T_STJIG_USING.STOP_BY = T1.EMPNO ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T2 ON T_STJIG_USING.PDE_CHECK_STOP_BY = T2.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T3 ON T_STJIG_USING.PDE_APPROVE_STOP_BY = T3.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T4 ON T_STJIG_USING.COMPLETE_STOP_BY = T4.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T5 ON T_STJIG_USING.RESTART_BY = T5.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T6 ON T_STJIG_USING.USER_CHECK_RESTART_BY = T6.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T7 ON T_STJIG_USING.PDE_CHECK_RESTART_BY = T7.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T8 ON T_STJIG_USING.PDE_APPROVE_RESTART_BY = T8.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T9 ON T_STJIG_USING.COMPLETE_RESTART_BY = T9.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T10 ON T_STJIG_USING.USER_CHECK_STOP_BY = T10.EMPNO");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_USING.STOCK_ID = V_STOCK.STOCK_ID LEFT JOIN T_STJIG_STATUS_USING ON  T_STJIG_USING.STATUS_USING = T_STJIG_STATUS_USING.USING_ID");
            sb.Append(" WHERE T_STJIG_USING.STOCK_ID = '" + stockID+ "' AND T_STJIG_USING.TIMES ='" + times+"'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetForMasterPage(String status)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT V_STOCK.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,T_STJIG_USING.REASON,");
            sb.Append(" T_STJIG_STATUS_USING.USIGN_NAME,T1.FIRST_NAME AS STOP_BY,T_STJIG_USING.STOP_DATE,T_STJIG_USING.TIMES");
            sb.Append(" FROM T_STJIG_USING LEFT JOIN T_STJIG_MEMBER T1");
            sb.Append(" ON T_STJIG_USING.STOP_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_USING.STOCK_ID = V_STOCK.STOCK_ID");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_USING ON  T_STJIG_USING.STATUS_USING = T_STJIG_STATUS_USING.USING_ID");
            sb.Append(" WHERE  STATUS_USING = '" + status + "'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        //--------------------------------------------------------------------------------------


        // Request stop use --------------------------------------------------------------------
        public DataTable GetTimesNumber()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT STOCK_ID,TIMES FROM T_STJIG_USING ORDER BY  TO_NUMBER(TIMES, '9G999D99') DESC"); 
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetLabelIDForStopUse(String stockID)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM T_STJIG_USING WHERE STOCK_ID = '"+stockID+"' ORDER BY  TO_NUMBER(TIMES, '9G999D99') DESC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public string RequestStopUse(List<Entitry.StopUse> StopUse)
        {

            OracleTransaction tran = null;
            string strReturn = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in StopUse)
            {
                DataTable dt = GetLabelIDForStopUse(Value.STOCK_ID);
                if (dt.Rows.Count > 0)
                {
                    Value.TIMES = (Convert.ToInt32(dt.Rows[0]["TIMES"]) + 1).ToString();
                }
                else
                {
                    Value.TIMES = "1";
                }
                string strSQL = null;
                strSQL = @"INSERT INTO T_STJIG_USING (STOCK_ID,TIMES,STATUS_USING,STOP_BY,STOP_DATE,REASON) VALUES (:STOCK_ID,:TIMES,:STATUS_USING,:STOP_BY,:STOP_DATE,:REASON)";
                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":STOCK_ID", OracleDbType.Varchar2).Value = Value.STOCK_ID;
                        com.Parameters.Add(":TIMES", OracleDbType.Varchar2).Value = Value.TIMES;
                        com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = "1";  
                        com.Parameters.Add(":STOP_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                        com.Parameters.Add(":STOP_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyyy");
                        com.Parameters.Add(":REASON", OracleDbType.Varchar2).Value = Value.REASON;
                        com.ExecuteNonQuery();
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

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return strReturn;
        }
        // -------------------------------------------------------------------------------------


        //User Check Stop use-------------------------------------------------------------------  
        public DataTable GetUserCheckStopUse()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT V_STOCK.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,T_STJIG_USING.REASON,");
            sb.Append(" T_STJIG_STATUS_USING.USIGN_NAME,T1.FIRST_NAME AS STOP_BY,T_STJIG_USING.STOP_DATE,T_STJIG_USING.TIMES");
            sb.Append(" FROM T_STJIG_USING LEFT JOIN T_STJIG_MEMBER T1");
            sb.Append(" ON T_STJIG_USING.STOP_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_USING.STOCK_ID = V_STOCK.STOCK_ID");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_USING ON  T_STJIG_USING.STATUS_USING = T_STJIG_STATUS_USING.USING_ID");
            sb.Append(" WHERE DEP = '" + HttpContext.Current.Session["DEP"] + "' AND STATUS_USING = '1'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public string J3UpUserCheckStopUse(Entitry.StopUse StopUse)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_USING SET USER_CHECK_STOP_BY=:USER_CHECK_STOP_BY,USER_CHECK_STOP_DATE=:USER_CHECK_STOP_DATE
,STATUS_USING=:STATUS_USING WHERE STOCK_ID = '" + StopUse.STOCK_ID + "' AND TIMES = '" + StopUse.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":USER_CHECK_STOP_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":USER_CHECK_STOP_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = StopUse.STATUS_STOPUSE;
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
        public string J3UpUserRejectStopUse(Entitry.StopUse StopUse)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_USING SET USER_CHECK_STOP_BY=:USER_CHECK_STOP_BY,USER_CHECK_STOP_DATE=:USER_CHECK_STOP_DATE
,STATUS_USING=:STATUS_USING,REJECT_REASON=:REJECT_REASON WHERE STOCK_ID = '" + StopUse.STOCK_ID + "' AND TIMES = '" + StopUse.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":USER_CHECK_STOP_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":USER_CHECK_STOP_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = StopUse.STATUS_STOPUSE;
                    com.Parameters.Add(":REJECT_REASON", OracleDbType.Varchar2).Value = StopUse.REJECT_REASON;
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
        //--------------------------------------------------------------------------------------


        //J3Up PDE Check Stop Use---------------------------------------------------------------
        public DataTable GetJ3UpPDECheckStopUse()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT V_STOCK.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,T_STJIG_USING.REASON,");
            sb.Append(" T_STJIG_STATUS_USING.USIGN_NAME,T1.FIRST_NAME AS STOP_BY,T_STJIG_USING.STOP_DATE,T_STJIG_USING.TIMES");
            sb.Append(" FROM T_STJIG_USING LEFT JOIN T_STJIG_MEMBER T1");
            sb.Append(" ON T_STJIG_USING.STOP_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_USING.STOCK_ID = V_STOCK.STOCK_ID");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_USING ON  T_STJIG_USING.STATUS_USING = T_STJIG_STATUS_USING.USING_ID");
            sb.Append(" WHERE  STATUS_USING = '2'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public string J3UPPEDCheckStopUse(Entitry.StopUse StopUse)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_USING SET PDE_CHECK_STOP_BY=:PDE_CHECK_STOP_BY,PDE_CHECK_STOP_DATE=:PDE_CHECK_STOP_DATE
,STATUS_USING=:STATUS_USING WHERE STOCK_ID = '" + StopUse.STOCK_ID + "' AND TIMES = '" + StopUse.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":PDE_CHECK_STOP_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":PDE_CHECK_STOP_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = StopUse.STATUS_STOPUSE;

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
        public string J3UPPEDRejectStopUse(Entitry.StopUse StopUse)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_USING SET PDE_CHECK_STOP_BY=:PDE_CHECK_STOP_BY,PDE_CHECK_STOP_DATE=:PDE_CHECK_STOP_DATE
,STATUS_USING=:STATUS_USING,REJECT_REASON=:REJECT_REASON WHERE STOCK_ID = '" + StopUse.STOCK_ID + "' AND TIMES = '" + StopUse.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":PDE_CHECK_STOP_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":PDE_CHECK_STOP_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = StopUse.STATUS_STOPUSE;
                    com.Parameters.Add(":REJECT_REASON", OracleDbType.Varchar2).Value = StopUse.REJECT_REASON;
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
        //--------------------------------------------------------------------------------------

        //MGR PDE Approve Stop Use -------------------------------------------------------------
        public DataTable GetMgrPDEApproveStopUse()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT V_STOCK.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,T_STJIG_USING.REASON,");
            sb.Append(" T_STJIG_STATUS_USING.USIGN_NAME,T1.FIRST_NAME AS STOP_BY,T_STJIG_USING.STOP_DATE,T_STJIG_USING.TIMES");
            sb.Append(" FROM T_STJIG_USING LEFT JOIN T_STJIG_MEMBER T1");
            sb.Append(" ON T_STJIG_USING.STOP_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_USING.STOCK_ID = V_STOCK.STOCK_ID");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_USING ON  T_STJIG_USING.STATUS_USING = T_STJIG_STATUS_USING.USING_ID");
            sb.Append(" WHERE STATUS_USING = '3'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public string MgrPEDApproveStopUse(Entitry.StopUse StopUse)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_USING SET PDE_APPROVE_STOP_BY=:PDE_APPROVE_STOP_BY,PDE_APPROVE_STOP_DATE=:PDE_APPROVE_STOP_DATE
,STATUS_USING=:STATUS_USING WHERE STOCK_ID = '" + StopUse.STOCK_ID + "' AND TIMES = '" + StopUse.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":PDE_APPROVE_STOP_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":PDE_APPROVE_STOP_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = StopUse.STATUS_STOPUSE;
                  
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
        public string MgrPPEDRejectStopUse(Entitry.StopUse StopUse)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_USING SET PDE_APPROVE_STOP_BY=:PDE_APPROVE_STOP_BY,PDE_APPROVE_STOP_DATE=:PDE_APPROVE_STOP_DATE
,STATUS_USING=:STATUS_USING,REJECT_REASON=:REJECT_REASON WHERE STOCK_ID = '" + StopUse.STOCK_ID + "' AND TIMES = '" + StopUse.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":PDE_APPROVE_STOP_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":PDE_APPROVE_STOP_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = StopUse.STATUS_STOPUSE;
                    com.Parameters.Add(":REJECT_REASON", OracleDbType.Varchar2).Value = StopUse.REJECT_REASON;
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
        //--------------------------------------------------------------------------------------


        //Complete Stop Use --------------------------------------------------------------------
        public DataTable GetCompletedStopUseAllt()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT V_STOCK.DEPT_ABB_NAME,T_STJIG_USING.TIMES,T_STJIG_USING.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,T_STJIG_USING.REASON,");
            sb.Append(" T_STJIG_STATUS_USING.USIGN_NAME,T1.FIRST_NAME AS STOP_BY,T_STJIG_USING.STOP_DATE,T_STJIG_USING.TIMES");
            sb.Append(" FROM T_STJIG_USING LEFT JOIN T_STJIG_MEMBER T1");
            sb.Append(" ON T_STJIG_USING.STOP_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_USING.STOCK_ID = V_STOCK.STOCK_ID");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_USING ON  T_STJIG_USING.STATUS_USING = T_STJIG_STATUS_USING.USING_ID");
            sb.Append(" WHERE STATUS_USING = '4'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetCompletedStopUse(String stockID)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT V_STOCK.DEPT_ABB_NAME,T_STJIG_USING.TIMES,T_STJIG_USING.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,T_STJIG_USING.REASON,");
            sb.Append(" T_STJIG_STATUS_USING.USIGN_NAME,T1.FIRST_NAME AS STOP_BY,T_STJIG_USING.STOP_DATE,T_STJIG_USING.TIMES");
            sb.Append(" FROM T_STJIG_USING LEFT JOIN T_STJIG_MEMBER T1");
            sb.Append(" ON T_STJIG_USING.STOP_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_USING.STOCK_ID = V_STOCK.STOCK_ID");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_USING ON  T_STJIG_USING.STATUS_USING = T_STJIG_STATUS_USING.USING_ID");
            sb.Append(" WHERE T_STJIG_USING.STOCK_ID = '" + stockID + "' AND STATUS_USING = '4'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public string CompletedStopUse(List<Entitry.StopUse> StopUse)
        {

            OracleTransaction tran = null;
            string strReturn = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in StopUse)
            {
                
                string strSQL = null;
                strSQL = @"UPDATE T_STJIG_USING SET COMPLETE_STOP_BY=:COMPLETE_STOP_BY,COMPLETE_STOP_DATE=:COMPLETE_STOP_DATE
,STATUS_USING=:STATUS_USING WHERE STOCK_ID = '" + Value.STOCK_ID + "' AND TIMES = '" + Value.TIMES + "'";


                string strSQL1 = null;
                strSQL1 = @"UPDATE T_STJIG_STOCK SET LOCATION =:LOCATION WHERE  STOCK_ID = '" + Value.STOCK_ID + "'";

                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":COMPLETE_STOP_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                        com.Parameters.Add(":COMPLETE_STOP_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                        com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = Value.STATUS_STOPUSE;
                   
                      
                        com.ExecuteNonQuery();
                    };

                    using (OracleCommand com = new OracleCommand(strSQL1, con))
                    {
                        com.Parameters.Add(":LOCATION", OracleDbType.Varchar2).Value ="StopUse";
                        com.ExecuteNonQuery();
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

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return strReturn;
        }
        //--------------------------------------------------------------------------------------


        //Request restart ---------------------------------------------------------------------- 
        public DataTable GetRequestRestart(String stockID)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT V_STOCK.DEPT_ABB_NAME,T_STJIG_USING.TIMES,T_STJIG_USING.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,T_STJIG_USING.REASON,");
            sb.Append(" T_STJIG_STATUS_USING.USIGN_NAME,T1.FIRST_NAME AS STOP_BY,T_STJIG_USING.STOP_DATE,T_STJIG_USING.TIMES");
            sb.Append(" FROM T_STJIG_USING LEFT JOIN T_STJIG_MEMBER T1");
            sb.Append(" ON T_STJIG_USING.STOP_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_USING.STOCK_ID = V_STOCK.STOCK_ID");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_USING ON  T_STJIG_USING.STATUS_USING = T_STJIG_STATUS_USING.USING_ID");
            sb.Append(" WHERE T_STJIG_USING.STOCK_ID = '" + stockID + "' AND STATUS_USING = '5'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public string RequestRestart(List<Entitry.StopUse> StopUse)
        {

            OracleTransaction tran = null;
            string strReturn = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in StopUse)
            {

                string strSQL = null;
                strSQL = @"UPDATE T_STJIG_USING SET RESTART_BY=:RESTART_BY,RESTART_DATE=:RESTART_DATE
,STATUS_USING=:STATUS_USING WHERE STOCK_ID = '" + Value.STOCK_ID + "' AND TIMES = '" + Value.TIMES + "'"; 

                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":RESTART_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                        com.Parameters.Add(":RESTART_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                        com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = Value.STATUS_STOPUSE;
                        com.ExecuteNonQuery();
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

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return strReturn;
        }
        //--------------------------------------------------------------------------------------

        //J3Up User Check restart --------------------------------------------------------------
        public DataTable GetUserCheckRestart()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT V_STOCK.DEPT_ABB_NAME,T_STJIG_USING.TIMES,T_STJIG_USING.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,T_STJIG_USING.REASON,");
            sb.Append(" T_STJIG_STATUS_USING.USIGN_NAME,T1.FIRST_NAME AS STOP_BY,T_STJIG_USING.STOP_DATE,T_STJIG_USING.TIMES");
            sb.Append(" FROM T_STJIG_USING LEFT JOIN T_STJIG_MEMBER T1");
            sb.Append(" ON T_STJIG_USING.STOP_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_USING.STOCK_ID = V_STOCK.STOCK_ID");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_USING ON  T_STJIG_USING.STATUS_USING = T_STJIG_STATUS_USING.USING_ID");
            sb.Append(" WHERE DEP = '" + HttpContext.Current.Session["DEP"] + "' AND STATUS_USING = '6'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public string J3UpUserCheckRestart(Entitry.StopUse StopUse)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_USING SET USER_CHECK_RESTART_BY=:USER_CHECK_RESTART_BY,USER_CHECK_RESTART_DATE=:PDE_CHECK_STOP_DATE
,STATUS_USING=:STATUS_USING WHERE STOCK_ID = '" + StopUse.STOCK_ID + "' AND TIMES = '" + StopUse.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":USER_CHECK_RESTART_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":PDE_CHECK_STOP_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = StopUse.STATUS_STOPUSE;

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
        public string J3UpUserRejectRestart(Entitry.StopUse StopUse)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_USING SET USER_CHECK_RESTART_BY=:USER_CHECK_RESTART_BY,USER_CHECK_RESTART_DATE=:USER_CHECK_RESTART_DATE
,STATUS_USING=:STATUS_USING,REJECT_REASON=:REJECT_REASON WHERE STOCK_ID = '" + StopUse.STOCK_ID + "' AND TIMES = '" + StopUse.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":USER_CHECK_RESTART_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":USER_CHECK_RESTART_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = StopUse.STATUS_STOPUSE;
                    com.Parameters.Add(":REJECT_REASON", OracleDbType.Varchar2).Value = StopUse.REJECT_REASON;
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
        //--------------------------------------------------------------------------------------

        //J3Up PDE Check restart ---------------------------------------------------------------
        public DataTable GetJ3UpPDEApproveRestart()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT V_STOCK.DEPT_ABB_NAME,T_STJIG_USING.TIMES,T_STJIG_USING.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,T_STJIG_USING.REASON,");
            sb.Append(" T_STJIG_STATUS_USING.USIGN_NAME,T1.FIRST_NAME AS STOP_BY,T_STJIG_USING.STOP_DATE,T_STJIG_USING.TIMES");
            sb.Append(" FROM T_STJIG_USING LEFT JOIN T_STJIG_MEMBER T1");
            sb.Append(" ON T_STJIG_USING.STOP_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_USING.STOCK_ID = V_STOCK.STOCK_ID");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_USING ON  T_STJIG_USING.STATUS_USING = T_STJIG_STATUS_USING.USING_ID");
            sb.Append(" WHERE STATUS_USING = '7'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public string J3UpPDEApproveRestart(Entitry.StopUse StopUse)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_USING SET PDE_APPROVE_RESTART_BY=:PDE_APPROVE_RESTART_BY,PDE_APPROVE_RESTART_DATE=:PDE_APPROVE_RESTART_DATE
,STATUS_USING=:STATUS_USING WHERE STOCK_ID = '" + StopUse.STOCK_ID + "' AND TIMES = '" + StopUse.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":PDE_CHECK_RESTART_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":PDE_CHECK_RESTART_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = StopUse.STATUS_STOPUSE;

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
        public string J3UpPDERejectRestart(Entitry.StopUse StopUse)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_USING SET PDE_APPROVE_RESTART_BY=:PDE_APPROVE_RESTART_BY,PDE_APPROVE_RESTART_DATE=:PDE_APPROVE_RESTART_DATE
,STATUS_USING=:STATUS_USING,REJECT_REASON=:REJECT_REASON WHERE STOCK_ID = '" + StopUse.STOCK_ID + "' AND TIMES = '" + StopUse.TIMES + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":PDE_APPROVE_RESTART_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":PDE_APPROVE_RESTART_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                    com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = StopUse.STATUS_STOPUSE;
                    com.Parameters.Add(":REJECT_REASON", OracleDbType.Varchar2).Value = StopUse.REJECT_REASON;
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
        //--------------------------------------------------------------------------------------


        //Complete Restart ---------------------------------------------------------------------
        public DataTable GetAllCompletedRestart()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT V_STOCK.DEPT_ABB_NAME,T_STJIG_USING.TIMES,T_STJIG_USING.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,T_STJIG_USING.REASON,");
            sb.Append(" T_STJIG_STATUS_USING.USIGN_NAME,T1.FIRST_NAME AS STOP_BY,T_STJIG_USING.STOP_DATE,T_STJIG_USING.TIMES");
            sb.Append(" FROM T_STJIG_USING LEFT JOIN T_STJIG_MEMBER T1");
            sb.Append(" ON T_STJIG_USING.STOP_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_USING.STOCK_ID = V_STOCK.STOCK_ID");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_USING ON  T_STJIG_USING.STATUS_USING = T_STJIG_STATUS_USING.USING_ID");
            sb.Append(" WHERE STATUS_USING = '8'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetCompletedRestart(String stockID)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT V_STOCK.DEPT_ABB_NAME,T_STJIG_USING.TIMES,T_STJIG_USING.STOCK_ID,V_STOCK.JIG_CODE,V_STOCK.JIG_NAME,V_STOCK.JIGRANK,V_STOCK.REV_INSTOCK,T_STJIG_USING.REASON,");
            sb.Append(" T_STJIG_STATUS_USING.USIGN_NAME,T1.FIRST_NAME AS STOP_BY,T_STJIG_USING.STOP_DATE,T_STJIG_USING.TIMES");
            sb.Append(" FROM T_STJIG_USING LEFT JOIN T_STJIG_MEMBER T1");
            sb.Append(" ON T_STJIG_USING.STOP_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN V_STOCK ON T_STJIG_USING.STOCK_ID = V_STOCK.STOCK_ID");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_USING ON  T_STJIG_USING.STATUS_USING = T_STJIG_STATUS_USING.USING_ID");
            sb.Append(" WHERE T_STJIG_USING.STOCK_ID = '" + stockID + "' AND STATUS_USING = '8'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public string CompletedRestart(List<Entitry.StopUse> StopUse)
        {

            OracleTransaction tran = null;
            string strReturn = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in StopUse)
            {

                string strSQL = null;
                strSQL = @"UPDATE T_STJIG_USING SET COMPLETE_RESTART_BY=:COMPLETE_RESTART_BY,COMPLETE_RESTART_DATE=:COMPLETE_RESTART_DATE
,STATUS_USING=:STATUS_USING WHERE STOCK_ID = '" + Value.STOCK_ID + "' AND TIMES = '" + Value.TIMES + "'";


                string strSQL1 = null;
                strSQL1 = @"UPDATE T_STJIG_STOCK SET LOCATION =:LOCATION WHERE  STOCK_ID = '" + Value.STOCK_ID + "'";

                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":COMPLETE_RESTART_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                        com.Parameters.Add(":COMPLETE_RESTART_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                        com.Parameters.Add(":STATUS_USING", OracleDbType.Varchar2).Value = Value.STATUS_STOPUSE;


                        com.ExecuteNonQuery();
                    };

                    using (OracleCommand com = new OracleCommand(strSQL1, con))
                    {
                        com.Parameters.Add(":LOCATION", OracleDbType.Varchar2).Value = "Using";
                        com.ExecuteNonQuery();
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

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return strReturn;
        }
        //--------------------------------------------------------------------------------------

    }
}