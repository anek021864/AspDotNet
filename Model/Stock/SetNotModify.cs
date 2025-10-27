using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Stock
{
    public class SetNotModify
    {
        public string NotModify(String StockID,String Remark)
        {
            OracleTransaction tran = null;
            string CheckReceive = "OK";
            var con = CONNECTION.ConnectionDBoracle();
          

            string strSQL = null;
            strSQL = "UPDATE T_STJIG_STOCK SET  PLAN_MODIFYJIG =:PLAN_MODIFYJIG WHERE STOCK_ID ='" + StockID + "'";
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":PLAN_MODIFYJIG", OracleDbType.Varchar2).Value = Remark;
                    com.ExecuteNonQuery();
                };
            }
            catch (Exception ex)
            {
                CheckReceive = ex.Message;
                
            } 
            if (CheckReceive=="OK")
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


        public string FinishProcessModify(String StockID, String Remark)
        {
            OracleTransaction tran = null;
            string CheckReceive = "OK";
            var con = CONNECTION.ConnectionDBoracle();


            string strSQL = null;
            strSQL = "UPDATE T_STJIG_STOCK SET  MODIFYJIG =:MODIFYJIG,REMARK=:REMARK WHERE STOCK_ID ='" + StockID + "'";
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":MODIFYJIG", OracleDbType.Varchar2).Value = "Finish";
                    com.Parameters.Add(":REMARK", OracleDbType.Varchar2).Value = Remark;
                    com.ExecuteNonQuery();
                };
            }
            catch (Exception ex)
            {
                CheckReceive = ex.Message;

            }
            if (CheckReceive == "OK")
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