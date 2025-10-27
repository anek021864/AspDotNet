using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.IssuePR
{
    public class UpdateCurrency
    {
        public bool Currency(String Currency,String ExchangeRate)
        {
            StringBuilder sb = new StringBuilder();
            OracleTransaction tran = null;
            string strSQL = null;
            //            strSQL = @"INSERT INTO T_STJIG_ORDERJIG(ORDER_ID,CENTER_ID,TYPE,QTY,CLASSIFIER,PRICE,SUBLEDGER,AMOUNT,DELDATE,SUPPLIER,REQ,USE,PAY,COUNTRY,STATUS,REQUESTBY,MODEL,PHASE,DEBUGDATE,SENDINGDATE,S1,S2,S3,ACTUALSUP,FREE,REMARK,SENDINGCHECK) 
            //                                     values (:ORDER_ID,:CENTER_ID,:TYPE,:QTY,:CLASSIFIER,:PRICE,:SUBLEDGER,:AMOUNT,:DELDATE,:SUPPLIER,:REQ,:USE,:PAY,:COUNTRY,:STATUS,:REQUESTBY,:MODEL,:PHASE,:DEBUGDATE,:SENDINGDATE,:S1,:S2,:S3,:ACTUALSUP,:FREE,:REMARK,:SENDINGCHECK)";

            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_CURRENCY SET EXCHANGE_RATE = :EXCHANGE_RATE,UPDATEDATE=:UPDATEDATE");

            sb.Append("  WHERE T_STJIG_CURRENCY.CURRENCY='" + Currency + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":EXCHANGE_RATE", OracleDbType.Varchar2, 255).Value = ExchangeRate;
                    com.Parameters.Add(":UPDATEDATE", OracleDbType.Varchar2, 255).Value = DateTime.Now.ToString("yyyy-MM-dd");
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