using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Register
{
    public class VisibleControlDesign
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();



        // Cost 

        public DataTable ControlCostOrderSupp_THB(String Year)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT SUM(ACTUC_PRICE*QTY) AS AMOUNT,TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY') AS DATE_PRO");
            sb.Append(" FROM T_STJIG_ORDERJIG WHERE  PROMISED_DATE IS NOT NULL");
            sb.Append(" AND PROMISED_DATE LIKE '%" + Year + "%' AND CURRENCY_ACTUAL IS NOT NULL ");
            sb.Append(" AND CURRENCY_ACTUAL = 'THB' AND TYPE != 'TDM' AND (STATUS = 'orderd' OR STATUS = 'completed_receiving_acceptance')");
            sb.Append(" GROUP BY TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY')");
            sb.Append(" ORDER BY TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY')");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }
        public DataTable ControlCostOrderSupp_JPY(String Year)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT SUM(ACTUC_PRICE*QTY) AS AMOUNT,TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY') AS DATE_PRO");
            sb.Append(" FROM T_STJIG_ORDERJIG WHERE PROMISED_DATE IS NOT NULL");
            sb.Append(" AND PROMISED_DATE LIKE '%" + Year + "%' AND CURRENCY_ACTUAL IS NOT NULL ");
            sb.Append(" AND CURRENCY_ACTUAL = 'JPY' AND TYPE  != 'TDM' AND (STATUS = 'orderd' OR STATUS = 'completed_receiving_acceptance')");
            sb.Append(" GROUP BY TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY')");
            sb.Append(" ORDER BY TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY')");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }
        public DataTable ControlCostOrderSupp_USD(String Year)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT SUM(ACTUC_PRICE*QTY) AS AMOUNT,TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY') AS DATE_PRO");
            sb.Append(" FROM T_STJIG_ORDERJIG WHERE  PROMISED_DATE IS NOT NULL");
            sb.Append(" AND PROMISED_DATE LIKE '%" + Year + "%' AND CURRENCY_ACTUAL IS NOT NULL ");
            sb.Append(" AND CURRENCY_ACTUAL = 'USD' AND TYPE != 'TDM' AND (STATUS = 'orderd' OR STATUS = 'completed_receiving_acceptance')");
            sb.Append(" GROUP BY TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY')");
            sb.Append(" ORDER BY TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY')");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }

        public DataTable ControlCostOrderTDM_THB(String Year)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT SUM(ACTUC_PRICE*QTY) AS AMOUNT,TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY') AS DATE_PRO");
            sb.Append(" FROM T_STJIG_ORDERJIG WHERE PROMISED_DATE IS NOT NULL");
            sb.Append(" AND PROMISED_DATE LIKE '%" + Year + "%' ");
            sb.Append(" AND TYPE = 'TDM'");
            sb.Append(" GROUP BY TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY')");
            sb.Append(" ORDER BY TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY')");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }




        public DataTable ControlCostECN_THB(String Year)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT SUM(ACTUC_PRICE*QTY) AS AMOUNT,TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY') AS DATE_PRO");
            sb.Append(" FROM T_STJIG_ORDERJIG WHERE TYPE LIKE '%MODIFY%' AND PROMISED_DATE IS NOT NULL");
            sb.Append(" AND PROMISED_DATE LIKE '%"+Year+"%' AND CURRENCY_ACTUAL IS NOT NULL ");
            sb.Append(" AND CURRENCY_ACTUAL = 'THB' AND ECN_ORDER = '1'");
            sb.Append(" GROUP BY TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY')");
            sb.Append(" ORDER BY TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY')"); 
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }
        public DataTable ControlCostECN_JPY(String Year)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT SUM(ACTUC_PRICE*QTY) AS AMOUNT,TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY') AS DATE_PRO");
            sb.Append(" FROM T_STJIG_ORDERJIG WHERE TYPE LIKE '%MODIFY%' AND PROMISED_DATE IS NOT NULL");
            sb.Append(" AND PROMISED_DATE LIKE '%" + Year + "%' AND CURRENCY_ACTUAL IS NOT NULL ");
            sb.Append(" AND CURRENCY_ACTUAL = 'JPY' AND ECN_ORDER = '1'");
            sb.Append(" GROUP BY TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY')");
            sb.Append(" ORDER BY TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY')");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }
        public DataTable ControlCostECN_USD(String Year)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT SUM(ACTUC_PRICE*QTY) AS AMOUNT,TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY') AS DATE_PRO");
            sb.Append(" FROM T_STJIG_ORDERJIG WHERE TYPE LIKE '%MODIFY%' AND PROMISED_DATE IS NOT NULL");
            sb.Append(" AND PROMISED_DATE LIKE '%" + Year + "%' AND CURRENCY_ACTUAL IS NOT NULL ");
            sb.Append(" AND CURRENCY_ACTUAL = 'USD' AND ECN_ORDER = '1'");
            sb.Append(" GROUP BY TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY')");
            sb.Append(" ORDER BY TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY')");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }


        // New Deign
        public DataTable ControlDesign(String Year)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT T1.DATE_JOB,T2.DATE_JOB,T1.COUNT_NEW,T2.COUNT_ECN FROM (");
            sb.Append(" SELECT COUNT(CENTER_ID) AS COUNT_NEW,TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY')AS DATE_JOB FROM T_STJIG_CENTER ");
            sb.Append(" WHERE TYPE_REGISTER IS NOT NULL AND STATUS = 'Approved' AND TYPE_REGISTER = 'NewDesign' AND DATEAPPROVE LIKE '%"+Year+"%' ");
            sb.Append(" GROUP BY TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY'))T1");
            sb.Append(" FULL OUTER JOIN (");
            sb.Append(" SELECT COUNT(CENTER_ID)AS COUNT_ECN,TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY')AS DATE_JOB FROM T_STJIG_CENTER ");
            sb.Append(" WHERE TYPE_REGISTER IS NOT NULL AND STATUS = 'Approved' AND TYPE_REGISTER = 'ECN' AND DATEAPPROVE LIKE '%" + Year + "%' ");
            sb.Append(" GROUP BY TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY'))T2");
            sb.Append(" ON T1.DATE_JOB = T2.DATE_JOB   ORDER BY  T1.DATE_JOB ASC");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }


        public DataTable CountDesignType(String Year)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT T1.DATE_JOB,T2.DATE_JOB,T3.DATE_JOB,NVL(T1.COUNT_CHT,0) AS COUNT_CHT,NVL(T2.COUNT_OTHER,0) AS COUNT_OTHER,NVL(T3.COUNT_SUPP,0) AS COUNT_SUPP FROM (");
            sb.Append(" (SELECT COUNT(CENTER_ID) AS COUNT_CHT,TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY')AS DATE_JOB FROM T_STJIG_CENTER ");
            sb.Append(" WHERE DATEAPPROVE LIKE '%" + Year + "%' AND TYPE_REGISTER IS NOT NULL AND STATUS = 'Approved' AND TYPE_REGISTER = 'NewDesign' AND TYPE_ATTACH = '1'");
            sb.Append(" GROUP BY TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY'))T1");
            sb.Append(" FULL OUTER JOIN   ");
            sb.Append(" (SELECT COUNT(CENTER_ID) AS COUNT_OTHER,TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY')AS DATE_JOB FROM T_STJIG_CENTER ");
            sb.Append(" WHERE DATEAPPROVE LIKE '%" + Year + "%' AND TYPE_REGISTER IS NOT NULL AND STATUS = 'Approved' AND TYPE_REGISTER = 'NewDesign' AND TYPE_ATTACH = '2'");
            sb.Append(" GROUP BY TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY'))T2");
            sb.Append(" ON T1.DATE_JOB = T2.DATE_JOB");
            sb.Append(" FULL OUTER JOIN  ");
            sb.Append(" (SELECT COUNT(CENTER_ID) AS COUNT_SUPP,TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY')AS DATE_JOB FROM T_STJIG_CENTER ");
            sb.Append(" WHERE DATEAPPROVE LIKE '%" + Year + "%' AND TYPE_REGISTER IS NOT NULL AND STATUS = 'Approved' AND TYPE_REGISTER = 'NewDesign' AND TYPE_ATTACH = '3'");
            sb.Append(" GROUP BY TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY'))T3");
            sb.Append(" ON T1.DATE_JOB = T3.DATE_JOB)  ORDER BY  T1.DATE_JOB ASC");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }

        public DataTable CountInhouseDesign(String Year)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT ROUND(SUM(NEW)*100/(SUM(NEW)+SUM(MINOR)+SUM(CURR)),2) AS NEW_MODEL,");
            sb.Append(" ROUND(SUM(MINOR)*100/(SUM(NEW)+SUM(MINOR)+SUM(CURR)),2)AS MINOR_CHANGE ,");
            sb.Append(" ROUND(SUM(CURR)*100/(SUM(NEW)+SUM(MINOR)+SUM(CURR)),2) AS CURRENT_MODEL FROM(");
            sb.Append(" SELECT T1.DATE_JOB,NVL(T1.COUNT_CHT,0) AS NEW,NVL(T2.COUNT_OTHER,0) AS MINOR,NVL(T3.COUNT_SUPP,0) AS CURR FROM (");
            sb.Append(" (SELECT COUNT(CENTER_ID) AS COUNT_CHT,TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY')AS DATE_JOB FROM T_STJIG_CENTER ");
            sb.Append(" WHERE TYPE_REGISTER IS NOT NULL AND STATUS = 'Approved' AND TYPE_REGISTER = 'NewDesign' AND TYPE_PRODUCT = 'New_Model'");
            sb.Append(" GROUP BY TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY'))T1");
            sb.Append(" LEFT JOIN ");
            sb.Append(" (SELECT COUNT(CENTER_ID) AS COUNT_OTHER,TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY')AS DATE_JOB FROM T_STJIG_CENTER ");
            sb.Append(" WHERE TYPE_REGISTER IS NOT NULL AND STATUS = 'Approved' AND TYPE_REGISTER = 'NewDesign' AND TYPE_PRODUCT = 'Minor_Change'");
            sb.Append(" GROUP BY TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY'))T2");
            sb.Append(" ON T1.DATE_JOB = T2.DATE_JOB");
            sb.Append(" LEFT JOIN");
            sb.Append(" (SELECT COUNT(CENTER_ID) AS COUNT_SUPP,TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY')AS DATE_JOB FROM T_STJIG_CENTER ");
            sb.Append(" WHERE TYPE_REGISTER IS NOT NULL AND STATUS = 'Approved' AND TYPE_REGISTER = 'NewDesign' AND TYPE_PRODUCT = 'Current_Model'");
            sb.Append(" GROUP BY TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY'))T3");
            sb.Append(" ON T1.DATE_JOB = T3.DATE_JOB)  WHERE T1.DATE_JOB LIKE '%"+Year+"%')");
            
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }


        // ECN
        public DataTable CountECN(String Year)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT COUNT(CENTER_ID) AS COUNT_ECN,TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY')AS DATE_JOB FROM T_STJIG_CENTER");
            sb.Append("  WHERE TYPE_REGISTER IS NOT NULL AND STATUS = 'Approved' AND TYPE_REGISTER = 'ECN' AND DATEAPPROVE LIKE '%" + Year + "%'");
            sb.Append("  GROUP BY TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY') ORDER BY TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'MM-YYYY')"); 
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString())); 
            return dt;
        }

        public DataTable CountECNCatgory(String Year)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT ECN_CATGORY,ROUND(COUNT(CENTER_ID)*100/(SELECT COUNT(CENTER_ID) FROM T_STJIG_CENTER WHERE TYPE_REGISTER IS NOT NULL AND STATUS = 'Approved' AND TYPE_REGISTER = 'ECN' ");
            sb.Append("  AND DATEAPPROVE  LIKE '%"+Year+"%' ),2) AS RATE FROM T_STJIG_CENTER WHERE TYPE_REGISTER IS NOT NULL AND STATUS = 'Approved' AND TYPE_REGISTER = 'ECN' ");
            sb.Append("  AND DATEAPPROVE  LIKE '%"+Year+"%' ");
            sb.Append("  GROUP BY ECN_CATGORY");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }
        // TDM
        public DataTable CountTDMAccept(String Year)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT COUNT(ORDER_ID) AS COUNT_ACCEPT, TO_CHAR(TO_DATE(DATEORDER,'YYYY-MM-DD'),'MM_YYYY') AS DATE_PRO");
            sb.Append(" FROM T_STJIG_ORDERJIG WHERE TYPE = 'TDM' AND DATEORDER LIKE '%"+Year+"%'");
            sb.Append(" GROUP BY TO_CHAR(TO_DATE(DATEORDER,'YYYY-MM-DD'),'MM_YYYY')");
            sb.Append(" ORDER BY TO_CHAR(TO_DATE(DATEORDER,'YYYY-MM-DD'),'MM_YYYY')");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }


        public DataTable CountAllOrder(String Year)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT COUNT(ORDER_ID) AS COUNT_ALL, TO_CHAR(TO_DATE(DATEORDER,'YYYY-MM-DD'),'MM_YYYY') AS DATE_PRO");
            sb.Append(" FROM T_STJIG_ORDERJIG WHERE  DATEORDER LIKE '%" + Year + "%'");
            sb.Append(" GROUP BY TO_CHAR(TO_DATE(DATEORDER,'YYYY-MM-DD'),'MM_YYYY')");
            sb.Append(" ORDER BY TO_CHAR(TO_DATE(DATEORDER,'YYYY-MM-DD'),'MM_YYYY')");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }

        public DataTable CountTDMCancel(String Year)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT COUNT(ORDER_ID) AS COUNT_CANCEL, TO_CHAR(TO_DATE(DATEORDER,'YYYY-MM-DD'),'MM_YYYY') AS DATE_PRO");
            sb.Append(" FROM T_STJIG_HIS_ORDER_TDM WHERE TYPE = 'TDM' AND DATEORDER LIKE '%"+Year+"%'");
            sb.Append(" GROUP BY TO_CHAR(TO_DATE(DATEORDER,'YYYY-MM-DD'),'MM_YYYY')");
            sb.Append(" ORDER BY TO_CHAR(TO_DATE(DATEORDER,'YYYY-MM-DD'),'MM_YYYY')");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }

        public DataTable CountMakingTDM(String Year)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT COUNT( ORDER_ID) AS COUNT_TDM, TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY') AS DATE_PRO");
            sb.Append(" FROM T_STJIG_ORDERJIG WHERE TYPE = 'TDM' AND PROMISED_DATE LIKE '%"+Year+"%'");
            sb.Append(" GROUP BY TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY')");
            sb.Append(" ORDER BY TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY')");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }

        public DataTable CountMakingSupplier(String Year)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT COUNT( ORDER_ID) AS COUNT_SUPP, TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY') AS DATE_PRO");
            sb.Append(" FROM T_STJIG_ORDERJIG WHERE TYPE  <> 'TDM' AND PROMISED_DATE LIKE '%"+Year+"%'");
            sb.Append(" GROUP BY TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY')");
            sb.Append(" ORDER BY TO_CHAR(TO_DATE(Substr(PROMISED_DATE,1, Instr(PROMISED_DATE, ' ') - 1),'DD/MM/YYYY'),'MM_YYYY')");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }
    }
}
