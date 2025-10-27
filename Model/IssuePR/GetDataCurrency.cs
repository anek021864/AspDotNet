using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.IssuePR
{
    public class GetDataCurrency
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable Currency()
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * from t_stjig_currency"); 
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
    }
}