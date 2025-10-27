using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Stock
{
    public class Debug
    {
        private StringBuilder sb = new StringBuilder();
        Model.BindData BindData = new BindData();
        DataTable dt = new DataTable();
        public DataTable Stock(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * From v_stock where STATUS_STOCK = 'Received' ");
            if (Column != "0")
            {
                sb.Append("and " + Column + " = '" + Keyword + "' ");
            } 
            sb.Append("order by JIG_CODE,TO_NUMBER(JIGNUMBER, '999999') ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public bool Debuged(List<Entitry.Debug> Debug)
        {
            OracleTransaction tran = null;
            Boolean CheckReceive = true;



            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in Debug)
            {
                string strSQL = null;
                strSQL = "UPDATE T_STJIG_STOCK SET  STATUS_STOCK =:STATUS,MEMBER_DEBUGING =:MEMBER_DEBUGING,DATE_DEBUGING=:DATE_DEBUGING WHERE t_stjig_stock.stock_id ='" + Value.STOCK_ID+"'";
                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":STATUS", OracleDbType.Varchar2, 255).Value = Value.STATUS;
                        com.Parameters.Add(":MEMBER_DEBUGING", OracleDbType.Varchar2, 255).Value =Value.MEMBER_DEBUGING;
                        com.Parameters.Add(":DATE_DEBUGING", OracleDbType.Varchar2, 255).Value = DateTime.Now.ToString("yyyy-MM-dd");
                        com.ExecuteNonQuery();
                    };
                }
                catch (Exception ex)
                {
                    CheckReceive = false;
                    break;
                }

            }
            if (CheckReceive)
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
    }
}