using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Scrap
{
    public class GetDataScrap
    {
        private StringBuilder sb = new StringBuilder();
        Model.BindData BindData = new BindData();
        DataTable dt = new DataTable();
        public DataTable DataScrap(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * From v_scrap ");
            if (Column != "0")
            {
                sb.Append("where " + Column + " like '%" + Keyword + "%' ");
            }
            sb.Append("order by JIG_CODE");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
    }
}