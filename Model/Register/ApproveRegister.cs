using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Register
{
    public class ApproveRegister
    {
        public string Approve(String JigCode, String Status, String ApproveBy, String TimeCheck)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"UPDATE t_stjig_center SET 
                                                status=:status,
                                                DATEAPPROVE=:DATEAPPROVE,
                                                APPROVE = :APPROVE,
                                                DOCUMENT =:DOCUMENT,
                                                DT_M1CHECK =:DT_M1CHECK
                                            WHERE jig_code ='" + JigCode + "'";

            string strSQL1 = null;
            strSQL1 = @"insert into  T_STJIG_CENTER_HISTORY select * from T_STJIG_CENTER where T_STJIG_CENTER.JIG_CODE = :jig_code ";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":status", OracleDbType.Varchar2).Value = Status;
                    com.Parameters.Add(":DATEAPPROVE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":APPROVE", OracleDbType.Varchar2).Value = ApproveBy;
                    com.Parameters.Add(":DOCUMENT", OracleDbType.Varchar2).Value = "0";
                    com.Parameters.Add(":TimeCheck", OracleDbType.Varchar2).Value = TimeCheck;

                    com.ExecuteNonQuery();
                };

                using (OracleCommand com = new OracleCommand(strSQL1, con))
                {
                    com.Parameters.Add(":jig_code", OracleDbType.Varchar2).Value = JigCode;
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

        public string MaintenanceCheckRegister(String JigCode, String Status, String ApproveBy)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"UPDATE t_stjig_center SET 
                                                status=:status,
                                                DATE_MTCHECK=:DATE_MTCHECK,
                                                MTCHECK_BY = :MTCHECK_BY
                                            WHERE jig_code ='" + JigCode + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":status", OracleDbType.Varchar2).Value = Status;
                    com.Parameters.Add(":DATE_MTCHECK", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":MTCHECK_BY", OracleDbType.Varchar2).Value = ApproveBy;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }

        }

        public string JapanCheckRegister(String JigCode, String Status, String ApproveBy)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"UPDATE t_stjig_center SET 
                                                status=:status,
                                                DATE_JPCHECK=:DATE_JPCHECK,
                                                JPCHECK_BY = :JPCHECK_BY
                                            WHERE jig_code ='" + JigCode + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":status", OracleDbType.Varchar2).Value = Status;
                    com.Parameters.Add(":DATE_JPCHECK", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":JPCHECK_BY", OracleDbType.Varchar2).Value = ApproveBy;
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