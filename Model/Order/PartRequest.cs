using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Order
{
    public class PartRequest
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();

        public DataTable GetProductGroup(String PayWC)
        { 
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_ID,T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_NAME  FROM T_STJIG_PART_SUMARY ");
            sb.Append(" LEFT JOIN T_STJIG_PRODUCT_GROUP ON T_STJIG_PART_SUMARY.PROD_ID = T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_ID");
            sb.Append(" LEFT JOIN T_STJIG_TYPE ON T_STJIG_PART_SUMARY.TYPE_ID = T_STJIG_TYPE.TYPE_ID");
            sb.Append(" WHERE T_STJIG_PART_SUMARY.PAY_WC = '"+PayWC+"' ");
            sb.Append(" GROUP BY T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_ID,T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_NAME");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetRequestType( String ProductionGroup, String PayWC)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT  T_STJIG_TYPE.TYPE_ID,T_STJIG_TYPE.TYPE_NAME FROM T_STJIG_PART_SUMARY ");
            sb.Append(" LEFT JOIN T_STJIG_PRODUCT_GROUP ON T_STJIG_PART_SUMARY.PROD_ID = T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_ID");
            sb.Append(" LEFT JOIN T_STJIG_TYPE ON T_STJIG_PART_SUMARY.TYPE_ID = T_STJIG_TYPE.TYPE_ID");
            sb.Append(" WHERE T_STJIG_PART_SUMARY.PROD_ID = '"+ ProductionGroup + "' AND T_STJIG_PART_SUMARY.PAY_WC = '" + PayWC + "'");
            sb.Append("  GROUP BY T_STJIG_TYPE.TYPE_ID,T_STJIG_TYPE.TYPE_NAME");
           
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable GetModel()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM T_STJIG_MODEL_NAME ORDER BY MODEL_NAME");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable GetRequestPay()
        {
            sb.Remove(0, sb.Length);
            sb.Append("  SELECT DISTINCT(PAY_WC) FROM T_STJIG_PART_SUMARY ORDER BY PAY_WC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable GetMasterExtraCode(PropertyCoverPartRequest PropertyCoverPartRequest,string mode)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT * FROM T_STJIG_PART_SUMARY WHERE PROD_ID = '"+ PropertyCoverPartRequest.PRODUCT_GROUP_ID+ "' AND TYPE_ID = '"+ PropertyCoverPartRequest.TYPE_ID+ "' AND PAY_WC = '" + PropertyCoverPartRequest.PAY_WC+ "'");
            if (mode != "subledger")
            {
                sb.Append(" AND SUBLEDGER = '" + PropertyCoverPartRequest.SUBLEDGER + "'");
            }
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetMasterSubledger(PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM T_STJIG_PAY ORDER BY PAY_NAME");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable GetMasteLastIssueNumber(string extraCode)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT * FROM T_STJIG_PART_REQUEST_COVER WHERE EXTRA = '" + extraCode + "' ORDER BY ISSUE_NUMBER DESC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetAllCoverPartRequest()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT T_STJIG_PART_REQUEST_COVER.REJECT_COMMENT,T_STJIG_PART_REQUEST_COVER.STATUS,T1.FIRST_NAME AS PREPARE_BY,T_STJIG_PART_REQUEST_COVER.PREPARE_DATE,T2.FIRST_NAME AS CHECK_BY,T_STJIG_PART_REQUEST_COVER.CHECK_DATE,T3.FIRST_NAME AS APPROVE1_BY,T_STJIG_PART_REQUEST_COVER.APPROVE1_DATE");
            sb.Append(" ,T_STJIG_PART_REQUEST_COVER.AMOUNT,T_STJIG_PART_REQUEST_COVER.DISTRIBUTION,T_STJIG_PART_REQUEST_COVER.EXTRA,T_STJIG_PART_REQUEST_COVER.ISSUE_NUMBER,T_STJIG_PART_REQUEST_COVER.PAY_WC");
            sb.Append(" ,T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_NAME,T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_ID,T_STJIG_TYPE.TYPE_NAME,T_STJIG_TYPE.TYPE_ID ");
            sb.Append(" ,T_STJIG_PART_REQUEST_COVER.SUPP_ID FROM T_STJIG_PART_REQUEST_COVER");
            sb.Append(" LEFT JOIN T_STJIG_PRODUCT_GROUP ON T_STJIG_PART_REQUEST_COVER.PRODUCT_GROUP_ID = T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_ID");
            sb.Append(" LEFT JOIN T_STJIG_TYPE ON T_STJIG_PART_REQUEST_COVER.TYPE_ID = T_STJIG_TYPE.TYPE_ID");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T1 ON T_STJIG_PART_REQUEST_COVER.PREPARE_BY = T1.EMPNO ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T2 ON T_STJIG_PART_REQUEST_COVER.CHECK_BY = T2.EMPNO ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T3 ON T_STJIG_PART_REQUEST_COVER.APPROVE1_BY = T3.EMPNO ");
            
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable GetAllCoverPartRequestNew()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT T_STJIG_PART_REQUEST_COVER.STATUS,T_STJIG_PART_REQUEST_COVER.PURPOSE,T_STJIG_PART_REQUEST_COVER.MODEL,T_STJIG_PART_REQUEST.PART_NO,T_STJIG_PART_REQUEST.PART_NAME,T_STJIG_PART_REQUEST.QTY,T_STJIG_PART_REQUEST.UNIT_PRICE,T_STJIG_PART_REQUEST.AMOUNT,T_STJIG_PART_REQUEST_COVER.NEED_DATE,");
            sb.Append(" T1.FIRST_NAME AS PREPARE_BY,T_STJIG_PART_REQUEST_COVER.PREPARE_DATE,T2.FIRST_NAME AS CHECK_BY,T_STJIG_PART_REQUEST_COVER.CHECK_DATE,T3.FIRST_NAME AS APPROVE1_BY,T_STJIG_PART_REQUEST_COVER.APPROVE1_DATE");
            sb.Append(" ,T_STJIG_PART_REQUEST_COVER.AMOUNT,T_STJIG_PART_REQUEST_COVER.DISTRIBUTION,T_STJIG_PART_REQUEST_COVER.EXTRA,T_STJIG_PART_REQUEST_COVER.ISSUE_NUMBER,T_STJIG_PART_REQUEST_COVER.PAY_WC");
            sb.Append(" ,T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_NAME,T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_ID,T_STJIG_TYPE.TYPE_NAME,T_STJIG_TYPE.TYPE_ID ");
            sb.Append(" ,T_STJIG_PART_REQUEST_COVER.SUPP_ID,T_STJIG_PART_REQUEST_COVER.SUBLEDGER FROM T_STJIG_PART_REQUEST_COVER");
            sb.Append(" LEFT JOIN T_STJIG_PART_REQUEST ON T_STJIG_PART_REQUEST_COVER.ISSUE_NUMBER = T_STJIG_PART_REQUEST.ISSUE_NUMBER");
            sb.Append(" LEFT JOIN T_STJIG_PRODUCT_GROUP ON T_STJIG_PART_REQUEST_COVER.PRODUCT_GROUP_ID = T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_ID");
            sb.Append(" LEFT JOIN T_STJIG_TYPE ON T_STJIG_PART_REQUEST_COVER.TYPE_ID = T_STJIG_TYPE.TYPE_ID");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T1 ON T_STJIG_PART_REQUEST_COVER.PREPARE_BY = T1.EMPNO ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T2 ON T_STJIG_PART_REQUEST_COVER.CHECK_BY = T2.EMPNO ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T3 ON T_STJIG_PART_REQUEST_COVER.APPROVE1_BY = T3.EMPNO ");
            
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetWaitCheckCoverPartRequest(string status,string checkBy)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT T1.FIRST_NAME AS PREPARE_BY,T_STJIG_PART_REQUEST_COVER.PREPARE_DATE,T2.FIRST_NAME AS CHECK_BY,T_STJIG_PART_REQUEST_COVER.CHECK_DATE,T3.FIRST_NAME AS APPROVE1_BY,T_STJIG_PART_REQUEST_COVER.APPROVE1_DATE");
            sb.Append(" ,T_STJIG_PART_REQUEST_COVER.AMOUNT,T_STJIG_PART_REQUEST_COVER.DISTRIBUTION,T_STJIG_PART_REQUEST_COVER.EXTRA,T_STJIG_PART_REQUEST_COVER.ISSUE_NUMBER,T_STJIG_PART_REQUEST_COVER.PAY_WC");
            sb.Append(" ,T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_NAME,T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_ID,T_STJIG_TYPE.TYPE_NAME,T_STJIG_TYPE.TYPE_ID ");
            sb.Append(" ,T_STJIG_PART_REQUEST_COVER.SUPP_ID FROM T_STJIG_PART_REQUEST_COVER");
            sb.Append(" LEFT JOIN T_STJIG_PRODUCT_GROUP ON T_STJIG_PART_REQUEST_COVER.PRODUCT_GROUP_ID = T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_ID");
            sb.Append(" LEFT JOIN T_STJIG_TYPE ON T_STJIG_PART_REQUEST_COVER.TYPE_ID = T_STJIG_TYPE.TYPE_ID");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T1 ON T_STJIG_PART_REQUEST_COVER.PREPARE_BY = T1.EMPNO ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T2 ON T_STJIG_PART_REQUEST_COVER.CHECK_BY = T2.EMPNO ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T3 ON T_STJIG_PART_REQUEST_COVER.APPROVE1_BY = T3.EMPNO ");
            sb.Append(" WHERE T_STJIG_PART_REQUEST_COVER.STATUS ='"+ status + "'");
            
            if (checkBy != "")
            {
                sb.Append("AND T_STJIG_PART_REQUEST_COVER.CHECK_BY = '" + checkBy + "'");
            }
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
       
        public DataTable GetRejectCheckCoverPartRequest(string prepareBy)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT T1.FIRST_NAME AS PREPARE_BY,T_STJIG_PART_REQUEST_COVER.PREPARE_DATE,T2.FIRST_NAME AS CHECK_BY,T_STJIG_PART_REQUEST_COVER.CHECK_DATE,T3.FIRST_NAME AS APPROVE1_BY,T_STJIG_PART_REQUEST_COVER.APPROVE1_DATE");
            sb.Append(" ,T_STJIG_PART_REQUEST_COVER.AMOUNT,T_STJIG_PART_REQUEST_COVER.DISTRIBUTION,T_STJIG_PART_REQUEST_COVER.EXTRA,T_STJIG_PART_REQUEST_COVER.ISSUE_NUMBER,T_STJIG_PART_REQUEST_COVER.PAY_WC");
            sb.Append(" ,T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_NAME,T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_ID,T_STJIG_TYPE.TYPE_NAME,T_STJIG_TYPE.TYPE_ID ");
            sb.Append(" ,T_STJIG_PART_REQUEST_COVER.SUPP_ID FROM T_STJIG_PART_REQUEST_COVER");
            sb.Append(" LEFT JOIN T_STJIG_PRODUCT_GROUP ON T_STJIG_PART_REQUEST_COVER.PRODUCT_GROUP_ID = T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_ID");
            sb.Append(" LEFT JOIN T_STJIG_TYPE ON T_STJIG_PART_REQUEST_COVER.TYPE_ID = T_STJIG_TYPE.TYPE_ID");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T1 ON T_STJIG_PART_REQUEST_COVER.PREPARE_BY = T1.EMPNO ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T2 ON T_STJIG_PART_REQUEST_COVER.CHECK_BY = T2.EMPNO ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T3 ON T_STJIG_PART_REQUEST_COVER.APPROVE1_BY = T3.EMPNO ");
            sb.Append(" WHERE T_STJIG_PART_REQUEST_COVER.STATUS ='" + "Reject" + "'");
            sb.Append(" AND T_STJIG_PART_REQUEST_COVER.PREPARE_BY = '" + prepareBy + "'");

            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetCoverPartRequest(string issueNumber)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT T_STJIG_PART_REQUEST_COVER.STATUS,T_STJIG_PART_REQUEST_COVER.REJECT_COMMENT,T1.FIRST_NAME AS PREPARE_BY,T_STJIG_PART_REQUEST_COVER.PREPARE_DATE,T2.FIRST_NAME AS CHECK_BY,T_STJIG_PART_REQUEST_COVER.CHECK_DATE,T3.FIRST_NAME AS APPROVE1_BY,T_STJIG_PART_REQUEST_COVER.APPROVE1_DATE");
            sb.Append(" ,T4.FIRST_NAME AS APPROVE2_BY,T_STJIG_PART_REQUEST_COVER.APPROVE2_DATE");
            sb.Append(" ,T_STJIG_PART_REQUEST_COVER.AMOUNT,T_STJIG_PART_REQUEST_COVER.DISTRIBUTION,T_STJIG_PART_REQUEST_COVER.EXTRA,T_STJIG_PART_REQUEST_COVER.ISSUE_NUMBER,T_STJIG_PART_REQUEST_COVER.PAY_WC,T_STJIG_PART_REQUEST_COVER.TELL");
            sb.Append(" ,T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_NAME,T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_ID,T_STJIG_TYPE.TYPE_NAME,T_STJIG_TYPE.TYPE_ID ");
            sb.Append(" ,T_STJIG_PART_REQUEST_COVER.SUPP_ID,T_STJIG_PART_REQUEST_COVER.MODEL,T_STJIG_PART_REQUEST_COVER.NEED_DATE,T_STJIG_PART_REQUEST_COVER.PURPOSE,T_STJIG_PART_REQUEST_COVER.SUBLEDGER,T_STJIG_PART_REQUEST_COVER.CHECK_BY AS CHECK_BY_ID,V306_PDE.DIV_ABB_NAME,V306_PDE.DEPT_ABB_NAME  ");
            sb.Append(" FROM T_STJIG_PART_REQUEST_COVER ");
            sb.Append(" LEFT JOIN T_STJIG_PRODUCT_GROUP ON T_STJIG_PART_REQUEST_COVER.PRODUCT_GROUP_ID = T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_ID");
            sb.Append(" LEFT JOIN T_STJIG_TYPE ON T_STJIG_PART_REQUEST_COVER.TYPE_ID = T_STJIG_TYPE.TYPE_ID");
            sb.Append(" LEFT JOIN V306_PDE ON T_STJIG_PART_REQUEST_COVER.PAY_WC = V306_PDE.WC_CODE ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T1 ON T_STJIG_PART_REQUEST_COVER.PREPARE_BY = T1.EMPNO ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T2 ON T_STJIG_PART_REQUEST_COVER.CHECK_BY = T2.EMPNO ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T3 ON T_STJIG_PART_REQUEST_COVER.APPROVE1_BY = T3.EMPNO ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T4 ON T_STJIG_PART_REQUEST_COVER.APPROVE2_BY = T4.EMPNO ");
            sb.Append(" WHERE T_STJIG_PART_REQUEST_COVER.ISSUE_NUMBER ='" + issueNumber + "'"); 
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable GetRequestPartList(string issueNumber)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT * FROM T_STJIG_PART_REQUEST WHERE ISSUE_NUMBER='" + issueNumber + "'");      
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable GetRequestPartListOver(string issueNumber)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT * FROM T_STJIG_PART_REQUEST WHERE ISSUE_NUMBER='" + issueNumber + "' AND QTY * UNIT_PRICE >= 10000");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public String SetPartRequest(List<Model.Order.PropertyPartRequest> PropertyPartRequest, Model.Order.PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            string ret = "";
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            StringBuilder sb1 = new StringBuilder();
            StringBuilder sb2 = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append("INSERT INTO T_STJIG_PART_REQUEST_COVER( ");
            sb.Append(" ISSUE_NUMBER,PAY_WC,PRODUCT_GROUP_ID,TYPE_ID,SUBLEDGER,SUPP_ID,PURPOSE,RECEIVE_PART_ID");
            sb.Append(" ,PREPARE_BY,PREPARE_DATE,CHECK_BY,CHECK_DATE,APPROVE1_BY,APPROVE1_DATE,APPROVE2_BY,APPROVE2_DATE,STATUS,TELL,DISTRIBUTION,EXTRA,AMOUNT,MODEL,NEED_DATE)");
            sb.Append(" VALUES ");
            sb.Append(" (");
            sb.Append(" :ISSUE_NUMBER,:PAY_WC,:PRODUCT_GROUP_ID,:TYPE_ID,:SUBLEDGER,:SUPP_ID,:PURPOSE,:RECEIVE_PART_ID");
            sb.Append(" ,:PREPARE_BY,:PREPARE_DATE,:CHECK_BY,:CHECK_DATE,:APPROVE1_BY,:APPROVE1_DATE,:APPROVE2_BY,:APPROVE2_DATE,:STATUS,:TELL,:DISTRIBUTION,:EXTRA,:AMOUNT,:MODEL,:NEED_DATE");
            sb.Append(" )");


            sb1.Remove(0, sb1.Length);
            sb1.Append(" INSERT INTO T_STJIG_PART_REQUEST(");
            sb1.Append(" ISSUE_NUMBER,PART_NAME,PART_NO,DIM,PROCESS,QTY,UNIT_PRICE,AMOUNT,NEED_DATE,REQUEST_ID,EXTRA");
            sb1.Append(" )");
            sb1.Append(" VALUES");
            sb1.Append(" (");
            sb1.Append(" :ISSUE_NUMBER,:PART_NAME,:PART_NO,:DIM,:PROCESS,:QTY,:UNIT_PRICE,:AMOUNT,:NEED_DATE,:REQUEST_ID,:EXTRA");
            sb1.Append(" )");

            String[] Mounth = PropertyCoverPartRequest.NEED_DATE.Split('-');
            string amount = (Convert.ToDouble(PropertyCoverPartRequest._AMOUNT) / 1000).ToString();
            sb2.Remove(0, sb2.Length);
            sb2.Append(" Update T_STJIG_CONTROL_BUDGET_EP set m" + Mounth[1] + "a = nvl(m" + Mounth[1] + "a,0) + " + amount + "");
            sb2.Append(" where  YEAR_BUDGET = '" + Mounth[0] + "' and BUDGET_CODE='" + PropertyCoverPartRequest.SUBLEDGER + "' AND MODEL = '" + PropertyCoverPartRequest.PAY_WC + "'");


            var con = Model.CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            try
            {
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":ISSUE_NUMBER", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.ISSUE_NUMBER;
                    com.Parameters.Add(":PAY_WC", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.PAY_WC;
                    com.Parameters.Add(":PRODUCT_GROUP_ID", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.PRODUCT_GROUP_ID;
                    com.Parameters.Add(":TYPE_ID", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.TYPE_ID;
                    com.Parameters.Add(":SUBLEDGER", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.SUBLEDGER;
                    com.Parameters.Add(":SUPP_ID", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.SUPP_ID;
                    com.Parameters.Add(":PURPOSE", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.PURPOSE;
                    com.Parameters.Add(":RECEIVE_PART_ID", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.RECEIVE_PART_ID;
                    com.Parameters.Add(":PREPARE_BY", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.PREPARE_BY;
                    com.Parameters.Add(":PREPARE_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":CHECK_BY", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.CHECK_BY;
                    com.Parameters.Add(":CHECK_DATE", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.CHECK_DATE;
                    com.Parameters.Add(":APPROVE1_BY", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.APPROVE1_BY;
                    com.Parameters.Add(":APPROVE1_DATE", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.APPROVE1_DATE;
                    com.Parameters.Add(":APPROVE2_BY", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.APPROVE2_BY;
                    com.Parameters.Add(":APPROVE2_DATE", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.APPROVE2_DATE;
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "Prepare";
                    com.Parameters.Add(":TELL", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.TELL;
                    com.Parameters.Add(":DISTRIBUTION", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.DISTRIBUTION;
                    com.Parameters.Add(":EXTRA", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.EXTRA;
                    com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2).Value = PropertyCoverPartRequest._AMOUNT;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.MODEL;
                    com.Parameters.Add(":NEED_DATE", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.NEED_DATE;
                    com.ExecuteNonQuery();
                };

                using (OracleCommand com = new OracleCommand(string.Format(sb1.ToString()), con))
                {

                    com.Parameters.Add(":ISSUE_NUMBER", OracleDbType.Varchar2);
                    com.Parameters.Add(":PART_NAME", OracleDbType.Varchar2);
                    com.Parameters.Add(":PART_NO", OracleDbType.Varchar2);
                    com.Parameters.Add(":DIM", OracleDbType.Varchar2);
                    com.Parameters.Add(":PROCESS", OracleDbType.Varchar2);
                    com.Parameters.Add(":QTY", OracleDbType.Varchar2);
                    com.Parameters.Add(":UNIT_PRICE", OracleDbType.Varchar2);
                    com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2);
                    com.Parameters.Add(":NEED_DATE", OracleDbType.Varchar2);
                    com.Parameters.Add(":REQUEST_ID", OracleDbType.Varchar2);
                    com.Parameters.Add(":EXTRA", OracleDbType.Varchar2);

                    foreach (PropertyPartRequest _partRequest in PropertyPartRequest)
                    {
                        com.Parameters[0].Value = PropertyCoverPartRequest.ISSUE_NUMBER;
                        com.Parameters[1].Value = _partRequest.PART_NAME;
                        com.Parameters[2].Value = _partRequest.PART_NO;
                        com.Parameters[3].Value = _partRequest.DIM;
                        com.Parameters[4].Value = _partRequest.PROCESS;
                        com.Parameters[5].Value = _partRequest.QTY;
                        com.Parameters[6].Value = _partRequest.UNIT_PRICE;
                        com.Parameters[7].Value = _partRequest.AMOUNT;
                        com.Parameters[8].Value = _partRequest.NEED_DATE;
                        com.Parameters[9].Value = _partRequest.REQUEST_ID;
                        com.Parameters[10].Value = _partRequest.EXTRA;
                        com.ExecuteNonQuery();
                    }
                };

                using (OracleCommand com = new OracleCommand(string.Format(sb2.ToString()), con))
                { 
                    com.ExecuteNonQuery();
                };
                ret = "true";
                tran.Commit();
            }
            catch (Exception ex)
            {

                ret = ex.Message.ToString();
                tran.Rollback();
            }
            finally {
                
                con.Close();
            }

            return ret;
        }

        public String CheckedPartRequest(Model.Order.PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            String ret = string.Empty;
            strSQL = "UPDATE T_STJIG_PART_REQUEST_COVER SET  STATUS =:STATUS,CHECK_DATE=:CHECK_DATE WHERE T_STJIG_PART_REQUEST_COVER.ISSUE_NUMBER='" + PropertyCoverPartRequest.ISSUE_NUMBER + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "J4Checked";
                    com.Parameters.Add(":CHECK_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                     
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                ret =  "true";
            }
            catch (Exception ex)
            {
                ret = ex.Message.ToString();
                tran.Rollback();
            }
            finally { 
                con.Close(); 
            }

            return ret;
        }
        public String RejectByJ3(Model.Order.PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            String ret = string.Empty;
            strSQL = "UPDATE T_STJIG_PART_REQUEST_COVER SET  STATUS =:STATUS,CHECK_DATE=:CHECK_DATE,REJECT_COMMENT=:REJECT_COMMENT WHERE T_STJIG_PART_REQUEST_COVER.ISSUE_NUMBER='" + PropertyCoverPartRequest.ISSUE_NUMBER + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "Reject";
                    com.Parameters.Add(":CHECK_DATE", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":REJECT_COMMENT", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.REJECT_COMMENT;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                ret = "true";
            }
            catch (Exception ex)
            {
                ret = ex.Message.ToString();
                tran.Rollback();
            }
            finally
            {
                con.Close();
            }

            return ret;
        }

        public String Approved1PartRequest(Model.Order.PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            String ret = string.Empty;
            strSQL = "UPDATE T_STJIG_PART_REQUEST_COVER SET  APPROVE1_BY=:APPROVE1_BY,APPROVE1_DATE=:APPROVE1_DATE,STATUS =:STATUS WHERE T_STJIG_PART_REQUEST_COVER.ISSUE_NUMBER='" + PropertyCoverPartRequest.ISSUE_NUMBER + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":APPROVE1_BY", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.APPROVE1_BY;  
                    com.Parameters.Add(":APPROVE1_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "MgrCheck";

                    com.ExecuteNonQuery();
                };
                tran.Commit();
                ret = "true";
            }
            catch (Exception ex)
            {
                ret = ex.Message.ToString();
                tran.Rollback();
            }
            finally
            {
                con.Close();
            }

            return ret;
        }
        public String RejectByApprove1(Model.Order.PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            String ret = string.Empty;
            strSQL = "UPDATE T_STJIG_PART_REQUEST_COVER SET  STATUS =:STATUS,CHECK_DATE=:CHECK_DATE,CHECK_BY=:CHECK_BY,REJECT_COMMENT=:REJECT_COMMENT WHERE T_STJIG_PART_REQUEST_COVER.ISSUE_NUMBER='" + PropertyCoverPartRequest.ISSUE_NUMBER + "'";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "Reject";
                    com.Parameters.Add(":CHECK_DATE", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":CHECK_BY", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":REJECT_COMMENT", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.REJECT_COMMENT;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                ret = "true";
            }
            catch (Exception ex)
            {
                ret = ex.Message.ToString();
                tran.Rollback();
            }
            finally
            {
                con.Close();
            }

            return ret;
        }

        public String Approved2PartRequest(Model.Order.PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            String ret = string.Empty;
            strSQL = "UPDATE T_STJIG_PART_REQUEST_COVER SET  APPROVE2_BY=:APPROVE2_BY,APPROVE2_DATE=:APPROVE2_DATE,STATUS =:STATUS,DOWNLOAD_STATUS=:DOWNLOAD_STATUS WHERE T_STJIG_PART_REQUEST_COVER.ISSUE_NUMBER='" + PropertyCoverPartRequest.ISSUE_NUMBER + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":APPROVE2_BY", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.APPROVE1_BY; 
                    com.Parameters.Add(":APPROVE2_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "Approve";
                    com.Parameters.Add(":DOWNLOAD_STATUS", OracleDbType.Varchar2).Value = "0";
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                ret = "true";
            }
            catch (Exception ex)
            {
                ret = ex.Message.ToString();
                tran.Rollback();
            }
            finally
            {
                con.Close();
            }

            return ret;
        }
        public String RejectByApprove2(Model.Order.PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            String ret = string.Empty;
            strSQL = "UPDATE T_STJIG_PART_REQUEST_COVER SET  STATUS =:STATUS,CHECK_DATE=:CHECK_DATE,CHECK_BY=:CHECK_BY,APPROVE1_BY=:APPROVE1_BY,APPROVE1_DATE=:APPROVE1_DATE,REJECT_COMMENT=:REJECT_COMMENT WHERE T_STJIG_PART_REQUEST_COVER.ISSUE_NUMBER='" + PropertyCoverPartRequest.ISSUE_NUMBER + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "Reject";
                    com.Parameters.Add(":CHECK_DATE", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":CHECK_BY", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":APPROVE1_BY", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":APPROVE1_DATE", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":REJECT_COMMENT", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.REJECT_COMMENT;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                ret = "true";
            }
            catch (Exception ex)
            {
                ret = ex.Message.ToString();
                tran.Rollback();
            }
            finally
            {
                con.Close();
            }

            return ret;
        }


        public String UpdatePartRequestCover(List<Model.Order.PropertyPartRequest> PropertyPartRequest, Model.Order.PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            string ret = "";
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
           // StringBuilder sb1 = new StringBuilder();
            StringBuilder sb2 = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_PART_REQUEST_COVER SET ");
            sb.Append(" PAY_WC =:PAY_WC,PRODUCT_GROUP_ID=:PRODUCT_GROUP_ID,TYPE_ID=:TYPE_ID,SUBLEDGER=:SUBLEDGER,SUPP_ID=:SUPP_ID,PURPOSE=:PURPOSE,");
            sb.Append(" PREPARE_BY=:PREPARE_BY,PREPARE_DATE=:PREPARE_DATE,STATUS=:STATUS,TELL=:TELL,DISTRIBUTION=:DISTRIBUTION,AMOUNT=:AMOUNT,");
            sb.Append(" MODEL=:MODEL,NEED_DATE=:NEED_DATE WHERE ISSUE_NUMBER = '" + PropertyCoverPartRequest.ISSUE_NUMBER + "'");
       

            //sb1.Remove(0, sb1.Length);
            //sb1.Append(" UPDATE T_STJIG_PART_REQUEST SET");
            //sb1.Append(" PART_NAME=:PART_NAME,PART_NO=:PART_NO,DIM=:DIM,PROCESS=:PROCESS,QTY=:QTY,UNIT_PRICE=:UNIT_PRICE,AMOUNT=:AMOUNT,NEED_DATE=:NEED_DATE,EXTRA=:EXTRA");
            //sb1.Append(" WHERE ISSUE_NUMBER =:ISSUE_NUMBER  AND REQUEST_ID=:REQUEST_ID");


            String[] Mounth = PropertyCoverPartRequest.NEED_DATE.Split('-');

            string amount = (Convert.ToDouble(PropertyCoverPartRequest._AMOUNT) / 1000).ToString();
           // PropertyCoverPartRequest._AMOUNT = (Convert.ToDouble(PropertyCoverPartRequest._AMOUNT) / 1000).ToString();
            sb2.Remove(0, sb2.Length);
            sb2.Append(" Update T_STJIG_CONTROL_BUDGET_EP set m" + Mounth[1] + "a = nvl(m" + Mounth[1] + "a,0) + " + amount + "");
            sb2.Append(" where  YEAR_BUDGET = '" + Mounth[0] + "' and BUDGET_CODE='" + PropertyCoverPartRequest.SUBLEDGER + "' AND MODEL = '" + PropertyCoverPartRequest.PAY_WC + "'");

            var con = Model.CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            try
            {
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":PAY_WC", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.PAY_WC;
                    com.Parameters.Add(":PRODUCT_GROUP_ID", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.PRODUCT_GROUP_ID;
                    com.Parameters.Add(":TYPE_ID", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.TYPE_ID;
                    com.Parameters.Add(":SUBLEDGER", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.SUBLEDGER;
                    com.Parameters.Add(":SUPP_ID", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.SUPP_ID;
                    com.Parameters.Add(":PURPOSE", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.PURPOSE;
                  
                    com.Parameters.Add(":PREPARE_BY", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.PREPARE_BY;
                    com.Parameters.Add(":PREPARE_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd"); 
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "Prepare";
                    com.Parameters.Add(":TELL", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.TELL;
                    com.Parameters.Add(":DISTRIBUTION", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.DISTRIBUTION;
                    //com.Parameters.Add(":EXTRA", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.EXTRA;
                    com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2).Value = PropertyCoverPartRequest._AMOUNT;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.MODEL;
                    com.Parameters.Add(":NEED_DATE", OracleDbType.Varchar2).Value = PropertyCoverPartRequest.NEED_DATE;
                    com.ExecuteNonQuery();
                };

                //using (OracleCommand com = new OracleCommand(string.Format(sb1.ToString()), con))
                //{
                //    com.Parameters.Add(":PART_NAME", OracleDbType.Varchar2);
                //    com.Parameters.Add(":PART_NO", OracleDbType.Varchar2);
                //    com.Parameters.Add(":DIM", OracleDbType.Varchar2);
                //    com.Parameters.Add(":PROCESS", OracleDbType.Varchar2);
                //    com.Parameters.Add(":QTY", OracleDbType.Varchar2);
                //    com.Parameters.Add(":UNIT_PRICE", OracleDbType.Varchar2);
                //    com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2);
                //    com.Parameters.Add(":NEED_DATE", OracleDbType.Varchar2); 
                //    com.Parameters.Add(":EXTRA", OracleDbType.Varchar2);
                //    com.Parameters.Add(":ISSUE_NUMBER", OracleDbType.Varchar2);
                //    com.Parameters.Add(":REQUEST_ID", OracleDbType.Varchar2);

                //    foreach (PropertyPartRequest _partRequest in PropertyPartRequest)
                //    {
                        
                //        com.Parameters[0].Value = _partRequest.PART_NAME;
                //        com.Parameters[1].Value = _partRequest.PART_NO;
                //        com.Parameters[2].Value = _partRequest.DIM;
                //        com.Parameters[3].Value = _partRequest.PROCESS;
                //        com.Parameters[4].Value = _partRequest.QTY;
                //        com.Parameters[5].Value = _partRequest.UNIT_PRICE;
                //        com.Parameters[6].Value = _partRequest.AMOUNT;
                //        com.Parameters[7].Value = _partRequest.NEED_DATE; 
                //        com.Parameters[8].Value = _partRequest.EXTRA;
                //        com.Parameters[9].Value = PropertyCoverPartRequest.ISSUE_NUMBER;
                //        com.Parameters[10].Value = _partRequest.REQUEST_ID;
                //        com.ExecuteNonQuery();
                //    }
                //};

                using (OracleCommand com = new OracleCommand(string.Format(sb2.ToString()), con))
                {
                    
                    com.ExecuteNonQuery();
                };

                ret = "true";
                tran.Commit();
            }
            catch (Exception ex)
            {

                ret = ex.Message.ToString();
                tran.Rollback();
            }
            finally
            {

                con.Close();
            }

            return ret;
        }
        public String UpdatePartListRequest(Model.Order.PropertyPartRequest PropertyPartRequest, Model.Order.PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            string ret = "";
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            StringBuilder sb1 = new StringBuilder();
            //sb.Remove(0, sb.Length);
            //sb.Append("UPDATE T_STJIG_PART_REQUEST_COVER SET ");
            //sb.Append(" PAY_WC =:PAY_WC,PRODUCT_GROUP_ID=:PRODUCT_GROUP_ID,TYPE_ID=:TYPE_ID,SUBLEDGER=:SUBLEDGER,SUPP_ID=:SUPP_ID,PURPOSE=:PURPOSE,");
            //sb.Append(" PREPARE_BY=:PREPARE_BY,PREPARE_DATE=:PREPARE_DATE,STATUS=:STATUS,TELL=:TELL,DISTRIBUTION=:DISTRIBUTION,EXTRA=:EXTRA,AMOUNT=:AMOUNT,");
            //sb.Append(" MODEL=:MODEL,NEED_DATE=:NEED_DATE WHERE ISSUE_NUMBER = '" + PropertyCoverPartRequest.ISSUE_NUMBER + "'");


            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_PART_REQUEST_COVER SET ");
            sb.Append(" AMOUNT =:AMOUNT");
            sb.Append(" WHERE ISSUE_NUMBER = '" + PropertyPartRequest.ISSUE_NUMBER + "'");


            sb1.Remove(0, sb1.Length);
            sb1.Append(" UPDATE T_STJIG_PART_REQUEST SET");
            sb1.Append(" PART_NAME=:PART_NAME,PART_NO=:PART_NO,DIM=:DIM,PROCESS=:PROCESS,QTY=:QTY,UNIT_PRICE=:UNIT_PRICE,AMOUNT=:AMOUNT,NEED_DATE=:NEED_DATE,EXTRA=:EXTRA");
            sb1.Append(" WHERE ISSUE_NUMBER = '"+ PropertyPartRequest .ISSUE_NUMBER+ "'  AND REQUEST_ID= '"+ PropertyPartRequest.REQUEST_ID+ "'");

            var con = Model.CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            try
            {
                 
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2).Value = PropertyCoverPartRequest._AMOUNT;
                    com.ExecuteNonQuery();

                };

                using (OracleCommand com = new OracleCommand(string.Format(sb1.ToString()), con))
                {
                    com.Parameters.Add(":PART_NAME", OracleDbType.Varchar2).Value = PropertyPartRequest.PART_NAME ;
                    com.Parameters.Add(":PART_NO", OracleDbType.Varchar2).Value = PropertyPartRequest.PART_NO;
                    com.Parameters.Add(":DIM", OracleDbType.Varchar2).Value = PropertyPartRequest.DIM;
                    com.Parameters.Add(":PROCESS", OracleDbType.Varchar2).Value = PropertyPartRequest.PROCESS;
                    com.Parameters.Add(":QTY", OracleDbType.Varchar2).Value = PropertyPartRequest.QTY;
                    com.Parameters.Add(":UNIT_PRICE", OracleDbType.Varchar2).Value = PropertyPartRequest.UNIT_PRICE;
                    com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2).Value = PropertyPartRequest.AMOUNT;
                    com.Parameters.Add(":NEED_DATE", OracleDbType.Varchar2).Value = PropertyPartRequest.NEED_DATE;
                    com.Parameters.Add(":EXTRA", OracleDbType.Varchar2).Value = PropertyPartRequest.EXTRA;
                    com.ExecuteNonQuery();
                     
                };
                ret = "true";
                tran.Commit();
            }
            catch (Exception ex)
            {

                ret = ex.Message.ToString();
                tran.Rollback();
            }
            finally
            {

                con.Close();
            }

            return ret;
        }
        public string DeletePartRequest(Model.Order.PropertyPartRequest PropertyPartRequest)
        {
            string ret = "";
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            StringBuilder sb1 = new StringBuilder();

            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_PART_REQUEST_COVER SET ");
            sb.Append(" AMOUNT =:AMOUNT");
            sb.Append("WHERE ISSUE_NUMBER = '" + PropertyPartRequest.ISSUE_NUMBER + "'");


            sb1.Remove(0, sb1.Length);
            sb1.Append(" DELETE FROM T_STJIG_PART_REQUEST"); 
            sb1.Append(" WHERE ISSUE_NUMBER = '" + PropertyPartRequest.ISSUE_NUMBER + "'  AND REQUEST_ID= '" + PropertyPartRequest.REQUEST_ID + "'");

            var con = Model.CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            try
            {
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {

                    com.ExecuteNonQuery();

                };
                using (OracleCommand com = new OracleCommand(string.Format(sb1.ToString()), con))
                {
                    
                    com.ExecuteNonQuery();

                };
                ret = "true";
                tran.Commit();
            }
            catch (Exception ex)
            {

                ret = ex.Message.ToString();
                tran.Rollback();
            }
            finally
            {

                con.Close();
            }

            return ret;
        }

        public String DeleteCoverPartRequest(string issueNumber)
        {
            string ret = "";
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            StringBuilder sb1 = new StringBuilder();
            StringBuilder sb2 = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append("DELETE FROM  T_STJIG_PART_REQUEST_COVER WHERE ISSUE_NUMBER = '" + issueNumber + "'");



            sb1.Remove(0, sb1.Length);
            sb1.Append("DELETE FROM  T_STJIG_PART_REQUEST WHERE ISSUE_NUMBER = '" + issueNumber + "'");
            var con = Model.CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            try
            {
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {

                    com.ExecuteNonQuery();
                };

                using (OracleCommand com = new OracleCommand(string.Format(sb1.ToString()), con))
                {
                    com.ExecuteNonQuery();

                };


                ret = "true";
                tran.Commit();
            }
            catch (Exception ex)
            {

                ret = ex.Message.ToString();
                tran.Rollback();
            }
            finally
            {

                con.Close();
            }

            return ret;

        }
        public string AddPartRequest(Model.Order.PropertyPartRequest PropertyPartRequest)
        {
            string ret = "";
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            StringBuilder sb1 = new StringBuilder();

            sb1.Remove(0, sb1.Length);
            sb1.Append(" INSERT INTO T_STJIG_PART_REQUEST(");
            sb1.Append(" ISSUE_NUMBER,PART_NAME,PART_NO,DIM,PROCESS,QTY,UNIT_PRICE,AMOUNT,NEED_DATE,REQUEST_ID,EXTRA");
            sb1.Append(" )");
            sb1.Append(" VALUES");
            sb1.Append(" (");
            sb1.Append(" :ISSUE_NUMBER,:PART_NAME,:PART_NO,:DIM,:PROCESS,:QTY,:UNIT_PRICE,:AMOUNT,:NEED_DATE,:REQUEST_ID,:EXTRA");
            sb1.Append(" )");




            var con = Model.CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            try
            {
                using (OracleCommand com = new OracleCommand(string.Format(sb1.ToString()), con))
                {

                    com.ExecuteNonQuery();

                };
                
                ret = "true";
                tran.Commit();
            }
            catch (Exception ex)
            {

                ret = ex.Message.ToString();
                tran.Rollback();
            }
            finally
            {

                con.Close();
            }

            return ret;
        }
        public DataTable GetDataDownloadFilePartRequest()
        {
            string ret = "";
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            StringBuilder sb1 = new StringBuilder();
            DataTable dt = new DataTable();

            sb.Remove(0, sb.Length); 
            sb.Append(" SELECT T1.FIRST_NAME AS PREPARE_BY,T_STJIG_PART_REQUEST_COVER.PREPARE_DATE,T2.FIRST_NAME AS CHECK_BY,T_STJIG_PART_REQUEST_COVER.CHECK_DATE,T3.FIRST_NAME AS APPROVE1_BY,T_STJIG_PART_REQUEST_COVER.APPROVE1_DATE");
            sb.Append(" ,T_STJIG_PART_REQUEST_COVER.AMOUNT,T_STJIG_PART_REQUEST_COVER.DISTRIBUTION,T_STJIG_PART_REQUEST_COVER.EXTRA,T_STJIG_PART_REQUEST_COVER.ISSUE_NUMBER,T_STJIG_PART_REQUEST_COVER.PAY_WC");
            sb.Append(" ,T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_NAME,T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_ID,T_STJIG_TYPE.TYPE_NAME,T_STJIG_TYPE.TYPE_ID ");
            sb.Append(" ,T_STJIG_PART_REQUEST_COVER.SUPP_ID,T_STJIG_PART_REQUEST_COVER.SUBLEDGER,T_STJIG_PART_REQUEST_COVER.AMOUNT,T_STJIG_PART_REQUEST_COVER.STATUS FROM T_STJIG_PART_REQUEST_COVER");
            sb.Append(" LEFT JOIN T_STJIG_PRODUCT_GROUP ON T_STJIG_PART_REQUEST_COVER.PRODUCT_GROUP_ID = T_STJIG_PRODUCT_GROUP.PRODUCT_GROUP_ID");
            sb.Append(" LEFT JOIN T_STJIG_TYPE ON T_STJIG_PART_REQUEST_COVER.TYPE_ID = T_STJIG_TYPE.TYPE_ID");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T1 ON T_STJIG_PART_REQUEST_COVER.PREPARE_BY = T1.EMPNO ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T2 ON T_STJIG_PART_REQUEST_COVER.CHECK_BY = T2.EMPNO ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER T3 ON T_STJIG_PART_REQUEST_COVER.APPROVE1_BY = T3.EMPNO ");
            sb.Append(" WHERE T_STJIG_PART_REQUEST_COVER.STATUS ='" + "Approve" + "'");
            sb.Append(" AND T_STJIG_PART_REQUEST_COVER.DOWNLOAD_STATUS = '" + '0' + "'");

            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;

          
        }

        public String DownloadFilePartRequest(String IssueNumber)
        {
            string ret = "";
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
      


            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_PART_REQUEST_COVER SET "); 
            sb.Append(" DOWNLOAD_STATUS =: DOWNLOAD_STATUS,DOWNLOAD_DATE=:DOWNLOAD_DATE");
            sb.Append(" WHERE ISSUE_NUMBER = '" + IssueNumber + "'");

            var con = Model.CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            try
            {
                

                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                { 
                    com.Parameters.Add(":DOWNLOAD_STATUS", OracleDbType.Varchar2).Value = "1";
                    com.Parameters.Add(":DOWNLOAD_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd") ;  
                    com.ExecuteNonQuery();

                };
                ret = "true";
                tran.Commit();
            }
            catch (Exception ex)
            {

                ret = ex.Message.ToString();
                tran.Rollback();
            }
            finally
            {

                con.Close();
            }

            return ret;
        }
    }

    public class PropertyPartRequest
    { 
        public string ISSUE_NUMBER { get; set; }
        public string PART_NO { get; set; }
        public string PART_NAME { get; set; }
        public string DIM { get; set; }
        public string PROCESS { get; set; }
        public string QTY { get; set; }
        public string UNIT_PRICE { get; set; }
        public string AMOUNT { get; set; }
        public string NEED_DATE { get; set; }
        public string REQUEST_ID { get; set; }
        public string EXTRA { get; set; }
    }
    public class PropertyCoverPartRequest
    {
        public string ISSUE_NUMBER { get; set; }
        public string PAY_WC { get; set; }
        public string PRODUCT_GROUP_ID { get; set; }
        public string TYPE_ID { get; set; }
        public string SUBLEDGER { get; set; }
        public string SUPP_ID { get; set; }
        public string PURPOSE { get; set; }
        public string RECEIVE_PART_ID { get; set; }
        public string PREPARE_BY { get; set; }
        public string PREPARE_DATE { get; set; }
        public string CHECK_BY { get; set; }
        public string CHECK_DATE { get; set; }
        public string APPROVE1_BY { get; set; }
        public string APPROVE1_DATE { get; set; }
        public string APPROVE2_BY { get; set; }
        public string APPROVE2_DATE { get; set; }
        public string STATUS { get; set; }
        public string TELL { get; set; } 
        public string DISTRIBUTION { get; set; }
        public string AMOUNT { get; set; }
        public string NEED_DATE { get; set; }
        public string EXTRA{ get; set; }
        public string _AMOUNT { get; set; }
        public string MODEL { get; set; }
        public string REJECT_COMMENT { get; set; }
        public string DOWNLOAD_STATUS { get; set; }
        public string DOWNLOAD_DATE { get; set; }
        

    }
}