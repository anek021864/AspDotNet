using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Master.Order
{
    public class Order
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        BindData BindData = new BindData();

      

        public DataTable selectOrder(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" Select");
            sb.Append("  T_STJIG_ORDERJIG.PRNUMBER,T_STJIG_ORDERJIG.UPDRAWING,T_STJIG_ORDERJIG.BUDGET,T_STJIG_ORDERJIG.MODIFYFIX,T_STJIG_ORDERJIG.ORDER_ID,T_STJIG_ORDERJIG.CENTER_ID,T_STJIG_ORDERJIG.TYPE,T_STJIG_ORDERJIG.QTY,T_STJIG_ORDERJIG.CLASSIFIER,T_STJIG_ORDERJIG.PRICE,T_STJIG_ORDERJIG.SUBLEDGER,T_STJIG_ORDERJIG.AMOUNT,T_STJIG_ORDERJIG.DELDATE,T_STJIG_ORDERJIG.SUPPLIER");
            sb.Append(",T_STJIG_ORDERJIG.REQ,T_STJIG_ORDERJIG.USE,T_STJIG_ORDERJIG.PAY,T_STJIG_ORDERJIG.COUNTRY,T_STJIG_ORDERJIG.STATUS,T_STJIG_ORDERJIG.REQUESTBY,T_STJIG_ORDERJIG.MODEL,T_STJIG_ORDERJIG.PHASE,T_STJIG_ORDERJIG.DEBUGDATE,T_STJIG_ORDERJIG.SENDINGDATE");
            sb.Append(",T_STJIG_ORDERJIG.S1,T_STJIG_ORDERJIG.S2,T_STJIG_ORDERJIG.S3,T_STJIG_ORDERJIG.ACTUALSUP,T_STJIG_ORDERJIG.FREE,T_STJIG_ORDERJIG.REMARK,T_STJIG_ORDERJIG.STATUS");
            sb.Append(",T_STJIG_CENTER.IMAGE,T_STJIG_CENTER.STATUS as STATUS_CENTER,T_STJIG_CENTER.JIG_NAME,T_STJIG_CENTER.JIG_CODE,T_STJIG_CENTER.REV,T_STJIG_CENTER.CATGORY,T_STJIG_CENTER.DATEAPPROVE,T_STJIG_CENTER.CENTER_ID,T_STJIG_CENTER.DESIGNER");
            sb.Append(",T_STJIG_CENTER.MODIFIER,T_STJIG_CENTER.DRAWING,T_STJIG_CENTER.MODIFYDATE,T_STJIG_ORDERJIG.SENDINGCHECK,T_STJIG_ORDERJIG.DATEORDER,T_STJIG_ORDERJIG.REQUESTBY,SD1.FIRST_NAME,CURRENCY,ACTUC_PRICE,ACTUC_SUPP_NAME,PROMISED_DATE");
            sb.Append(",S1.SUP_ID AS SUP_ID1,S1.SUP_NAME AS SUP_NAME1,S1.COUNTRY AS COUNTRY1");
            sb.Append(",S2.SUP_ID AS SUP_ID2,S2.SUP_NAME AS SUP_NAME2,S2.COUNTRY AS COUNTRY2");
            sb.Append(",S3.SUP_ID AS SUP_ID3,S3.SUP_NAME AS SUP_NAME3,S3.COUNTRY AS COUNTRY3");
            sb.Append(",S4.SUP_ID AS SUP_ID4,S4.SUP_NAME AS SUP_NAME4,S4.COUNTRY AS COUNTRY4");
            sb.Append(",SD2.FIRST_NAME AS SENDINGCHECK1,T_STJIG_ORDERJIG.CHECKORDERDATE,SD1.FIRST_NAME AS ORDER_BY ");
            sb.Append(" from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
            sb.Append(" LEFT  JOIN T_STJIG_MEMBER SD1 ON T_STJIG_ORDERJIG.REQUESTBY = SD1.EMPNO");
            sb.Append(" LEFT  JOIN T_STJIG_MEMBER SD2 ON T_STJIG_ORDERJIG.SENDINGCHECK = SD2.EMPNO");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S1 ON T_STJIG_ORDERJIG.SUPPLIER = S1.SUP_ID");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S2 ON T_STJIG_ORDERJIG.S1 = S2.SUP_ID");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S3 ON T_STJIG_ORDERJIG.S2 = S3.SUP_ID");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S4 ON T_STJIG_ORDERJIG.S3 = S4.SUP_ID");
           
            if (Column != "0")
            {
                sb.Append("WHERE T_STJIG_ORDERJIG." + Column + " like '%" + Keyword + "%' ");
            }
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable selectManualOrder(String Column, String Keyword)
        {
              sb.Remove(0, sb.Length);
            sb.Append(" Select");
            sb.Append(" T_STJIG_ORDERJIG.BUDGET,T_STJIG_ORDERJIG.MODIFYFIX,T_STJIG_ORDERJIG.ORDER_ID,T_STJIG_ORDERJIG.CENTER_ID,T_STJIG_ORDERJIG.TYPE,T_STJIG_ORDERJIG.QTY,T_STJIG_ORDERJIG.CLASSIFIER,T_STJIG_ORDERJIG.PRICE,T_STJIG_ORDERJIG.SUBLEDGER,T_STJIG_ORDERJIG.AMOUNT,T_STJIG_ORDERJIG.DELDATE,T_STJIG_ORDERJIG.SUPPLIER");
            sb.Append(",T_STJIG_ORDERJIG.REQ,T_STJIG_ORDERJIG.USE,T_STJIG_ORDERJIG.PAY,T_STJIG_ORDERJIG.COUNTRY,T_STJIG_ORDERJIG.STATUS,T_STJIG_ORDERJIG.REQUESTBY,T_STJIG_ORDERJIG.MODEL,T_STJIG_ORDERJIG.PHASE,T_STJIG_ORDERJIG.DEBUGDATE,T_STJIG_ORDERJIG.SENDINGDATE");
            sb.Append(",T_STJIG_ORDERJIG.S1,T_STJIG_ORDERJIG.S2,T_STJIG_ORDERJIG.S3,T_STJIG_ORDERJIG.ACTUALSUP,T_STJIG_ORDERJIG.FREE,T_STJIG_ORDERJIG.REMARK,T_STJIG_ORDERJIG.STATUS");
            sb.Append(",T_STJIG_CENTER.IMAGE,T_STJIG_CENTER.STATUS as STATUS_CENTER,T_STJIG_CENTER.JIG_NAME,T_STJIG_CENTER.JIG_CODE,T_STJIG_CENTER.REV,T_STJIG_CENTER.CATGORY,T_STJIG_CENTER.DATEAPPROVE,T_STJIG_CENTER.CENTER_ID,T_STJIG_CENTER.DESIGNER");
            sb.Append(",T_STJIG_CENTER.MODIFIER,T_STJIG_CENTER.DRAWING,T_STJIG_CENTER.MODIFYDATE,T_STJIG_ORDERJIG.SENDINGCHECK,T_STJIG_ORDERJIG.DATEORDER,T_STJIG_ORDERJIG.REQUESTBY,SD1.FIRST_NAME,CURRENCY,ACTUC_PRICE,ACTUC_SUPP_NAME,PROMISED_DATE");
            sb.Append(",S1.SUP_ID AS SUP_ID1,S1.SUP_NAME AS SUP_NAME1,S1.COUNTRY AS COUNTRY1");
            sb.Append(",S2.SUP_ID AS SUP_ID2,S2.SUP_NAME AS SUP_NAME2,S2.COUNTRY AS COUNTRY2");
            sb.Append(",S3.SUP_ID AS SUP_ID3,S3.SUP_NAME AS SUP_NAME3,S3.COUNTRY AS COUNTRY3");
            sb.Append(",S4.SUP_ID AS SUP_ID4,S4.SUP_NAME AS SUP_NAME4,S4.COUNTRY AS COUNTRY4");
            sb.Append(",SD2.FIRST_NAME AS SENDINGCHECK1,T_STJIG_ORDERJIG.CHECKORDERDATE");
            sb.Append(" from T_STJIG_ORDERJIG LEFT  JOIN T_STJIG_CENTER ON T_STJIG_ORDERJIG.CENTER_ID = T_STJIG_CENTER.CENTER_ID ");
            sb.Append(" LEFT  JOIN T_STJIG_MEMBER SD1 ON T_STJIG_ORDERJIG.REQUESTBY = SD1.EMPNO");
            sb.Append(" LEFT  JOIN T_STJIG_MEMBER SD2 ON T_STJIG_ORDERJIG.SENDINGCHECK = SD2.EMPNO");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S1 ON T_STJIG_ORDERJIG.SUPPLIER = S1.SUP_ID");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S2 ON T_STJIG_ORDERJIG.S1 = S2.SUP_ID");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S3 ON T_STJIG_ORDERJIG.S2 = S3.SUP_ID");
            sb.Append(" LEFT  JOIN T_STJIG_SUPPLIER S4 ON T_STJIG_ORDERJIG.S3 = S4.SUP_ID");
            sb.Append(" WHERE T_STJIG_ORDERJIG.BUDGET = 'Current'");
            if (Column != "0")
            {
                sb.Append("  and T_STJIG_ORDERJIG." + Column + " like '%" + Keyword + "%' ");
            }
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        
        public String EditOrderJig(Entitry.NewOrder NewOrder)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_ORDERJIG SET ");
            sb.Append(" TYPE=:TYPE,QTY=:QTY,CLASSIFIER=:CLASSIFIER,PRICE=:PRICE,SUBLEDGER=:SUBLEDGER,AMOUNT=:AMOUNT");
            sb.Append(" ,DELDATE=:DELDATE,SUPPLIER=:SUPPLIER,REQ=:REQ,USE=:USE,PAY=:PAY,COUNTRY=:COUNTRY,MODEL=:MODEL");
            sb.Append(" ,PHASE=:PHASE,DEBUGDATE=:DEBUGDATE,SENDINGDATE=:SENDINGDATE,S1=:S1,S2=:S2,S3=:S3,ACTUALSUP=:ACTUALSUP,FREE=:FREE,REMARK=:REMARK");
            sb.Append(" ,MODIFYFIX=:MODIFYFIX,CURRENCY=:CURRENCY");
            sb.Append("  WHERE T_STJIG_ORDERJIG.ORDER_ID='" + NewOrder.ORDER_ID + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":TYPE", OracleDbType.Varchar2).Value = NewOrder.TYPE;
                    com.Parameters.Add(":QTY", OracleDbType.Varchar2).Value = NewOrder.QTY;
                    com.Parameters.Add(":CLASSIFIER", OracleDbType.Varchar2).Value = NewOrder.CLASSIFIER;
                    com.Parameters.Add(":PRICE", OracleDbType.Varchar2).Value = NewOrder.PRICE;
                    com.Parameters.Add(":SUBLEDGER", OracleDbType.Varchar2).Value = NewOrder.SUBLEDGER;
                    com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2).Value = NewOrder.AMOUNT;
                    com.Parameters.Add(":DELDATE", OracleDbType.Varchar2).Value = NewOrder.DELDATE;
                    com.Parameters.Add(":SUPPLIER", OracleDbType.Varchar2).Value = NewOrder.ACTUALSUP;
                    com.Parameters.Add(":REQ", OracleDbType.Varchar2).Value = NewOrder.REQ;
                    com.Parameters.Add(":USE", OracleDbType.Varchar2).Value = NewOrder.USE;
                    com.Parameters.Add(":PAY", OracleDbType.Varchar2).Value = NewOrder.PAY;
                    com.Parameters.Add(":COUNTRY", OracleDbType.Varchar2).Value = NewOrder.COUNTRY;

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
                    com.Parameters.Add(":MODIFYFIX", OracleDbType.Varchar2).Value = NewOrder.MODIFYFIX;
                    com.Parameters.Add(":CURRENCY", OracleDbType.Varchar2).Value = NewOrder.CURRENCY;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }

        }

        public String EditOrderJigMaster(Entitry.NewOrder NewOrder)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_ORDERJIG SET ");
            sb.Append(" QTY=:QTY,CLASSIFIER=:CLASSIFIER,PRICE=:PRICE,SUBLEDGER=:SUBLEDGER,AMOUNT=:AMOUNT");
            sb.Append(" ,DELDATE=:DELDATE,SUPPLIER=:SUPPLIER,REQ=:REQ,USE=:USE,PAY=:PAY,COUNTRY=:COUNTRY,MODEL=:MODEL");
            sb.Append(" ,PHASE=:PHASE,DEBUGDATE=:DEBUGDATE,SENDINGDATE=:SENDINGDATE,S1=:S1,S2=:S2,S3=:S3,ACTUALSUP=:ACTUALSUP,FREE=:FREE,REMARK=:REMARK");
            sb.Append(" ,MODIFYFIX=:MODIFYFIX,CURRENCY=:CURRENCY,SENDINGCHECK=:SENDINGCHECK");
            sb.Append("  WHERE T_STJIG_ORDERJIG.ORDER_ID='" + NewOrder.ORDER_ID + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                   // com.Parameters.Add(":TYPE", OracleDbType.Varchar2, 255).Value = NewOrder.TYPE;
                    com.Parameters.Add(":QTY", OracleDbType.Varchar2).Value = NewOrder.QTY;
                    com.Parameters.Add(":CLASSIFIER", OracleDbType.Varchar2).Value = NewOrder.CLASSIFIER;
                    com.Parameters.Add(":PRICE", OracleDbType.Varchar2).Value = NewOrder.PRICE;
                    com.Parameters.Add(":SUBLEDGER", OracleDbType.Varchar2).Value = NewOrder.SUBLEDGER;
                    com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2).Value = NewOrder.AMOUNT;
                    com.Parameters.Add(":DELDATE", OracleDbType.Varchar2).Value = NewOrder.DELDATE;
                    com.Parameters.Add(":SUPPLIER", OracleDbType.Varchar2).Value = NewOrder.ACTUALSUP;
                    com.Parameters.Add(":REQ", OracleDbType.Varchar2).Value = NewOrder.REQ;
                    com.Parameters.Add(":USE", OracleDbType.Varchar2).Value = NewOrder.USE;
                    com.Parameters.Add(":PAY", OracleDbType.Varchar2).Value = NewOrder.PAY;
                    com.Parameters.Add(":COUNTRY", OracleDbType.Varchar2).Value = NewOrder.COUNTRY;

                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = NewOrder.MODEL;
                    com.Parameters.Add(":PHASE", OracleDbType.Varchar2).Value = NewOrder.PHASE;
                    com.Parameters.Add(":DEBUGDATE", OracleDbType.Varchar2).Value = NewOrder.DEBUGDATE;
                    com.Parameters.Add(":SENDINGDATE", OracleDbType.Varchar2).Value = NewOrder.SENDINGDATE;

                    if (NewOrder.TYPE.ToString() == "NEW" || NewOrder.TYPE.ToString() == "MODIFYCOMPARE" || NewOrder.TYPE.ToString() == "REPAIRCOMPARE" || NewOrder.TYPE.ToString() == "SPACAIL")
                    {
                        com.Parameters.Add(":S1", OracleDbType.Varchar2).Value = NewOrder.S1;
                        com.Parameters.Add(":S2", OracleDbType.Varchar2).Value = NewOrder.S2;
                        com.Parameters.Add(":S3", OracleDbType.Varchar2).Value = NewOrder.S3;
                        com.Parameters.Add(":ACTUALSUP", OracleDbType.Varchar2).Value = "0";
                    }
                    else
                    {

                        com.Parameters.Add(":S1", OracleDbType.Varchar2).Value ="0";
                        com.Parameters.Add(":S2", OracleDbType.Varchar2).Value = "0";
                        com.Parameters.Add(":S3", OracleDbType.Varchar2).Value = "0";
                        com.Parameters.Add(":ACTUALSUP", OracleDbType.Varchar2).Value = NewOrder.ACTUALSUP;
                    }

                  
                   
                    com.Parameters.Add(":FREE", OracleDbType.Varchar2).Value = NewOrder.FREE;
                    com.Parameters.Add(":REMARK", OracleDbType.Varchar2).Value = NewOrder.REMARK;
                    com.Parameters.Add(":MODIFYFIX", OracleDbType.Varchar2).Value = NewOrder.MODIFYFIX;
                    com.Parameters.Add(":CURRENCY", OracleDbType.Varchar2).Value = NewOrder.CURRENCY;
                    com.Parameters.Add(":SENDINGCHECK", OracleDbType.Varchar2).Value = NewOrder.SENDINGCHECK;
                    
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }

        }

        public bool EditOrderJigSparePart(Entitry.OrderSparePart NewOrder)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_ORDERJIG_SPARE SET ");
            sb.Append(" JIGCODE=:JIGCODE,JIGNAME=:JIGNAME,TYPE=:TYPE,QTY=:QTY,CLASSIFIER=:CLASSIFIER,PRICE=:PRICE,SUBLEDGER=:SUBLEDGER,AMOUNT=:AMOUNT");
            sb.Append(" ,DELDATE=:DELDATE,SUPPLIER=:SUPPLIER,REQ=:REQ,USE=:USE,PAY=:PAY,COUNTRY=:COUNTRY,MODEL=:MODEL");
            sb.Append(" ,PHASE=:PHASE,DEBUGDATE=:DEBUGDATE,SENDINGDATE=:SENDINGDATE,S1=:S1,S2=:S2,S3=:S3,ACTUALSUP=:ACTUALSUP,FREE=:FREE,REMARK=:REMARK,SENDINGCHECK=:SENDINGCHECK");
            sb.Append(" ,MODIFYFIX=:MODIFYFIX,CURRENCY=:CURRENCY,BUDGET=:BUDGET,PARTLIST_MODIFY=:PARTLIST_MODIFY,CHT=:CHT,TYPE_SUB=:TYPE_SUB,SUB_QTY=:SUB_QTY");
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
                   // com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = NewOrder.STATUS;
                    //com.Parameters.Add(":REQUESTBY", OracleDbType.Varchar2).Value = NewOrder.REQUESTBY;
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
                    com.Parameters.Add(":TYPE_SUB", OracleDbType.Varchar2).Value = NewOrder.TYPE_SUB;
                    com.Parameters.Add(":SUB_QTY", OracleDbType.Varchar2).Value = NewOrder.SUB_QTY;
                    
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }

        }


        public String DeleteStock(String OrderID)
        {
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                OracleCommand objCmd = new OracleCommand();
                String strSQL = null;
                strSQL = "DELETE FROM T_STJIG_STOCK WHERE ORDER_ID='" + OrderID + "'";
                objCmd = new OracleCommand(strSQL, con);
                objCmd.ExecuteNonQuery();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }


        }
        
        public String DeleteOrder111(String OrderID)
        {
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                OracleCommand objCmd = new OracleCommand();
                String strSQL = null;
                strSQL = "DELETE FROM T_STJIG_ORDERJIG WHERE ORDER_ID='" + OrderID + "'";
                objCmd = new OracleCommand(strSQL, con);
                objCmd.ExecuteNonQuery();
                return "true";
            }
            catch(Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }


        }


        public String DeleteOrder(String OrderID)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"DELETE FROM T_STJIG_ORDERJIG WHERE ORDER_ID='" + OrderID + "'";


            string strSQL1 = null;
            strSQL1 = @"insert into  T_STJIG_HIS_ORDER_TDM select * from T_STJIG_ORDERJIG where T_STJIG_ORDERJIG.ORDER_ID = '" + OrderID+"' ";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL1, con))
                { 
                    com.ExecuteNonQuery();
                };

                using (OracleCommand com = new OracleCommand(strSQL, con))
                { 
                    com.ExecuteNonQuery();

                };

                tran.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                tran.Rollback();
                return ex.Message.ToString();
            }
            finally { con.Close(); }


        }

        public String DeleteOrderSparepart(String OrderID)
        {
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                OracleCommand objCmd = new OracleCommand();
                String strSQL = null;
                strSQL = "DELETE FROM T_STJIG_ORDERJIG_SPARE WHERE ORDER_ID='" + OrderID + "'";
                objCmd = new OracleCommand(strSQL, con);
                objCmd.ExecuteNonQuery();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }


        }
    }
}