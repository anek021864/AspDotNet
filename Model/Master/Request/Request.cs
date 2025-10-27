using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Master.Request
{
    public class Request
    {

        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        BindData BindData = new BindData();
        public DataTable GetRequest()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM T_STJIG_REQUEST");
            sb.Append(" ORDER BY REQUEST_WC ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public String SetRequest(String REQUEST_WC, String REQUEST_NAME)
        {
            OracleTransaction tran = null; 
            sb.Remove(0, sb.Length);
            sb.Append(@"INSERT INTO T_STJIG_REQUEST (REQUEST_WC,REQUEST_NAME) values (:REQUEST_WC,:REQUEST_NAME)");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":REQUEST_WC", OracleDbType.Varchar2).Value = REQUEST_WC;
                    com.Parameters.Add(":REQUEST_NAME", OracleDbType.Varchar2).Value = REQUEST_NAME;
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
        public String UpdateRequest(String REQUEST_WC, String REQUEST_NAME)
        {
            OracleTransaction tran = null;
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_REQUEST SET  REQUEST_NAME =:REQUEST_NAME");
            sb.Append(" WHERE REQUEST_WC ='" + REQUEST_WC + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":REQUEST_NAME", OracleDbType.Varchar2, 255).Value = REQUEST_NAME;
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
        public String DeleteRequest(String REQUEST_WC)
        {
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                OracleCommand objCmd = new OracleCommand();
                String command = null;
                command = "DELETE FROM T_STJIG_REQUEST WHERE REQUEST_WC ='" + REQUEST_WC + "' ";
                objCmd = new OracleCommand(command, con);
                objCmd.ExecuteNonQuery();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }
        }
    }
}