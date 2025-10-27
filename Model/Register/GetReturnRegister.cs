using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Register
{
    public class GetReturnRegister
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();

        public DataTable ReturnAll(String Prepare, String search)
        {
            sb.Remove(0, sb.Length);
            if (search == "")
            {
                sb.Append(" Select");
                sb.Append(" T_STJIG_CENTER.JIG_COMBO,T_STJIG_CENTER.TYPE_PRODUCT,T_STJIG_CENTER.DESIGN_TIME,T_STJIG_CENTER.DESIGN_COST,T_STJIG_CENTER.TYPE_ATTACH,T_STJIG_CENTER.PHASE_REQUEST,T_STJIG_CENTER.REASON_REQUEST");
                sb.Append(" ,T_STJIG_CENTER.ECN_CATGORY,T_STJIG_CENTER.REASON_ECN,T_STJIG_CENTER.TYPE_REGISTER,T_STJIG_CENTER.ECN_DESIGN_TIME,T_STJIG_CENTER.ECN_DESIGN_COST,T_STJIG_CENTER.MODEL,T_STJIG_CENTER.COST3D,T_STJIG_CENTER.COST2D");
                sb.Append(" ,t_stjig_center.CHECKED As CHECK_BY,t_stjig_center.DESIGNER As CODE_DESIGNER,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
                sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
                sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno where t_stjig_center.PREPARED='" + Prepare + "' and t_stjig_center.status = 'Rejected'  ORDER BY dateapprove DESC");
            }
            else
            {
                sb.Append(" Select");
                sb.Append(" T_STJIG_CENTER.JIG_COMBO,T_STJIG_CENTER.TYPE_PRODUCT,T_STJIG_CENTER.DESIGN_TIME,T_STJIG_CENTER.DESIGN_COST,T_STJIG_CENTER.TYPE_ATTACH,T_STJIG_CENTER.PHASE_REQUEST,T_STJIG_CENTER.REASON_REQUEST");
                sb.Append(" ,T_STJIG_CENTER.ECN_CATGORY,T_STJIG_CENTER.REASON_ECN,T_STJIG_CENTER.TYPE_REGISTER,T_STJIG_CENTER.ECN_DESIGN_TIME,T_STJIG_CENTER.ECN_DESIGN_COST,T_STJIG_CENTER.MODEL,T_STJIG_CENTER.COST3D,T_STJIG_CENTER.COST2D");
                sb.Append(" ,t_stjig_center.CHECKED As CHECK_BY,t_stjig_center.DESIGNER As CODE_DESIGNER,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
                sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
                sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno ");
                sb.Append(" WHERE jig_code = '" + search + "' or jig_name = '" + search + "'  and t_stjig_center.status = 'Rejected' ORDER BY dateapprove DESC ");
            }
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }

        public DataTable ReturnNewDesign(String Prepare, String search)
        {
            sb.Remove(0, sb.Length);
            if (search == "")
            {
                sb.Append(" Select");
                sb.Append(" T_STJIG_CENTER.JIG_COMBO,T_STJIG_CENTER.TYPE_PRODUCT,T_STJIG_CENTER.DESIGN_TIME,T_STJIG_CENTER.DESIGN_COST,T_STJIG_CENTER.TYPE_ATTACH,T_STJIG_CENTER.PHASE_REQUEST,T_STJIG_CENTER.REASON_REQUEST");
                sb.Append(" ,T_STJIG_CENTER.ECN_CATGORY,T_STJIG_CENTER.REASON_ECN,T_STJIG_CENTER.TYPE_REGISTER,T_STJIG_CENTER.ECN_DESIGN_TIME,T_STJIG_CENTER.ECN_DESIGN_COST,T_STJIG_CENTER.MODEL,T_STJIG_CENTER.COST3D,T_STJIG_CENTER.COST2D");
                sb.Append(" ,t_stjig_center.CHECKED As CHECK_BY,t_stjig_center.DESIGNER As CODE_DESIGNER,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
                sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
                sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno where t_stjig_center.PREPARED='" + Prepare + "' and t_stjig_center.status = 'Rejected' and type_register = 'NewDesign' ORDER BY dateapprove DESC");
            }
            else
            {
                sb.Append(" Select");
                sb.Append(" T_STJIG_CENTER.JIG_COMBO,T_STJIG_CENTER.TYPE_PRODUCT,T_STJIG_CENTER.DESIGN_TIME,T_STJIG_CENTER.DESIGN_COST,T_STJIG_CENTER.TYPE_ATTACH,T_STJIG_CENTER.PHASE_REQUEST,T_STJIG_CENTER.REASON_REQUEST");
                sb.Append(" ,T_STJIG_CENTER.ECN_CATGORY,T_STJIG_CENTER.REASON_ECN,T_STJIG_CENTER.TYPE_REGISTER,T_STJIG_CENTER.ECN_DESIGN_TIME,T_STJIG_CENTER.ECN_DESIGN_COST,T_STJIG_CENTER.MODEL,T_STJIG_CENTER.COST3D,T_STJIG_CENTER.COST2D");
                sb.Append(" ,t_stjig_center.CHECKED As CHECK_BY,t_stjig_center.DESIGNER As CODE_DESIGNER,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
                sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
                sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno ");
                sb.Append(" WHERE jig_code = '" + search + "' or jig_name = '" + search + "' and type_register = 'NewDesign' and t_stjig_center.status = 'Rejected' ORDER BY dateapprove DESC ");
            }
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }
    
        public DataTable ReturnECN(String Prepare, String search)
        {
            sb.Remove(0, sb.Length);
            if (search == "")
            {
                sb.Append(" Select");
                sb.Append(" T_STJIG_CENTER.JIG_COMBO,T_STJIG_CENTER.TYPE_PRODUCT,T_STJIG_CENTER.DESIGN_TIME,T_STJIG_CENTER.DESIGN_COST,T_STJIG_CENTER.TYPE_ATTACH,T_STJIG_CENTER.PHASE_REQUEST,T_STJIG_CENTER.REASON_REQUEST");
                sb.Append(" ,T_STJIG_CENTER.ECN_CATGORY,T_STJIG_CENTER.REASON_ECN,T_STJIG_CENTER.TYPE_REGISTER,T_STJIG_CENTER.ECN_DESIGN_TIME,T_STJIG_CENTER.ECN_DESIGN_COST,T_STJIG_CENTER.MODEL,T_STJIG_CENTER.COST3D,T_STJIG_CENTER.COST2D");
                sb.Append(" ,t_stjig_center.CHECKED As CHECK_BY,t_stjig_center.DESIGNER As CODE_DESIGNER,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
                sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
                sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno where t_stjig_center.PREPARED='" + Prepare + "' and t_stjig_center.status = 'Rejected' and type_register = 'ECN' ORDER BY dateapprove DESC");
            }
            else
            {
                sb.Append(" Select");
                sb.Append(" T_STJIG_CENTER.JIG_COMBO,T_STJIG_CENTER.TYPE_PRODUCT,T_STJIG_CENTER.DESIGN_TIME,T_STJIG_CENTER.DESIGN_COST,T_STJIG_CENTER.TYPE_ATTACH,T_STJIG_CENTER.PHASE_REQUEST,T_STJIG_CENTER.REASON_REQUEST");
                sb.Append(" ,T_STJIG_CENTER.ECN_CATGORY,T_STJIG_CENTER.REASON_ECN,T_STJIG_CENTER.TYPE_REGISTER,T_STJIG_CENTER.ECN_DESIGN_TIME,T_STJIG_CENTER.ECN_DESIGN_COST,T_STJIG_CENTER.MODEL,T_STJIG_CENTER.COST3D,T_STJIG_CENTER.COST2D");
                sb.Append(" ,t_stjig_center.CHECKED As CHECK_BY,t_stjig_center.DESIGNER As CODE_DESIGNER,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
                sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
                sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno ");
                sb.Append(" WHERE jig_code = '" + search + "' or jig_name = '" + search + "' and type_register = 'ECN' and t_stjig_center.status = 'Rejected' ORDER BY dateapprove DESC ");
            }
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }
    }
}