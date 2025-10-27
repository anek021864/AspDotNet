using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Master.Register
{
    public class Register
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        BindData BindData = new BindData();

        public DataTable selectOrder(String Column, String Keyword)
        {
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
            sb.Append(" WHERE ");
        
            sb.Append("   T_STJIG_ORDERJIG." + Column + " like '%" + Keyword + "%' ");
           
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable selectRegister(String Column, String search)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select    t_stjig_center.CHECKED as CHECKBY,t_stjig_center.DESIGNER as DesCode,t_stjig_center.IMAGE,v306_pde.dept_abb_name,t_stjig_center.JIGRANK,REMARKCENTER,t_stjig_center.status,t_stjig_center.DATECHECK,M5.FIRST_NAME AS APPROVE,M4.first_name as CHECKED,t_stjig_center.DATEPREPARED,M3.first_name as PREPARED,t_stjig_center.DATEAPPROVE,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
            sb.Append(" ,DEPCODE,WCCODE");
            sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
            sb.Append(" LEFT  JOIN v306_pde on t_stjig_center.wccode = v306_pde.wc_code and t_stjig_center.depcode=v306_pde.dept_code ");
            sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno ");
            sb.Append(" LEFT JOIN t_stjig_member M3 on t_stjig_center.prepared = M3.empno");
            sb.Append(" LEFT JOIN t_stjig_member M4 on t_stjig_center.CHECKED = M4.empno");
            sb.Append(" LEFT  JOIN t_stjig_member M5 on  t_stjig_center.APPROVE = M5.empno");
            sb.Append(" WHERE " + Column + " like '%" + search + "%' ORDER BY t_stjig_center.status,dateapprove DESC ");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public String UpdateRegister(Entitry.Master.Register Register,String Drawing,String Image)
        {
            OracleTransaction tran = null; 
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_CENTER SET ");
            sb.Append("JIG_NAME=:JIG_NAME,");
            sb.Append("JIG_CODE=:JIG_CODE,");
            sb.Append("REV=:REV,");
            sb.Append("JIGRANK=:JIGRANK,");
            sb.Append("DEPCODE=:DEPCODE,");
            sb.Append("DESIGNER=:DESIGNER,");
            sb.Append("CHECKED=:CHECKED,");
            sb.Append("WCCODE=:WCCODE");

            if (Register.PDFFILE != "0")
            {
                sb.Append(",DRAWING=:DRAWING");
            }

           
            if (Register.IMGFILE != "0")
            {
                sb.Append(",IMAGE=:IMAGE");
            }
               

            sb.Append(" WHERE CENTER_ID  ='" + Register.CENTER_ID + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":JIG_NAME", OracleDbType.Varchar2).Value = Register.JIG_NAME;
                    com.Parameters.Add(":JIG_CODE", OracleDbType.Varchar2).Value = Register.JIG_CODE;
                    com.Parameters.Add(":REV", OracleDbType.Varchar2).Value = Register.REV;
                    com.Parameters.Add(":JIGRANK", OracleDbType.Varchar2).Value = Register.JIGRANK;
                    com.Parameters.Add(":DEPCODE", OracleDbType.Varchar2 ).Value = Register.DEPCODE;
                    com.Parameters.Add(":DESIGNER", OracleDbType.Varchar2).Value = Register.DESIGNER;
                    com.Parameters.Add(":CHECKED", OracleDbType.Varchar2).Value = Register.CHECKED;
                    com.Parameters.Add(":WCCODE", OracleDbType.Varchar2).Value = Register.WCCODE;

                    if (Register.PDFFILE != "0")
                    {
                        com.Parameters.Add(":DRAWING", OracleDbType.Varchar2, 255).Value = Drawing;
                    }
                    if (Register.IMGFILE != "0")
                    {
                        com.Parameters.Add(":IMAGE", OracleDbType.Varchar2, 255).Value = Image;
                    }
                   
                  
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }
            finally { con.Close(); }

        }
        public String DeleteJig(String CENTER_ID)
        {
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                OracleCommand objCmd = new OracleCommand();
                String strSQL = null;
                strSQL = "DELETE FROM T_STJIG_CENTER WHERE CENTER_ID ='" + CENTER_ID + "'";
                objCmd = new OracleCommand(strSQL, con);
                objCmd.ExecuteNonQuery();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }


        }
    }
}