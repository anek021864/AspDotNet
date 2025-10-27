using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Register
{
    public class GetWorkCenter
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();


         

        public DataTable Workcenter()
        { 
            sb.Remove(0, sb.Length);
            sb.Append("select WC_CODE,WC_ABB_NAME from v306_pde  WHERE WC_CODE  ");
            if (ConfigurationManager.ConnectionStrings["CHT"].ToString() != "N560")
            {
                sb.Append(" NOT");
            }
            sb.Append(" like 'N%' order by WC_CODE asc ");
            dt = BindData.BindDataOracleCommandActual(string.Format(sb.ToString()));

            return dt;
        }

        public DataTable WorkcenterForInventory()
        {
            sb.Remove(0, sb.Length);
            sb.Append("select WC_CODE,WC_ABB_NAME from v306_pde order by WC_CODE asc  ");  
            dt = BindData.BindDataOracleCommandActual(string.Format(sb.ToString())); 
            return dt;
        }

        public DataTable UseWorkcenter()
        {
            sb.Remove(0, sb.Length);
            sb.Append("select * from T_STJIG_USE   ");
          
            sb.Append("  order by USE_WC asc ");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }

        public DataTable PayWorkcenter()
        {
            sb.Remove(0, sb.Length);
            sb.Append("select * from T_STJIG_PAY   "); 
            sb.Append("  order by PAY_ID asc ");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }
        public DataTable RequestWorkcenter()
        {
            sb.Remove(0, sb.Length);
            sb.Append("select * from T_STJIG_REQUEST   "); 
            sb.Append("  order by REQUEST_WC asc ");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }
    }
}