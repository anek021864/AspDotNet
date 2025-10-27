using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Order
{
    public class SetOrder
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable(); 
        BindData BindData = new BindData();

        public DataTable GetDataCPDReject(String OrderBy)
        {
            sb.Remove(0, sb.Length);
            sb.Append("select * from v_join where (status = 'order cancellation' or status = 'send back') and requestby = '" + OrderBy + "'");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }

        public DataTable GetDataCPDRejectByCode(String JigCode)
        {
            sb.Remove(0, sb.Length);
            sb.Append("select * from v_join where (status = 'order cancellation' or status = 'send back') and JIG_CODE = '" + JigCode + "'");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }

        public DataTable GetDataRevision(String JigCode)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select stock_id,rev,rev_instock from v_join left join t_stjig_stock  on v_join.order_id = t_stjig_stock.order_id");
            sb.Append(" where jig_code = '" + JigCode + "' and  v_join.statuscenter = 'Approved' and TO_NUMBER(rev, '999') >  TO_NUMBER(rev_instock, '999')   and stock_id is not null");
             
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        
        }

        public DataTable GetBudget(String BudgetCode,String Model,String Month)
        {
            sb.Remove(0, sb.Length);
            sb.Append("select nvl(m" + Month + "p,0)-nvl(m" + Month + "a,0) as budget,nvl(m" + Month + "p,0)-nvl(m" + Month + "c,0) as budget_actual from  T_STJIG_CONTROL_BUDGET ");
            sb.Append(" where  model = '"+Model+"' and BUDGET_CODE='"+BudgetCode+"'"); 
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetBudgetEP(String BudgetCode, String Model, String Month, String Year)
        {
            sb.Remove(0, sb.Length);
            sb.Append("select nvl(m" + Month + "p,0)-nvl(m" + Month + "a,0) as budget,nvl(m" + Month + "p,0)-nvl(m" + Month + "c,0) as budget_actual from  T_STJIG_CONTROL_BUDGET_EP ");
            sb.Append(" where  YEAR_BUDGET = '" + Year + "' and BUDGET_CODE='" + BudgetCode + "' AND MODEL='"+Model+"'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public string OrderJig(Entitry.NewOrder NewOrder)
        {

            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"INSERT INTO T_STJIG_ORDERJIG(ORDER_ID,CENTER_ID,TYPE,QTY,CLASSIFIER,PRICE,SUBLEDGER,AMOUNT,DELDATE,SUPPLIER,REQ,USE,PAY,COUNTRY,STATUS,REQUESTBY,MODEL,PHASE,DEBUGDATE,SENDINGDATE,S1,S2,S3,ACTUALSUP,FREE,REMARK,SENDINGCHECK,DATEORDER,MODIFYFIX,CURRENCY,BUDGET,REV_ORDER,UPBARCODE,PARTLIST_MODIFY,SUB_QTY,CHT,TYPE_SUB,TRANSPORT,DESIGN_COST,SUBLEDGER_NEW_DESIGN,MODEL_ID,REASON_ORDER_OUTSIDE,INSPECTION,PRIC_OF_SUP,MODEL_3D,TDM_JOIN_ID,TDM_TYPE_JIG,URGENT,URGENT_RESON,INCLUDE_CERT) 
                                     values (:ORDER_ID,:CENTER_ID,:TYPE,:QTY,:CLASSIFIER,:PRICE,:SUBLEDGER,:AMOUNT,:DELDATE,:SUPPLIER,:REQ,:USE,:PAY,:COUNTRY,:STATUS,:REQUESTBY,:MODEL,:PHASE,:DEBUGDATE,:SENDINGDATE,:S1,:S2,:S3,:ACTUALSUP,:FREE,:REMARK,:SENDINGCHECK,:DATEORDER,:MODIFYFIX,:CURRENCY,:BUDGET,:REV_ORDER,:UPBARCODE,:PARTLIST_MODIFY,:SUB_QTY,:CHT,:TYPE_SUB,:TRANSPORT,:DESIGN_COST,:SUBLEDGER_NEW_DESIGN,:MODEL_ID,:REASON_ORDER_OUTSIDE,:INSPECTION,:PRIC_OF_SUP,:MODEL_3D,:TDM_JOIN_ID,:TDM_TYPE_JIG,:URGENT,:URGENT_RESON,:INCLUDE_CERT)";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":ORDER_ID", OracleDbType.Varchar2).Value = NewOrder.ORDER_ID;
                    com.Parameters.Add(":CENTER_ID", OracleDbType.Varchar2).Value = NewOrder.CENTER_ID;
                    com.Parameters.Add(":TYPE", OracleDbType.Varchar2).Value = NewOrder.TYPE;
                    com.Parameters.Add(":QTY", OracleDbType.Varchar2).Value = NewOrder.QTY;
                    com.Parameters.Add(":CLASSIFIER", OracleDbType.Varchar2).Value = NewOrder.CLASSIFIER;
                    com.Parameters.Add(":PRICE", OracleDbType.Varchar2).Value = NewOrder.PRICE;
                    com.Parameters.Add(":SUBLEDGER", OracleDbType.Varchar2).Value = NewOrder.SUBLEDGER;
                    com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2).Value = NewOrder.AMOUNT;
                    com.Parameters.Add(":DELDATE", OracleDbType.Varchar2).Value = NewOrder.DELDATE;
                    com.Parameters.Add(":SUPPLIER", OracleDbType.Varchar2).Value = NewOrder.SUPPLIER;
                    com.Parameters.Add(":REQ", OracleDbType.Varchar2).Value = NewOrder.REQ;
                    com.Parameters.Add(":USE", OracleDbType.Varchar2).Value = NewOrder.USE;
                    com.Parameters.Add(":PAY", OracleDbType.Varchar2).Value = NewOrder.PAY;
                    com.Parameters.Add(":COUNTRY", OracleDbType.Varchar2).Value = NewOrder.COUNTRY;
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = NewOrder.STATUS;
                    com.Parameters.Add(":REQUESTBY", OracleDbType.Varchar2).Value = NewOrder.REQUESTBY;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = NewOrder.MODEL;
                    com.Parameters.Add(":PHASE", OracleDbType.Varchar2).Value = NewOrder.PHASE;
                    com.Parameters.Add(":DEBUGDATE", OracleDbType.Varchar2).Value = NewOrder.DEBUGDATE;
                    com.Parameters.Add(":SENDINGDATE", OracleDbType.Varchar2).Value = NewOrder.SENDINGDATE;
                    com.Parameters.Add(":S1", OracleDbType.Varchar2).Value = NewOrder.S1;
                    com.Parameters.Add(":S2", OracleDbType.Varchar2).Value = NewOrder.S2;
                    com.Parameters.Add(":S3", OracleDbType.Varchar2).Value = NewOrder.S3;
                    com.Parameters.Add(":ACTUALSUP", OracleDbType.Varchar2).Value = NewOrder.ACTUALSUP;
                    com.Parameters.Add(":FREE", OracleDbType.Varchar2).Value = NewOrder.FREE;
                    com.Parameters.Add(":REMARK", OracleDbType.Varchar2).Value = NewOrder.REMARK;
                    com.Parameters.Add(":SENDINGCHECK", OracleDbType.Varchar2).Value = NewOrder.SENDINGCHECK;
                    com.Parameters.Add(":DATEORDER", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":MODIFYFIX", OracleDbType.Varchar2).Value = NewOrder.MODIFYFIX;
                    com.Parameters.Add(":CURRENCY", OracleDbType.Varchar2).Value = NewOrder.CURRENCY;
                    com.Parameters.Add(":BUDGET", OracleDbType.Varchar2).Value = NewOrder.BUDGET;
                    com.Parameters.Add(":REV_ORDER", OracleDbType.Varchar2).Value = NewOrder.REV_ORDER;
                    com.Parameters.Add(":UPBARCODE", OracleDbType.Varchar2).Value = "NEWORDER";
                    com.Parameters.Add(":PARTLIST_MODIFY", OracleDbType.Varchar2).Value = NewOrder.PARTLIST_MODIFY;
                    com.Parameters.Add(":SUB_QTY", OracleDbType.Varchar2).Value = NewOrder.SUB_QTY;
                    com.Parameters.Add(":CHT", OracleDbType.Varchar2,4000).Value = NewOrder.COMMENT;
                    com.Parameters.Add(":TYPE_SUB", OracleDbType.Varchar2).Value = NewOrder.TYPE_SUB;
                    com.Parameters.Add(":TRANSPORT", OracleDbType.Varchar2).Value = NewOrder.TRANSPORT;
                    com.Parameters.Add(":DESIGN_COST", OracleDbType.Varchar2).Value = NewOrder.DESIGN_COST;
                    com.Parameters.Add(":SUBLEDGER_NEW_DESIGN", OracleDbType.Varchar2).Value = NewOrder.SUBLEDGER_NEW_DESIGN;
                    com.Parameters.Add(":MODEL_ID", OracleDbType.Varchar2).Value = NewOrder.MODEL_ID;
                    com.Parameters.Add(":REASON_ORDER_OUTSIDE", OracleDbType.Varchar2).Value = NewOrder.REASON_ORDER_OUTSIDE;
                    com.Parameters.Add(":INSPECTION", OracleDbType.Varchar2).Value = NewOrder.INSPECTION;
                    com.Parameters.Add(":PRIC_OF_SUP", OracleDbType.Varchar2).Value = NewOrder.PRIC_OF_SUP;
                    com.Parameters.Add(":MODEL_3D", OracleDbType.Varchar2).Value = NewOrder.MODEL_3D;
                    com.Parameters.Add(":TDM_JOIN_ID", OracleDbType.Varchar2).Value = NewOrder.TDM_JOIN_ID;
                    com.Parameters.Add(":TDM_TYPE_JIG", OracleDbType.Varchar2).Value = NewOrder.TDM_TYPE_JIG;
                    com.Parameters.Add(":URGENT", OracleDbType.Varchar2).Value = NewOrder.URGENT;
                    com.Parameters.Add(":URGENT_RESON", OracleDbType.Varchar2).Value = NewOrder.URGENT_RESON;
                    com.Parameters.Add(":INCLUDE_CERT", OracleDbType.Varchar2).Value = NewOrder.INCLUDE_CERT;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message; }
            finally { con.Close(); }

        }

        public string OrderECNJig(Entitry.NewOrder NewOrder)
        {

            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"INSERT INTO T_STJIG_ORDERJIG(ORDER_ID,CENTER_ID,TYPE,QTY,CLASSIFIER,PRICE,SUBLEDGER,AMOUNT,DELDATE,SUPPLIER,REQ,USE,PAY,COUNTRY,STATUS,REQUESTBY,MODEL,PHASE,DEBUGDATE,SENDINGDATE,S1,S2,S3,ACTUALSUP,FREE,REMARK,SENDINGCHECK,DATEORDER,MODIFYFIX,CURRENCY,BUDGET,REV_ORDER,UPBARCODE,PARTLIST_MODIFY,SUB_QTY,CHT,TYPE_SUB,TRANSPORT,DESIGN_COST,SUBLEDGER_NEW_DESIGN,ECN_ORDER,MODEL_ID,REASON_ORDER_OUTSIDE,INSPECTION) 
                                     values (:ORDER_ID,:CENTER_ID,:TYPE,:QTY,:CLASSIFIER,:PRICE,:SUBLEDGER,:AMOUNT,:DELDATE,:SUPPLIER,:REQ,:USE,:PAY,:COUNTRY,:STATUS,:REQUESTBY,:MODEL,:PHASE,:DEBUGDATE,:SENDINGDATE,:S1,:S2,:S3,:ACTUALSUP,:FREE,:REMARK,:SENDINGCHECK,:DATEORDER,:MODIFYFIX,:CURRENCY,:BUDGET,:REV_ORDER,:UPBARCODE,:PARTLIST_MODIFY,:SUB_QTY,:CHT,:TYPE_SUB,:TRANSPORT,:DESIGN_COST,:SUBLEDGER_NEW_DESIGN,:ECN_ORDER,:MODEL_ID,:REASON_ORDER_OUTSIDE,:INSPECTION)";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":ORDER_ID", OracleDbType.Varchar2).Value = NewOrder.ORDER_ID;
                    com.Parameters.Add(":CENTER_ID", OracleDbType.Varchar2).Value = NewOrder.CENTER_ID;
                    com.Parameters.Add(":TYPE", OracleDbType.Varchar2).Value = NewOrder.TYPE;
                    com.Parameters.Add(":QTY", OracleDbType.Varchar2).Value = NewOrder.QTY;
                    com.Parameters.Add(":CLASSIFIER", OracleDbType.Varchar2).Value = NewOrder.CLASSIFIER;
                    com.Parameters.Add(":PRICE", OracleDbType.Varchar2).Value = NewOrder.PRICE;
                    com.Parameters.Add(":SUBLEDGER", OracleDbType.Varchar2).Value = NewOrder.SUBLEDGER;
                    com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2).Value = NewOrder.AMOUNT;
                    com.Parameters.Add(":DELDATE", OracleDbType.Varchar2).Value = NewOrder.DELDATE;
                    com.Parameters.Add(":SUPPLIER", OracleDbType.Varchar2).Value = NewOrder.SUPPLIER;
                    com.Parameters.Add(":REQ", OracleDbType.Varchar2).Value = NewOrder.REQ;
                    com.Parameters.Add(":USE", OracleDbType.Varchar2).Value = NewOrder.USE;
                    com.Parameters.Add(":PAY", OracleDbType.Varchar2).Value = NewOrder.PAY;
                    com.Parameters.Add(":COUNTRY", OracleDbType.Varchar2).Value = NewOrder.COUNTRY;
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = NewOrder.STATUS;
                    com.Parameters.Add(":REQUESTBY", OracleDbType.Varchar2).Value = NewOrder.REQUESTBY;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = NewOrder.MODEL;
                    com.Parameters.Add(":PHASE", OracleDbType.Varchar2).Value = NewOrder.PHASE;
                    com.Parameters.Add(":DEBUGDATE", OracleDbType.Varchar2).Value = NewOrder.DEBUGDATE;
                    com.Parameters.Add(":SENDINGDATE", OracleDbType.Varchar2).Value = NewOrder.SENDINGDATE;
                    com.Parameters.Add(":S1", OracleDbType.Varchar2).Value = NewOrder.S1;
                    com.Parameters.Add(":S2", OracleDbType.Varchar2).Value = NewOrder.S2;
                    com.Parameters.Add(":S3", OracleDbType.Varchar2).Value = NewOrder.S3;
                    com.Parameters.Add(":ACTUALSUP", OracleDbType.Varchar2).Value = NewOrder.ACTUALSUP;
                    com.Parameters.Add(":FREE", OracleDbType.Varchar2).Value = NewOrder.FREE;
                    com.Parameters.Add(":REMARK", OracleDbType.Varchar2).Value = NewOrder.REMARK;
                    com.Parameters.Add(":SENDINGCHECK", OracleDbType.Varchar2).Value = NewOrder.SENDINGCHECK;
                    com.Parameters.Add(":DATEORDER", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":MODIFYFIX", OracleDbType.Varchar2).Value = NewOrder.MODIFYFIX;
                    com.Parameters.Add(":CURRENCY", OracleDbType.Varchar2).Value = NewOrder.CURRENCY;
                    com.Parameters.Add(":BUDGET", OracleDbType.Varchar2).Value = NewOrder.BUDGET;
                    com.Parameters.Add(":REV_ORDER", OracleDbType.Varchar2).Value = NewOrder.REV_ORDER;
                    com.Parameters.Add(":UPBARCODE", OracleDbType.Varchar2).Value = "NEWORDER";
                    com.Parameters.Add(":PARTLIST_MODIFY", OracleDbType.Varchar2).Value = NewOrder.PARTLIST_MODIFY;
                    com.Parameters.Add(":SUB_QTY", OracleDbType.Varchar2).Value = NewOrder.SUB_QTY;
                    com.Parameters.Add(":CHT", OracleDbType.Varchar2, 4000).Value = NewOrder.COMMENT;
                    com.Parameters.Add(":TYPE_SUB", OracleDbType.Varchar2).Value = NewOrder.TYPE_SUB;
                    com.Parameters.Add(":TRANSPORT", OracleDbType.Varchar2).Value = NewOrder.TRANSPORT;
                    com.Parameters.Add(":DESIGN_COST", OracleDbType.Varchar2).Value = NewOrder.DESIGN_COST;
                    com.Parameters.Add(":SUBLEDGER_NEW_DESIGN", OracleDbType.Varchar2).Value = NewOrder.SUBLEDGER_NEW_DESIGN;
                    com.Parameters.Add(":ECN_ORDER", OracleDbType.Varchar2).Value = NewOrder.ECN_ORDER;
                    com.Parameters.Add(":MODEL_ID", OracleDbType.Varchar2).Value = NewOrder.MODEL_ID;
                    com.Parameters.Add(":REASON_ORDER_OUTSIDE", OracleDbType.Varchar2).Value = NewOrder.REASON_ORDER_OUTSIDE;
                    com.Parameters.Add(":INSPECTION", OracleDbType.Varchar2).Value = NewOrder.INSPECTION;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }

        }

        public string OrderJigInhouse(Entitry.NewOrder NewOrder)
        {

            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"INSERT INTO T_STJIG_ORDERJIG(ORDER_ID,CENTER_ID,TYPE,QTY,CLASSIFIER,PRICE,SUBLEDGER,AMOUNT,DELDATE,SUPPLIER,REQ,USE,PAY,COUNTRY,STATUS,REQUESTBY,MODEL,PHASE,DEBUGDATE,SENDINGDATE,S1,S2,S3,ACTUALSUP,FREE,REMARK,SENDINGCHECK,DATEORDER,MODIFYFIX,CURRENCY,BUDGET,REV_ORDER,UPBARCODE,PARTLIST_MODIFY,SUB_QTY,CHT,TYPE_SUB,PRNUMBER,DESIGN_COST,SUBLEDGER_NEW_DESIGN,MODEL_ID,INSPECTION) 
                                     values (:ORDER_ID,:CENTER_ID,:TYPE,:QTY,:CLASSIFIER,:PRICE,:SUBLEDGER,:AMOUNT,:DELDATE,:SUPPLIER,:REQ,:USE,:PAY,:COUNTRY,:STATUS,:REQUESTBY,:MODEL,:PHASE,:DEBUGDATE,:SENDINGDATE,:S1,:S2,:S3,:ACTUALSUP,:FREE,:REMARK,:SENDINGCHECK,:DATEORDER,:MODIFYFIX,:CURRENCY,:BUDGET,:REV_ORDER,:UPBARCODE,:PARTLIST_MODIFY,:SUB_QTY,:CHT,:TYPE_SUB,:PRNUMBER,:DESIGN_COST,:SUBLEDGER_NEW_DESIGN,:MODEL_ID,:INSPECTION)";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":ORDER_ID", OracleDbType.Varchar2).Value = NewOrder.ORDER_ID;
                    com.Parameters.Add(":CENTER_ID", OracleDbType.Varchar2).Value = NewOrder.CENTER_ID;
                    com.Parameters.Add(":TYPE", OracleDbType.Varchar2).Value = NewOrder.TYPE;
                    com.Parameters.Add(":QTY", OracleDbType.Varchar2).Value = NewOrder.QTY;
                    com.Parameters.Add(":CLASSIFIER", OracleDbType.Varchar2).Value = NewOrder.CLASSIFIER;
                    com.Parameters.Add(":PRICE", OracleDbType.Varchar2).Value = NewOrder.PRICE;
                    com.Parameters.Add(":SUBLEDGER", OracleDbType.Varchar2).Value = NewOrder.SUBLEDGER;
                    com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2).Value = NewOrder.AMOUNT;
                    com.Parameters.Add(":DELDATE", OracleDbType.Varchar2).Value = NewOrder.DELDATE;
                    com.Parameters.Add(":SUPPLIER", OracleDbType.Varchar2).Value = NewOrder.SUPPLIER;
                    com.Parameters.Add(":REQ", OracleDbType.Varchar2).Value = NewOrder.REQ;
                    com.Parameters.Add(":USE", OracleDbType.Varchar2).Value = NewOrder.USE;
                    com.Parameters.Add(":PAY", OracleDbType.Varchar2).Value = NewOrder.PAY;
                    com.Parameters.Add(":COUNTRY", OracleDbType.Varchar2).Value = NewOrder.COUNTRY;
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = NewOrder.STATUS;
                    com.Parameters.Add(":REQUESTBY", OracleDbType.Varchar2).Value = NewOrder.REQUESTBY;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = NewOrder.MODEL;
                    com.Parameters.Add(":PHASE", OracleDbType.Varchar2).Value = NewOrder.PHASE;
                    com.Parameters.Add(":DEBUGDATE", OracleDbType.Varchar2).Value = NewOrder.DEBUGDATE;
                    com.Parameters.Add(":SENDINGDATE", OracleDbType.Varchar2).Value = NewOrder.SENDINGDATE;
                    com.Parameters.Add(":S1", OracleDbType.Varchar2).Value = NewOrder.S1;
                    com.Parameters.Add(":S2", OracleDbType.Varchar2).Value = NewOrder.S2;
                    com.Parameters.Add(":S3", OracleDbType.Varchar2).Value = NewOrder.S3;
                    com.Parameters.Add(":ACTUALSUP", OracleDbType.Varchar2).Value = NewOrder.ACTUALSUP;
                    com.Parameters.Add(":FREE", OracleDbType.Varchar2).Value = NewOrder.FREE;
                    com.Parameters.Add(":REMARK", OracleDbType.Varchar2).Value = NewOrder.REMARK;
                    com.Parameters.Add(":SENDINGCHECK", OracleDbType.Varchar2).Value = NewOrder.SENDINGCHECK;
                    com.Parameters.Add(":DATEORDER", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":MODIFYFIX", OracleDbType.Varchar2).Value = NewOrder.MODIFYFIX;
                    com.Parameters.Add(":CURRENCY", OracleDbType.Varchar2).Value = NewOrder.CURRENCY;
                    com.Parameters.Add(":BUDGET", OracleDbType.Varchar2).Value = NewOrder.BUDGET;
                    com.Parameters.Add(":REV_ORDER", OracleDbType.Varchar2).Value = NewOrder.REV_ORDER;
                    com.Parameters.Add(":UPBARCODE", OracleDbType.Varchar2).Value = "NEWORDER";
                    com.Parameters.Add(":PARTLIST_MODIFY", OracleDbType.Varchar2).Value = NewOrder.PARTLIST_MODIFY;
                    com.Parameters.Add(":SUB_QTY", OracleDbType.Varchar2).Value = NewOrder.SUB_QTY;
                    com.Parameters.Add(":CHT", OracleDbType.Varchar2, 4000).Value = NewOrder.COMMENT;
                    com.Parameters.Add(":TYPE_SUB", OracleDbType.Varchar2).Value = NewOrder.TYPE_SUB;
                    com.Parameters.Add(":PRNUMBER", OracleDbType.Varchar2).Value = NewOrder.PRNUMBER;
                    com.Parameters.Add(":DESIGN_COST", OracleDbType.Varchar2).Value = NewOrder.DESIGN_COST;
                    com.Parameters.Add(":SUBLEDGER_NEW_DESIGN", OracleDbType.Varchar2).Value = NewOrder.SUBLEDGER_NEW_DESIGN;
                    com.Parameters.Add(":MODEL_ID", OracleDbType.Varchar2).Value = NewOrder.MODEL_ID;
                    com.Parameters.Add(":INSPECTION", OracleDbType.Varchar2).Value = NewOrder.INSPECTION;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }

        }

        public string OrderJigSparePart(Entitry.OrderSparePart SparePart)
        {

            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"INSERT INTO T_STJIG_ORDERJIG_SPARE(ORDER_ID,JIGCODE,JIGNAME,TYPE,QTY,CLASSIFIER,PRICE,SUBLEDGER,AMOUNT,DELDATE,SUPPLIER,REQ,USE,PAY,COUNTRY,STATUS,REQUESTBY,MODEL,PHASE,DEBUGDATE,SENDINGDATE,S1,S2,S3,ACTUALSUP,FREE,REMARK,SENDINGCHECK,DATEORDER,MODIFYFIX,CURRENCY,BUDGET,REV_ORDER,UPBARCODE,PARTLIST_MODIFY,SUB_QTY,CHT,TYPE_SUB,TRANSPORT,MODEL_ID) 
                                     values (:ORDER_ID,:JIGCODE,:JIGNAME,:TYPE,:QTY,:CLASSIFIER,:PRICE,:SUBLEDGER,:AMOUNT,:DELDATE,:SUPPLIER,:REQ,:USE,:PAY,:COUNTRY,:STATUS,:REQUESTBY,:MODEL,:PHASE,:DEBUGDATE,:SENDINGDATE,:S1,:S2,:S3,:ACTUALSUP,:FREE,:REMARK,:SENDINGCHECK,:DATEORDER,:MODIFYFIX,:CURRENCY,:BUDGET,:REV_ORDER,:UPBARCODE,:PARTLIST_MODIFY,:SUB_QTY,:CHT,:TYPE_SUB,:TRANSPORT,:MODEL_ID)";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":ORDER_ID", OracleDbType.Varchar2).Value = SparePart.ORDER_ID;
                    com.Parameters.Add(":JIGCODE", OracleDbType.Varchar2).Value = SparePart.JIGCODE;
                    com.Parameters.Add(":JIGNAME", OracleDbType.Varchar2).Value = SparePart.JIGNAME;
                    com.Parameters.Add(":TYPE", OracleDbType.Varchar2).Value = SparePart.TYPE;
                    com.Parameters.Add(":QTY", OracleDbType.Varchar2).Value = SparePart.QTY;
                    com.Parameters.Add(":CLASSIFIER", OracleDbType.Varchar2).Value = SparePart.CLASSIFIER;
                    com.Parameters.Add(":PRICE", OracleDbType.Varchar2).Value = SparePart.PRICE;
                    com.Parameters.Add(":SUBLEDGER", OracleDbType.Varchar2).Value = SparePart.SUBLEDGER;
                    com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2).Value = SparePart.AMOUNT;
                    com.Parameters.Add(":DELDATE", OracleDbType.Varchar2).Value = SparePart.DELDATE;
                    com.Parameters.Add(":SUPPLIER", OracleDbType.Varchar2).Value = SparePart.SUPPLIER;
                    com.Parameters.Add(":REQ", OracleDbType.Varchar2).Value = SparePart.REQ;
                    com.Parameters.Add(":USE", OracleDbType.Varchar2).Value = SparePart.USE;
                    com.Parameters.Add(":PAY", OracleDbType.Varchar2).Value = SparePart.PAY;
                    com.Parameters.Add(":COUNTRY", OracleDbType.Varchar2).Value = SparePart.COUNTRY;
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = SparePart.STATUS;
                    com.Parameters.Add(":REQUESTBY", OracleDbType.Varchar2).Value = SparePart.REQUESTBY;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = SparePart.MODEL;
                    com.Parameters.Add(":PHASE", OracleDbType.Varchar2).Value = SparePart.PHASE;
                    com.Parameters.Add(":DEBUGDATE", OracleDbType.Varchar2).Value = SparePart.DEBUGDATE;
                    com.Parameters.Add(":SENDINGDATE", OracleDbType.Varchar2).Value = SparePart.SENDINGDATE;
                    com.Parameters.Add(":S1", OracleDbType.Varchar2).Value = SparePart.S1;
                    com.Parameters.Add(":S2", OracleDbType.Varchar2).Value = SparePart.S2;
                    com.Parameters.Add(":S3", OracleDbType.Varchar2).Value = SparePart.S3;
                    com.Parameters.Add(":ACTUALSUP", OracleDbType.Varchar2).Value = SparePart.ACTUALSUP;
                    com.Parameters.Add(":FREE", OracleDbType.Varchar2).Value = SparePart.FREE;
                    com.Parameters.Add(":REMARK", OracleDbType.Varchar2).Value = SparePart.REMARK;
                    com.Parameters.Add(":SENDINGCHECK", OracleDbType.Varchar2).Value = SparePart.SENDINGCHECK;
                    com.Parameters.Add(":DATEORDER", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":MODIFYFIX", OracleDbType.Varchar2).Value = SparePart.MODIFYFIX;
                    com.Parameters.Add(":CURRENCY", OracleDbType.Varchar2).Value = SparePart.CURRENCY;
                    com.Parameters.Add(":BUDGET", OracleDbType.Varchar2).Value = SparePart.BUDGET;
                    com.Parameters.Add(":REV_ORDER", OracleDbType.Varchar2).Value = SparePart.REV_ORDER;
                    com.Parameters.Add(":UPBARCODE", OracleDbType.Varchar2).Value = "NEWORDER";
                    com.Parameters.Add(":PARTLIST_MODIFY", OracleDbType.Varchar2).Value = SparePart.PARTLIST_MODIFY;
                    com.Parameters.Add(":SUB_QTY", OracleDbType.Varchar2).Value = SparePart.SUB_QTY;
                    com.Parameters.Add(":CHT", OracleDbType.Varchar2, 4000).Value = SparePart.COMMENT;
                    //com.Parameters.Add(":TYPE_SUB", OracleDbType.Varchar2).Value = SparePart.TYPE_SUB;
                    com.Parameters.Add(":TYPE_SUB", OracleDbType.Varchar2).Value = SparePart.USE_FOR;
                    com.Parameters.Add(":TRANSPORT", OracleDbType.Varchar2).Value = SparePart.TRANSPORT;
                    com.Parameters.Add(":MODEL_ID", OracleDbType.Varchar2).Value = SparePart.MODEL_ID;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }

        }
        public string OrderInstrumentTool(List<Entitry.OrderSparePart> ListSparePart)
        {

            OracleTransaction tran = null;

            Boolean CheckCommit = true;
            string ret = "OK";
           
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in ListSparePart)
            {
                try
                {
                    string strSQL = null;
                    strSQL = @"INSERT INTO T_STJIG_ORDERJIG_SPARE(ORDER_ID,JIGCODE,JIGNAME,TYPE,QTY,CLASSIFIER,PRICE,SUBLEDGER,AMOUNT,DELDATE,SUPPLIER,REQ,USE,PAY,COUNTRY,STATUS,REQUESTBY,MODEL,PHASE,DEBUGDATE,SENDINGDATE,S1,S2,S3,ACTUALSUP,FREE,REMARK,SENDINGCHECK,DATEORDER,MODIFYFIX,CURRENCY,BUDGET,REV_ORDER,UPBARCODE,PARTLIST_MODIFY,SUB_QTY,CHT,TYPE_SUB,TRANSPORT,MODEL_ID) 
                                     values (:ORDER_ID,:JIGCODE,:JIGNAME,:TYPE,:QTY,:CLASSIFIER,:PRICE,:SUBLEDGER,:AMOUNT,:DELDATE,:SUPPLIER,:REQ,:USE,:PAY,:COUNTRY,:STATUS,:REQUESTBY,:MODEL,:PHASE,:DEBUGDATE,:SENDINGDATE,:S1,:S2,:S3,:ACTUALSUP,:FREE,:REMARK,:SENDINGCHECK,:DATEORDER,:MODIFYFIX,:CURRENCY,:BUDGET,:REV_ORDER,:UPBARCODE,:PARTLIST_MODIFY,:SUB_QTY,:CHT,:TYPE_SUB,:TRANSPORT,:MODEL_ID)";
                   
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":ORDER_ID", OracleDbType.Varchar2).Value = Value.ORDER_ID;
                        com.Parameters.Add(":JIGCODE", OracleDbType.Varchar2).Value = Value.JIGCODE;
                        com.Parameters.Add(":JIGNAME", OracleDbType.Varchar2).Value = Value.JIGNAME;
                        com.Parameters.Add(":TYPE", OracleDbType.Varchar2).Value = Value.TYPE;
                        com.Parameters.Add(":QTY", OracleDbType.Varchar2).Value = Value.QTY;
                        com.Parameters.Add(":CLASSIFIER", OracleDbType.Varchar2).Value = Value.CLASSIFIER;
                        com.Parameters.Add(":PRICE", OracleDbType.Varchar2).Value = Value.PRICE;
                        com.Parameters.Add(":SUBLEDGER", OracleDbType.Varchar2).Value = Value.SUBLEDGER;
                        com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2).Value = Value.AMOUNT;
                        com.Parameters.Add(":DELDATE", OracleDbType.Varchar2).Value = Value.DELDATE;
                        com.Parameters.Add(":SUPPLIER", OracleDbType.Varchar2).Value = Value.SUPPLIER;
                        com.Parameters.Add(":REQ", OracleDbType.Varchar2).Value = Value.REQ;
                        com.Parameters.Add(":USE", OracleDbType.Varchar2).Value = Value.USE;
                        com.Parameters.Add(":PAY", OracleDbType.Varchar2).Value = Value.PAY;
                        com.Parameters.Add(":COUNTRY", OracleDbType.Varchar2).Value = Value.COUNTRY;
                        com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = Value.STATUS;
                        com.Parameters.Add(":REQUESTBY", OracleDbType.Varchar2).Value = Value.REQUESTBY;
                        com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = Value.MODEL;
                        com.Parameters.Add(":PHASE", OracleDbType.Varchar2).Value = Value.PHASE;
                        com.Parameters.Add(":DEBUGDATE", OracleDbType.Varchar2).Value = Value.DEBUGDATE;
                        com.Parameters.Add(":SENDINGDATE", OracleDbType.Varchar2).Value = Value.SENDINGDATE;
                        com.Parameters.Add(":S1", OracleDbType.Varchar2).Value = Value.S1;
                        com.Parameters.Add(":S2", OracleDbType.Varchar2).Value = Value.S2;
                        com.Parameters.Add(":S3", OracleDbType.Varchar2).Value = Value.S3;
                        com.Parameters.Add(":ACTUALSUP", OracleDbType.Varchar2).Value = Value.ACTUALSUP;
                        com.Parameters.Add(":FREE", OracleDbType.Varchar2).Value = Value.FREE;
                        com.Parameters.Add(":REMARK", OracleDbType.Varchar2).Value = Value.REMARK;
                        com.Parameters.Add(":SENDINGCHECK", OracleDbType.Varchar2).Value = Value.SENDINGCHECK;
                        com.Parameters.Add(":DATEORDER", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                        com.Parameters.Add(":MODIFYFIX", OracleDbType.Varchar2).Value = Value.MODIFYFIX;
                        com.Parameters.Add(":CURRENCY", OracleDbType.Varchar2).Value = Value.CURRENCY;
                        com.Parameters.Add(":BUDGET", OracleDbType.Varchar2).Value = Value.BUDGET;
                        com.Parameters.Add(":REV_ORDER", OracleDbType.Varchar2).Value = Value.REV_ORDER;
                        com.Parameters.Add(":UPBARCODE", OracleDbType.Varchar2).Value = "NEWORDER";
                        com.Parameters.Add(":PARTLIST_MODIFY", OracleDbType.Varchar2).Value = Value.PARTLIST_MODIFY;
                        com.Parameters.Add(":SUB_QTY", OracleDbType.Varchar2).Value = Value.SUB_QTY;
                        com.Parameters.Add(":CHT", OracleDbType.Varchar2, 4000).Value = Value.COMMENT;
                        //com.Parameters.Add(":TYPE_SUB", OracleDbType.Varchar2).Value = SparePart.TYPE_SUB;
                        com.Parameters.Add(":TYPE_SUB", OracleDbType.Varchar2).Value = Value.USE_FOR;
                        com.Parameters.Add(":TRANSPORT", OracleDbType.Varchar2).Value = Value.TRANSPORT;
                        com.Parameters.Add(":MODEL_ID", OracleDbType.Varchar2).Value = Value.MODEL_ID;
                        com.ExecuteNonQuery();
                    };
                  
                    
                }
                catch (Exception ex)
                {
                    ret = ex.Message.ToString();
                    CheckCommit = false;
                    break;
                }

            }
            if (CheckCommit)
            {
                tran.Commit();

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return ret;
        }

        public String EditOrderJig(Entitry.NewOrder NewOrder)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_ORDERJIG SET ");
            sb.Append(" CENTER_ID =:CENTER_ID,TYPE=:TYPE,QTY=:QTY,CLASSIFIER=:CLASSIFIER,PRICE=:PRICE,SUBLEDGER=:SUBLEDGER,AMOUNT=:AMOUNT");
            sb.Append(" ,DELDATE=:DELDATE,SUPPLIER=:SUPPLIER,REQ=:REQ,USE=:USE,PAY=:PAY,COUNTRY=:COUNTRY,STATUS=:STATUS,REQUESTBY=:REQUESTBY,MODEL=:MODEL");
            sb.Append(" ,PHASE=:PHASE,DEBUGDATE=:DEBUGDATE,SENDINGDATE=:SENDINGDATE,S1=:S1,S2=:S2,S3=:S3,ACTUALSUP=:ACTUALSUP,FREE=:FREE,REMARK=:REMARK,SENDINGCHECK=:SENDINGCHECK");
            sb.Append(" ,MODIFYFIX=:MODIFYFIX,CURRENCY=:CURRENCY,BUDGET=:BUDGET,PARTLIST_MODIFY=:PARTLIST_MODIFY,CHT=:CHT,TYPE_SUB=:TYPE_SUB,TRANSPORT=:TRANSPORT,MODEL_ID=:MODEL_ID,REASON_ORDER_OUTSIDE=:REASON_ORDER_OUTSIDE,INSPECTION=:INSPECTION,TDM_JOIN_ID=:TDM_JOIN_ID,TDM_TYPE_JIG=:TDM_TYPE_JIG");
            sb.Append(" ,URGENT=:URGENT,URGENT_RESON=:URGENT_RESON");
            sb.Append("  WHERE T_STJIG_ORDERJIG.ORDER_ID='" + NewOrder.ORDER_ID + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":CENTER_ID", OracleDbType.Varchar2).Value = NewOrder.CENTER_ID;
                    com.Parameters.Add(":TYPE", OracleDbType.Varchar2).Value = NewOrder.TYPE;
                    com.Parameters.Add(":QTY", OracleDbType.Varchar2).Value = NewOrder.QTY;
                    com.Parameters.Add(":CLASSIFIER", OracleDbType.Varchar2).Value = NewOrder.CLASSIFIER;
                    com.Parameters.Add(":PRICE", OracleDbType.Varchar2).Value = NewOrder.PRICE;
                    com.Parameters.Add(":SUBLEDGER", OracleDbType.Varchar2).Value = NewOrder.SUBLEDGER;
                    com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2).Value = NewOrder.AMOUNT;
                    com.Parameters.Add(":DELDATE", OracleDbType.Varchar2).Value = NewOrder.DELDATE;
                    com.Parameters.Add(":SUPPLIER", OracleDbType.Varchar2).Value = NewOrder.SUPPLIER;
                    com.Parameters.Add(":REQ", OracleDbType.Varchar2).Value = NewOrder.REQ;
                    com.Parameters.Add(":USE", OracleDbType.Varchar2).Value = NewOrder.USE;
                    com.Parameters.Add(":PAY", OracleDbType.Varchar2).Value = NewOrder.PAY;
                    com.Parameters.Add(":COUNTRY", OracleDbType.Varchar2).Value = NewOrder.COUNTRY;
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = NewOrder.STATUS;
                    com.Parameters.Add(":REQUESTBY", OracleDbType.Varchar2).Value = NewOrder.REQUESTBY;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = NewOrder.MODEL;
                    com.Parameters.Add(":PHASE", OracleDbType.Varchar2).Value = NewOrder.PHASE;
                    com.Parameters.Add(":DEBUGDATE", OracleDbType.Varchar2).Value = NewOrder.DEBUGDATE;
                    com.Parameters.Add(":SENDINGDATE", OracleDbType.Varchar2).Value = NewOrder.SENDINGDATE;
                    com.Parameters.Add(":S1", OracleDbType.Varchar2).Value = NewOrder.S1;
                    com.Parameters.Add(":S2", OracleDbType.Varchar2).Value = NewOrder.S2;
                    com.Parameters.Add(":S3", OracleDbType.Varchar2).Value = NewOrder.S3;
                    com.Parameters.Add(":ACTUALSUP", OracleDbType.Varchar2).Value = NewOrder.ACTUALSUP;
                    com.Parameters.Add(":FREE", OracleDbType.Varchar2).Value = NewOrder.FREE;
                    com.Parameters.Add(":REMARK", OracleDbType.Varchar2).Value = NewOrder.REMARK;
                    com.Parameters.Add(":SENDINGCHECK", OracleDbType.Varchar2).Value = NewOrder.SENDINGCHECK;
                    com.Parameters.Add(":MODIFYFIX", OracleDbType.Varchar2).Value = NewOrder.MODIFYFIX;
                    com.Parameters.Add(":CURRENCY", OracleDbType.Varchar2).Value = NewOrder.CURRENCY;
                    com.Parameters.Add(":BUDGET", OracleDbType.Varchar2).Value = NewOrder.BUDGET;
                    com.Parameters.Add(":PARTLIST_MODIFY", OracleDbType.Varchar2).Value = NewOrder.PARTLIST_MODIFY;
                    com.Parameters.Add(":CHT", OracleDbType.Varchar2).Value = NewOrder.COMMENT;
                    com.Parameters.Add(":TYPE_SUB", OracleDbType.Varchar2).Value = NewOrder.TYPE_SUB;
                    com.Parameters.Add(":TRANSPORT", OracleDbType.Varchar2).Value = NewOrder.TRANSPORT;
                    com.Parameters.Add(":MODEL_ID", OracleDbType.Varchar2).Value = NewOrder.MODEL_ID;
                    com.Parameters.Add(":REASON_ORDER_OUTSIDE", OracleDbType.Varchar2).Value = NewOrder.REASON_ORDER_OUTSIDE;
                    com.Parameters.Add(":INSPECTION", OracleDbType.Varchar2).Value = NewOrder.INSPECTION;
                    com.Parameters.Add(":TDM_JOIN_ID", OracleDbType.Varchar2).Value = NewOrder.TDM_JOIN_ID;
                    com.Parameters.Add(":TDM_TYPE_JIG", OracleDbType.Varchar2).Value = NewOrder.TDM_TYPE_JIG;
                    com.Parameters.Add(":URGENT", OracleDbType.Varchar2).Value = NewOrder.URGENT;
                    com.Parameters.Add(":URGENT_RESON", OracleDbType.Varchar2).Value = NewOrder.URGENT_RESON;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }

        }

        public String EditOrderECNJig(Entitry.NewOrder NewOrder)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_ORDERJIG SET ");
            sb.Append(" CENTER_ID =:CENTER_ID,TYPE=:TYPE,QTY=:QTY,CLASSIFIER=:CLASSIFIER,PRICE=:PRICE,SUBLEDGER=:SUBLEDGER,AMOUNT=:AMOUNT");
            sb.Append(" ,DELDATE=:DELDATE,SUPPLIER=:SUPPLIER,REQ=:REQ,USE=:USE,PAY=:PAY,COUNTRY=:COUNTRY,STATUS=:STATUS,REQUESTBY=:REQUESTBY,MODEL=:MODEL");
            sb.Append(" ,PHASE=:PHASE,DEBUGDATE=:DEBUGDATE,SENDINGDATE=:SENDINGDATE,S1=:S1,S2=:S2,S3=:S3,ACTUALSUP=:ACTUALSUP,FREE=:FREE,REMARK=:REMARK,SENDINGCHECK=:SENDINGCHECK");
            sb.Append(" ,MODIFYFIX=:MODIFYFIX,CURRENCY=:CURRENCY,BUDGET=:BUDGET,PARTLIST_MODIFY=:PARTLIST_MODIFY,CHT=:CHT,TYPE_SUB=:TYPE_SUB,TRANSPORT=:TRANSPORT,MODEL_ID=:MODEL_ID,REASON_ORDER_OUTSIDE=:REASON_ORDER_OUTSIDE,INSPECTION=:INSPECTION");
            sb.Append("  WHERE T_STJIG_ORDERJIG.ORDER_ID='" + NewOrder.ORDER_ID + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":CENTER_ID", OracleDbType.Varchar2).Value = NewOrder.CENTER_ID;
                    com.Parameters.Add(":TYPE", OracleDbType.Varchar2).Value = NewOrder.TYPE;
                    com.Parameters.Add(":QTY", OracleDbType.Varchar2).Value = NewOrder.QTY;
                    com.Parameters.Add(":CLASSIFIER", OracleDbType.Varchar2).Value = NewOrder.CLASSIFIER;
                    com.Parameters.Add(":PRICE", OracleDbType.Varchar2).Value = NewOrder.PRICE;
                    com.Parameters.Add(":SUBLEDGER", OracleDbType.Varchar2).Value = NewOrder.SUBLEDGER;
                    com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2).Value = NewOrder.AMOUNT;
                    com.Parameters.Add(":DELDATE", OracleDbType.Varchar2).Value = NewOrder.DELDATE;
                    com.Parameters.Add(":SUPPLIER", OracleDbType.Varchar2).Value = NewOrder.SUPPLIER;
                    com.Parameters.Add(":REQ", OracleDbType.Varchar2).Value = NewOrder.REQ;
                    com.Parameters.Add(":USE", OracleDbType.Varchar2).Value = NewOrder.USE;
                    com.Parameters.Add(":PAY", OracleDbType.Varchar2).Value = NewOrder.PAY;
                    com.Parameters.Add(":COUNTRY", OracleDbType.Varchar2).Value = NewOrder.COUNTRY;
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = NewOrder.STATUS;
                    com.Parameters.Add(":REQUESTBY", OracleDbType.Varchar2).Value = NewOrder.REQUESTBY;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = NewOrder.MODEL;
                    com.Parameters.Add(":PHASE", OracleDbType.Varchar2).Value = NewOrder.PHASE;
                    com.Parameters.Add(":DEBUGDATE", OracleDbType.Varchar2).Value = NewOrder.DEBUGDATE;
                    com.Parameters.Add(":SENDINGDATE", OracleDbType.Varchar2).Value = NewOrder.SENDINGDATE;
                    com.Parameters.Add(":S1", OracleDbType.Varchar2).Value = NewOrder.S1;
                    com.Parameters.Add(":S2", OracleDbType.Varchar2).Value = NewOrder.S2;
                    com.Parameters.Add(":S3", OracleDbType.Varchar2).Value = NewOrder.S3;
                    com.Parameters.Add(":ACTUALSUP", OracleDbType.Varchar2).Value = NewOrder.ACTUALSUP;
                    com.Parameters.Add(":FREE", OracleDbType.Varchar2).Value = NewOrder.FREE;
                    com.Parameters.Add(":REMARK", OracleDbType.Varchar2).Value = NewOrder.REMARK;
                    com.Parameters.Add(":SENDINGCHECK", OracleDbType.Varchar2).Value = NewOrder.SENDINGCHECK;
                    com.Parameters.Add(":MODIFYFIX", OracleDbType.Varchar2).Value = NewOrder.MODIFYFIX;
                    com.Parameters.Add(":CURRENCY", OracleDbType.Varchar2).Value = NewOrder.CURRENCY;
                    com.Parameters.Add(":BUDGET", OracleDbType.Varchar2).Value = NewOrder.BUDGET;
                    com.Parameters.Add(":PARTLIST_MODIFY", OracleDbType.Varchar2).Value = NewOrder.PARTLIST_MODIFY;
                    com.Parameters.Add(":CHT", OracleDbType.Varchar2).Value = NewOrder.COMMENT;
                    com.Parameters.Add(":TYPE_SUB", OracleDbType.Varchar2).Value = NewOrder.TYPE_SUB;
                    com.Parameters.Add(":TRANSPORT", OracleDbType.Varchar2).Value = NewOrder.TRANSPORT;
                    com.Parameters.Add(":MODEL_ID", OracleDbType.Varchar2).Value = NewOrder.MODEL_ID;
                    com.Parameters.Add(":REASON_ORDER_OUTSIDE", OracleDbType.Varchar2).Value = NewOrder.REASON_ORDER_OUTSIDE;
                    com.Parameters.Add(":INSPECTION", OracleDbType.Varchar2).Value = NewOrder.INSPECTION;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }

        }

        public string EditOrderJigSparePart(Entitry.OrderSparePart NewOrder)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_ORDERJIG_SPARE SET ");
            sb.Append(" JIGCODE=:JIGCODE,JIGNAME=:JIGNAME,TYPE=:TYPE,QTY=:QTY,CLASSIFIER=:CLASSIFIER,PRICE=:PRICE,SUBLEDGER=:SUBLEDGER,AMOUNT=:AMOUNT");
            sb.Append(" ,DELDATE=:DELDATE,SUPPLIER=:SUPPLIER,REQ=:REQ,USE=:USE,PAY=:PAY,COUNTRY=:COUNTRY,STATUS=:STATUS,REQUESTBY=:REQUESTBY,MODEL=:MODEL");
            sb.Append(" ,PHASE=:PHASE,DEBUGDATE=:DEBUGDATE,SENDINGDATE=:SENDINGDATE,S1=:S1,S2=:S2,S3=:S3,ACTUALSUP=:ACTUALSUP,FREE=:FREE,REMARK=:REMARK,SENDINGCHECK=:SENDINGCHECK");
            sb.Append(" ,MODIFYFIX=:MODIFYFIX,CURRENCY=:CURRENCY,BUDGET=:BUDGET,PARTLIST_MODIFY=:PARTLIST_MODIFY,CHT=:CHT,TYPE_SUB=:TYPE_SUB,TRANSPORT=:TRANSPORT,MODEL_ID=:MODEL_ID,SUB_QTY=:SUB_QTY");
            sb.Append("  WHERE T_STJIG_ORDERJIG_SPARE.ORDER_ID='" + NewOrder.ORDER_ID + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    //  com.Parameters.Add(":CENTER_ID", OracleDbType.Varchar2, 255).Value = NewOrder.CENTER_ID;
                    com.Parameters.Add(":JIGCODE", OracleDbType.Varchar2).Value = NewOrder.JIGCODE;
                    com.Parameters.Add(":JIGNAME", OracleDbType.Varchar2).Value = NewOrder.JIGNAME;
                    com.Parameters.Add(":TYPE", OracleDbType.Varchar2).Value = NewOrder.TYPE;
                    com.Parameters.Add(":QTY", OracleDbType.Varchar2).Value = NewOrder.QTY;
                    com.Parameters.Add(":CLASSIFIER", OracleDbType.Varchar2).Value = NewOrder.CLASSIFIER;
                    com.Parameters.Add(":PRICE", OracleDbType.Varchar2).Value = NewOrder.PRICE;
                    com.Parameters.Add(":SUBLEDGER", OracleDbType.Varchar2).Value = NewOrder.SUBLEDGER;
                    com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2).Value = NewOrder.AMOUNT;
                    com.Parameters.Add(":DELDATE", OracleDbType.Varchar2).Value = NewOrder.DELDATE;
                    com.Parameters.Add(":SUPPLIER", OracleDbType.Varchar2).Value = NewOrder.SUPPLIER;
                    com.Parameters.Add(":REQ", OracleDbType.Varchar2).Value = NewOrder.REQ;
                    com.Parameters.Add(":USE", OracleDbType.Varchar2).Value = NewOrder.USE;
                    com.Parameters.Add(":PAY", OracleDbType.Varchar2).Value = NewOrder.PAY;
                    com.Parameters.Add(":COUNTRY", OracleDbType.Varchar2).Value = NewOrder.COUNTRY;
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = NewOrder.STATUS;
                    com.Parameters.Add(":REQUESTBY", OracleDbType.Varchar2).Value = NewOrder.REQUESTBY;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = NewOrder.MODEL;
                    com.Parameters.Add(":PHASE", OracleDbType.Varchar2).Value = NewOrder.PHASE;
                    com.Parameters.Add(":DEBUGDATE", OracleDbType.Varchar2).Value = NewOrder.DEBUGDATE;
                    com.Parameters.Add(":SENDINGDATE", OracleDbType.Varchar2).Value = NewOrder.SENDINGDATE;
                    com.Parameters.Add(":S1", OracleDbType.Varchar2).Value = NewOrder.S1;
                    com.Parameters.Add(":S2", OracleDbType.Varchar2).Value = NewOrder.S2;
                    com.Parameters.Add(":S3", OracleDbType.Varchar2).Value = NewOrder.S3;
                    com.Parameters.Add(":ACTUALSUP", OracleDbType.Varchar2).Value = NewOrder.ACTUALSUP;
                    com.Parameters.Add(":FREE", OracleDbType.Varchar2).Value = NewOrder.FREE;
                    com.Parameters.Add(":REMARK", OracleDbType.Varchar2).Value = NewOrder.REMARK;
                    com.Parameters.Add(":SENDINGCHECK", OracleDbType.Varchar2).Value = NewOrder.SENDINGCHECK;
                    com.Parameters.Add(":MODIFYFIX", OracleDbType.Varchar2).Value = NewOrder.MODIFYFIX;
                    com.Parameters.Add(":CURRENCY", OracleDbType.Varchar2).Value = NewOrder.CURRENCY;
                    com.Parameters.Add(":BUDGET", OracleDbType.Varchar2).Value = NewOrder.BUDGET;
                    com.Parameters.Add(":PARTLIST_MODIFY", OracleDbType.Varchar2).Value = NewOrder.PARTLIST_MODIFY;
                    com.Parameters.Add(":CHT", OracleDbType.Varchar2, 4000).Value = NewOrder.COMMENT;
                    // com.Parameters.Add(":TYPE_SUB", OracleDbType.Varchar2).Value = NewOrder.TYPE_SUB;
                    com.Parameters.Add(":TYPE_SUB", OracleDbType.Varchar2).Value = NewOrder.USE_FOR;
                    com.Parameters.Add(":TRANSPORT", OracleDbType.Varchar2).Value = NewOrder.TRANSPORT;
                    com.Parameters.Add(":MODEL_ID", OracleDbType.Varchar2).Value = NewOrder.MODEL_ID;
                    com.Parameters.Add(":SUB_QTY", OracleDbType.Varchar2).Value = NewOrder.SUB_QTY;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }

        }


        public string EditOrderOrderInstrumentTool(List<Entitry.OrderSparePart> ListSparePart)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
          
            Boolean CheckCommit = true;
            string ret = "OK";

            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in ListSparePart)
            {
                try
                {
                    sb.Remove(0, sb.Length);
                    sb.Append("UPDATE T_STJIG_ORDERJIG_SPARE SET ");
                    sb.Append(" JIGCODE=:JIGCODE,JIGNAME=:JIGNAME,TYPE=:TYPE,QTY=:QTY,CLASSIFIER=:CLASSIFIER,PRICE=:PRICE,SUBLEDGER=:SUBLEDGER,AMOUNT=:AMOUNT");
                    sb.Append(" ,DELDATE=:DELDATE,SUPPLIER=:SUPPLIER,REQ=:REQ,USE=:USE,PAY=:PAY,COUNTRY=:COUNTRY,STATUS=:STATUS,REQUESTBY=:REQUESTBY,MODEL=:MODEL");
                    sb.Append(" ,PHASE=:PHASE,DEBUGDATE=:DEBUGDATE,SENDINGDATE=:SENDINGDATE,S1=:S1,S2=:S2,S3=:S3,ACTUALSUP=:ACTUALSUP,FREE=:FREE,REMARK=:REMARK,SENDINGCHECK=:SENDINGCHECK");
                    sb.Append(" ,MODIFYFIX=:MODIFYFIX,CURRENCY=:CURRENCY,BUDGET=:BUDGET,PARTLIST_MODIFY=:PARTLIST_MODIFY,CHT=:CHT,TYPE_SUB=:TYPE_SUB,TRANSPORT=:TRANSPORT,MODEL_ID=:MODEL_ID,SUB_QTY=:SUB_QTY");
                    sb.Append("  WHERE T_STJIG_ORDERJIG_SPARE.ORDER_ID='" + Value.ORDER_ID + "'");

                    using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                    {
                        //  com.Parameters.Add(":CENTER_ID", OracleDbType.Varchar2, 255).Value = NewOrder.CENTER_ID;
                        com.Parameters.Add(":JIGCODE", OracleDbType.Varchar2).Value = Value.JIGCODE;
                        com.Parameters.Add(":JIGNAME", OracleDbType.Varchar2).Value = Value.JIGNAME;
                        com.Parameters.Add(":TYPE", OracleDbType.Varchar2).Value = Value.TYPE;
                        com.Parameters.Add(":QTY", OracleDbType.Varchar2).Value = Value.QTY;
                        com.Parameters.Add(":CLASSIFIER", OracleDbType.Varchar2).Value = Value.CLASSIFIER;
                        com.Parameters.Add(":PRICE", OracleDbType.Varchar2).Value = Value.PRICE;
                        com.Parameters.Add(":SUBLEDGER", OracleDbType.Varchar2).Value = Value.SUBLEDGER;
                        com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2).Value = Value.AMOUNT;
                        com.Parameters.Add(":DELDATE", OracleDbType.Varchar2).Value = Value.DELDATE;
                        com.Parameters.Add(":SUPPLIER", OracleDbType.Varchar2).Value = Value.SUPPLIER;
                        com.Parameters.Add(":REQ", OracleDbType.Varchar2).Value = Value.REQ;
                        com.Parameters.Add(":USE", OracleDbType.Varchar2).Value = Value.USE;
                        com.Parameters.Add(":PAY", OracleDbType.Varchar2).Value = Value.PAY;
                        com.Parameters.Add(":COUNTRY", OracleDbType.Varchar2).Value = Value.COUNTRY;
                        com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = Value.STATUS;
                        com.Parameters.Add(":REQUESTBY", OracleDbType.Varchar2).Value = Value.REQUESTBY;
                        com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = Value.MODEL;
                        com.Parameters.Add(":PHASE", OracleDbType.Varchar2).Value = Value.PHASE;
                        com.Parameters.Add(":DEBUGDATE", OracleDbType.Varchar2).Value = Value.DEBUGDATE;
                        com.Parameters.Add(":SENDINGDATE", OracleDbType.Varchar2).Value = Value.SENDINGDATE;
                        com.Parameters.Add(":S1", OracleDbType.Varchar2).Value = Value.S1;
                        com.Parameters.Add(":S2", OracleDbType.Varchar2).Value = Value.S2;
                        com.Parameters.Add(":S3", OracleDbType.Varchar2).Value = Value.S3;
                        com.Parameters.Add(":ACTUALSUP", OracleDbType.Varchar2).Value = Value.ACTUALSUP;
                        com.Parameters.Add(":FREE", OracleDbType.Varchar2).Value = Value.FREE;
                        com.Parameters.Add(":REMARK", OracleDbType.Varchar2).Value = Value.REMARK;
                        com.Parameters.Add(":SENDINGCHECK", OracleDbType.Varchar2).Value = Value.SENDINGCHECK;
                        com.Parameters.Add(":MODIFYFIX", OracleDbType.Varchar2).Value = Value.MODIFYFIX;
                        com.Parameters.Add(":CURRENCY", OracleDbType.Varchar2).Value = Value.CURRENCY;
                        com.Parameters.Add(":BUDGET", OracleDbType.Varchar2).Value = Value.BUDGET;
                        com.Parameters.Add(":PARTLIST_MODIFY", OracleDbType.Varchar2).Value = Value.PARTLIST_MODIFY;
                        com.Parameters.Add(":CHT", OracleDbType.Varchar2).Value = Value.COMMENT;
                        // com.Parameters.Add(":TYPE_SUB", OracleDbType.Varchar2).Value = NewOrder.TYPE_SUB;
                        com.Parameters.Add(":TYPE_SUB", OracleDbType.Varchar2).Value = Value.USE_FOR;
                        com.Parameters.Add(":TRANSPORT", OracleDbType.Varchar2).Value = Value.TRANSPORT;
                        com.Parameters.Add(":MODEL_ID", OracleDbType.Varchar2).Value = Value.MODEL_ID;
                        com.Parameters.Add(":SUB_QTY", OracleDbType.Varchar2).Value = Value.SUB_QTY;
                        com.ExecuteNonQuery();
                    };

                }
                catch (Exception ex)
                {
                    ret = ex.Message.ToString();
                    CheckCommit = false;
                    break;
                }
                
            }
            if (CheckCommit)
            {
                tran.Commit();

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return ret;
        }


        public bool UpdateDueDateJig(String DueDate,String OrderID)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_ORDERJIG SET ");
            sb.Append(" CHANG_DUE=:CHANG_DUE"); 
            sb.Append("  WHERE T_STJIG_ORDERJIG.ORDER_ID='" + OrderID + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    //  com.Parameters.Add(":CENTER_ID", OracleDbType.Varchar2, 255).Value = NewOrder.CENTER_ID;
                    com.Parameters.Add(":CHANG_DUE", OracleDbType.Varchar2).Value = DueDate; 
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }

        }
        public bool UpdateDueDateSpare(String DueDate, String OrderID)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_ORDERJIG_SPARE SET ");
            sb.Append(" CHANG_DUE=:CHANG_DUE");
            sb.Append("  WHERE T_STJIG_ORDERJIG_SPARE.ORDER_ID='" + OrderID + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    //  com.Parameters.Add(":CENTER_ID", OracleDbType.Varchar2, 255).Value = NewOrder.CENTER_ID;
                    com.Parameters.Add(":CHANG_DUE", OracleDbType.Varchar2).Value = DueDate;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }

        }

        public bool SetBudgetActual(String BudgetCode, String Model, String Month,String  BudgetActual)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);
            
            sb.Append(" Update T_STJIG_CONTROL_BUDGET set m" + Month + "a = nvl(m" + Month + "a,0) + "+BudgetActual+"");
            sb.Append(" where  model = '" + Model + "' and BUDGET_CODE='" + BudgetCode + "'");

            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                { 
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }

        } 
        public bool ReturnBudgetActual(String BudgetCode, String Model, String Month, String BudgetActual)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);

            sb.Append(" Update T_STJIG_CONTROL_BUDGET set m" + Month + "a = nvl(m" + Month + "a,0) - " + BudgetActual + "");
            sb.Append(" where  model = '" + Model + "' and BUDGET_CODE='" + BudgetCode + "'");

            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }

        }


        public bool SetBudgetActualEP(String BudgetCode, String Model, String Month, String BudgetActual,String Year)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);

            sb.Append(" Update T_STJIG_CONTROL_BUDGET_EP set m" + Month + "a = nvl(m" + Month + "a,0) + " + BudgetActual + "");
            sb.Append(" where  YEAR_BUDGET = '" + Year + "' and BUDGET_CODE='" + BudgetCode + "' AND MODEL = '"+Model+"'");

            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }

        }
        public bool ReturnBudgetActualEP(String BudgetCode, String Model, String Month, String BudgetActual, String Year)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);

            sb.Append(" Update T_STJIG_CONTROL_BUDGET_EP set m" + Month + "a = nvl(m" + Month + "a,0) - " + BudgetActual + "");
            sb.Append(" where  YEAR_BUDGET = '" + Year + "' and BUDGET_CODE='" + BudgetCode + "' AND MODEL = '" + Model + "'");

            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }

        }
        public bool DeleteBudgetActual(String BudgetCode, String Model, String Month, String BudgetActual)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);

            sb.Append(" Update T_STJIG_CONTROL_BUDGET set m" + Month + "a = m" + Month + "a - " + BudgetActual + "");
            sb.Append(" where  model = '" + Model + "' and BUDGET_CODE='" + BudgetCode + "'");

            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }

        }
        public bool DeleteBudgetActualEP(String BudgetCode, String Model, String Month, String BudgetActual,String Year)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);

            sb.Append(" Update T_STJIG_CONTROL_BUDGET_EP set m" + Month + "a = m" + Month + "a - " + BudgetActual + "");
            sb.Append(" where  YEAR_BUDGET = '" + Year + "' and BUDGET_CODE='" + BudgetCode + "' AND MODEL = '"+Model+"'");

            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }

        }
        public string DeleteOrderModify(String REMARK_MODIFYJIG)
        {
            OracleTransaction tran = null;
            var con = Model.CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_STOCK SET  MODIFYJIG =:MODIFYJIG, REMARK_MODIFYJIG =:REMARK_MODIFYJIG WHERE REMARK_MODIFYJIG = '" + REMARK_MODIFYJIG + "'";
            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {

                    com.Parameters.Add(":MODIFYJIG", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":REMARK_MODIFYJIG", OracleDbType.Varchar2).Value = string.Empty;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }
        }

        public string SetModifyJjig(List<Entitry.Modify> Modify)
        {
            Model.Stock.SetNotModify SetNotModify = new Stock.SetNotModify();
            OracleTransaction tran = null;
            string Ret = "true";
            Boolean CheckRegister = true;
            var con = Model.CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();

            foreach (var Value in Modify)
            {
                {
                    string strSQL = null;
                    strSQL = @"UPDATE T_STJIG_STOCK SET  MODIFYJIG =:MODIFYJIG, REMARK_MODIFYJIG =:REMARK_MODIFYJIG,PLAN_MODIFYJIG=:PLAN_MODIFYJIG WHERE STOCK_ID = '" + Value.STOCK_ID + "'";
                    try
                    {
                        using (OracleCommand com = new OracleCommand(strSQL, con))
                        {
                            
                            com.Parameters.Add(":MODIFYJIG", OracleDbType.Varchar2).Value = "Modify";
                            com.Parameters.Add(":REMARK_MODIFYJIG", OracleDbType.Varchar2).Value = Value.ORDER_ID;
                            com.Parameters.Add(":PLAN_MODIFYJIG", OracleDbType.Varchar2).Value = string.Empty;
                            com.ExecuteNonQuery();
                        };
                    }
                    catch (Exception ex)
                    {
                        Ret = ex.Message;
                        CheckRegister = false;
                        break;
                    }
                }
                //SetNotModify.NotModify(Value.STOCK_ID, string.Empty);
                
            }
            if (CheckRegister)
            {
                tran.Commit();

            }
            else
            {
                tran.Rollback();
            }
            con.Close();

            return Ret;
        }
    }
}