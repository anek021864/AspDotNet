using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Register
{
    public class RejectRegister
    {
        public String Reject(String JigCode, String Status, String Remark)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append(" UPDATE T_STJIG_CENTER SET");
            sb.Append(" STATUS=:STATUS,");
            sb.Append(" REMARKCENTER=:REMARKCENTER");
            sb.Append(" WHERE JIG_CODE = '"+JigCode+"'");
            sb.Append(" ");
            //strSQL = @"UPDATE t_stjig_center SET 
            //                                    status=:status,
            //                                    datecheck=:datecheck,
            //                                    dateapprove=:dateapprove,
            //                                    remarkcenter = :remarkcenter,
            //                                    CHECKED =:CHECKED,
            //                                    APPROVE =:APPROVE
            //                                WHERE jig_code ='" + JigCode + "'";
         
            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = Status;
                    com.Parameters.Add(":REMARKCENTER", OracleDbType.Varchar2).Value = Remark;               
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message; }
            finally { con.Close(); }
        }
    }
}