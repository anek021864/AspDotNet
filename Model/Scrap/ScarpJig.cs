using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Scrap
{
    public class ScarpJig
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable Scrap(String StockID)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT * FROM t_stjig_stock left join v_join on t_stjig_stock.order_id = v_join.order_id left join t_stjig_member on t_stjig_stock.USERRECEIVE = t_stjig_member.empno");
            sb.Append(" left join v306_pde on t_stjig_stock.WC_INSTOCK = v306_pde.wc_code and t_stjig_stock.DEP_INSTOCK=v306_pde.dept_code ");
            sb.Append(" where t_stjig_stock.stock_id = '" + StockID + "'  ");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }

        public DataTable WaitCheckScrap(String Column, String Keyword, String WC, String Dept)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT  t_stjig_stock.REMARK,DATESCRAP,M3.first_name as scrap_by,JIGRANK,t_stjig_stock.ORDER_ID,v306_pde.dept_abb_name,statuslabel,STOCK_ID,jig_name,jig_code,t_stjig_stock.rev_instock,STATUS_STOCK,WC_INSTOCK,DEP_INSTOCK,MODEL_INSTOCK,CELL_INSTOCK,STATUS_LABEL,userorder,model,M1.first_name as user_receive");
            sb.Append(" ,M2.first_name as user_location,date_userreceive,date_userinline,M3.FIRST_NAME AS SCRAP_BY");
            sb.Append(" FROM t_stjig_stock left join v_join on t_stjig_stock.order_id = v_join.order_id");
            sb.Append(" left join v306_pde on t_stjig_stock.WC_INSTOCK = v306_pde.wc_code and t_stjig_stock.DEP_INSTOCK=v306_pde.dept_code ");
            sb.Append(" left join T_STJIG_STATUSLABEL on t_stjig_stock.STATUS_LABEL = T_STJIG_STATUSLABEL.LBCODE ");
            sb.Append(" LEFT JOIN t_stjig_member M1 on t_stjig_stock.USERRECEIVE = M1.empno");
            sb.Append(" LEFT JOIN t_stjig_member M2 on t_stjig_stock.USERINLINE = M2.empno");
            sb.Append(" LEFT JOIN t_stjig_member M3 on t_stjig_stock.MEMBER_SCRAP = M3.empno");
            sb.Append("  where  (t_stjig_stock.status_stock = 'WaitScrap') ");
           // sb.Append("  and  v_join.WCCODE = '" + WC + "' and v_join.DEPCODE = '" + Dept + "'");
            //if (Column != "0")
            //{
            //    sb.Append(" and " + Column + " like '%" + Keyword + "%' ");
            //}
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
        public bool ScrapStep1(List<Entitry.Scrap> Scrap)
        {

            OracleTransaction tran = null;
            Boolean CheckReceive = true; 
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in Scrap)
            {
                string strSQL = null;
                strSQL = "UPDATE T_STJIG_STOCK SET  STATUS_STOCK =:STATUS_STOCK,MEMBER_SCRAP=:MEMBER_SCRAP,DATESCRAP=:DATESCRAP,REMARK=:REMARK WHERE T_STJIG_STOCK.STOCK_ID='" + Value.STOCK_ID + "'";

                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":STATUS_STOCK", OracleDbType.Varchar2).Value = Value.STATUS_STOCK;
                        com.Parameters.Add(":MEMBER_SCRAP", OracleDbType.Varchar2).Value = Value.MEMBER_SCRAP;
                        com.Parameters.Add(":DATESCRAP", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd"); ;
                        com.Parameters.Add(":REMARK", OracleDbType.Varchar2).Value = Value.REMARK;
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