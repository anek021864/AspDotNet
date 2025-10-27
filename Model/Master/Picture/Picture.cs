using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Master.Picture
{
    public class Picture
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        BindData BindData = new BindData();

        public DataTable selectPicture(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length); 
            sb.Append("Select t_stjig_center.JIGRANK,t_stjig_center.status,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
            sb.Append(" ,M3.FIRST_NAME AS CHECKED,M4.FIRST_NAME AS PREPARED,M5.FIRST_NAME AS APPROVE");
            sb.Append(" ,t_stjig_center.DATEPREPARED,t_stjig_center.DATECHECK,t_stjig_center.DATEAPPROVE,t_stjig_center.MODIFYDATE");
            sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
            sb.Append(" LEFT  JOIN t_stjig_member M3 on  t_stjig_center.CHECKED = M3.empno");
            sb.Append(" LEFT  JOIN t_stjig_member M4 on  t_stjig_center.PREPARED = M4.empno");
            sb.Append(" LEFT  JOIN t_stjig_member M5 on  t_stjig_center.APPROVE = M5.empno");
            sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno ");
            if (Column != "0")
            {
                sb.Append(" WHERE " + Column + " = '" + Keyword + "'");
            }
            sb.Append("  ORDER BY t_stjig_center.JIG_CODE"); 
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
    }
}