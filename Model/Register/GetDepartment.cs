using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Register
{
    public class GetDepartment
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable Department(String WC)
        {
            sb.Remove(0, sb.Length);

            sb.Append("select DEPT_CODE,DEPT_ABB_NAME from v306_pde  WHERE WC_CODE ='" + WC + "' order by DEPT_ABB_NAME asc");
            dt = BindData.BindDataOracleCommandActual(string.Format(sb.ToString()));

            return dt;
        }
    }
}