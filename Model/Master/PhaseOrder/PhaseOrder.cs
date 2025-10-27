using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Master.PhaseOrder
{
    public class PhaseOrder
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        BindData BindData = new BindData();
        public DataTable GetPhase()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM T_STJIG_PHASE");
            sb.Append(" ORDER BY PHASE_ID ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public String SetPhase(String PHASE_ID, String PHASE_NAME)
        {
            OracleTransaction tran = null;
            sb.Remove(0, sb.Length);
            sb.Append(@"INSERT INTO T_STJIG_PHASE (PHASE_ID,PHASE_NAME) values (:PHASE_ID,:PHASE_NAME)");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":PHASE_ID", OracleDbType.Varchar2).Value = PHASE_ID;
                    com.Parameters.Add(":PHASE_NAME", OracleDbType.Varchar2).Value = PHASE_NAME;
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
        public String UpdatePhase(String PHASE_ID, String PHASE_NAME)
        {
            OracleTransaction tran = null;
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_PHASE SET  PHASE_NAME =:PHASE_NAME");
            sb.Append(" WHERE PHASE_ID ='" + PHASE_ID + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":PHASE_NAME", OracleDbType.Varchar2).Value = PHASE_NAME;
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
        public String DeletePhase(String PHASE_ID)
        {
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                OracleCommand objCmd = new OracleCommand();
                String command = null;
                command = "DELETE FROM T_STJIG_PHASE WHERE PHASE_ID ='" + PHASE_ID + "' ";
                objCmd = new OracleCommand(command, con);
                objCmd.ExecuteNonQuery();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }
        }
    }
}