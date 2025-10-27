using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.ControlBudget
{
    public class DesignCost
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        BindData BindData = new BindData();
        public DataTable GetDesignCost()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM T_STJIG_DESIGN_COST");
            sb.Append(" ORDER BY DESIGN_COST_ID ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
    }
}