using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Master.Member
{
    public class GetMember
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
       // Model.BindData _BindData = new BindData();

        BindData BindData = new BindData(); 
        public DataTable Member(String Column,String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("select * from t_stjig_member left join t_view_306 on t_stjig_member.wc = t_view_306.wc_code and  t_stjig_member.dep = t_view_306.dept_code");
            sb.Append(" LEFT JOIN T_STJIG_POSITION ON T_STJIG_MEMBER.POSITION_ID = T_STJIG_POSITION.ID ");
            if (Column != "0")
            {
                sb.Append(" Where UPPER(" + Column + ") like '%" + Keyword.ToUpper() + "%' ");
            }
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable MemberWaitApprove(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * from T_STJIG_Member LEFT JOIN T_STJIG_POSITION ON T_STJIG_MEMBER.POSITION_ID = T_STJIG_POSITION.ID ");
            sb.Append(" left join v306_pde on T_STJIG_Member.WC = v306_pde.wc_code and T_STJIG_Member.DEP=v306_pde.dept_code WHERE STATUS = 'Wait'");
            if (Column != "0")
            {
                sb.Append(" and " + Column + " like '%" + Keyword + "%' ");
            }
            sb.Append(" order by empno asc");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public String ApproveUserAccess(Entitry.Master.Member Member)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_MEMBER SET  STATUS =:STATUS ");
            sb.Append(" WHERE T_STJIG_MEMBER.EMPNO ='" + Member.EMPNO + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {

                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2, 255).Value = "Approve";

                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.ToString(); }
            finally { con.Close(); }

        }

        public String CancelUserAccess(Entitry.Master.Member Member)
        {


            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                OracleCommand objCmd = new OracleCommand();
                String strSQL = null;
                strSQL = "DELETE FROM T_STJIG_MEMBER WHERE T_STJIG_MEMBER.EMPNO ='" + Member.EMPNO + "' ";
                objCmd = new OracleCommand(strSQL, con);
                objCmd.ExecuteNonQuery();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }

        }

    }
}