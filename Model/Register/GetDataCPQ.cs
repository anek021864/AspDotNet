
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Register
{
    public class GetDataCPQ
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable CPQ()
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select   t_stjig_center.CHECKED As CHECK_BY,t_stjig_center.DESIGNER As CODE_DESIGNER,t_stjig_center.IMAGE,v306_pde.dept_abb_name,t_stjig_center.JIGRANK,REMARKCENTER,t_stjig_center.status,t_stjig_center.DATECHECK,M5.FIRST_NAME AS APPROVE,M4.first_name as CHECKED,t_stjig_center.DATEPREPARED,M3.first_name as PREPARED,t_stjig_center.DATEAPPROVE,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
            sb.Append(" ,DEPCODE,WCCODE,CPQ");
            sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
            sb.Append(" LEFT  JOIN v306_pde on t_stjig_center.wccode = v306_pde.wc_code and t_stjig_center.depcode=v306_pde.dept_code ");
            sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno ");
            sb.Append(" LEFT JOIN t_stjig_member M3 on t_stjig_center.prepared = M3.empno");
            sb.Append(" LEFT JOIN t_stjig_member M4 on t_stjig_center.CHECKED = M4.empno");
            sb.Append(" LEFT  JOIN t_stjig_member M5 on  t_stjig_center.APPROVE = M5.empno");
            sb.Append(" WHERE  t_stjig_center.CPQ is not  null  ");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
    }
}