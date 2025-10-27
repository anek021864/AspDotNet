using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.RegisterJigList
{
    public class GetJiglist
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable Jiglist(String search, String tabelName)
        {
            DataTable dtTableName = new DataTable();
            dtTableName = BinDataTableName();
            for (int i = 0; i < dtTableName.Rows.Count; i++)
            {
                sb.Remove(0, sb.Length);
                sb.Append("Select * from " + dtTableName.Rows[i]["table_name"].ToString() + " WHERE jig_code = '" + search + "' or jig_name = '" + search + "' or jig_name = '" + search + "''" + " " + "' ORDER BY JIG_ID");
                dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
                if (dt.Rows.Count > 0) break;
            }
          
           
            return dt;
        }

        public DataTable BinDataTableName()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT table_name FROM cols where table_name like '%T_STJIG_JIGLIST%' group by table_name ");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }
    }
}