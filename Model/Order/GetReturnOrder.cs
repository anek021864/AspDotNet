using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Order
{
    public class GetReturnOrder
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable OrderReturn(String JigCode, String RequestBy)
        {
            sb.Remove(0, sb.Length);
            if (JigCode == "")
            {
                sb.Append("Select * from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
                sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG.REQUESTBY = T_STJIG_MEMBER.EMPNO");
                sb.Append(" WHERE T_STJIG_ORDERJIG.STATUS = 'Rejected' and REQUESTBY = '" + RequestBy + "'");
            }
            else
            {
                sb.Append("Select * from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
                sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG.REQUESTBY = T_STJIG_MEMBER.EMPNO");
                sb.Append(" WHERE ORDER_ID = '" + JigCode + "' ");
                sb.Append(" AND T_STJIG_ORDERJIG.STATUS = 'Rejected' and REQUESTBY = '" + RequestBy + "'");

            }
            sb.Append(" ORDER BY ORDER_ID DESC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable NewOrderReturn(String JigCode, String RequestBy)
        {
            sb.Remove(0, sb.Length);
            if (JigCode == "")
            {
                sb.Append("Select * from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
                sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG.REQUESTBY = T_STJIG_MEMBER.EMPNO");
                sb.Append(" WHERE T_STJIG_ORDERJIG.STATUS = 'Rejected' and TYPE = 'NEW' and  REQUESTBY = '" + RequestBy + "'");
            }
            else
            {
                sb.Append("Select * from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
                sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG.REQUESTBY = T_STJIG_MEMBER.EMPNO");
                sb.Append(" WHERE ORDER_ID = '" + JigCode + "' ");
                sb.Append(" AND T_STJIG_ORDERJIG.STATUS = 'Rejected' and TYPE = 'NEW' and REQUESTBY = '" + RequestBy + "'");

            }
            sb.Append(" ORDER BY ORDER_ID DESC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable RepOrderReturn(String JigCode, String RequestBy)
        {
            sb.Remove(0, sb.Length);
            if (JigCode == "")
            {
                sb.Append("Select * from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
                sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG.REQUESTBY = T_STJIG_MEMBER.EMPNO");
                sb.Append(" WHERE T_STJIG_ORDERJIG.STATUS = 'Rejected' and ( TYPE = 'REP' OR  TYPE = 'REP_COMPARE') and  REQUESTBY = '" + RequestBy + "'");
            }
            else
            {
                sb.Append("Select * from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
                sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG.REQUESTBY = T_STJIG_MEMBER.EMPNO");
                sb.Append(" WHERE ORDER_ID = '" + JigCode + "' ");
                sb.Append(" AND T_STJIG_ORDERJIG.STATUS = 'Rejected' and  ( TYPE = 'REP' OR  TYPE = 'REP_COMPARE') and REQUESTBY = '" + RequestBy + "'");

            }
            sb.Append(" ORDER BY ORDER_ID DESC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable ModOrderReturn(String JigCode, String RequestBy)
        {
            sb.Remove(0, sb.Length);
            if (JigCode == "")
            {
                sb.Append("Select * from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
                sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG.REQUESTBY = T_STJIG_MEMBER.EMPNO");
                sb.Append(" WHERE T_STJIG_ORDERJIG.STATUS = 'Rejected' and TYPE = 'MODIFY' and  REQUESTBY = '" + RequestBy + "'");
            }
            else
            {
                sb.Append("Select * from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
                sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG.REQUESTBY = T_STJIG_MEMBER.EMPNO");
                sb.Append(" WHERE ORDER_ID = '" + JigCode + "' ");
                sb.Append(" AND T_STJIG_ORDERJIG.STATUS = 'Rejected' and TYPE = 'MODIFY' and REQUESTBY = '" + RequestBy + "'");

            }
            sb.Append(" ORDER BY ORDER_ID DESC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable ModCompareOrderReturn(String JigCode, String RequestBy)
        {

            sb.Append("Select * from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
            sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG.REQUESTBY = T_STJIG_MEMBER.EMPNO");
            sb.Append(" WHERE T_STJIG_ORDERJIG.STATUS = 'Rejected' and TYPE = 'MODIFYCOMPARE'   and  REQUESTBY = '" + RequestBy + "'");

            sb.Append(" ORDER BY ORDER_ID DESC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable RepairOrderReturn(String JigCode, String RequestBy)
        {
            sb.Remove(0, sb.Length);
            if (JigCode == "")
            {
                sb.Append("Select * from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
                sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG.REQUESTBY = T_STJIG_MEMBER.EMPNO");
                sb.Append(" WHERE T_STJIG_ORDERJIG.STATUS = 'Rejected' and TYPE = 'REPAIR' and  REQUESTBY = '" + RequestBy + "'");
            }
            else
            {
                sb.Append("Select * from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
                sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG.REQUESTBY = T_STJIG_MEMBER.EMPNO");
                sb.Append(" WHERE ORDER_ID = '" + JigCode + "' ");
                sb.Append(" AND T_STJIG_ORDERJIG.STATUS = 'Rejected' and TYPE = 'REPAIR' and REQUESTBY = '" + RequestBy + "'");

            }
            sb.Append(" ORDER BY ORDER_ID DESC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable RepairCompareOrderReturn(String JigCode, String RequestBy)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
            sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG.REQUESTBY = T_STJIG_MEMBER.EMPNO");
            sb.Append(" WHERE T_STJIG_ORDERJIG.STATUS = 'Rejected' and TYPE = 'REPAIRCOMPARE'   and  REQUESTBY = '" + RequestBy + "'");
            sb.Append(" ORDER BY ORDER_ID DESC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable SpareOrderReturn(String JigCode, String RequestBy)
        {
            sb.Remove(0, sb.Length);
            if (JigCode == "")
            {
                sb.Append("Select * from T_STJIG_ORDERJIG_SPARE  ");
                sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG_SPARE.REQUESTBY = T_STJIG_MEMBER.EMPNO");
                sb.Append(" WHERE T_STJIG_ORDERJIG_SPARE.STATUS = 'Rejected'  and  REQUESTBY = '" + RequestBy + "'  AND  T_STJIG_ORDERJIG_SPARE.TYPE = 'SPARE'");
            }
            else
            {
                sb.Append("Select * from T_STJIG_ORDERJIG_SPARE ");
                sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG_SPARE.REQUESTBY = T_STJIG_MEMBER.EMPNO");
                sb.Append(" WHERE ORDER_ID = '" + JigCode + "' ");
                sb.Append(" AND T_STJIG_ORDERJIG_SPARE.STATUS = 'Rejected'  and REQUESTBY = '" + RequestBy + "'  AND  T_STJIG_ORDERJIG_SPARE.TYPE = 'SPARE'");

            }
            sb.Append(" ORDER BY ORDER_ID DESC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable InstrumentOrderReturn(String RequestBy)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT   replace(t_stjig_orderjig_spare.order_id, '_1', '') AS ORDER_ID,JIGCODE,QTY,MODEL_ID,TYPE,DATEORDER,SD1.FIRST_NAME AS ORDERBY FROM T_STJIG_ORDERJIG_SPARE");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER SD1 ON T_STJIG_ORDERJIG_SPARE.REQUESTBY = SD1.EMPNO");
            sb.Append(" WHERE T_STJIG_ORDERJIG_SPARE.STATUS = 'Rejected' AND  T_STJIG_ORDERJIG_SPARE.TYPE = 'Instrument'");
            sb.Append(" AND T_STJIG_ORDERJIG_SPARE.REQUESTBY = '" + RequestBy + "'");
            sb.Append(" GROUP BY   replace(t_stjig_orderjig_spare.order_id, '_1', ''),JIGCODE,QTY,MODEL_ID,TYPE,DATEORDER,SD1.FIRST_NAME ");
            sb.Append(" ORDER BY  T_STJIG_ORDERJIG_SPARE.DATEORDER  ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable RevisionUpOrderReturn(String JigCode, String RequestBy)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
            sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG.REQUESTBY = T_STJIG_MEMBER.EMPNO");
            sb.Append(" WHERE T_STJIG_ORDERJIG.STATUS = 'Rejected' and TYPE = 'INHOUSE' and  REQUESTBY = '" + RequestBy + "'"); 
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable TDM_PDEIOrdeReturn(String JigCode, String RequestBy)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
            sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG.REQUESTBY = T_STJIG_MEMBER.EMPNO");
            sb.Append(" WHERE T_STJIG_ORDERJIG.STATUS = 'Rejected' and  REQUESTBY = '" + RequestBy + "'  and (TYPE = 'PDE-I' OR TYPE = 'TDM') ");

            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
    }
}