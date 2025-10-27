using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.RepairHistory
{
    public class Repair
    {
        private StringBuilder sb = new StringBuilder();
        Model.BindData BindData = new BindData();
        DataTable dt = new DataTable();

        public DataTable Stock(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * From v_stock ");
            if (Column != "0")
            {
                sb.Append("where " + Column + " = '" + Keyword + "' ");
            }
            sb.Append("order by JIG_CODE,TO_NUMBER(JIGNUMBER, '999999') ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable CategoryRepair()
        {
            sb.Remove(0, sb.Length);
            sb.Append("select * from t_stjig_repair_category"); 
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable DataRepair(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" select  v_stock.STOCK_ID,v_stock.jig_name,v_stock.jig_code,v_stock.JIGRANK,t_stjig_history_repair.PDF,T_STJIG_MEMBER.FIRST_NAME,t_stjig_history_repair.WORKTIME,T_STJIG_REPAIR_CATEGORY.CATEGORY_NAME,t_stjig_history_repair.trouble,t_stjig_history_repair.action,t_stjig_history_repair.case,t_stjig_history_repair.repair_by,t_stjig_history_repair.date_repair,T_STJIG_REPAIR_CATEGORY.CATEGORY_ID,T_STJIG_HISTORY_REPAIR.SCHEDULE");
            sb.Append(" from T_STJIG_HISTORY_REPAIR LEFT JOIN V_STOCK ON t_stjig_history_repair.stock_id = v_stock.stock_id LEFT JOIN T_STJIG_MEMBER ON t_stjig_history_repair.REPAIR_BY = T_STJIG_MEMBER.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_REPAIR_CATEGORY ON t_stjig_history_repair.CATEGORY_ID = T_STJIG_REPAIR_CATEGORY.CATEGORY_ID");
            if (Column != "0" && Keyword !="")
            {
                sb.Append(" where T_STJIG_HISTORY_REPAIR." + Column + " = '" + Keyword + "' ");
            }
            sb.Append(" order by t_stjig_history_repair.date_repair desc");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable DataSeemoreRepair(String STOCK_ID, String DATE_REPAIR)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" select T_STJIG_REPAIR_CATEGORY.CATEGORY_ID,T_STJIG_REPAIR_CATEGORY.CATEGORY_NAME,T_STJIG_HISTORY_REPAIR.SCHEDULE,t_stjig_history_repair.WORKTIME,t_stjig_history_repair.COOPERATED,T_STJIG_MEMBER.FIRST_NAME,v_stock.jig_name,v_stock.jig_code,v_stock.jigrank,v_stock.stock_id,t_stjig_history_repair.trouble,t_stjig_history_repair.repair_by,t_stjig_history_repair.date_repair,t_stjig_history_repair.trouble,t_stjig_history_repair.action,t_stjig_history_repair.case,t_stjig_history_repair.IMG,t_stjig_history_repair.PDF");
            sb.Append(" from T_STJIG_HISTORY_REPAIR LEFT JOIN V_STOCK ON t_stjig_history_repair.stock_id = v_stock.stock_id LEFT JOIN T_STJIG_MEMBER ON t_stjig_history_repair.REPAIR_BY = T_STJIG_MEMBER.EMPNO ");
            sb.Append(" LEFT JOIN T_STJIG_REPAIR_CATEGORY ON t_stjig_history_repair.CATEGORY_ID = T_STJIG_REPAIR_CATEGORY.CATEGORY_ID");


            sb.Append(" where T_STJIG_HISTORY_REPAIR.STOCK_ID = '" + STOCK_ID + "' AND T_STJIG_HISTORY_REPAIR.DATE_REPAIR='"+DATE_REPAIR+"' ");
          
            sb.Append("order by t_stjig_history_repair.date_repair desc");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public String InsertHistory(Entitry.RepairHistory RepairHistory,String IMG,String PDF,String Date_Repair)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            sb.Remove(0, sb.Length);
            sb.Append(@"INSERT INTO T_STJIG_HISTORY_REPAIR (STOCK_ID,ACTION,CASE,DATE_REPAIR,REPAIR_BY,TROUBLE,IMG,PDF,WORKTIME,COOPERATED,SCHEDULE,CATEGORY_ID) values (:STOCK_ID,:ACTION,:CASE,:DATE_REPAIR,:REPAIR_BY,:TROUBLE,:IMG,:PDF,:WORKTIME,:COOPERATED,:SCHEDULE,:CATEGORY_ID)");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":STOCK_ID", OracleDbType.Varchar2).Value = RepairHistory.STOCK_ID;
                    com.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = RepairHistory.ACTION;
                    com.Parameters.Add(":CASE", OracleDbType.Varchar2).Value = RepairHistory.CASE;
                    com.Parameters.Add(":DATE_REPAIR", OracleDbType.Varchar2).Value = Date_Repair;
                    com.Parameters.Add(":REPAIR_BY", OracleDbType.Varchar2).Value = RepairHistory.REPAIR_BY;
                    com.Parameters.Add(":TROUBLE", OracleDbType.Varchar2).Value = RepairHistory.TROUBLE;
                    com.Parameters.Add(":IMG", OracleDbType.Varchar2).Value = IMG;
                    com.Parameters.Add(":PDF", OracleDbType.Varchar2).Value = PDF;
                    com.Parameters.Add(":WORKTIME", OracleDbType.Varchar2).Value = RepairHistory.WORKTIME;
                    com.Parameters.Add(":COOPERATED", OracleDbType.Varchar2).Value = RepairHistory.COOPERATED;
                    com.Parameters.Add(":SCHEDULE", OracleDbType.Varchar2).Value = RepairHistory.SCHEDULE;
                    com.Parameters.Add(":CATEGORY_ID", OracleDbType.Varchar2).Value = RepairHistory.CATEGORY_ID;
                 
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

        public String UpdateHistory(Entitry.RepairHistory RepairHistory, String IMG, String PDF, String Date_Repair)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            sb.Remove(0, sb.Length);
            sb.Append(@"UPDATE  T_STJIG_HISTORY_REPAIR SET ACTION=:ACTION,CASE=:CASE,REPAIR_BY=:REPAIR_BY,TROUBLE=:TROUBLE,WORKTIME=:WORKTIME,COOPERATED=:COOPERATED,CATEGORY_ID=:CATEGORY_ID,SCHEDULE=:SCHEDULE");

            if (IMG != String.Empty)
            {
                sb.Append(" ,IMG=:IMG"); 
            }
            if (PDF != string.Empty)
            {
                sb.Append(" ,PDF=:PDF ");
            } 
            sb.Append("  WHERE  STOCK_ID='" + RepairHistory.STOCK_ID + "' AND DATE_REPAIR = '" + RepairHistory.DATE_REPAIR + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                   
                    com.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = RepairHistory.ACTION;
                    com.Parameters.Add(":CASE", OracleDbType.Varchar2).Value = RepairHistory.CASE; 
                    com.Parameters.Add(":REPAIR_BY", OracleDbType.Varchar2).Value = RepairHistory.REPAIR_BY;
                    com.Parameters.Add(":TROUBLE", OracleDbType.Varchar2).Value = RepairHistory.TROUBLE;
                    com.Parameters.Add(":WORKTIME", OracleDbType.Varchar2).Value = RepairHistory.WORKTIME;
                    com.Parameters.Add(":COOPERATED", OracleDbType.Varchar2).Value = RepairHistory.COOPERATED;
                    com.Parameters.Add(":CATEGORY_ID", OracleDbType.Varchar2).Value = RepairHistory.CATEGORY_ID;
                    com.Parameters.Add(":SCHEDULE", OracleDbType.Varchar2).Value = RepairHistory.SCHEDULE;
                    if (IMG != String.Empty)
                    {
                        com.Parameters.Add(":IMG", OracleDbType.Varchar2).Value = IMG;
                    }
                    if (PDF != string.Empty)
                    {
                        com.Parameters.Add(":PDF", OracleDbType.Varchar2).Value = PDF;
                    } 

                 
                  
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