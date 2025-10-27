using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.IssuePR
{
    public class DocSending
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();



        public DataTable allSendingRoute()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT V_JOIN.JIG_CODE,V_JOIN.JIG_NAME,V_JOIN.MODEL_ID,V_JOIN.QTY,V_JOIN.TYPE,V_JOIN.USERORDER,V_JOIN.PRNUMBER,V_JOIN.UPDRAWING,T_STJIG_SENDING_CONTROL.SENDING_NUMBER,");
            sb.Append(" T9.FIRST_NAME AS PRINT_BY,T_STJIG_SENDING_CONTROL.PRINT_DATE,");
            sb.Append(" T1.FIRST_NAME AS SEND1_BY,T_STJIG_SENDING_CONTROL.SEND1_DATE,");
            sb.Append(" T2.FIRST_NAME AS MEMBER_RECEIVE1_BY,T_STJIG_SENDING_CONTROL.MEMBER_RECEIVE1_DATE,");
            sb.Append(" T3.FIRST_NAME AS ADMIN_RECEIVE1_BY,T_STJIG_SENDING_CONTROL.ADMIN_RECEIVE1_DATE,");
            sb.Append(" T4.FIRST_NAME AS RECEIVE_FAM_BY ,T_STJIG_SENDING_CONTROL.RECEIVE_FAM_DATE,");
            sb.Append(" T5.FIRST_NAME AS SEND2_BY,T_STJIG_SENDING_CONTROL.SEND2_DATE,");
            sb.Append(" T6.FIRST_NAME AS RECEIVE2_BY,T_STJIG_SENDING_CONTROL.RECEIVE2_DATE,");
            sb.Append(" T7.FIRST_NAME AS COMPLETED_BY,T_STJIG_SENDING_CONTROL.COMPLETED_DATE,");
            sb.Append(" T8.FIRST_NAME AS REQUEST_FAM_BY,T_STJIG_SENDING_CONTROL.REQUEST_FAM_DATE,T_STJIG_STATUS_SENDING.ROUTE_STATUS_SUB,T_STJIG_STATUS_SENDING.ROUTE_STATUS_NAME");
            sb.Append(" FROM T_STJIG_SENDING_CONTROL ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T1 ON T_STJIG_SENDING_CONTROL.SEND1_BY = T1.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T2 ON T_STJIG_SENDING_CONTROL.MEMBER_RECEIVE1_BY = T2.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T3 ON T_STJIG_SENDING_CONTROL.ADMIN_RECEIVE1_BY = T3.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T8 ON T_STJIG_SENDING_CONTROL.REQUEST_FAM_BY = T8.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T4 ON T_STJIG_SENDING_CONTROL.RECEIVE_FAM_BY = T4.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T5 ON T_STJIG_SENDING_CONTROL.SEND2_BY = T5.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T6 ON T_STJIG_SENDING_CONTROL.RECEIVE2_BY = T6.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T7 ON T_STJIG_SENDING_CONTROL.COMPLETED_BY = T7.EMPNO ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T9 ON T_STJIG_SENDING_CONTROL.PRINT_BY = T9.EMPNO ");
            sb.Append(" LEFT JOIN T_STJIG_STATUS_SENDING ON   T_STJIG_SENDING_CONTROL.ROUTE_STATUS = T_STJIG_STATUS_SENDING.ROUTE_STATUS");
            sb.Append(" INNER JOIN V_JOIN ON T_STJIG_SENDING_CONTROL.ORDER_ID = V_JOIN.ORDER_ID");
            sb.Append(" ORDER BY T_STJIG_SENDING_CONTROL.SENDING_NUMBER");
           
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;

        }

        public DataTable checkTempFAM(String PR)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT V_JOIN.JIG_CODE,V_JOIN.JIG_NAME,V_JOIN.TYPE,V_JOIN.TYPE_SUB,V_JOIN.SUBLEDGER,V_STOCK.PRNUMBER,V_STOCK.FIXASSET_TEMP FROM V_STOCK");
            sb.Append(" LEFT JOIN V_JOIN ON V_STOCK.ORDER_ID = V_JOIN.ORDER_ID");
            sb.Append(" WHERE V_STOCK.PRNUMBER = '"+PR+"' AND (V_JOIN.TYPE IN ('REP','NEW') OR V_JOIN.TYPE_SUB IN('INHOUSE_NEW','INHOUSE_REP')) AND V_JOIN.SUBLEDGER = '001000' AND V_STOCK.FIXASSET_TEMP IS  NULL");
           
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;

        }


        public DataTable getSendingRoute(String SendingNo,String Status)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT * FROM T_STJIG_SENDING_CONTROL");
            sb.Append(" LEFT JOIN V_JOIN");
            sb.Append(" ON V_JOIN.ORDER_ID = T_STJIG_SENDING_CONTROL.ORDER_ID"); 
            sb.Append(" WHERE T_STJIG_SENDING_CONTROL.SENDING_NUMBER = '" + SendingNo + "'  AND ROUTE_STATUS = '" + Status + "'");  
            sb.Append(" ORDER BY T_STJIG_SENDING_CONTROL.SENDING_NUMBER");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;

        }
        public DataTable selectTDMNumber()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM T_STJIG_TDM_CONTROL ORDER BY RUN_NUMBER");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;

        }

        public DataTable selectSendingNumber()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM T_STJIG_SENDING_CONTROL LEFT JOIN T_STJIG_STATUS_SENDING ON   T_STJIG_SENDING_CONTROL.ROUTE_STATUS = T_STJIG_STATUS_SENDING.ROUTE_STATUS ORDER BY SENDING_NUMBER"); 
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;

        }

        public DataTable selectSending(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM V_JOIN WHERE SENDING_DOCUMENT ='0' AND BUDGET !='Current' AND STATUS = 'OnProcessTDM' AND (TYPE = 'TDM' OR TYPE ='PDE-I') ");
         
            if (Column != "0")
            {
                sb.Append(" AND " + Column + " LIKE '%" + Keyword + "%' ");
            }
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
        public DataTable selectApiTDMNew(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" Select T_STJIG_ORDERJIG.URGENT,T_STJIG_ORDERJIG.URGENT_RESON,T_STJIG_ORDERJIG.MODEL_ID,T_STJIG_TDM_TYPE.TDM_TYPE_NAME,T_STJIG_ORDERJIG.MODEL_3D,T_STJIG_ORDERJIG.PRIC_OF_SUP,T_STJIG_TDM_CATEGORY.CATEGORY_NAME,T_STJIG_TDM_PROD_DETAIL.DETAIL_NAME,T_STJIG_TDM_PROD_FUNCTION.FUNCTION_NAME,T_STJIG_TDM_PROD_STEP.STEP_NAME, ");
            sb.Append(" T_STJIG_ORDERJIG.DESIGN_COST,T_STJIG_ORDERJIG.TYPE_SUB,T_STJIG_ORDERJIG.CHT,T_STJIG_MEMBER.FIRST_NAME,T_STJIG_ORDERJIG.ORDER_ID,T_STJIG_ORDERJIG.PARTLIST_MODIFY,T_STJIG_ORDERJIG.CENTER_ID,T_STJIG_ORDERJIG.TYPE,T_STJIG_ORDERJIG.QTY,T_STJIG_ORDERJIG.CLASSIFIER,T_STJIG_ORDERJIG.PRICE,T_STJIG_ORDERJIG.SUBLEDGER,T_STJIG_ORDERJIG.AMOUNT,T_STJIG_ORDERJIG.DELDATE,T_STJIG_ORDERJIG.SUPPLIER");
            sb.Append(",T_STJIG_ORDERJIG.REQ,T_STJIG_ORDERJIG.USE,T_STJIG_ORDERJIG.PAY,T_STJIG_ORDERJIG.COUNTRY,T_STJIG_ORDERJIG.STATUS,T_STJIG_ORDERJIG.REQUESTBY,T_STJIG_ORDERJIG.MODEL,T_STJIG_ORDERJIG.PHASE,T_STJIG_ORDERJIG.DEBUGDATE,T_STJIG_ORDERJIG.SENDINGDATE,T_STJIG_ORDERJIG.DATEORDER,T_STJIG_ORDERJIG.CURRENCY,T_STJIG_ORDERJIG.MODIFYFIX,T_STJIG_ORDERJIG.BUDGET");
            sb.Append(",T_STJIG_ORDERJIG.S1,T_STJIG_ORDERJIG.S2,T_STJIG_ORDERJIG.S3,T_STJIG_ORDERJIG.ACTUALSUP,T_STJIG_ORDERJIG.FREE,T_STJIG_ORDERJIG.REMARK");
            sb.Append(",T_STJIG_CENTER.JIG_NAME,T_STJIG_CENTER.JIG_CODE,T_STJIG_CENTER.REV,T_STJIG_CENTER.CATGORY,T_STJIG_CENTER.DATEAPPROVE,T_STJIG_CENTER.CENTER_ID,T_STJIG_CENTER.DESIGNER");
            sb.Append(",T_STJIG_CENTER.MODIFIER,T_STJIG_CENTER.DRAWING,T_STJIG_CENTER.MODIFYDATE,T_STJIG_ORDERJIG.SENDINGCHECK,T_STJIG_ORDERJIG.REQUESTBY,T_STJIG_MEMBER.FIRST_NAME,T_STJIG_MEMBER.DEP");
            sb.Append(",T_STJIG_ORDERJIG.CHECKORDERDATE,T_STJIG_ORDERJIG.DATEAPPROVEORDER,T_STJIG_MEMBER.PHONNUMBER");
            sb.Append(",S1.SUP_ID AS SUP_ID1,S1.SUP_NAME_SUB AS SUP_NAME1,S1.COUNTRY AS COUNTRY1");
            sb.Append(",S2.SUP_ID AS SUP_ID2,S2.SUP_NAME_SUB AS SUP_NAME2,S2.COUNTRY AS COUNTRY2");
            sb.Append(",S3.SUP_ID AS SUP_ID3,S3.SUP_NAME_SUB AS SUP_NAME3,S3.COUNTRY AS COUNTRY3");
            sb.Append(",S4.SUP_ID AS SUP_ID4,S4.SUP_NAME_SUB AS SUP_NAME4,S4.COUNTRY AS COUNTRY4");
            sb.Append(",T1.FIRST_NAME AS CHECK_BY,T2.FIRST_NAME AS APPROVE_BY");
            sb.Append(" from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
            sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG.REQUESTBY = T_STJIG_MEMBER.EMPNO");
            sb.Append(" LEFT  JOIN T_STJIG_MEMBER T1 ON T_STJIG_ORDERJIG.SENDINGCHECK = T1.EMPNO");
            sb.Append(" LEFT  JOIN T_STJIG_MEMBER T2 ON T_STJIG_ORDERJIG.APPROVEORDER = T2.EMPNO");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S1 ON T_STJIG_ORDERJIG.ACTUALSUP = S1.SUP_ID");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S2 ON T_STJIG_ORDERJIG.S1 = S2.SUP_ID");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S3 ON T_STJIG_ORDERJIG.S2 = S3.SUP_ID");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S4 ON T_STJIG_ORDERJIG.S3 = S4.SUP_ID");
            sb.Append(" LEFT  JOIN T_STJIG_TDM_JOIN ON T_STJIG_ORDERJIG.TDM_JOIN_ID = T_STJIG_TDM_JOIN.JOIN_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_CATEGORY ON T_STJIG_TDM_JOIN.CATE_ID = T_STJIG_TDM_CATEGORY.CATEGORY_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_PROD_DETAIL ON T_STJIG_TDM_JOIN.DETAIL_ID = T_STJIG_TDM_PROD_DETAIL.DETAIL_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_PROD_FUNCTION ON T_STJIG_TDM_JOIN.FUNCTION_ID = T_STJIG_TDM_PROD_FUNCTION.FUNCTION_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_PROD_STEP ON T_STJIG_TDM_JOIN.STEP_ID = T_STJIG_TDM_PROD_STEP.STEP_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_TYPE ON T_STJIG_ORDERJIG.TDM_TYPE_JIG = T_STJIG_TDM_TYPE.TDM_TYPE_ID");
            sb.Append(" WHERE (T_STJIG_ORDERJIG.TYPE = 'TDM' OR T_STJIG_ORDERJIG.TYPE ='PDE-I') ");

            if (Column != "0")
            {
                sb.Append(" AND T_STJIG_ORDERJIG." + Column + " LIKE '%" + Keyword + "%' ");
            }
            sb.Append(" ORDER BY T_STJIG_ORDERJIG.DATEORDER ASC");

            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
        public DataTable selectTDMNew(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" Select T_STJIG_ORDERJIG.MODEL_ID,T_STJIG_ORDERJIG.TDM_TYPE_JIG,T_STJIG_ORDERJIG.MODEL_3D,T_STJIG_ORDERJIG.PRIC_OF_SUP,T_STJIG_TDM_CATEGORY.CATEGORY_NAME,T_STJIG_TDM_PROD_DETAIL.DETAIL_NAME,T_STJIG_TDM_PROD_FUNCTION.FUNCTION_NAME,T_STJIG_TDM_PROD_STEP.STEP_NAME, ");
            sb.Append(" T_STJIG_ORDERJIG.DESIGN_COST,T_STJIG_ORDERJIG.TYPE_SUB,T_STJIG_ORDERJIG.CHT,T_STJIG_MEMBER.FIRST_NAME,T_STJIG_ORDERJIG.ORDER_ID,T_STJIG_ORDERJIG.PARTLIST_MODIFY,T_STJIG_ORDERJIG.CENTER_ID,T_STJIG_ORDERJIG.TYPE,T_STJIG_ORDERJIG.QTY,T_STJIG_ORDERJIG.CLASSIFIER,T_STJIG_ORDERJIG.PRICE,T_STJIG_ORDERJIG.SUBLEDGER,T_STJIG_ORDERJIG.AMOUNT,T_STJIG_ORDERJIG.DELDATE,T_STJIG_ORDERJIG.SUPPLIER");
            sb.Append(",T_STJIG_ORDERJIG.REQ,T_STJIG_ORDERJIG.USE,T_STJIG_ORDERJIG.PAY,T_STJIG_ORDERJIG.COUNTRY,T_STJIG_ORDERJIG.STATUS,T_STJIG_ORDERJIG.REQUESTBY,T_STJIG_ORDERJIG.MODEL,T_STJIG_ORDERJIG.PHASE,T_STJIG_ORDERJIG.DEBUGDATE,T_STJIG_ORDERJIG.SENDINGDATE,T_STJIG_ORDERJIG.DATEORDER,T_STJIG_ORDERJIG.CURRENCY,T_STJIG_ORDERJIG.MODIFYFIX,T_STJIG_ORDERJIG.BUDGET");
            sb.Append(",T_STJIG_ORDERJIG.S1,T_STJIG_ORDERJIG.S2,T_STJIG_ORDERJIG.S3,T_STJIG_ORDERJIG.ACTUALSUP,T_STJIG_ORDERJIG.FREE,T_STJIG_ORDERJIG.REMARK");
            sb.Append(",T_STJIG_CENTER.JIG_NAME,T_STJIG_CENTER.JIG_CODE,T_STJIG_CENTER.REV,T_STJIG_CENTER.CATGORY,T_STJIG_CENTER.DATEAPPROVE,T_STJIG_CENTER.CENTER_ID,T_STJIG_CENTER.DESIGNER");
            sb.Append(",T_STJIG_CENTER.MODIFIER,T_STJIG_CENTER.DRAWING,T_STJIG_CENTER.MODIFYDATE,T_STJIG_ORDERJIG.SENDINGCHECK,T_STJIG_ORDERJIG.REQUESTBY,T_STJIG_MEMBER.FIRST_NAME,T_STJIG_MEMBER.DEP");
            sb.Append(",T_STJIG_ORDERJIG.CHECKORDERDATE,T_STJIG_ORDERJIG.DATEAPPROVEORDER,T_STJIG_MEMBER.PHONNUMBER");
            sb.Append(",S1.SUP_ID AS SUP_ID1,S1.SUP_NAME_SUB AS SUP_NAME1,S1.COUNTRY AS COUNTRY1");
            sb.Append(",S2.SUP_ID AS SUP_ID2,S2.SUP_NAME_SUB AS SUP_NAME2,S2.COUNTRY AS COUNTRY2");
            sb.Append(",S3.SUP_ID AS SUP_ID3,S3.SUP_NAME_SUB AS SUP_NAME3,S3.COUNTRY AS COUNTRY3");
            sb.Append(",S4.SUP_ID AS SUP_ID4,S4.SUP_NAME_SUB AS SUP_NAME4,S4.COUNTRY AS COUNTRY4");
            sb.Append(",T1.FIRST_NAME AS CHECK_BY,T2.FIRST_NAME AS APPROVE_BY");
            sb.Append(" from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
            sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG.REQUESTBY = T_STJIG_MEMBER.EMPNO");
            sb.Append(" LEFT  JOIN T_STJIG_MEMBER T1 ON T_STJIG_ORDERJIG.SENDINGCHECK = T1.EMPNO");
            sb.Append(" LEFT  JOIN T_STJIG_MEMBER T2 ON T_STJIG_ORDERJIG.APPROVEORDER = T2.EMPNO");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S1 ON T_STJIG_ORDERJIG.ACTUALSUP = S1.SUP_ID");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S2 ON T_STJIG_ORDERJIG.S1 = S2.SUP_ID");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S3 ON T_STJIG_ORDERJIG.S2 = S3.SUP_ID");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S4 ON T_STJIG_ORDERJIG.S3 = S4.SUP_ID");
            sb.Append(" LEFT  JOIN T_STJIG_TDM_JOIN ON T_STJIG_ORDERJIG.TDM_JOIN_ID = T_STJIG_TDM_JOIN.JOIN_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_CATEGORY ON T_STJIG_TDM_JOIN.CATE_ID = T_STJIG_TDM_CATEGORY.CATEGORY_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_PROD_DETAIL ON T_STJIG_TDM_JOIN.DETAIL_ID = T_STJIG_TDM_PROD_DETAIL.DETAIL_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_PROD_FUNCTION ON T_STJIG_TDM_JOIN.FUNCTION_ID = T_STJIG_TDM_PROD_FUNCTION.FUNCTION_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_PROD_STEP ON T_STJIG_TDM_JOIN.STEP_ID = T_STJIG_TDM_PROD_STEP.STEP_ID");
            sb.Append(" WHERE T_STJIG_ORDERJIG.SENDING_DOCUMENT ='0' AND T_STJIG_ORDERJIG.BUDGET !='Current' AND T_STJIG_ORDERJIG.STATUS = 'Approve' AND (T_STJIG_ORDERJIG.TYPE = 'TDM' OR T_STJIG_ORDERJIG.TYPE ='PDE-I') ");

            if (Column != "0")
            {
                sb.Append(" AND T_STJIG_ORDERJIG." + Column + " LIKE '%" + Keyword + "%' ");
            }
            sb.Append(" ORDER BY T_STJIG_ORDERJIG.DATEORDER ASC");
            
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }

        public DataTable selectSendingTDM(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" Select");
            sb.Append(" T_STJIG_ORDERJIG.PRNUMBER,T_STJIG_ORDERJIG.MODEL_ID,T_STJIG_ORDERJIG.TYPE_SUB,T_STJIG_ORDERJIG.CHT,T_STJIG_MEMBER.FIRST_NAME,T_STJIG_ORDERJIG.ORDER_ID,T_STJIG_ORDERJIG.PARTLIST_MODIFY,T_STJIG_ORDERJIG.CENTER_ID,T_STJIG_ORDERJIG.TYPE,T_STJIG_ORDERJIG.QTY,T_STJIG_ORDERJIG.CLASSIFIER,T_STJIG_ORDERJIG.PRICE,T_STJIG_ORDERJIG.SUBLEDGER,T_STJIG_ORDERJIG.AMOUNT,T_STJIG_ORDERJIG.DELDATE,T_STJIG_ORDERJIG.SUPPLIER");
            sb.Append(",T_STJIG_ORDERJIG.REQ,T_STJIG_ORDERJIG.USE,T_STJIG_ORDERJIG.PAY,T_STJIG_ORDERJIG.COUNTRY,T_STJIG_ORDERJIG.STATUS,T_STJIG_ORDERJIG.REQUESTBY,T_STJIG_ORDERJIG.MODEL,T_STJIG_ORDERJIG.PHASE,T_STJIG_ORDERJIG.DEBUGDATE,T_STJIG_ORDERJIG.SENDINGDATE,T_STJIG_ORDERJIG.DATEORDER,T_STJIG_ORDERJIG.CURRENCY,T_STJIG_ORDERJIG.MODIFYFIX,T_STJIG_ORDERJIG.BUDGET");
            sb.Append(",T_STJIG_ORDERJIG.S1,T_STJIG_ORDERJIG.S2,T_STJIG_ORDERJIG.S3,T_STJIG_ORDERJIG.ACTUALSUP,T_STJIG_ORDERJIG.FREE,T_STJIG_ORDERJIG.REMARK");
            sb.Append(",T_STJIG_CENTER.JIG_NAME,T_STJIG_CENTER.JIG_CODE,T_STJIG_CENTER.REV,T_STJIG_CENTER.CATGORY,T_STJIG_CENTER.DATEAPPROVE,T_STJIG_CENTER.CENTER_ID,T_STJIG_CENTER.DESIGNER");
            sb.Append(",T_STJIG_CENTER.MODIFIER,T_STJIG_CENTER.DRAWING,T_STJIG_CENTER.MODIFYDATE,T_STJIG_ORDERJIG.SENDINGCHECK,T_STJIG_ORDERJIG.REQUESTBY,T_STJIG_MEMBER.FIRST_NAME,T_STJIG_MEMBER.DEP");
            sb.Append(",T_STJIG_ORDERJIG.CHECKORDERDATE,T_STJIG_ORDERJIG.DATEAPPROVEORDER,T_STJIG_MEMBER.PHONNUMBER");
            sb.Append(",S1.SUP_ID AS SUP_ID1,S1.SUP_NAME_SUB AS SUP_NAME1,S1.COUNTRY AS COUNTRY1");
            sb.Append(",S2.SUP_ID AS SUP_ID2,S2.SUP_NAME_SUB AS SUP_NAME2,S2.COUNTRY AS COUNTRY2");
            sb.Append(",S3.SUP_ID AS SUP_ID3,S3.SUP_NAME_SUB AS SUP_NAME3,S3.COUNTRY AS COUNTRY3");
            sb.Append(",S4.SUP_ID AS SUP_ID4,S4.SUP_NAME_SUB AS SUP_NAME4,S4.COUNTRY AS COUNTRY4");
            sb.Append(",T1.FIRST_NAME AS CHECK_BY,T2.FIRST_NAME AS APPROVE_BY");
            sb.Append(" from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
            sb.Append(" LEFT  JOIN T_STJIG_MEMBER ON T_STJIG_ORDERJIG.REQUESTBY = T_STJIG_MEMBER.EMPNO");
            sb.Append(" LEFT  JOIN T_STJIG_MEMBER T1 ON T_STJIG_ORDERJIG.SENDINGCHECK = T1.EMPNO");
            sb.Append(" LEFT  JOIN T_STJIG_MEMBER T2 ON T_STJIG_ORDERJIG.APPROVEORDER = T2.EMPNO");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S1 ON T_STJIG_ORDERJIG.ACTUALSUP = S1.SUP_ID");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S2 ON T_STJIG_ORDERJIG.S1 = S2.SUP_ID");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S3 ON T_STJIG_ORDERJIG.S2 = S3.SUP_ID");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S4 ON T_STJIG_ORDERJIG.S3 = S4.SUP_ID");
            sb.Append(" WHERE T_STJIG_ORDERJIG.SENDING_DOCUMENT ='0' AND T_STJIG_ORDERJIG.BUDGET !='Current' AND T_STJIG_ORDERJIG.STATUS = 'OnProcessTDM' AND (T_STJIG_ORDERJIG.TYPE = 'TDM' OR T_STJIG_ORDERJIG.TYPE ='PDE-I') ");

            if (Column != "0")
            {
                sb.Append(" AND T_STJIG_ORDERJIG." + Column + " LIKE '%" + Keyword + "%' ");
            }


            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
        
        public DataTable selectTDM(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM V_JOIN WHERE SENDING_DOCUMENT ='0' AND BUDGET !='Current' AND STATUS = 'Approve' AND (TYPE = 'TDM' OR TYPE ='PDE-I') ");

            if (Column != "0")
            {
                sb.Append(" AND " + Column + " LIKE '%" + Keyword + "%' ");
            }

            
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
        public DataTable selectDesignFeeOutsite(String Column, String Keyword)
        {
            DataTable dt = new DataTable();
            DataTable dtTemp = new DataTable();

            dt.Columns.Add("MODEL");
            dt.Columns.Add("JIG_CODE");
            dt.Columns.Add("JIG_NAME");
            dt.Columns.Add("PRNUMBER");
            dt.Columns.Add("UPDRAWING");
            dt.Columns.Add("SUBLEDGER");
            dt.Columns.Add("ACTUC_PRICE");
            dt.Columns.Add("DESIGN_COST");
            dt.Columns.Add("TYPE");
            dt.Columns.Add("PROMISED_DATE");
            dt.Columns.Add("USERORDER");
            dt.Columns.Add("ORDER_ID");
            sb.Remove(0, sb.Length);
            sb.Append("  SELECT  TYPE_ATTACH,DESIGN_COST,CURRENCY_ACTUAL,DELDATE,MODEL_ID,MODIFYFIX,DESIGN_COST,PARTLIST_MODIFY,TYPE,SUBLEDGER,CURRENCY,CURRENCY_ACTUAL,PRICE,QTY,SENDINGDATE,USE,MODEL,SUP_NAME_SUB,ORDER_ID,JIG_CODE,JIG_NAME,PRNUMBER,UPDRAWING, ");
            sb.Append("  ACTUC_PRICE,SUBSTR(PROMISED_DATE,0,LENGTH(PROMISED_DATE)-12) AS PROMISED_DATE,USERORDER FROM V_JOIN");
            sb.Append("  WHERE ( DELDATE > '2023-03-01' AND DOC_DESIGN_FEE ='0'  AND  (TYPE = 'NEW' OR TYPE_SUB = 'INHOUSE_NEW') )");
            sb.Append("  AND  (STATUS = 'completed_receiving_acceptance' OR STATUS = 'ordered'  )   ORDER BY DELDATE ASC");
            dtTemp = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            if (dtTemp.Rows.Count > 0)
            {
                Model.Order.GetModel GetModel = new Order.GetModel();
                for (int i = 0; i < dtTemp.Rows.Count; i++)
                {
                    if (dtTemp.Rows[i]["TYPE_ATTACH"].ToString() == "1") // Design by CHT
                    {

                        if (dtTemp.Rows[i]["CURRENCY_ACTUAL"].ToString() == "THB")
                        {
                            //DataTable dtRate = GetModel.ExchangeRate("THB");
                            //double exchangeRate = Convert.ToDouble(dtRate.Rows[0]["EXCHANGE_RATE"].ToString());
                            double designCost = Convert.ToDouble(dtTemp.Rows[i]["DESIGN_COST"].ToString()) * 1000;
                            double actualPrice = Convert.ToDouble(dtTemp.Rows[i]["ACTUC_PRICE"].ToString());
                            double sumary = designCost + actualPrice;


                            if (sumary >= 20000)
                            {
                                dt.Rows.Add(dtTemp.Rows[i]["MODEL"], dtTemp.Rows[i]["JIG_CODE"], dtTemp.Rows[i]["JIG_NAME"], dtTemp.Rows[i]["PRNUMBER"],
                                    dtTemp.Rows[i]["UPDRAWING"], dtTemp.Rows[i]["SUBLEDGER"], dtTemp.Rows[i]["ACTUC_PRICE"], dtTemp.Rows[i]["DESIGN_COST"]
                                    , dtTemp.Rows[i]["TYPE"], dtTemp.Rows[i]["PROMISED_DATE"], dtTemp.Rows[i]["USERORDER"], dtTemp.Rows[i]["ORDER_ID"]);
                            }
                        }
                        else if (dtTemp.Rows[i]["CURRENCY_ACTUAL"].ToString() == "JPY")
                        {
                            DataTable dtRate = GetModel.ExchangeRate("JPY");
                            double exchangeRate = Convert.ToDouble(dtRate.Rows[0]["EXCHANGE_RATE"].ToString());
                            double designCost = Convert.ToDouble(dtTemp.Rows[i]["DESIGN_COST"].ToString()) * 1000;
                            double actualPrice = (Convert.ToDouble(dtTemp.Rows[i]["ACTUC_PRICE"].ToString()) / exchangeRate);
                            double sumary = designCost + actualPrice;


                            if (sumary >= 20000)
                            {
                                dt.Rows.Add(dtTemp.Rows[i]["MODEL"], dtTemp.Rows[i]["JIG_CODE"], dtTemp.Rows[i]["JIG_NAME"], dtTemp.Rows[i]["PRNUMBER"],
                                    dtTemp.Rows[i]["UPDRAWING"], dtTemp.Rows[i]["SUBLEDGER"], actualPrice, designCost
                                    , dtTemp.Rows[i]["TYPE"], dtTemp.Rows[i]["PROMISED_DATE"], dtTemp.Rows[i]["USERORDER"], dtTemp.Rows[i]["ORDER_ID"]);
                            }
                        }
                        else if (dtTemp.Rows[i]["CURRENCY_ACTUAL"].ToString() == "USD")
                        {
                            DataTable dtRate = GetModel.ExchangeRate("USD");
                            double exchangeRate = Convert.ToDouble(dtRate.Rows[0]["EXCHANGE_RATE"].ToString());
                            double designCost = Convert.ToDouble(dtTemp.Rows[i]["DESIGN_COST"].ToString()) * 1000;
                            double actualPrice = (Convert.ToDouble(dtTemp.Rows[i]["ACTUC_PRICE"]) * exchangeRate);
                            double sumary = designCost + actualPrice;


                            if (sumary >= 20000)
                            {
                                dt.Rows.Add(dtTemp.Rows[i]["MODEL"], dtTemp.Rows[i]["JIG_CODE"], dtTemp.Rows[i]["JIG_NAME"], dtTemp.Rows[i]["PRNUMBER"],
                                  dtTemp.Rows[i]["UPDRAWING"], dtTemp.Rows[i]["SUBLEDGER"], actualPrice, designCost
                                    , dtTemp.Rows[i]["TYPE"], dtTemp.Rows[i]["PROMISED_DATE"], dtTemp.Rows[i]["USERORDER"], dtTemp.Rows[i]["ORDER_ID"]);
                            }
                        }
                    }
                }
            }



            return dt;

        }

        public DataTable selectDesignFeeInsite(String Column, String Keyword)
        {
            DataTable dt = new DataTable();
            DataTable dtTemp = new DataTable();

            dt.Columns.Add("MODEL");
            dt.Columns.Add("JIG_CODE");
            dt.Columns.Add("JIG_NAME");
            dt.Columns.Add("PRNUMBER");
            dt.Columns.Add("UPDRAWING");
            dt.Columns.Add("SUBLEDGER");
            dt.Columns.Add("ACTUC_PRICE");
            dt.Columns.Add("DESIGN_COST");
            dt.Columns.Add("TYPE");
            dt.Columns.Add("PROMISED_DATE");
            dt.Columns.Add("USERORDER");
            dt.Columns.Add("ORDER_ID");

            sb.Remove(0, sb.Length);
            //sb.Append(" SELECT  V_JOIN.TYPE_SUB,DELDATE,MODEL_ID,MODIFYFIX,DESIGN_COST,PARTLIST_MODIFY,TYPE,SUBLEDGER,CURRENCY,CURRENCY_ACTUAL,PRICE,QTY,SENDINGDATE,USE,MODEL,SUP_NAME_SUB,ORDER_ID,JIG_CODE,JIG_NAME,PRNUMBER,UPDRAWING, ");
            //sb.Append("  ACTUC_PRICE,SUBSTR(PROMISED_DATE,0,LENGTH(PROMISED_DATE)-12) AS PROMISED_DATE,USERORDER FROM V_JOIN");
            //sb.Append("  WHERE ( SUBLEDGER = '001000'  AND DELDATE > '2022-08-01' AND DOC_DESIGN_FEE ='0'  AND  TYPE = 'TDM' AND TYPE_SUB = 'INHOUSE_NEW' )");
            //sb.Append("  ORDER BY DELDATE ASC");


            sb.Remove(0, sb.Length);
            sb.Append("  SELECT  TYPE_ATTACH,DESIGN_COST,CURRENCY_ACTUAL,DELDATE,MODEL_ID,MODIFYFIX,DESIGN_COST,PARTLIST_MODIFY,TYPE,SUBLEDGER,CURRENCY,CURRENCY_ACTUAL,PRICE,QTY,SENDINGDATE,USE,MODEL,SUP_NAME_SUB,ORDER_ID,JIG_CODE,JIG_NAME,PRNUMBER,UPDRAWING, ");
            sb.Append("  ACTUC_PRICE,SUBSTR(PROMISED_DATE,0,LENGTH(PROMISED_DATE)-12) AS PROMISED_DATE,USERORDER FROM V_JOIN");
            sb.Append("  WHERE ( DELDATE > '2023-03-01' AND DOC_DESIGN_FEE ='0'  AND  TYPE_SUB = 'INHOUSE_NEW'  )");
            sb.Append(" AND  (STATUS = 'completed_receiving_acceptance' OR STATUS = 'ordered'  ) AND DESIGN_COST != '0' ORDER BY DELDATE ASC");
            dtTemp = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            if (dtTemp.Rows.Count > 0)
            {
                Model.Order.GetModel GetModel = new Order.GetModel();
                for (int i = 0; i < dtTemp.Rows.Count; i++)
                {

                    if (dtTemp.Rows[i]["TYPE_ATTACH"].ToString() == "1") // Design by CHT
                    {

                        if (dtTemp.Rows[i]["CURRENCY_ACTUAL"].ToString() == "THB")
                        {
                            //DataTable dtRate = GetModel.ExchangeRate("THB");
                            //double exchangeRate = Convert.ToDouble(dtRate.Rows[0]["EXCHANGE_RATE"].ToString());
                            double designCost = Convert.ToDouble(dtTemp.Rows[i]["DESIGN_COST"].ToString())*1000;
                            double actualPrice = Convert.ToDouble(dtTemp.Rows[i]["ACTUC_PRICE"].ToString());
                            double sumary = designCost + actualPrice;


                            if (sumary >= 20000)
                            {
                                dt.Rows.Add(dtTemp.Rows[i]["MODEL"], dtTemp.Rows[i]["JIG_CODE"], dtTemp.Rows[i]["JIG_NAME"], dtTemp.Rows[i]["PRNUMBER"],
                                    dtTemp.Rows[i]["UPDRAWING"], dtTemp.Rows[i]["SUBLEDGER"], dtTemp.Rows[i]["ACTUC_PRICE"], dtTemp.Rows[i]["DESIGN_COST"]
                                    , dtTemp.Rows[i]["TYPE"], dtTemp.Rows[i]["PROMISED_DATE"], dtTemp.Rows[i]["USERORDER"], dtTemp.Rows[i]["ORDER_ID"]);
                            }
                        }
                        else if (dtTemp.Rows[i]["CURRENCY_ACTUAL"].ToString() == "JPY")
                        {
                            DataTable dtRate = GetModel.ExchangeRate("JPY");
                            double exchangeRate = Convert.ToDouble(dtRate.Rows[0]["EXCHANGE_RATE"].ToString());
                            double designCost = Convert.ToDouble(dtTemp.Rows[i]["DESIGN_COST"].ToString()) * 1000;
                            double actualPrice = (Convert.ToDouble(dtTemp.Rows[i]["ACTUC_PRICE"].ToString()) / exchangeRate);
                            double sumary = designCost + actualPrice;


                            if (sumary >= 20000)
                            {
                                dt.Rows.Add(dtTemp.Rows[i]["MODEL"], dtTemp.Rows[i]["JIG_CODE"], dtTemp.Rows[i]["JIG_NAME"], dtTemp.Rows[i]["PRNUMBER"],
                                    dtTemp.Rows[i]["UPDRAWING"], dtTemp.Rows[i]["SUBLEDGER"], dtTemp.Rows[i]["ACTUC_PRICE"], dtTemp.Rows[i]["DESIGN_COST"]
                                    , dtTemp.Rows[i]["TYPE"], dtTemp.Rows[i]["PROMISED_DATE"], dtTemp.Rows[i]["USERORDER"], dtTemp.Rows[i]["ORDER_ID"]);
                            }
                        }
                        else if (dtTemp.Rows[i]["CURRENCY_ACTUAL"].ToString() == "USD")
                        {
                            DataTable dtRate = GetModel.ExchangeRate("USD");
                            double exchangeRate = Convert.ToDouble(dtRate.Rows[0]["EXCHANGE_RATE"].ToString());
                            double designCost = Convert.ToDouble(dtTemp.Rows[i]["DESIGN_COST"].ToString()) * 1000;
                            double actualPrice = (Convert.ToDouble(dtTemp.Rows[i]["ACTUC_PRICE"]) * exchangeRate);
                            double sumary = designCost + actualPrice;


                            if (sumary >= 20000)
                            {
                                dt.Rows.Add(dtTemp.Rows[i]["MODEL"], dtTemp.Rows[i]["JIG_CODE"], dtTemp.Rows[i]["JIG_NAME"], dtTemp.Rows[i]["PRNUMBER"],
                                    dtTemp.Rows[i]["UPDRAWING"], dtTemp.Rows[i]["SUBLEDGER"], actualPrice, designCost
                                    , dtTemp.Rows[i]["TYPE"], dtTemp.Rows[i]["PROMISED_DATE"], dtTemp.Rows[i]["USERORDER"], dtTemp.Rows[i]["ORDER_ID"]);
                            }
                        }
                    }
                }
            }



            return dt;

        }

        //public DataTable selectDesignFeeOutsite(String Column, String Keyword)
        //{
        //    DataTable dt = new DataTable();
        //    DataTable dtTemp = new DataTable();

        //    dt.Columns.Add("MODEL");
        //    dt.Columns.Add("JIG_CODE");
        //    dt.Columns.Add("JIG_NAME");
        //    dt.Columns.Add("PRNUMBER");
        //    dt.Columns.Add("UPDRAWING");
        //    dt.Columns.Add("SUBLEDGER");
        //    dt.Columns.Add("ACTUC_PRICE");
        //    dt.Columns.Add("DESIGN_COST");
        //    dt.Columns.Add("TYPE");
        //    dt.Columns.Add("PROMISED_DATE");
        //    dt.Columns.Add("USERORDER");
        //    dt.Columns.Add("ORDER_ID");
        //    sb.Remove(0, sb.Length);
        //    sb.Append("  SELECT  DESIGN_COST,CURRENCY_ACTUAL,DELDATE,MODEL_ID,MODIFYFIX,DESIGN_COST,PARTLIST_MODIFY,TYPE,SUBLEDGER,CURRENCY,CURRENCY_ACTUAL,PRICE,QTY,SENDINGDATE,USE,MODEL,SUP_NAME_SUB,ORDER_ID,JIG_CODE,JIG_NAME,PRNUMBER,UPDRAWING, ");
        //    sb.Append("  ACTUC_PRICE,SUBSTR(PROMISED_DATE,0,LENGTH(PROMISED_DATE)-12) AS PROMISED_DATE,USERORDER FROM V_JOIN");
        //    sb.Append("  WHERE ( DELDATE > '2023-03-01' AND DOC_DESIGN_FEE ='0'  AND  TYPE = 'NEW' )");
        //    sb.Append("  AND  (STATUS = 'completed_receiving_acceptance' OR STATUS = 'ordered'  )  ORDER BY DELDATE ASC");
        //    dtTemp = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

        //    if (dtTemp.Rows.Count > 0)
        //    {
        //        Model.Order.GetModel GetModel = new Order.GetModel();
        //        for (int i = 0; i < dtTemp.Rows.Count; i++)
        //        {
        //            if (dtTemp.Rows[i]["CURRENCY_ACTUAL"].ToString() == "THB")
        //            {
        //                DataTable dtRate = GetModel.ExchangeRate("THB");
        //                double exchangeRate = Convert.ToDouble(dtRate.Rows[0]["EXCHANGE_RATE"].ToString());
        //                double designCost = Convert.ToDouble(dtTemp.Rows[i]["DESIGN_COST"].ToString());
        //                double actualPrice = Convert.ToDouble(dtTemp.Rows[i]["ACTUC_PRICE"].ToString()) / 1000;
        //                double sumary =  designCost + actualPrice;

        //                if (sumary >= 20)
        //                {
        //                    dt.Rows.Add(dtTemp.Rows[i]["MODEL"], dtTemp.Rows[i]["JIG_CODE"], dtTemp.Rows[i]["JIG_NAME"], dtTemp.Rows[i]["PRNUMBER"],
        //                        dtTemp.Rows[i]["UPDRAWING"], dtTemp.Rows[i]["SUBLEDGER"], dtTemp.Rows[i]["ACTUC_PRICE"], dtTemp.Rows[i]["DESIGN_COST"]
        //                        , dtTemp.Rows[i]["TYPE"], dtTemp.Rows[i]["PROMISED_DATE"], dtTemp.Rows[i]["USERORDER"], dtTemp.Rows[i]["ORDER_ID"]);
        //                }
        //            }
        //            else if (dtTemp.Rows[i]["CURRENCY_ACTUAL"].ToString() == "JPY")
        //            {

        //            }
        //            else if (dtTemp.Rows[i]["CURRENCY_ACTUAL"].ToString() == "USD")
        //            {

        //            }
        //        }
        //    }



        //    return dt;

        //}

        //public DataTable selectDesignFeeInsite__(String Column, String Keyword)
        //{
        //    DataTable dt = new DataTable();
        //    DataTable dtTemp = new DataTable();

        //    dt.Columns.Add("MODEL");
        //    dt.Columns.Add("JIG_CODE");
        //    dt.Columns.Add("JIG_NAME");
        //    dt.Columns.Add("PRNUMBER");
        //    dt.Columns.Add("UPDRAWING");
        //    dt.Columns.Add("SUBLEDGER");
        //    dt.Columns.Add("ACTUC_PRICE");
        //    dt.Columns.Add("DESIGN_COST");
        //    dt.Columns.Add("TYPE");
        //    dt.Columns.Add("PROMISED_DATE");
        //    dt.Columns.Add("USERORDER");
        //    dt.Columns.Add("ORDER_ID");

        //    sb.Remove(0, sb.Length);
        //    //sb.Append(" SELECT  V_JOIN.TYPE_SUB,DELDATE,MODEL_ID,MODIFYFIX,DESIGN_COST,PARTLIST_MODIFY,TYPE,SUBLEDGER,CURRENCY,CURRENCY_ACTUAL,PRICE,QTY,SENDINGDATE,USE,MODEL,SUP_NAME_SUB,ORDER_ID,JIG_CODE,JIG_NAME,PRNUMBER,UPDRAWING, ");
        //    //sb.Append("  ACTUC_PRICE,SUBSTR(PROMISED_DATE,0,LENGTH(PROMISED_DATE)-12) AS PROMISED_DATE,USERORDER FROM V_JOIN");
        //    //sb.Append("  WHERE ( SUBLEDGER = '001000'  AND DELDATE > '2022-08-01' AND DOC_DESIGN_FEE ='0'  AND  TYPE = 'TDM' AND TYPE_SUB = 'INHOUSE_NEW' )");
        //    //sb.Append("  ORDER BY DELDATE ASC");


        //    sb.Remove(0, sb.Length);
        //    sb.Append("  SELECT  DESIGN_COST,CURRENCY_ACTUAL,DELDATE,MODEL_ID,MODIFYFIX,DESIGN_COST,PARTLIST_MODIFY,TYPE,SUBLEDGER,CURRENCY,CURRENCY_ACTUAL,PRICE,QTY,SENDINGDATE,USE,MODEL,SUP_NAME_SUB,ORDER_ID,JIG_CODE,JIG_NAME,PRNUMBER,UPDRAWING, ");
        //    sb.Append("  ACTUC_PRICE,SUBSTR(PROMISED_DATE,0,LENGTH(PROMISED_DATE)-12) AS PROMISED_DATE,USERORDER FROM V_JOIN");
        //    sb.Append("  WHERE ( DELDATE > '2023-03-01' AND DOC_DESIGN_FEE ='0'  AND  TYPE_SUB = 'INHOUSE_NEW' )");
        //    sb.Append(" AND  (STATUS = 'completed_receiving_acceptance' OR STATUS = 'ordered'  ) AND DESIGN_COST != '0' ORDER BY DELDATE ASC");
        //    dtTemp = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
        //    if (dtTemp.Rows.Count > 0)
        //    {
        //        Model.Order.GetModel GetModel = new Order.GetModel();
        //        for (int i = 0; i < dtTemp.Rows.Count; i++)
        //        {
        //            if (dtTemp.Rows[i]["CURRENCY_ACTUAL"].ToString() == "THB")
        //            {
        //               // DataTable dtRate = GetModel.ExchangeRate("THB");
        //               // double exchangeRate = Convert.ToDouble(dtRate.Rows[0]["EXCHANGE_RATE"].ToString());
        //                double designCost = Convert.ToDouble(dtTemp.Rows[i]["DESIGN_COST"].ToString());
        //                double actualPrice = Convert.ToDouble(dtTemp.Rows[i]["ACTUC_PRICE"].ToString()) / 1000;
        //                double sumary = designCost + actualPrice;


        //                if (sumary >= 20)
        //                {
        //                    dt.Rows.Add(dtTemp.Rows[i]["MODEL"], dtTemp.Rows[i]["JIG_CODE"], dtTemp.Rows[i]["JIG_NAME"], dtTemp.Rows[i]["PRNUMBER"],
        //                        dtTemp.Rows[i]["UPDRAWING"], dtTemp.Rows[i]["SUBLEDGER"], dtTemp.Rows[i]["ACTUC_PRICE"], dtTemp.Rows[i]["DESIGN_COST"]
        //                        , dtTemp.Rows[i]["TYPE"], dtTemp.Rows[i]["PROMISED_DATE"], dtTemp.Rows[i]["USERORDER"], dtTemp.Rows[i]["ORDER_ID"]);
        //                }
        //            }
        //            else if (dtTemp.Rows[i]["CURRENCY_ACTUAL"].ToString() == "JPY")
        //            {

        //            }
        //            else if (dtTemp.Rows[i]["CURRENCY_ACTUAL"].ToString() == "USD")
        //            {

        //            }
        //        }
        //    }



        //    return dt;

        //}
        public DataTable selectSendingPDEP(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            //sb.Append("SELECT SUBLEDGER,CURRENCY,PRICE,QTY,SENDINGDATE,USE,MODEL,SUP_NAME_SUB,ORDER_ID,JIG_CODE,JIG_NAME,PRNUMBER,UPDRAWING,ACTUC_PRICE,SUBSTR(PROMISED_DATE,0,LENGTH(PROMISED_DATE)-12) as PROMISED_DATE,USERORDER from V_JOIN WHERE SENDING_DOCUMENT ='0' AND   PROMISED_DATE is not null AND  BUDGET !='Current' and TYPE!='TDM' and TYPE != 'PDE-I' and TYPE!='INHOUSE' and (STATUS = 'completed_receiving_acceptance' OR STATUS = 'ordered') ");
            //sb.Append(" AND SUBLEDGER != '307800' AND ");
            sb.Append(" SELECT  JIGRANK,ORDER_ID,REQUESTBY,DELDATE,MODEL_ID,MODIFYFIX,DESIGN_COST,PARTLIST_MODIFY,TYPE,TYPE_SUB,SUBLEDGER,CURRENCY,CURRENCY_ACTUAL,PRICE,QTY,SENDINGDATE,USE,MODEL,SUP_NAME_SUB,ORDER_ID,JIG_CODE,JIG_NAME,PRNUMBER,UPDRAWING,");
            sb.Append(" ACTUC_PRICE,SUBSTR(PROMISED_DATE,0,LENGTH(PROMISED_DATE)-12) AS PROMISED_DATE,USERORDER FROM V_JOIN ");
           

           
            //sb.Append(" WHERE (SENDING_DOCUMENT ='0' AND   PROMISED_DATE is not null AND  BUDGET !='Current' and (TYPE='NEW' or TYPE = 'REP' or TYPE = 'REP_COMPARE' OR ");
            //sb.Append(" (TYPE LIKE '%MODIFY%' AND TO_NUMBER(ACTUC_PRICE)  >= 20000) and (CURRENCY='THB' OR  ( CURRENCY !='THB' and TO_NUMBER(ACTUC_PRICE)*31  > 20000)) ) ");
            //sb.Append(" and  (STATUS = 'completed_receiving_acceptance' OR STATUS = 'ordered') AND SUBLEDGER != '307800') ");
            if (Column != "0")
            {
                sb.Append(" WHERE " + Column + " LIKE '%" + Keyword + "%' ");
            }
            else
            {
                //sb.Append(" WHERE DELDATE > '2021-09-01' AND SENDING_DOCUMENT ='0'  AND    TYPE != 'REPAIR' AND TYPE != 'REPAIRCOMPARE' AND TYPE != 'TDM'");
                sb.Append(" WHERE DELDATE > '2021-09-01' AND SENDING_DOCUMENT ='0'  AND TYPE != 'REPAIR' AND TYPE != 'REPAIRCOMPARE'");
                sb.Append(" AND  (STATUS = 'completed_receiving_acceptance' OR STATUS = 'ordered'  )  OR (TYPE = 'INHOUSE' AND STATUS ='Approve' AND DELDATE > '2021-09-01' AND SENDING_DOCUMENT ='0' )");
            }
            sb.Append(" ORDER BY DELDATE ASC");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }

        public DataTable selectSendingPDEPNewFormat(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT V_JOIN.REV,T_STJIG_STOCK.REV_INSTOCK,T_STJIG_STOCK.STOCK_ID,V_JOIN.MODEL_ID,V_JOIN.MODIFYFIX,V_JOIN.DESIGN_COST,V_JOIN.PARTLIST_MODIFY,V_JOIN.TYPE,");
            sb.Append(" SUBLEDGER,V_JOIN.CURRENCY,V_JOIN.CURRENCY_ACTUAL,V_JOIN.PRICE,V_JOIN.QTY,V_JOIN.SENDINGDATE,V_JOIN.USE,V_JOIN.MODEL,V_JOIN.SUP_NAME_SUB,");
            sb.Append(" V_JOIN.ORDER_ID,V_JOIN.JIG_CODE,V_JOIN.JIG_NAME,V_JOIN.PRNUMBER,V_JOIN.UPDRAWING, V_JOIN.ACTUC_PRICE,");
            sb.Append(" SUBSTR(V_JOIN.PROMISED_DATE,0,LENGTH(V_JOIN.PROMISED_DATE)-12) as PROMISED_DATE,USERORDER ,T_STJIG_STOCK.STOCK_ID");
            sb.Append(" from V_JOIN");
            sb.Append(" LEFT JOIN T_STJIG_STOCK ON V_JOIN.ORDER_ID= T_STJIG_STOCK.ORDER_ID");
            //sb.Append(" WHERE (SENDING_DOCUMENT ='0' AND   PROMISED_DATE is not null AND  BUDGET !='Current' and (TYPE='NEW' or TYPE = 'REP' or TYPE = 'REP_COMPARE' OR ");
            //sb.Append(" (TYPE LIKE '%MODIFY%' AND TO_NUMBER(ACTUC_PRICE)  >= 20000) and (CURRENCY='THB' OR  ( CURRENCY !='THB' and TO_NUMBER(ACTUC_PRICE)*31  > 20000)) ) ");
            //sb.Append(" and  (STATUS = 'completed_receiving_acceptance' OR STATUS = 'ordered') AND SUBLEDGER != '307800') ");

            if (Column != "0")
            {
                sb.Append(" WHERE " + Column + " LIKE '%" + Keyword + "%' ");
            }
            else
            {
                sb.Append(" WHERE DELDATE > '2021-09-01' AND SENDING_DOCUMENT ='0'  AND    TYPE != 'REPAIR' AND TYPE != 'REPAIRCOMPARE' AND TYPE != 'TDM'");
                sb.Append(" AND  (STATUS = 'completed_receiving_acceptance' OR STATUS = 'ordered'  )  OR (TYPE = 'INHOUSE' AND STATUS ='Approve' AND DELDATE > '2021-09-01' AND SENDING_DOCUMENT ='0' )");
            }
            sb.Append(" ORDER BY T_STJIG_STOCK.STOCK_ID ASC");
            //if (Column != "0")
            //{
            //    sb.Append(" AND " + Column + " = '" + Keyword + "' ");
            //}
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }

        public DataTable selectSendingPDEPNewFormatTDM(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT V_JOIN.REV,T_STJIG_STOCK.REV_INSTOCK,T_STJIG_STOCK.STOCK_ID,V_JOIN.MODEL_ID,V_JOIN.MODIFYFIX,V_JOIN.DESIGN_COST,V_JOIN.PARTLIST_MODIFY,V_JOIN.TYPE,");
            sb.Append(" SUBLEDGER,V_JOIN.CURRENCY,V_JOIN.CURRENCY_ACTUAL,V_JOIN.PRICE,V_JOIN.QTY,V_JOIN.SENDINGDATE,V_JOIN.USE,V_JOIN.MODEL,V_JOIN.SUP_NAME_SUB,");
            sb.Append(" V_JOIN.ORDER_ID,V_JOIN.JIG_CODE,V_JOIN.JIG_NAME,V_JOIN.PRNUMBER,V_JOIN.UPDRAWING, V_JOIN.ACTUC_PRICE,");
            sb.Append(" SUBSTR(V_JOIN.PROMISED_DATE,0,LENGTH(V_JOIN.PROMISED_DATE)-12) as PROMISED_DATE,USERORDER ,T_STJIG_STOCK.STOCK_ID");
            sb.Append(" from V_JOIN");
            sb.Append(" LEFT JOIN T_STJIG_STOCK ON V_JOIN.ORDER_ID= T_STJIG_STOCK.ORDER_ID");
            sb.Append(" WHERE ");
          //  sb.Append(" (TYPE LIKE '%MODIFY%' AND TO_NUMBER(ACTUC_PRICE)  >= 20000) and (CURRENCY='THB' OR  ( CURRENCY !='THB' and TO_NUMBER(ACTUC_PRICE)*31  > 20000)) ) ");
          //  sb.Append(" and  (STATUS = 'completed_receiving_acceptance' OR STATUS = 'ordered') AND SUBLEDGER != '307800') ");
            if (Column != "0")
            {
                sb.Append("  " + Column + " = '" + Keyword + "' ");
            }
            sb.Append(" ORDER BY T_STJIG_STOCK.STOCK_ID ASC");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }


        public DataTable selectSendingPDEPSparePart(String Column, String Keyword)
        {
            DataTable dtCurrency = new DataTable();
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            dtCurrency = GetModel.Currency();
            if (dtCurrency.Rows.Count >=3)
            {
                string THBRate = dtCurrency.Rows[0]["EXCHANGE_RATE"].ToString();
                string JPYRate = dtCurrency.Rows[1]["EXCHANGE_RATE"].ToString();
                string USDRate = dtCurrency.Rows[2]["EXCHANGE_RATE"].ToString();

                sb.Remove(0, sb.Length);
                sb.Append(" SELECT  MODEL_ID,MODIFYFIX,PARTLIST_MODIFY,TYPE,SUBLEDGER,CURRENCY,CURRENCY_ACTUAL,PRICE,QTY,SENDINGDATE,USE,MODEL,ACTUC_SUPP_CODE,ORDER_ID,JIGCODE,JIGNAME,PRNUMBER,UPDRAWING,");
                sb.Append(" ACTUC_PRICE,SUBSTR(PROMISED_DATE,0,LENGTH(PROMISED_DATE)-12) as PROMISED_DATE ");
                sb.Append(" FROM T_STJIG_ORDERJIG_SPARE WHERE");
                sb.Append(" (STATUS = 'completed_receiving_acceptance' OR STATUS = 'ordered')  AND DATEORDER > '2025-01-01' AND");
                sb.Append(" (SUBLEDGER ='001000') AND (SENDING_DOCUMENT != '1')");
                //sb.Append(" AND ( (CURRENCY_ACTUAL ='THB' AND ACTUC_PRICE >=20000) OR (CURRENCY_ACTUAL ='USD' AND ACTUC_PRICE * " + USDRate + " >=20000) OR (CURRENCY_ACTUAL ='JPY' AND ACTUC_PRICE / " + JPYRate + " >=20000))");
                if (Column != "0")
                {
                    sb.Append(" AND " + Column + " LIKE '%" + Keyword + "%' ");
                }

                dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            }
            else
            { 
                
            }
            return dt;

        }
        public string LoadDesignFee(String PRNUMBER)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = "UPDATE T_STJIG_ORDERJIG SET  DOC_DESIGN_FEE =:DOC_DESIGN_FEE WHERE T_STJIG_ORDERJIG.ORDER_ID='" + PRNUMBER + "'";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":DOC_DESIGN_FEE", OracleDbType.Varchar2).Value = "1";
                   //com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "completed_receiving_acceptance";
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message; }
            finally { con.Close(); }

        }

        public string LoadDesignFeeTDM(String orderID,string poNumber)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = "UPDATE T_STJIG_ORDERJIG SET  DOC_DESIGN_FEE =:DOC_DESIGN_FEE,UPDRAWING =:UPDRAWING WHERE T_STJIG_ORDERJIG.ORDER_ID='" + orderID + "'";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":DOC_DESIGN_FEE", OracleDbType.Varchar2).Value = "1";
                    com.Parameters.Add(":UPDRAWING", OracleDbType.Varchar2).Value = poNumber;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message; }
            finally { con.Close(); }

        }

        public bool LoadSending(String PRNUMBER)
        { 
            OracleTransaction tran = null;
            string strSQL = null;
           // strSQL = "UPDATE T_STJIG_ORDERJIG SET  SENDING_DOCUMENT =:SENDING_DOCUMENT,STATUS=:STATUS WHERE T_STJIG_ORDERJIG.ORDER_ID='" + PRNUMBER + "'";
            strSQL = "UPDATE T_STJIG_ORDERJIG SET  SENDING_DOCUMENT =:SENDING_DOCUMENT WHERE T_STJIG_ORDERJIG.ORDER_ID='" + PRNUMBER + "'";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":SENDING_DOCUMENT", OracleDbType.Varchar2).Value = "1";
                    //com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "completed_receiving_acceptance";
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }

        }
        
        public bool LoadSendingSpartPart(String PRNUMBER)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            //strSQL = "UPDATE T_STJIG_ORDERJIG_SPARE SET  SENDING_DOCUMENT =:SENDING_DOCUMENT,STATUS=:STATUS WHERE T_STJIG_ORDERJIG_SPARE.ORDER_ID='" + PRNUMBER + "'";
            strSQL = "UPDATE T_STJIG_ORDERJIG_SPARE SET  SENDING_DOCUMENT =:SENDING_DOCUMENT WHERE T_STJIG_ORDERJIG_SPARE.ORDER_ID='" + PRNUMBER + "'";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":SENDING_DOCUMENT", OracleDbType.Varchar2).Value = "1";
                   // com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "completed_receiving_acceptance";
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }

        }

        public bool LoadSendingTDM(String OrderID,String ActualPrice,String PromisedDate,String TDMNo)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = "UPDATE T_STJIG_ORDERJIG SET  UPDRAWING=:UPDRAWING,PROMISED_DATE =:PROMISED_DATE,SENDING_DOCUMENT =:SENDING_DOCUMENT,STATUS=:STATUS,CURRENCY_ACTUAL=:CURRENCY_ACTUAL,ACTUC_PRICE=:ACTUC_PRICE WHERE T_STJIG_ORDERJIG.ORDER_ID='" + OrderID + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":UPDRAWING", OracleDbType.Varchar2).Value = TDMNo;
                    com.Parameters.Add(":PROMISED_DATE", OracleDbType.Varchar2).Value = PromisedDate + " 12:00:00 AM";
                    com.Parameters.Add(":SENDING_DOCUMENT", OracleDbType.Varchar2).Value = "1";
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "completed_receiving_acceptance";
                    com.Parameters.Add(":CURRENCY_ACTUAL", OracleDbType.Varchar2).Value = "THB";
                    com.Parameters.Add(":ACTUC_PRICE", OracleDbType.Varchar2).Value = ActualPrice;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }

        }

        public String LoadTDM(Entitry.Master.TDMRunNumber TDMRunNumber)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = "UPDATE T_STJIG_ORDERJIG SET  STATUS=:STATUS, PRNUMBER=:PRNUMBER WHERE T_STJIG_ORDERJIG.ORDER_ID='" + TDMRunNumber.ORDER_ID + "'";

            string strSQL1 = null;
            strSQL1 = @"INSERT INTO T_STJIG_TDM_CONTROL (TDM_NO,MODEL,STATUS,ORDER_ID,RUN_NUMBER) values (:TDM_NO,:MODEL,:STATUS,:ORDER_ID,:RUN_NUMBER)";


            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "OnProcessTDM";
                    com.Parameters.Add(":PRNUMBER", OracleDbType.Varchar2).Value = TDMRunNumber.TDM_NO;
                   
                    com.ExecuteNonQuery();
                };

                using (OracleCommand com = new OracleCommand(strSQL1, con))
                {
                    com.Parameters.Add(":TDM_NO", OracleDbType.Varchar2).Value = TDMRunNumber.TDM_NO;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = TDMRunNumber.MODEL;
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = TDMRunNumber.STATUS;
                    com.Parameters.Add(":ORDER_ID", OracleDbType.Varchar2).Value = TDMRunNumber.ORDER_ID;
                    com.Parameters.Add(":RUN_NUMBER", OracleDbType.Varchar2).Value = TDMRunNumber.RUN_NUMBER;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) {
                tran.Rollback();
                return ex.Message; }
            finally { con.Close(); }

        }

        public bool Step2TDM(DataTable dt)
        {
            OracleTransaction tran = null;
            Boolean CheckReceive = true;

            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            for (int i = 0; i < dt.Rows.Count; i++)
            {
                string strSQL = null;
                strSQL = "UPDATE T_STJIG_ORDERJIG SET  STATUS =:STATUS WHERE T_STJIG_ORDERJIG.ORDER_ID='" + dt.Rows[i]["ORDER_ID"] + "'";
                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":STATUS", OracleDbType.Varchar2, 255).Value = "UploadChamp";
                        com.ExecuteNonQuery();
                    };
                }
                catch (Exception ex)
                {
                    CheckReceive = false;
                    break;
                }

            }
            if (CheckReceive)
            {
                tran.Commit();

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckReceive;

        }
    }
}