using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Location
{
    public class GetLocation
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();


        public DataTable GetDataWaitConfirmUsing()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT * FROM  V_STOCK LEFT JOIN  T_STJIG_MEMBER ON V_STOCK.COMPUTER_NAME = T_STJIG_MEMBER.EMPNO WHERE LOCATION LIKE '%WAIT%' ORDER BY  STOCK_ID"); 
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }

        public DataTable GetDataLocation(String Model)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" select * from t_stjig_location");
            if (Model != "0")
            {
                sb.Append(" where model LIKE '%" + Model + "%'");
            }
            sb.Append("  order by model,cell asc "); 
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }

        public DataTable Model()
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select distinct(model) From T_STJIG_LOCATION order by model asc");

            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
        public DataTable Cell(String Moldel)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select cell From T_STJIG_LOCATION where model = '" + Moldel + "'");

            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
    }
}