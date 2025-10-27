using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Master.Stock
{
    public class Stock
    {
        public String DeleteStock(List<Entitry.CheckScrap> CheckScrap)
        {

            OracleTransaction tran = null;
            String CheckRegister = "true"; 
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            OracleCommand objCmd = new OracleCommand();
            foreach (var Value in CheckScrap)
            {
                //DeleteStock(Value.STOCK_ID);
                String strSQL = null;
                try
                {
                    strSQL = "DELETE FROM T_STJIG_STOCK WHERE STOCK_ID='" + Value.STOCK_ID + "'";
                    objCmd = new OracleCommand(strSQL, con);
                    objCmd.ExecuteNonQuery();


                }
                catch (Exception ex)
                {
                    CheckRegister = ex.Message.ToString();
                    break;
                }

            }
            if (CheckRegister =="true")
            { 
                tran.Commit(); 
            }
            else
            {
                tran.Rollback();
            }
            con.Close();

            return CheckRegister;

        }
    }
}