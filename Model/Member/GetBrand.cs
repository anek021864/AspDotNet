using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Member
{
    public class GetBrand
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable Position(String Position)
        {
            sb.Remove(0, sb.Length);
            sb.Remove(0, sb.Length);
            sb.Append("Select * from T_STJIG_POSITION");
            if (Position != "0")
            {
                sb.Append(" WHERE UPPER(ID) = UPPER('" + Position + "')");
            }
            sb.Append(" order by ID ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
    }
}