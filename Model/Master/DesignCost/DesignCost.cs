using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Master.DesignCost
{
    public class DesignCost
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        BindData BindData = new BindData();
        public DataTable GetDesignCost()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM T_STJIG_DESIGN_COST");
            sb.Append(" ORDER BY DESIGN_COST_ID ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public String SetDesignCost(String DESIGN_COST_ID, String DESIGN_COST_RATE)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            sb.Remove(0, sb.Length);
            sb.Append(@"INSERT INTO T_STJIG_DESIGN_COST (DESIGN_COST_ID,DESIGN_COST_RATE) values (:DESIGN_COST_ID,:DESIGN_COST_RATE)");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":DESIGN_COST_ID", OracleDbType.Varchar2).Value = DESIGN_COST_ID;
                    com.Parameters.Add(":DESIGN_COST_RATE", OracleDbType.Varchar2).Value = DESIGN_COST_RATE;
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
        public String UpdateDesignCost(String DESIGN_COST_ID, String DESIGN_COST_RATE)
        {
            OracleTransaction tran = null;
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_DESIGN_COST SET  DESIGN_COST_RATE =:DESIGN_COST_RATE");
            sb.Append(" WHERE DESIGN_COST_ID ='" + DESIGN_COST_ID + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":DESIGN_COST_RATE", OracleDbType.Varchar2).Value = DESIGN_COST_RATE;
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