using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Register
{
    public class DataGroupInventory
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable GetData()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT * FROM T_STJIG_INVEN_GRUOP ORDER BY INVEN_GROUP_NAME");

            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
    }
}