using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Register
{
    public class CheckRegister
    {
        public string CheckJ3(String JigCode, String Status, String J4CheckBy, string CheckTime)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append(" UPDATE T_STJIG_CENTER SET ");
            sb.Append(" STATUS=:STATUS,");
            sb.Append(" DATECHECK=:DATECHECK,");
            sb.Append(" J4CHECK_BY =:J4CHECK_BY,");
            sb.Append(" DATE_J4CHECK =:DATE_J4CHECK,");
            sb.Append(" MTCHECK_BY =:MTCHECK_BY,");
            sb.Append(" DATE_MTCHECK =:DATE_MTCHECK,");
            sb.Append(" JPCHECK_BY=:JPCHECK_BY,");
            sb.Append(" DATE_JPCHECK=:DATE_JPCHECK,");
            sb.Append(" APPROVE=:APPROVE,");
            sb.Append(" DATEAPPROVE=:DATEAPPROVE, ");
            sb.Append(" DT_J3CHECK=:DT_J3CHECK ");

            sb.Append(" WHERE JIG_CODE ='" + JigCode + "'");

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = Status;
                    com.Parameters.Add(":DATECHECK", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":J4CHECK_BY", OracleDbType.Varchar2).Value = J4CheckBy;
                    com.Parameters.Add(":DATE_J4CHECK", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":MTCHECK_BY", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":DATE_MTCHECK", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":JPCHECK_BY", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":DATE_JPCHECK", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":APPROVE", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":DATEAPPROVE", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":DT_J3CHECK", OracleDbType.Varchar2).Value = CheckTime;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }

        }


        public string CheckJ4(String JigCode, String Status, String J4CheckBy, String CheckTime)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append(" UPDATE T_STJIG_CENTER SET ");
            sb.Append(" STATUS=:STATUS,");
            sb.Append(" DATE_J4CHECK =:DATE_J4CHECK,");
            sb.Append(" MTCHECK_BY =:MTCHECK_BY,");
            sb.Append(" DATE_MTCHECK =:DATE_MTCHECK,");
            sb.Append(" JPCHECK_BY=:JPCHECK_BY,");
            sb.Append(" DATE_JPCHECK=:DATE_JPCHECK,");
            sb.Append(" APPROVE=:APPROVE,");
            sb.Append(" DATEAPPROVE=:DATEAPPROVE, ");
            sb.Append(" DT_J4CHECK=:DT_J4CHECK ");
            sb.Append(" WHERE JIG_CODE ='" + JigCode + "'");

            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = Status;
                    com.Parameters.Add(":DATE_J4CHECK", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":MTCHECK_BY", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":DATE_MTCHECK", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":JPCHECK_BY", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":DATE_JPCHECK", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":APPROVE", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":DATEAPPROVE", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":DT_J4CHECK", OracleDbType.Varchar2).Value = CheckTime;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }

        }

        public string SaveRunNumber(Entitry.Master.T_STJIG_NUMBER_CONTROL _number)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"UPDATE t_stjig_center SET 
                                                DOCUMENT=:DOCUMENT
                                               
                                            WHERE jig_code ='" + _number.JIG_CODE + "'";

            string strSQL1 = null;
            strSQL1 = @"INSERT INTO T_STJIG_NUMBER_CONTROL (POSITION1,POSITION2,POSITION3,RUN_NUMBER,CONTROL_NUMBER,JIG_CODE,MODEL)
                                    VALUES (:POSITION1,:POSITION2,:POSITION3,:RUN_NUMBER,:CONTROL_NUMBER,:JIG_CODE,:MODEL)";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":DOCUMENT", OracleDbType.Varchar2).Value = "1";
                    com.ExecuteNonQuery();
                };

                using (OracleCommand com = new OracleCommand(strSQL1, con))
                {
                    com.Parameters.Add(":POSITION1", OracleDbType.Varchar2).Value = _number.POSITION1;
                    com.Parameters.Add(":POSITION2", OracleDbType.Varchar2).Value = _number.POSITION2;
                    com.Parameters.Add(":POSITION3", OracleDbType.Varchar2).Value = _number.POSITION3;
                    com.Parameters.Add(":RUN_NUMBER", OracleDbType.Varchar2).Value = _number.RUN_NUMBER;
                    com.Parameters.Add(":CONTROL_NUMBER", OracleDbType.Varchar2).Value = _number.CONTROL_NUMBER;
                    com.Parameters.Add(":JIG_CODE", OracleDbType.Varchar2).Value =_number.JIG_CODE;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = _number.MODEL;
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