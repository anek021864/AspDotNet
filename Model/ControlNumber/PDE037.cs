using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.ControlNumber
{
    public class PDE037
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        BindData BindData = new BindData();
        public DataTable GetLastNumber(string p1, string p2, string p3)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT  * ");
            sb.Append(" FROM T_STJIG_NUMBER_CONTROL ");
            sb.Append(" WHERE POSITION1 = '" + p1 + "' AND POSITION2 = '" + p2 + "' AND POSITION3 = '" + p3 + "' AND control_number LIKE '" + p1 + p2+" " + p3 +" "+ DateTime.Now.ToString("yy") + "%'");
            sb.Append(" ORDER BY  TO_NUMBER(RUN_NUMBER, '999') DESC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
    }
}