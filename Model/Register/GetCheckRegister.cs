using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Register
{
    public class GetCheckRegister
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();

        public DataTable CheckRegister(String Depcode)
        {
            sb.Remove(0, sb.Length); 
            sb.Append("Select * From T_STJIG_MEMBER LEFT JOIN T_STJIG_POSITION ON T_STJIG_MEMBER.POSITION_ID = T_STJIG_POSITION.ID WHERE dep = '" + Depcode + "' and ( BRAND = 'J3'  ) AND STATUS = 'Approve'  ORDER BY FIRST_NAME");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }
        public DataTable J4CheckRegister(String Depcode)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * From T_STJIG_MEMBER LEFT JOIN T_STJIG_POSITION ON T_STJIG_MEMBER.POSITION_ID = T_STJIG_POSITION.ID WHERE dep = '" + Depcode + "' and ( BRAND = 'J4') AND STATUS = 'Approve'  ORDER BY FIRST_NAME");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }
        public DataTable AllCheckRegister(String Depcode)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * From T_STJIG_MEMBER LEFT JOIN T_STJIG_POSITION ON T_STJIG_MEMBER.POSITION_ID = T_STJIG_POSITION.ID WHERE dep = '" + Depcode + "' and ( BRAND = 'J3' OR BRAND = 'J4' ) AND T_STJIG_MEMBER.STATUS = 'Approve' ORDER BY T_STJIG_MEMBER.POSITION_ID,T_STJIG_MEMBER.FIRST_NAME");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }

        public DataTable CheckRepleteRegister(String JIG_CODE)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * From T_STJIG_CENTER WHERE JIG_CODE = '" + JIG_CODE + "' ");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }
    }
}