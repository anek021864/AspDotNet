using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Master.Sending
{

    public class Sendinig
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        BindData BindData = new BindData();


        public DataTable GetDataControlSending()
        {
            
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM T_STJIG_SENDING_CONTROL"); 
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetDataRunNumberSending(String P1, String P2,String P3)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT  * ");
            sb.Append(" FROM T_STJIG_SENDING_CONTROL ");
            sb.Append(" WHERE POSITION1 = '" + P1 + "' AND POSITION2 = '" + P2 + "' AND POSITION3 = '" + P3 + "' AND SENDING_NUMBER LIKE '" + P1 + P2 + P3 + DateTime.Now.ToString("yy") + "%'");
            sb.Append(" ORDER BY  TO_NUMBER(RUN_NUMBER, '999') DESC");
 
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetDataRunNumberTDM()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT  * ");
            sb.Append(" FROM T_STJIG_TDM_CONTROL "); 
            sb.Append(" ORDER BY  TO_NUMBER(RUN_NUMBER, '9999999') DESC");

            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetDataNumberSending(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT  T_STJIG_MODEL.MODEL,T_STJIG_SENDING_FORMAT.POSITION1,T_STJIG_SENDING_FORMAT.POSITION2,T_STJIG_SENDING_FORMAT.POSITION3");
            sb.Append(" FROM T_STJIG_MODEL LEFT JOIN T_STJIG_SENDING_FORMAT ON T_STJIG_MODEL.MODEL = T_STJIG_SENDING_FORMAT.MODEL");


            if (Keyword != string.Empty)
            {
                sb.Append(" where T_STJIG_MODEL.MODEL like '%" + Keyword + "%'");
            }

            sb.Append(" GROUP BY T_STJIG_MODEL.MODEL,T_STJIG_SENDING_FORMAT.POSITION1,T_STJIG_SENDING_FORMAT.POSITION2,T_STJIG_SENDING_FORMAT.POSITION3");
            sb.Append(" ORDER BY T_STJIG_MODEL.MODEL");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetDataModelForSending(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT  T_STJIG_MODEL.MODEL,T_STJIG_SENDING_FORMAT.POSITION1,T_STJIG_SENDING_FORMAT.POSITION2,T_STJIG_SENDING_FORMAT.POSITION3");
            sb.Append(" FROM T_STJIG_MODEL LEFT JOIN T_STJIG_SENDING_FORMAT ON T_STJIG_MODEL.MODEL = T_STJIG_SENDING_FORMAT.MODEL");


            if (Keyword != string.Empty)
            {
                sb.Append(" where T_STJIG_MODEL.MODEL like '%" + Keyword + "%'");
            }

            sb.Append(" GROUP BY T_STJIG_MODEL.MODEL,T_STJIG_SENDING_FORMAT.POSITION1,T_STJIG_SENDING_FORMAT.POSITION2,T_STJIG_SENDING_FORMAT.POSITION3");
            sb.Append(" ORDER BY T_STJIG_MODEL.MODEL");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetDataModelForSendingNew(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT  T_STJIG_MODEL_NAME.MODEL_ID,T_STJIG_SENDING_FORMAT.POSITION1,T_STJIG_SENDING_FORMAT.POSITION2,T_STJIG_SENDING_FORMAT.POSITION3");
            sb.Append("  FROM T_STJIG_MODEL_NAME LEFT JOIN T_STJIG_SENDING_FORMAT ON T_STJIG_MODEL_NAME.MODEL_ID = T_STJIG_SENDING_FORMAT.MODEL");


            if (Keyword != string.Empty)
            {
                sb.Append(" where T_STJIG_MODEL_NAME.MODEL_ID like '%" + Keyword + "%'");
            }

            //sb.Append(" GROUP BY T_STJIG_MODEL.MODEL,T_STJIG_SENDING_FORMAT.POSITION1,T_STJIG_SENDING_FORMAT.POSITION2,T_STJIG_SENDING_FORMAT.POSITION3");
            sb.Append(" ORDER BY T_STJIG_MODEL_NAME.MODEL_ID");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetDataSendingFormat(String Model)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM T_STJIG_SENDING_FORMAT");
            sb.Append(" WHERE MODEL = '" + Model + "'");
            sb.Append(" ORDER BY MODEL ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public String InsertFormatSending(Entitry.Master.SendingFormat SendingFormat)
        {
            OracleTransaction tran = null; 
            sb.Remove(0, sb.Length);
            sb.Append(@"INSERT INTO T_STJIG_SENDING_FORMAT (MODEL,POSITION1,POSITION2,POSITION3) values (:MODEL,:POSITION1,:POSITION2,:POSITION3)");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = SendingFormat.MODEL;
                    com.Parameters.Add(":POSITION1", OracleDbType.Varchar2).Value = SendingFormat.POSITION1;
                    com.Parameters.Add(":POSITION2", OracleDbType.Varchar2).Value = SendingFormat.POSITION2;
                    com.Parameters.Add(":POSITION3", OracleDbType.Varchar2).Value = SendingFormat.POSITION3;
                     
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }
            finally { con.Close(); }

        }
        public String InsertSendingNumber(Entitry.Master.SendingRunNumber SendingRunNumber)
        {
            OracleTransaction tran = null;
            sb.Remove(0, sb.Length);
            sb.Append(@"INSERT INTO T_STJIG_SENDING_CONTROL (MODEL,POSITION1,POSITION2,POSITION3,RUN_NUMBER,SENDING_NUMBER,PR_NUMBER,ROUTE_STATUS,PRINT_BY,PRINT_DATE,ORDER_ID) values (:MODEL,:POSITION1,:POSITION2,:POSITION3,:RUN_NUMBER,:SENDING_NUMBER,:PR_NUMBER,:ROUTE_STATUS,:PRINT_BY,:PRINT_DATE,:ORDER_ID)");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = SendingRunNumber.MODEL;
                    com.Parameters.Add(":POSITION1", OracleDbType.Varchar2).Value = SendingRunNumber.POSITION1;
                    com.Parameters.Add(":POSITION2", OracleDbType.Varchar2).Value = SendingRunNumber.POSITION2;
                    com.Parameters.Add(":POSITION3", OracleDbType.Varchar2).Value = SendingRunNumber.POSITION3;
                    com.Parameters.Add(":RUN_NUMBER", OracleDbType.Varchar2).Value = SendingRunNumber.RUN_NUMBER;
                    com.Parameters.Add(":SENDING_NUMBER", OracleDbType.Varchar2).Value = SendingRunNumber.SENDING_NUMBER;
                    com.Parameters.Add(":PR_NUMBER", OracleDbType.Varchar2).Value = SendingRunNumber.PR_NUMBER;
                    com.Parameters.Add(":ROUTE_STATUS", OracleDbType.Varchar2).Value = "1";
                    com.Parameters.Add(":PRINT_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":PRINT_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyyy");
                    com.Parameters.Add(":ORDER_ID", OracleDbType.Varchar2).Value = SendingRunNumber.ORDER_ID;
                  
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }
            finally { con.Close(); }

        }
        public String InsertTDMNumber(Entitry.Master.TDMRunNumber TDMRunNumber)
        {
            OracleTransaction tran = null;
            sb.Remove(0, sb.Length);
            sb.Append(@"INSERT INTO T_STJIG_TDM_CONTROL (TDM_NO,MODEL,STATUS,ORDER_ID,RUN_NUMBER) values (:TDM_NO,:MODEL,:STATUS,:ORDER_ID,:RUN_NUMBER)");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":TDM_NO", OracleDbType.Varchar2).Value = TDMRunNumber.TDM_NO;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = TDMRunNumber.MODEL;
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = TDMRunNumber.STATUS;
                    com.Parameters.Add(":ORDER_ID", OracleDbType.Varchar2).Value = TDMRunNumber.ORDER_ID;
                    com.Parameters.Add(":RUN_NUMBER", OracleDbType.Varchar2).Value = TDMRunNumber.RUN_NUMBER;
                  
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }
            finally { con.Close(); }

        }
        public String UpdateFormatSending(Entitry.Master.SendingFormat SendingFormat)
        {
            OracleTransaction tran = null;
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_SENDING_FORMAT SET  POSITION1 =:POSITION1,POSITION2=:POSITION2,POSITION3=:POSITION3");
            sb.Append(" WHERE MODEL ='" + SendingFormat.MODEL + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":POSITION1", OracleDbType.Varchar2).Value = SendingFormat.POSITION1;
                    com.Parameters.Add(":POSITION2", OracleDbType.Varchar2).Value = SendingFormat.POSITION2;
                    com.Parameters.Add(":POSITION3", OracleDbType.Varchar2).Value = SendingFormat.POSITION3;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }
            finally { con.Close(); }
        }
    }
}