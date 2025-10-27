using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Register
{
    public class GetDataApproveTime
    {

        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable Data()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT * FROM T_STJIG_APPROVE_RATE");
            
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
    }
}