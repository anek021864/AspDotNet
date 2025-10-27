using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Login
{
    public class CheckLogin
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable Login(String Empno,String Password)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * from T_STJIG_MEMBER LEFT JOIN T_STJIG_POSITION ON T_STJIG_MEMBER.POSITION_ID = T_STJIG_POSITION.ID ");
            sb.Append(" LEFT JOIN t_view_306 ON t_stjig_member.wc = t_view_306.wc_code and t_stjig_member.dep = t_view_306.dept_code");
            sb.Append(" WHERE trim(PASSWORD)= '" + Password + "' and trim(EMPNO) = '" + Empno.ToUpper() + "'");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }


        public DataTable CheckBrandLogin(String Empno)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * from T_STJIG_MEMBER LEFT JOIN T_STJIG_POSITION ON T_STJIG_MEMBER.POSITION_ID = T_STJIG_POSITION.ID ");
            sb.Append(" LEFT JOIN t_view_306 ON t_stjig_member.wc = t_view_306.wc_code and t_stjig_member.dep = t_view_306.dept_code");
            sb.Append(" WHERE trim(EMPNO) = '" + Empno.ToUpper() + "'");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }

        public DataTable EmpNo(String Empno)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * from T_STJIG_MEMBER LEFT JOIN T_STJIG_POSITION ON T_STJIG_MEMBER.POSITION_ID = T_STJIG_POSITION.ID ");
            sb.Append(" LEFT JOIN t_view_306 ON t_stjig_member.wc = t_view_306.wc_code and t_stjig_member.dep = t_view_306.dept_code");
            sb.Append(" WHERE trim(PASSWORD)= '" + Empno + "' ");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }

        public DataTable ForgetPassword(String Empno)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * from T_STJIG_MEMBER LEFT JOIN T_STJIG_POSITION ON T_STJIG_MEMBER.POSITION_ID = T_STJIG_POSITION.ID ");
            sb.Append(" LEFT JOIN t_view_306 ON t_stjig_member.wc = t_view_306.wc_code and t_stjig_member.dep = t_view_306.dept_code");
            sb.Append(" WHERE trim(EMPNO)= '" + Empno + "' ");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }
    }
}