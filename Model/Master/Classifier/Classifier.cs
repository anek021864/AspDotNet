using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Master.Classifier
{
    public class Classifier
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        BindData BindData = new BindData();
        public DataTable GetClassifier()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM T_STJIG_CLASSIFIER");
            sb.Append(" ORDER BY CLASSIFIER_ID ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public String SetClassifier(String CLASSIFIER_ID, String CLASSIFIER_NAME)
        {
            OracleTransaction tran = null; 
            sb.Remove(0, sb.Length);
            sb.Append(@"INSERT INTO T_STJIG_CLASSIFIER (CLASSIFIER_ID,CLASSIFIER_NAME) values (:CLASSIFIER_ID,:CLASSIFIER_NAME)");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":CLASSIFIER_ID", OracleDbType.Varchar2).Value = CLASSIFIER_ID;
                    com.Parameters.Add(":CLASSIFIER_NAME", OracleDbType.Varchar2).Value = CLASSIFIER_NAME;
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
        public String UpdateClassifier(String CLASSIFIER_ID, String CLASSIFIER_NAME)
        {
            OracleTransaction tran = null;
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_CLASSIFIER SET  CLASSIFIER_NAME =:CLASSIFIER_NAME");
            sb.Append(" WHERE CLASSIFIER_ID ='" + CLASSIFIER_ID + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":CLASSIFIER_NAME", OracleDbType.Varchar2).Value = CLASSIFIER_NAME;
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
        public String DeleteClassifier(String CLASSIFIER_ID)
        {
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                OracleCommand objCmd = new OracleCommand();
                String command = null;
                command = "DELETE FROM T_STJIG_CLASSIFIER WHERE CLASSIFIER_ID ='" + CLASSIFIER_ID + "' ";
                objCmd = new OracleCommand(command, con);
                objCmd.ExecuteNonQuery();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }
        }
    }
}