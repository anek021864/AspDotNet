using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.ControlBudget
{
    public class Budget
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable SelectDataBudgetControl()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT * FROM T_STJIG_CONTROL_BUDGET");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }
        public DataTable SelectDataBudgetControlEP()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT * FROM T_STJIG_CONTROL_BUDGET_EP");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }
        public DataTable SelectDataPlaningBudgetControl(String Model,String BG)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT * FROM T_STJIG_CONTROL_BUDGET WHERE BUDGET_CODE='"+BG+ "' AND MODEL='"+Model+"'");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }

        public DataTable SelectDataPlaningBudgetEPControl(String YEAR_BUDGET, String BG,String PAY)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT * FROM T_STJIG_CONTROL_BUDGET_EP WHERE BUDGET_CODE='" + BG + "' AND YEAR_BUDGET='" + YEAR_BUDGET + "' AND MODEL='"+PAY+"'");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }

        public String InsertBudgetEquipment(String Model,String BGCode,String Year)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            sb.Remove(0, sb.Length);
            sb.Append(@"INSERT INTO T_STJIG_CONTROL_BUDGET (YEAR_BUDGET,MODEL,BUDGET_CODE) values (:YEAR_BUDGET,:MODEL,:BUDGET_CODE)");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":YEAR_BUDGET", OracleDbType.Varchar2, 255).Value = Year;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2, 255).Value = Model;
                    com.Parameters.Add(":BUDGET_CODE", OracleDbType.Varchar2, 255).Value = BGCode; 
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

        public String DeleteBudgetEquipment(String Model, String BGCode, String Year)
        {
            OracleTransaction tran = null;
            sb.Remove(0, sb.Length);
            sb.Append("DELETE FROM T_STJIG_CONTROL_BUDGET WHERE  MODEL = :MODEL AND BUDGET_CODE =: BUDGET_CODE");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                   // com.Parameters.Add(":YEAR_BUDGET", OracleDbType.Varchar2, 255).Value = Year;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2, 255).Value = Model;
                    com.Parameters.Add(":BUDGET_CODE", OracleDbType.Varchar2, 255).Value = BGCode;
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

        public String InsertBudgetExpend(String Model, String BGCode, String Year)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            sb.Remove(0, sb.Length);
            sb.Append(@"INSERT INTO T_STJIG_CONTROL_BUDGET_EP (YEAR_BUDGET,MODEL,BUDGET_CODE) values (:YEAR_BUDGET,:MODEL,:BUDGET_CODE)");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":YEAR_BUDGET", OracleDbType.Varchar2, 255).Value = Year;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2, 255).Value = Model;
                    com.Parameters.Add(":BUDGET_CODE", OracleDbType.Varchar2, 255).Value = BGCode;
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

        public String DeleteBudgetExpend(String Model, String BGCode, String Year)
        {
            OracleTransaction tran = null;
            sb.Remove(0, sb.Length);
            sb.Append("DELETE FROM T_STJIG_CONTROL_BUDGET_EP WHERE YEAR_BUDGET= :YEAR_BUDGET AND MODEL = :MODEL AND BUDGET_CODE =: BUDGET_CODE");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":YEAR_BUDGET", OracleDbType.Varchar2, 255).Value = Year;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2, 255).Value = Model;
                    com.Parameters.Add(":BUDGET_CODE", OracleDbType.Varchar2, 255).Value = BGCode;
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



        public String PlaningBudgetExpend(Model.ControlBudget.EntityBudget EntityBudget)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_CONTROL_BUDGET_EP SET ");
            sb.Append(" M01P =: M01P,M02P =: M02P,M03P =: M03P,M04P =: M04P,M05P =: M05P,M06P =: M06P,M07P =: M07P,");
            sb.Append(" M08P =: M08P,M09P =: M09P,M10P =: M10P,M11P =: M11P,M12P =: M12P");
            sb.Append(" WHERE BUDGET_CODE = '"+EntityBudget.BUDGET_CODE+ "' AND YEAR_BUDGET = '"+EntityBudget.YEAR_BUDGET+"' AND MODEL='"+EntityBudget.Model+"'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":M01P", OracleDbType.Varchar2).Value = EntityBudget.M01P;
                    com.Parameters.Add(":M02P", OracleDbType.Varchar2).Value = EntityBudget.M02P;
                    com.Parameters.Add(":M03P", OracleDbType.Varchar2).Value = EntityBudget.M03P;
                    com.Parameters.Add(":M04P", OracleDbType.Varchar2).Value = EntityBudget.M04P;
                    com.Parameters.Add(":M05P", OracleDbType.Varchar2).Value = EntityBudget.M05P;
                    com.Parameters.Add(":M06P", OracleDbType.Varchar2).Value = EntityBudget.M06P;
                    com.Parameters.Add(":M07P", OracleDbType.Varchar2).Value = EntityBudget.M07P;
                    com.Parameters.Add(":M08P", OracleDbType.Varchar2).Value = EntityBudget.M08P;
                    com.Parameters.Add(":M09P", OracleDbType.Varchar2).Value = EntityBudget.M09P;
                    com.Parameters.Add(":M10P", OracleDbType.Varchar2).Value = EntityBudget.M10P;
                    com.Parameters.Add(":M11P", OracleDbType.Varchar2).Value = EntityBudget.M11P;
                    com.Parameters.Add(":M12P", OracleDbType.Varchar2).Value = EntityBudget.M12P;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }

        }

        public String PlaningBudgetEquipment(Model.ControlBudget.EntityBudget EntityBudget)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_CONTROL_BUDGET SET ");
            sb.Append(" M01P =: M01P,M02P =: M02P,M03P =: M03P,M04P =: M04P,M05P =: M05P,M06P =: M06P,M07P =: M07P,");
            sb.Append(" M08P =: M08P,M09P =: M09P,M10P =: M10P,M11P =: M11P,M12P =: M12P");
            sb.Append(" WHERE BUDGET_CODE = '" + EntityBudget.BUDGET_CODE + "' AND Model = '" + EntityBudget.Model + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":M01P", OracleDbType.Varchar2).Value = EntityBudget.M01P;
                    com.Parameters.Add(":M02P", OracleDbType.Varchar2).Value = EntityBudget.M02P;
                    com.Parameters.Add(":M03P", OracleDbType.Varchar2).Value = EntityBudget.M03P;
                    com.Parameters.Add(":M04P", OracleDbType.Varchar2).Value = EntityBudget.M04P;
                    com.Parameters.Add(":M05P", OracleDbType.Varchar2).Value = EntityBudget.M05P;
                    com.Parameters.Add(":M06P", OracleDbType.Varchar2).Value = EntityBudget.M06P;
                    com.Parameters.Add(":M07P", OracleDbType.Varchar2).Value = EntityBudget.M07P;
                    com.Parameters.Add(":M08P", OracleDbType.Varchar2).Value = EntityBudget.M08P;
                    com.Parameters.Add(":M09P", OracleDbType.Varchar2).Value = EntityBudget.M09P;
                    com.Parameters.Add(":M10P", OracleDbType.Varchar2).Value = EntityBudget.M10P;
                    com.Parameters.Add(":M11P", OracleDbType.Varchar2).Value = EntityBudget.M11P;
                    com.Parameters.Add(":M12P", OracleDbType.Varchar2).Value = EntityBudget.M12P;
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