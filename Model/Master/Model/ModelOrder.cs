using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Master.Model
{
    public class ModelOrder
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        BindData BindData = new BindData();
        public DataTable selectModelOrder(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("select distinct(model) from t_stjig_model");
            if (Keyword != string.Empty)
            {
                sb.Append(" where model like '%" + Keyword + "%'");
            }
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
   
        public DataTable selectBG(String ModelOrder)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" select bg,amount,wc from t_stjig_model where model = '" + ModelOrder + "'");
         
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public String InsertBudget(Entitry.Master.Budget Budget)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            sb.Remove(0, sb.Length);
            sb.Append(@"INSERT INTO T_STJIG_MODEL (MODEL,BG,AMOUNT,WC,DATEADD) values (:MODEL,:BG,:AMOUNT,:WC,:DATEADD)");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2, 255).Value = Budget.MODEL;
                    com.Parameters.Add(":BG", OracleDbType.Varchar2, 255).Value = Budget.BG;
                    com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2, 255).Value = Budget.AMOUNT;
                    com.Parameters.Add(":WC", OracleDbType.Varchar2, 255).Value = Budget.WC;
                    com.Parameters.Add(":DATEADD", OracleDbType.Varchar2, 255).Value = Budget.DATEADD; 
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


        public DataTable selectModelNew(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM T_STJIG_MODEL_NAME ");
            if (Keyword != string.Empty)
            {
                sb.Append("WHERE MODEL_ID like '%" + Keyword + "%'");
            }
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public String UpdateModelNew(String ModelID, String ModelName)
        {
            OracleTransaction tran = null;
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_MODEL_NAME SET  MODEL_NAME =:MODEL_NAME");
            sb.Append(" WHERE MODEL_ID ='" + ModelID + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":MODEL_NAME", OracleDbType.Varchar2).Value = ModelName;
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

        public String SetModel(String ModelID, String ModelName)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            sb.Remove(0, sb.Length);
            sb.Append(@"INSERT INTO T_STJIG_MODEL_NAME (MODEL_ID,MODEL_NAME) values (:MODEL_ID,:MODEL_NAME)");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":MODEL_ID", OracleDbType.Varchar2).Value = ModelID;
                    com.Parameters.Add(":MODEL_NAME", OracleDbType.Varchar2).Value = ModelName;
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
        public String DeleteModel(String ModelID)
        {
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                OracleCommand objCmd = new OracleCommand();
                String command = null;
                command = "DELETE FROM T_STJIG_MODEL_NAME WHERE MODEL_ID ='" + ModelID + "' ";
                objCmd = new OracleCommand(command, con);
                objCmd.ExecuteNonQuery();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }
        }

    }
}