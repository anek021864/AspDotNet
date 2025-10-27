using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.IssuePR
{
    public class SetPRNumber
    {
        private StringBuilder sb = new StringBuilder();
        Model.BindData BindData = new BindData();
        System.Data.DataTable dt = new System.Data.DataTable();
        public System.Data.DataTable CheckDuplicatePRNumber(string PRNumber)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * From t_stjig_orderjig where prnumber = '" + PRNumber + "'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public System.Data.DataTable CheckDuplicatePRNumberSparePart(string PRNumber)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * From t_stjig_orderjig_spare where prnumber = '" + PRNumber + "'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public bool PRNumber(String ORDERID, String PRNumber, String STATUS)
        {

            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = "UPDATE T_STJIG_ORDERJIG SET  PRNUMBER =:PRNUMBER,STATUS =:STATUS WHERE T_STJIG_ORDERJIG.ORDER_ID='" + ORDERID + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":PRNUMBER", OracleDbType.Varchar2).Value = PRNumber.Trim();
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = STATUS;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }

        }

        public bool PRNumberSpare(String ORDERID, String PRNumber, String STATUS)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = "UPDATE T_STJIG_ORDERJIG_SPARE SET  PRNUMBER =:PRNUMBER,STATUS =:STATUS WHERE T_STJIG_ORDERJIG_SPARE.ORDER_ID='" + ORDERID + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":PRNUMBER", OracleDbType.Varchar2).Value = PRNumber.Trim();
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = STATUS;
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