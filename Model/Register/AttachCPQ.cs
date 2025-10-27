using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Register
{
    public class AttachCPQ
    {
        public string CPQ(String FileName,String JigCode)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"UPDATE t_stjig_center SET 
                                            CPQ =:CPQ,ESTCOST_BY=:ESTCOST_BY,ESTCOST_DATE=:ESTCOST_DATE
                                            WHERE JIG_CODE ='" + JigCode + "'"; 
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                { 
                    com.Parameters.Add(":CPQ", OracleDbType.Varchar2).Value = FileName;
                    com.Parameters.Add(":ESTCOST_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":ESTCOST_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd"); ;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }
        }
        public string EstCostFileByAdmin(String FileName, String JigCode)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"UPDATE t_stjig_center SET 
                                            CPQ =:CPQ
                                            WHERE JIG_CODE ='" + JigCode + "'";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":CPQ", OracleDbType.Varchar2).Value = FileName;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }
        }
        public string InspectionFile(String FileName, String JigCode)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"UPDATE t_stjig_center SET 
                                            INS_FILE =:INS_FILE,INS_BY=:INS_BY,INS_DATE=:INS_DATE
                                            WHERE JIG_CODE ='" + JigCode + "'";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":INS_FILE", OracleDbType.Varchar2).Value = FileName;
                    com.Parameters.Add(":INS_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":INS_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd"); ;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }
        }
        public string InspectionFileByAdmin(String FileName, String JigCode)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"UPDATE t_stjig_center SET 
                                             INS_FILE =:INS_FILE
                                            WHERE JIG_CODE ='" + JigCode + "'";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {

                    com.Parameters.Add(":INS_FILE", OracleDbType.Varchar2).Value = FileName;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }
        }
    }
}