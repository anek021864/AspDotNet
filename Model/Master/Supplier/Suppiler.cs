using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Master.Supplier
{
    public class Suppiler
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        BindData BindData = new BindData(); 
        public DataTable selectSupplier(String Column,String Keyword)
        {
            sb.Remove(0, sb.Length); 
            sb.Append("Select *  from t_stjig_supplier");
            if (Column != "0")
            {
                sb.Append(" WHERE "+Column+" like '%" + Keyword + "%'");
            }
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public String UpdateSupplier(Entitry.Master.Supplier Supplier)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_SUPPLIER SET  SUP_NAME =:SUP_NAME,SUP_NAME_SUB =:SUP_NAME_SUB,COUNTRY =:COUNTRY");

            sb.Append(" WHERE SUP_ID ='" + Supplier.SUP_ID + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":SUP_NAME", OracleDbType.Varchar2).Value = Supplier.SUP_NAME;
                    com.Parameters.Add(":SUP_NAME_SUB", OracleDbType.Varchar2).Value = Supplier.SUP_NAME_SUB;
                    com.Parameters.Add(":COUNTRY", OracleDbType.Varchar2).Value = Supplier.COUNTRY; 
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { 
                return ex.Message.ToString();
            }
            finally { con.Close(); }

        }

        public String InsertSupplier(Entitry.Master.Supplier Supplier)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            sb.Remove(0, sb.Length);
            sb.Append(@"INSERT INTO T_STJIG_SUPPLIER (SUP_ID,SUP_NAME,SUP_NAME_SUB,COUNTRY,USE) values (:SUP_ID,:SUP_NAME,:SUP_NAME_SUB,:COUNTRY,:USE)");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":SUP_ID", OracleDbType.Varchar2).Value = Supplier.SUP_ID;
                    com.Parameters.Add(":SUP_NAME", OracleDbType.Varchar2).Value = Supplier.SUP_NAME;
                    com.Parameters.Add(":SUP_NAME_SUB", OracleDbType.Varchar2).Value = Supplier.SUP_NAME_SUB;
                    com.Parameters.Add(":COUNTRY", OracleDbType.Varchar2).Value = Supplier.COUNTRY;
                    com.Parameters.Add(":USE", OracleDbType.Varchar2).Value = "1";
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

        public String DeleteSupplier(String SUP_ID)
        {
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                OracleCommand objCmd = new OracleCommand();
                String command = null;
                command = "DELETE FROM t_stjig_supplier WHERE SUP_ID ='" + SUP_ID + "'";
                objCmd = new OracleCommand(command, con);
                objCmd.ExecuteNonQuery();
                return "true";
            }
            catch(Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }


        }
    }
}