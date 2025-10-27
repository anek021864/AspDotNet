using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Register
{
    public class GetRegister
    {

        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable Register(String search)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" Select");
            sb.Append(" T_STJIG_CENTER.DT_M1CHECK,T_STJIG_CENTER.DT_J4CHECK,T_STJIG_CENTER.DT_J3CHECK,T_STJIG_CENTER.INVEN_CATG,T_STJIG_CENTER.SPECSHEET_FILE,T_STJIG_CENTER.DRAWING,T_STJIG_CENTER.CPQ,T_STJIG_CENTER.INS_FILE,T_STJIG_CENTER.DESIGN_REVIEW,T_STJIG_CENTER.REQUEST_SPEC,");
            sb.Append(" T_STJIG_CENTER.MODIFIER,T_STJIG_CENTER.JIGTYPE,T_STJIG_CENTER.JIG_COMBO,T_STJIG_CENTER.TYPE_PRODUCT,T_STJIG_CENTER.DESIGN_TIME,T_STJIG_CENTER.DESIGN_COST,T_STJIG_CENTER.TYPE_ATTACH,T_STJIG_CENTER.PHASE_REQUEST,T_STJIG_CENTER.REASON_REQUEST");
            sb.Append(" ,T_STJIG_CENTER.ECN_CATGORY,T_STJIG_CENTER.REASON_ECN,T_STJIG_CENTER.TYPE_REGISTER,T_STJIG_CENTER.ECN_DESIGN_TIME,T_STJIG_CENTER.ECN_DESIGN_COST,T_STJIG_CENTER.MODEL,T_STJIG_CENTER.COST3D,T_STJIG_CENTER.COST2D");
            sb.Append(" ,t_stjig_center.MODEL,t_stjig_center.CHECKED As CHECK_BY,t_stjig_center.DESIGNER As CODE_DESIGNER,t_stjig_center.IMAGE,v306_pde.dept_abb_name,t_stjig_center.JIGRANK,REMARKCENTER,t_stjig_center.status,t_stjig_center.DATECHECK,M5.FIRST_NAME AS APPROVE,M4.first_name as CHECKED,t_stjig_center.DATEPREPARED,M3.first_name as PREPARED,t_stjig_center.DATEAPPROVE,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier ");
            sb.Append(" ,DEPCODE,WCCODE");
            sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
            sb.Append(" LEFT  JOIN v306_pde on t_stjig_center.wccode = v306_pde.wc_code and t_stjig_center.depcode=v306_pde.dept_code ");
            sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno ");
            sb.Append(" LEFT JOIN t_stjig_member M3 on t_stjig_center.prepared = M3.empno");
            sb.Append(" LEFT JOIN t_stjig_member M4 on t_stjig_center.CHECKED = M4.empno");
            sb.Append(" LEFT  JOIN t_stjig_member M5 on  t_stjig_center.APPROVE = M5.empno");
            sb.Append(" WHERE jig_code = '" + search + "' ORDER BY t_stjig_center.status,dateapprove DESC ");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        //public DataTable SearchRegister(String Column,String search)
        //{
        //    sb.Remove(0, sb.Length);
        //    sb.Append("Select   t_stjig_center.IMAGE,v306_pde.dept_abb_name,t_stjig_center.JIGRANK,REMARKCENTER,t_stjig_center.status,t_stjig_center.DATECHECK,M5.FIRST_NAME AS APPROVE,M4.first_name as CHECKED,t_stjig_center.DATEPREPARED,M3.first_name as PREPARED,t_stjig_center.DATEAPPROVE,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
        //    sb.Append(" ,DEPCODE,WCCODE,M1.DEP ");
        //    sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
        //    sb.Append(" LEFT  JOIN v306_pde on t_stjig_center.wccode = v306_pde.wc_code and M1.DEP =v306_pde.dept_code ");
        //    sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno ");
        //    sb.Append(" LEFT JOIN t_stjig_member M3 on t_stjig_center.prepared = M3.empno");
        //    sb.Append(" LEFT JOIN t_stjig_member M4 on t_stjig_center.CHECKED = M4.empno");
        //    sb.Append(" LEFT  JOIN t_stjig_member M5 on  t_stjig_center.APPROVE = M5.empno");
        //    sb.Append(" WHERE "+Column+" like '%" + search + "%' ORDER BY t_stjig_center.status,dateapprove DESC ");
        //    dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
        //    return dt;
        //}

        public DataTable SearchRegister(String Column, String search)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM(");
            sb.Append(" SELECT T_STJIG_CENTER.SPECSHEET_FILE,T_STJIG_CENTER.REQUEST_SPEC,T_STJIG_CENTER.DESIGN_REVIEW,T_STJIG_CENTER.JIGTYPE,T_STJIG_CENTER.INS_FILE,M1.DEP,M1.WC,DRAWING,IMAGE,JIGRANK,T_STJIG_CENTER.STATUS"); 
            sb.Append(" ,CENTER_ID,CATGORY,JIG_CODE,JIG_NAME,REV ");
            sb.Append(" ,NVL(M1.FIRST_NAME,'-') AS PREPAREBY,NVL(DATEPREPARED,'-') AS DATEPREPARED");
            sb.Append(" ,NVL(M2.FIRST_NAME,'-') AS CHECKBY,NVL(DATECHECK,'-') AS DATECHECK");
            sb.Append(" ,NVL(M3.FIRST_NAME,'-') AS APPROVEBY,DATEAPPROVE");
            sb.Append(" ,NVL(M4.FIRST_NAME,'-') AS DESIGNBY");
            sb.Append(" ,NVL(M5.FIRST_NAME,'-') AS MODIFYBY");

            sb.Append(" ,NVL(J4.FIRST_NAME,'-') AS J4CHCEKBY,NVL(T_STJIG_CENTER.DATE_J4CHECK,'-') AS DATE_J4CHECK");
            sb.Append(" ,NVL(MT.FIRST_NAME,'-') AS MTCHECKBY,NVL(T_STJIG_CENTER.DATE_MTCHECK,'-') AS DATE_MTCHECK");
            sb.Append(" ,NVL(JP.FIRST_NAME,'-') AS JPCHECKBY,NVL(T_STJIG_CENTER.DATE_JPCHECK,'-') AS DATE_JPCHECK");


            sb.Append(",T_STJIG_CENTER.CPQ,T_STJIG_CENTER.JIG_COMBO,T_STJIG_CENTER.TYPE_PRODUCT,T_STJIG_CENTER.DESIGN_TIME,T_STJIG_CENTER.DESIGN_COST AS COST_MAKING");
            sb.Append(",T_STJIG_CENTER.TYPE_ATTACH,T_STJIG_CENTER.PHASE_REQUEST,T_STJIG_CENTER.REASON_REQUEST,T_STJIG_CENTER.ECN_CATGORY");
            sb.Append(",T_STJIG_CENTER.REASON_ECN,T_STJIG_CENTER.TYPE_REGISTER,T_STJIG_CENTER.ECN_DESIGN_TIME,T_STJIG_CENTER.ECN_DESIGN_COST AS ECN_COST_MAKING");
            sb.Append(",T_STJIG_CENTER.MODEL,T_STJIG_CENTER.COST3D AS TIME3D,T_STJIG_CENTER.COST2D AS TIME2D");
            sb.Append(",T_STJIG_CENTER.LABEL_ATTACH,T_STJIG_CENTER.LABEL_SIZE,T_STJIG_INVEN_GRUOP.INVEN_GROUP_NAME");

            sb.Append(" FROM T_STJIG_CENTER ");
            sb.Append(" LEFT JOIN T_STJIG_INVEN_GRUOP ON T_STJIG_CENTER.INVEN_CATG = T_STJIG_INVEN_GRUOP.INVEN_GROUP_ID   ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER M1 ON T_STJIG_CENTER.PREPARED = M1.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER M2 ON T_STJIG_CENTER.CHECKED = M2.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER M3 ON T_STJIG_CENTER.APPROVE = M3.EMPNO"); 
            sb.Append(" LEFT JOIN T_STJIG_MEMBER M4 ON T_STJIG_CENTER.DESIGNER = M4.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER J4 ON T_STJIG_CENTER.J4CHECK_BY = J4.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER MT ON T_STJIG_CENTER.MTCHECK_BY = MT.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER JP ON T_STJIG_CENTER.JPCHECK_BY = JP.EMPNO");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER M5 ON T_STJIG_CENTER.MODIFIER = M5.EMPNO)T1");
            //sb.Append(" LEFT JOIN T_VIEW_306 ON T1.DEP = T_VIEW_306.DEPT_CODE   AND T1.WC = T_VIEW_306.WC_CODE WHERE STATUS != 'Rejected'");
            sb.Append(" LEFT JOIN T_VIEW_306 ON T1.DEP = T_VIEW_306.DEPT_CODE   AND T1.WC = T_VIEW_306.WC_CODE  ");
        
            if (Column != "0")
            {
                sb.Append(" WHERE  " + Column + " like '%" + search + "%' ");
            }
            sb.Append(" ORDER BY TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'YYYY-MM-DD') DESC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        //public DataTable SearchRegisterExport(String Column, String search)
        //{
        //    sb.Remove(0, sb.Length);
        //    sb.Append("SELECT * FROM(");
        //    sb.Append(" SELECT T_STJIG_CENTER.MODEL,T_STJIG_CENTER.JIG_NAME,T_STJIG_CENTER.JIG_CODE,T_STJIG_CENTER.JIGRANK,T_STJIG_CENTER.WCCODE,");
        //    sb.Append(" T_VIEW_306.DEPT_ABB_NAME,M4.FIRST_NAME AS DESIGNBY,M5.FIRST_NAME AS MODIFYBY,T_STJIG_CENTER.REV,T_STJIG_CENTER.TYPE_REGISTER");
        //    sb.Append(" ,T_STJIG_CENTER.COST3D AS TIME3D,T_STJIG_CENTER.COST2D AS TIME2D,T_STJIG_CENTER.ECN_DESIGN_TIME");
        //    sb.Append(" ,CENTER_ID,CATGORY,JIG_CODE,JIG_NAME,REV ");
        //    sb.Append(" ,M1.FIRST_NAME AS PREPAREBY,DATEPREPARED");
        //    sb.Append(" ,M2.FIRST_NAME AS CHECKBY,DATECHECK");
        //    sb.Append(" ,M3.FIRST_NAME AS APPROVEBY,DATEAPPROVE");
        //    sb.Append(" ,T_STJIG_CENTER.INS_FILE,T_STJIG_CENTER.CPQ,T_STJIG_CENTER.IMAGE,T_STJIG_CENTER.DRAWING"); 
        //    sb.Append(" FROM T_STJIG_CENTER ");
        //    sb.Append(" LEFT JOIN T_STJIG_MEMBER M1 ON T_STJIG_CENTER.PREPARED = M1.EMPNO");
        //    sb.Append(" LEFT JOIN T_STJIG_MEMBER M2 ON T_STJIG_CENTER.CHECKED = M2.EMPNO");
        //    sb.Append(" LEFT JOIN T_STJIG_MEMBER M3 ON T_STJIG_CENTER.APPROVE = M3.EMPNO");
        //    sb.Append(" LEFT JOIN T_STJIG_MEMBER M4 ON T_STJIG_CENTER.DESIGNER = M4.EMPNO");
        //    sb.Append(" LEFT JOIN T_STJIG_MEMBER M5 ON T_STJIG_CENTER.MODIFIER = M5.EMPNO)T1");
        //    //sb.Append(" LEFT JOIN T_VIEW_306 ON T1.DEP = T_VIEW_306.DEPT_CODE   AND T1.WC = T_VIEW_306.WC_CODE WHERE STATUS != 'Rejected'");
        //    sb.Append(" LEFT JOIN T_VIEW_306 ON T1.DEP = T_VIEW_306.DEPT_CODE   AND T1.WC = T_VIEW_306.WC_CODE  ");
        //    if (Column != "0")
        //    {
        //        sb.Append(" WHERE  " + Column + " like '%" + search + "%' ");
        //    }
        //    sb.Append(" ORDER BY TO_CHAR (TO_DATE(DATEAPPROVE,'YYYY-MM-DD'), 'YYYY-MM-DD') DESC");
        //    dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
        //    return dt;
        //}

    }
}