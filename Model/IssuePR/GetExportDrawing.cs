
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.IssuePR
{
    public class GetExportDrawing
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable Drawing()
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
            sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG.REQUESTBY = T_STJIG_MEMBER.EMPNO");
            sb.Append(" WHERE T_STJIG_ORDERJIG.STATUS = 'UploadChamp'"); 
            sb.Append(" ORDER BY ORDER_ID DESC");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
    }
}