using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Tranfer
{
    public class Tranfer_
    {
        //private StringBuilder sb = new StringBuilder();
        //Model.BindData BindData = new BindData();
        //DataTable dt = new DataTable();
        //public DataTable WaitReceive(String Column, String Keyword,String WC,String Dept)
        //{
        //    sb.Remove(0, sb.Length);
        //    sb.Append("select * from v_stock inner join t_stjig_history_tranfer on v_stock.stock_id = t_stjig_history_tranfer.stock_id ");
        //    sb.Append(" where t_stjig_history_tranfer.receive_tranfer_by   is  null and  t_stjig_history_tranfer.wc_code = '" + WC + "' and t_stjig_history_tranfer.dept_code ='" + Dept + "'");
        //    if (Column != "0" &&Keyword!="")
        //    {
        //        sb.Append("and v_stock." + Column + " = '" + Keyword + "' ");
        //    }
        //   // sb.Append("order by JIG_CODE,TO_NUMBER(JIGNUMBER, '999') ASC");
        //    dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
        //    return dt;
        //}
        //public String TranferJig(List<Entitry.Tranfer> Tranfer)
        //{
        //    OracleTransaction tran = null;
        //    String CheckReceive = "true";



        //    var con = CONNECTION.ConnectionDBoracle();
        //    tran = con.BeginTransaction();
        //    foreach (var Value in Tranfer)
        //    {



        //        string strSQL = null;
        //        strSQL = @"UPDATE T_STJIG_STOCK SET  STATUS_STOCK =:STATUS
        //                                         WHERE t_stjig_stock.stock_id ='" + Value.STOCK_ID + "'";


        //        string strSQLInsert = null;
        //        strSQLInsert = @"INSERT INTO T_STJIG_HISTORY_TRANFER (DEPT_CODE,REMARK,STOCK_ID,TRANFER_DATE,WC_CODE,TRANFER_BY,WC_OLD,DEPT_OLD) values (:DEPT_CODE,:REMARK,:STOCK_ID,:TRANFER_DATE,:WC_CODE,:TRANFER_BY,:WC_OLD,:DEPT_OLD)";

        //        try
        //        {
        //            using (OracleCommand com = new OracleCommand(strSQL, con))
        //            {
        //                com.Parameters.Add(":STATUS", OracleDbType.Varchar2, 255).Value = "Tranfer";
        //                com.ExecuteNonQuery();
        //            };


        //            using (OracleCommand comInsert = new OracleCommand(strSQLInsert, con))
        //            {
        //                comInsert.Parameters.Add(":DEPT_CODE", OracleDbType.Varchar2, 255).Value = Value.DEPT_CODE;
        //                comInsert.Parameters.Add(":REMARK", OracleDbType.Varchar2, 255).Value = "";
        //                comInsert.Parameters.Add(":STOCK_ID", OracleDbType.Varchar2).Value = Value.STOCK_ID;
        //                comInsert.Parameters.Add(":TRANFER_DATE", OracleDbType.Varchar2, 255).Value = DateTime.Now.ToString("yyyy-MM-dd/hh:mm:ss"); ;
        //                comInsert.Parameters.Add(":WC_CODE", OracleDbType.Varchar2, 255).Value = Value.WC_CODE;
        //                comInsert.Parameters.Add(":TRANFER_BY", OracleDbType.Varchar2, 255).Value = Value.TRANFER_BY;
        //                comInsert.Parameters.Add(":WC_OLD", OracleDbType.Varchar2, 255).Value = Value.WC_OLD;
        //                comInsert.Parameters.Add(":DEPT_OLD", OracleDbType.Varchar2, 255).Value = Value.DEPT_OLD; 
        //                comInsert.ExecuteNonQuery();
        //            };
        //        }
        //        catch (Exception ex)
        //        {
        //            CheckReceive = "false";
        //            break;
        //        }

        //    }
        //    if (CheckReceive=="true")
        //    {
        //        tran.Commit();

        //    }
        //    else
        //    {
        //        tran.Rollback();
        //    }
        //    con.Close();
        //    return CheckReceive;

        //}
        //public String ReceieTranferJig(List<Entitry.Tranfer> Tranfer)
        //{
        //    OracleTransaction tran = null;
        //    String CheckReceive = "true";



        //    var con = CONNECTION.ConnectionDBoracle();
        //    tran = con.BeginTransaction();
        //    foreach (var Value in Tranfer)
        //    {



        //        string strSQL = null;
        //        strSQL = @"UPDATE T_STJIG_STOCK SET  STATUS_STOCK =:STATUS,WC_INSTOCK=:WC_INSTOCK,DEP_INSTOCK=:DEP_INSTOCK
        //                                         WHERE t_stjig_stock.stock_id ='" + Value.STOCK_ID + "'";


        //        string strSQLInsert = null;
        //        strSQLInsert = @"UPDATE T_STJIG_HISTORY_TRANFER  SET RECEIVE_TRANFER_BY=:RECEIVE_TRANFER_BY,RECEIVE_TRANFER_DATE=:RECEIVE_TRANFER_DATE
                                
        //                        WHERE STOCK_ID = '" + Value.STOCK_ID + "' and TRANFER_DATE='" + Value.TRANFER_DATE + "'";

        //        try
        //        {
        //            using (OracleCommand com = new OracleCommand(strSQL, con))
        //            {
        //                com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "InLine";
        //                com.Parameters.Add(":WC_INSTOCK", OracleDbType.Varchar2).Value = Value.WC_CODE;
        //                com.Parameters.Add(":DEP_INSTOCK", OracleDbType.Varchar2).Value = Value.DEPT_CODE;
        //                com.ExecuteNonQuery();
        //            }; 
        //            using (OracleCommand comInsert = new OracleCommand(strSQLInsert, con))
        //            {
        //                comInsert.Parameters.Add(":RECEIVE_TRANFER_BY", OracleDbType.Varchar2, 255).Value = Value.RECEIVE_TRANFER_BY; 
        //                comInsert.Parameters.Add(":RECEIVE_TRANFER_DATE", OracleDbType.Varchar2, 255).Value = DateTime.Now.ToString("yyyy-MM-dd/hh:mm:ss");  
        //                comInsert.ExecuteNonQuery();
        //            };
        //        }
        //        catch (Exception ex)
        //        {
        //            CheckReceive = "false";
        //            break;
        //        }

        //    }
        //    if (CheckReceive == "true")
        //    {
        //        tran.Commit();

        //    }
        //    else
        //    {
        //        tran.Rollback();
        //    }
        //    con.Close();
        //    return CheckReceive;

        //}
    }
}