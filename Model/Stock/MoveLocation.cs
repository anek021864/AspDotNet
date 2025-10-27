using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Stock
{
    public class MoveLocation
    {
        private StringBuilder sb = new StringBuilder();
        Model.BindData BindData = new BindData();
        DataTable dt = new DataTable();
        
        public DataTable Stock(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * From v_stock ");
            if (Column != "0")
            {
                sb.Append("where " + Column + " = '" + Keyword + "' ");
            }
            sb.Append("order by JIG_CODE,TO_NUMBER(JIGNUMBER, '999999') ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable SendingStatus(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * From v_stock where STATUS_STOCK='Sending'");
            if (Column != "0")
            {
                sb.Append("and " + Column + " = '" + Keyword + "' ");
            }
           
            sb.Append("order by JIG_CODE,TO_NUMBER(JIGNUMBER, '999999') ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
    }
}