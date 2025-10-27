using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Barcode
{
    public class QueuePrintBarcode
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable GetDataQueue()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT V_JOIN.JIGRANK,V_STOCK.DATEORDER,V_STOCK.STOCK_ID,V_JOIN.JIG_CODE,V_JOIN.JIG_NAME,V_JOIN.USERORDER,V_JOIN.WCCODE,V_JOIN.DEPCODE,V_JOIN.MODEL");
            sb.Append(" FROM V_JOIN ");
            sb.Append(" LEFT JOIN V_STOCK ON V_JOIN.ORDER_ID = V_STOCK.ORDER_ID");
            sb.Append(" LEFT JOIN T_STJIG_STATUSLABEL ON V_STOCK.STATUSLABEL = T_STJIG_STATUSLABEL.STATUSLABEL");
            sb.Append(" WHERE T_STJIG_STATUSLABEL.LBCODE = '3' AND V_STOCK.STOCK_ID IS NOT NULL");
            sb.Append(" ORDER BY V_JOIN.JIG_CODE");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
    }
}