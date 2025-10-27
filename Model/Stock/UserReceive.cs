using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Stock
{
    public class UserReceive
    {
        private StringBuilder sb = new StringBuilder();
        Model.BindData BindData = new BindData();
        DataTable dt = new DataTable();
        public DataTable Stock(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * From v_stock where STATUS_STOCK = 'Sending'");
            if (Column != "0")
            {
                sb.Append("and " + Column + " = '" + Keyword + "' ");
            }
            sb.Append("order by JIG_CODE,TO_NUMBER(JIGNUMBER, '999999') ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public bool SetUserReceive(List<Entitry.UserReceive> UserReceive)
        {
            OracleTransaction tran = null;
            Boolean CheckReceive = true;



            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in UserReceive)
            {
                string strSQL = null;
                strSQL = "UPDATE T_STJIG_STOCK SET  STATUS_STOCK =:STATUS_STOCK,USERRECEIVE =:USERRECEIVE,DATE_USERRECEIVE=:DATE_USERRECEIVE,WC_INSTOCK=:WC_INSTOCK,DEP_INSTOCK=:DEP_INSTOCK WHERE t_stjig_stock.stock_id ='" + Value.STOCK_ID + "'";
                string strSQL1 = null;
                strSQL1 = "UPDATE t_stjig_stock SET rev_instock=:rev_instock,modifyjig=:modifyjig WHERE stock_id ='" + Value.STOCK_ID + "'";
                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":STATUS_STOCK", OracleDbType.Varchar2).Value = Value.STATUS_STOCK;
                        com.Parameters.Add(":USERRECEIVE", OracleDbType.Varchar2).Value = Value.USERRECEIVE;
                        com.Parameters.Add(":DATE_DEBUGING", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                        com.Parameters.Add(":WC_INSTOCK", OracleDbType.Varchar2).Value = Value.WC_INSTOCK;
                        com.Parameters.Add(":DEP_INSTOCK", OracleDbType.Varchar2).Value = Value.DEP_INSTOCK;
                        com.ExecuteNonQuery();
                    };
                }
                catch (Exception ex)
                {
                    CheckReceive = false;
                    break;
                }
                if (Value.MODIFY_JIG == "Modify")
                {
                    try
                    {
                        using (OracleCommand com = new OracleCommand(strSQL1, con))
                        {
                            com.Parameters.Add(":rev_instock", OracleDbType.Varchar2).Value = Value.REV_LASTEST;
                            com.Parameters.Add(":modifyjig", OracleDbType.Varchar2).Value = "Finish";
                            com.ExecuteNonQuery();
                        };
                    }
                    catch (Exception ex)
                    {
                        CheckReceive = false;
                        break;
                    }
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

        public bool UpdateRevision(String Stock_ID, String Rev)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"UPDATE t_stjig_stock SET 
                                              rev_instock=:rev_instock,modifyjig=:modifyjig
                                            WHERE stock_id ='" + Stock_ID + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {


                    com.Parameters.Add(":rev_instock", OracleDbType.Varchar2).Value = Rev;
                    com.Parameters.Add(":modifyjig", OracleDbType.Varchar2).Value = "Finish";
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }
        }
    }
   
}