using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Scrap
{
    public class GetDataWaitApproveScrap
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable getDataWaitApproveScrap(String Column, String Keyword,String WC,String Dept)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT t_stjig_stock.REMARK,DATESCRAP,M4.first_name as scrap_by,M3.first_name as checkscrap_by,DATE_CHECKSCRAP,JIGRANK,t_stjig_stock.ORDER_ID,v306_pde.dept_abb_name,statuslabel,STOCK_ID,jig_name,jig_code,t_stjig_stock.rev_instock,STATUS_STOCK,WC_INSTOCK,DEP_INSTOCK,MODEL_INSTOCK,CELL_INSTOCK,STATUS_LABEL,userorder,model,M1.first_name as user_receive");
            sb.Append(" ,M2.first_name as user_location,date_userreceive,date_userinline");
            sb.Append(" FROM t_stjig_stock left join v_join on t_stjig_stock.order_id = v_join.order_id");
            sb.Append(" left join v306_pde on t_stjig_stock.WC_INSTOCK = v306_pde.wc_code and t_stjig_stock.DEP_INSTOCK=v306_pde.dept_code ");
            sb.Append(" left join T_STJIG_STATUSLABEL on t_stjig_stock.STATUS_LABEL = T_STJIG_STATUSLABEL.LBCODE ");
            sb.Append(" LEFT JOIN t_stjig_member M1 on t_stjig_stock.USERRECEIVE = M1.empno");
            sb.Append(" LEFT JOIN t_stjig_member M2 on t_stjig_stock.USERINLINE = M2.empno");
            sb.Append(" LEFT JOIN t_stjig_member M3 on t_stjig_stock.MEMBER_CHECKSCRAP = M3.empno");
            sb.Append(" LEFT JOIN t_stjig_member M4 on t_stjig_stock.MEMBER_SCRAP = M4.empno");
            sb.Append("  where  (t_stjig_stock.status_stock = 'CheckScrap') ");
           // sb.Append("  and  v_join.WCCODE = '" + WC + "' and v_join.DEPCODE = '" + Dept + "'");
            if (Column != "0")
            {
                sb.Append(" and " + Column + " like '%" + Keyword + "%' ");
            }
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
    }
}