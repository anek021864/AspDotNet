using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Stock
{
    public class Sending
    {
        private StringBuilder sb = new StringBuilder();
        Model.BindData BindData = new BindData();
        DataTable dt = new DataTable();
        public DataTable GetSending(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * From v_stock where  STATUS_STOCK = 'Debuged'");
            if (Column != "0")
            {
                sb.Append(" and " + Column + " = '" + Keyword + "' ");
            }
            sb.Append(" order by JIG_CODE,TO_NUMBER(JIGNUMBER, '999999') ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public bool SetSending(List<Entitry.Sending> Sending)
        {
            OracleTransaction tran = null;
            Boolean CheckReceive = true;



            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in Sending)
            {
                string strSQL = null;
                strSQL = "UPDATE T_STJIG_STOCK SET  STATUS_STOCK =:STATUS,MEMBER_SENDING=:MEMBER_SENDING,DATE_SENDING=:DATE_SENDING WHERE t_stjig_stock.stock_id ='" + Value.STOCK_ID + "'";

                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = Value.STATUS;
                        com.Parameters.Add(":MEMBER_SENDING", OracleDbType.Varchar2).Value = Value.MEMBER_SENDING;
                        com.Parameters.Add(":DATE_SENDING", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                       //com.Parameters.Add(":USERRECEIVE", OracleDbType.Varchar2).Value = Value.USERRECEIVE;
                       //com.Parameters.Add(":DATE_USERRECEIVE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                       //com.Parameters.Add(":WC_INSTOCK", OracleDbType.Varchar2).Value = Value.WC_INSTOCK;
                       //com.Parameters.Add(":DEP_INSTOCK", OracleDbType.Varchar2).Value = Value.DEP_INSTOCK;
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