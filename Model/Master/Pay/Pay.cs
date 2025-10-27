using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Master.Pay
{
    public class Pay
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        BindData BindData = new BindData();
        public DataTable GetPay()
        { 
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM T_STJIG_PAY"); 
            sb.Append(" ORDER BY PAY_ID ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public String SetPay(String PAY_ID,String PAY_NAME)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            sb.Remove(0, sb.Length);
            sb.Append(@"INSERT INTO T_STJIG_PAY (PAY_ID,PAY_NAME) values (:PAY_ID,:PAY_NAME)");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":PAY_ID", OracleDbType.Varchar2).Value = PAY_ID;
                    com.Parameters.Add(":PAY_NAME", OracleDbType.Varchar2).Value = PAY_NAME; 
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
        public String UpdatePay(String PAY_ID, String PAY_NAME)
        {
            OracleTransaction tran = null; 
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_PAY SET  PAY_NAME =:PAY_NAME"); 
            sb.Append(" WHERE PAY_ID ='" + PAY_ID + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                { 
                    com.Parameters.Add(":PAY_NAME", OracleDbType.Varchar2, 255).Value = PAY_NAME;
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
        public String DeletePay(String PAY_ID)
        {
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                OracleCommand objCmd = new OracleCommand();
                String command = null;
                command = "DELETE FROM T_STJIG_PAY WHERE PAY_ID ='" + PAY_ID + "' ";
                objCmd = new OracleCommand(command, con);
                objCmd.ExecuteNonQuery();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }
        }

      
    }
}