using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Member
{
    public class GetMember
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable MemberReceiveJig(String WC)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT first_name,last_name,empno FROM t_stjig_member where wc !='" + WC + "'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable MemberJapan()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM t_stjig_member where POSITION_ID = 'HP1' and STATUS = 'Approve' AND DEP = '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable MemberGM()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM t_stjig_member where POSITION_ID = 'GM' and STATUS = 'Approve' AND DEP = '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable MemberManager()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM t_stjig_member where POSITION_ID = 'M1' and STATUS = 'Approve' AND DEP = '"+ ConfigurationManager.ConnectionStrings["CHT"].ToString() + "'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable MemberAdmin()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM t_stjig_member where POSITION_ID = 'Admin' and STATUS = 'Approve' AND DEP = '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

    }
}