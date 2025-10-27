using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Index
{
    public class GetIndex
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable GetDataStatus(String Status)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" select * from v_join where status = '" + Status + "' and BUDGET !='Current'");

            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetDataTanaoroshi()
        {
            sb.Remove(0, sb.Length);
            sb.Append("select dept_abb_name,count(stock_id) as total from v_stock Where status_stock = 'InLine' group by  dept_abb_name order by total desc");
            
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }

        public DataTable GetDataTanaoroshiGroupbyMenu()
        {
            sb.Remove(0, sb.Length);
            sb.Append("select menu,count(stock_id) as total from v_stock group by  menu order by menu desc");

            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }

        //public DataTable GetDataSumaryRegister()
        //{
        //    sb.Remove(0, sb.Length);
        //    sb.Append("select v306_pde.dept_abb_name,count(t_stjig_center.center_id) as total from t_stjig_center ");
        //    sb.Append(" left join v306_pde on t_stjig_center.wccode = v306_pde.wc_code and t_stjig_center.depcode = v306_pde.dept_code" );
        //    sb.Append(" where status='Approved' group by  v306_pde.dept_abb_name order by total desc");

        //    dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
        //    return dt;
        //}

        public DataTable GetDataSumaryRegister()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT V306_PDE.DEPT_ABB_NAME,COUNT(T1.CENTER_ID) AS TOTAL FROM (");
            sb.Append(" SELECT * FROM T_STJIG_CENTER  ");
            sb.Append(" LEFT JOIN T_STJIG_MEMBER on T_STJIG_CENTER.PREPARED = T_STJIG_MEMBER.EMPNO ");
            sb.Append(" WHERE T_STJIG_CENTER.STATUS='Approved')T1");
            sb.Append(" LEFT JOIN V306_PDE ON T1.DEP = V306_PDE.DEPT_CODE   AND T1.WC = V306_PDE.WC_CODE");
            sb.Append(" GROUP BY  V306_PDE.DEPT_ABB_NAME ORDER BY TOTAL DESC "); 
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }


        public DataTable GetDataSumaryStatusStock()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" select status_stock,round(count(STOCK_ID) * 100/( SELECT count(STOCK_ID) FROM v_stock),2) AS percent from v_stock group by  status_stock order by status_stock asc");
            

            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetDataSumaryStatusOrder()
        {
            sb.Remove(0, sb.Length);
            sb.Append("select status,round(count(order_id) * 100/( SELECT count(order_id) FROM t_stjig_orderjig  where  BUDGET !='Current'),2) AS percent from t_stjig_orderjig where  BUDGET !='Current' group by  status order by status asc");


            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }
        public DataTable GetReturnRegisterNewDesign(String Prepare, String search)
        {
            sb.Remove(0, sb.Length);
            if (search == "")
            {
                sb.Append("Select t_stjig_center.CHECKED As CHECK_BY,t_stjig_center.DESIGNER As CODE_DESIGNER,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
                sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
                sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno where type_register = 'NewDesign' and t_stjig_center.PREPARED='" + Prepare + "' and t_stjig_center.status = 'Rejected' ORDER BY dateapprove DESC");
            }
            else
            {
                sb.Append("Select t_stjig_center.CHECKED As CHECK_BY,t_stjig_center.DESIGNER As CODE_DESIGNER,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
                sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
                sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno ");
                sb.Append(" WHERE type_register = 'NewDesign' and jig_code = '" + search + "' or jig_name = '" + search + "' and t_stjig_center.status = 'Rejected' ORDER BY dateapprove DESC ");
            }
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }


        public DataTable GetReturnRegisterECN(String Prepare, String search)
        {
            sb.Remove(0, sb.Length);
            if (search == "")
            {
                sb.Append("Select t_stjig_center.CHECKED As CHECK_BY,t_stjig_center.DESIGNER As CODE_DESIGNER,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
                sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
                sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno where type_register = 'ECN' and t_stjig_center.PREPARED='" + Prepare + "' and t_stjig_center.status = 'Rejected' ORDER BY dateapprove DESC");
            }
            else
            {
                sb.Append("Select t_stjig_center.CHECKED As CHECK_BY,t_stjig_center.DESIGNER As CODE_DESIGNER,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
                sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
                sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno ");
                sb.Append(" WHERE type_register = 'ECN' and jig_code = '" + search + "' or jig_name = '" + search + "' and t_stjig_center.status = 'Rejected' ORDER BY dateapprove DESC ");
            }
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }

        public DataTable GetPrepareRegister(String Dep, String WC)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select t_stjig_center.TYPE_REGISTER,M4.first_name as CheckBy,t_stjig_center.JIGRANK,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
            sb.Append(" ,m3.first_name as Prepared,t_stjig_center.DATEPREPARED,t_stjig_center.DOCUMENT");
            sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
            sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno LEFT JOIN t_stjig_member M3 on t_stjig_center.prepared = M3.empno LEFT JOIN t_stjig_member M4 on t_stjig_center.checked = M4.empno  ");
            sb.Append(" where  T_STJIG_CENTER.STATUS = 'Prepared' and T_STJIG_CENTER.DEPCODE ='" + Dep + "' and T_STJIG_CENTER.WCCODE = '" + WC + "'  ORDER BY dateapprove DESC");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }


        public DataTable GetWaitCheckRegister(String CheckBy)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select  t_stjig_center.TYPE_REGISTER,t_stjig_center.JIGRANK,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
            sb.Append(" ,m4.first_name as CheckBy,m3.first_name as Prepared,t_stjig_center.DATEPREPARED,t_stjig_center.DOCUMENT");
            sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
            sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno LEFT JOIN t_stjig_member M3 on t_stjig_center.prepared = M3.empno ");
            sb.Append(" left join t_stjig_member M4 on t_stjig_center.CHECKED = M4.empno");
            sb.Append(" where T_STJIG_CENTER.STATUS = 'Prepared' ");
            if (CheckBy != String.Empty)
            {
                sb.Append(" and  t_stjig_center.CHECKED = '" + CheckBy + "'");
            }
            sb.Append("  ORDER BY dateapprove DESC");


            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }

        public DataTable GetWaitRunNumberDeisgnSpecSheetPDE037()
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select t_stjig_center.TYPE_REGISTER,t_stjig_center.JIGRANK,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
            sb.Append(" ,m4.first_name as CheckBy,m3.first_name as Prepared,t_stjig_center.DATEPREPARED,t_stjig_center.DOCUMENT");
            sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
            sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno LEFT JOIN t_stjig_member M3 on t_stjig_center.prepared = M3.empno ");
            sb.Append(" left join t_stjig_member M4 on t_stjig_center.CHECKED = M4.empno");
            sb.Append(" where T_STJIG_CENTER.STATUS = 'Approved' AND T_STJIG_CENTER.DOCUMENT = '0' and T_STJIG_CENTER.TYPE_ATTACH = '3'");          
            sb.Append(" ORDER BY dateapprove DESC");

            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }

        public DataTable GetWaitJ4CheckRegister(String CheckBy, String Dep,String WC)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select  t_stjig_center.TYPE_REGISTER,t_stjig_center.JIGRANK,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
            sb.Append(" ,m3.first_name as Prepared,t_stjig_center.DATEPREPARED,t_stjig_center.DOCUMENT");
            sb.Append(" ,m4.first_name as J4CheckBy");
            sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
            sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno ");
            sb.Append(" LEFT JOIN t_stjig_member M3 on t_stjig_center.prepared = M3.empno ");
            sb.Append(" left join t_stjig_member M4 on T_STJIG_CENTER.J4CHECK_BY = M4.empno");
            sb.Append(" where T_STJIG_CENTER.STATUS = 'J3Checked' ");
            sb.Append("  and T_STJIG_CENTER.DEPCODE ='" + Dep + "' and T_STJIG_CENTER.WCCODE = '" + WC + "'");
            if (CheckBy != String.Empty)
            {
                sb.Append(" and  t_stjig_center.J4CHECK_BY = '" + CheckBy + "'");
            }
            sb.Append("  ORDER BY dateapprove DESC");


            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }

        public DataTable GetWaitApproveRegister(String Dep,String WC)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select t_stjig_center.TYPE_REGISTER,t_stjig_center.JIGRANK,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
            sb.Append(" ,m3.first_name as Prepared,M4.first_name as Checked,t_stjig_center.DATEPREPARED,t_stjig_center.DATECHECK");
            sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
            sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno LEFT JOIN t_stjig_member M3 on t_stjig_center.prepared = M3.empno ");
            sb.Append(" LEFT JOIN t_stjig_member M4 on t_stjig_center.CHECKED = M4.empno");
            sb.Append(" where T_STJIG_CENTER.STATUS = 'Checked'  and M1.DEP ='" + Dep + "' and M1.WC = '" + WC + "' ORDER BY dateapprove DESC");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }

        public DataTable GetWaitMTCheckRegister(String Dep, String WC)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select t_stjig_center.TYPE_REGISTER,t_stjig_center.JIGRANK,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
            sb.Append(" ,m3.first_name as Prepared,M4.first_name as Checked,t_stjig_center.DATEPREPARED,t_stjig_center.DATECHECK");
            sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
            sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno LEFT JOIN t_stjig_member M3 on t_stjig_center.prepared = M3.empno ");
            sb.Append(" LEFT JOIN t_stjig_member M4 on t_stjig_center.CHECKED = M4.empno");
            sb.Append(" where T_STJIG_CENTER.STATUS = 'WaitMTCheck'  and M1.DEP ='" + Dep + "' and M1.WC = '" + WC + "' ORDER BY dateapprove DESC");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }
        public DataTable GetWaitJPCheckRegister(String Dep, String WC)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select t_stjig_center.TYPE_REGISTER,t_stjig_center.JIGRANK,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
            sb.Append(" ,m3.first_name as Prepared,M4.first_name as Checked,t_stjig_center.DATEPREPARED,t_stjig_center.DATECHECK");
            sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
            sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno LEFT JOIN t_stjig_member M3 on t_stjig_center.prepared = M3.empno ");
            sb.Append(" LEFT JOIN t_stjig_member M4 on t_stjig_center.CHECKED = M4.empno");
            sb.Append(" where T_STJIG_CENTER.STATUS = 'WaitJPCheck'  and M1.DEP ='" + Dep + "' and M1.WC = '" + WC + "' ORDER BY dateapprove DESC");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }

        public DataTable GetWaitAttachDrawingRegister(String Dep, String WC)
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
            sb.Append(" where    t_stjig_center.status = 'WaitAttach'  and WCCode = '" + WC + "' and DepCode = '" + Dep + "' ");
            sb.Append("  ORDER BY t_stjig_center.JIG_CODE");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }

        public DataTable GetWaitAttachModifyOrNew(String Dep, String WC,String JigCode, Boolean CheckModify)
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
            sb.Append(" where    t_stjig_center.status = 'WaitAttach'  and t_stjig_center.WCCode = '" + WC + "' and t_stjig_center.DepCode = '" + Dep + "' and t_stjig_center.STATUS='WaitAttach' ");
            if (CheckModify)
            {
                sb.Append(" and  t_stjig_center.MODIFYDATE is not null");
            }
            else
            {
                sb.Append(" and  t_stjig_center.MODIFYDATE is null");
            }
            if (JigCode != "")
            {
                sb.Append(" and t_stjig_center.JIG_CODE like '%" + JigCode + "%' ");
            }


            sb.Append("  ORDER BY t_stjig_center.JIG_CODE");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }


  
        public DataTable GetSearchAttachDrawingRegister(String Dep, String WC,String JigCode)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select t_stjig_center.TYPE_ATTACH,t_stjig_center.MODEL,t_stjig_center.JIGRANK,t_stjig_center.status,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
            sb.Append(" ,M3.FIRST_NAME AS CHECKED,M4.FIRST_NAME AS PREPARED,M5.FIRST_NAME AS APPROVE");
            sb.Append(" ,t_stjig_center.DATEPREPARED,t_stjig_center.DATECHECK,t_stjig_center.DATEAPPROVE,t_stjig_center.MODIFYDATE");
            sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
            sb.Append(" LEFT  JOIN t_stjig_member M3 on  t_stjig_center.CHECKED = M3.empno");
            sb.Append(" LEFT  JOIN t_stjig_member M4 on  t_stjig_center.PREPARED = M4.empno");
            sb.Append(" LEFT  JOIN t_stjig_member M5 on  t_stjig_center.APPROVE = M5.empno");
            sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno ");
            sb.Append(" where  t_stjig_center.DRAWING is null and t_stjig_center.status = 'Approved'  and M4.WC = '" + WC + "' and M4.DEP = '" + Dep + "'");

            if (JigCode != "")
            {
                sb.Append(" and JIG_CODE like '%" + JigCode + "%' ");
            }
            sb.Append("  ORDER BY t_stjig_center.DATEPREPARED DESC");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        } 
        public DataTable GetWaitAttachPicuteRegister(String Dep, String WC,String Search)
        {
            sb.Remove(0, sb.Length);
            if (Search == "")
            {
                sb.Remove(0, sb.Length);
                sb.Append("Select t_stjig_center.MODEL,t_stjig_center.JIGRANK,t_stjig_center.status,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
                sb.Append(" ,M3.FIRST_NAME AS CHECKED,M4.FIRST_NAME AS PREPARED,M5.FIRST_NAME AS APPROVE");
                sb.Append(" ,t_stjig_center.DATEPREPARED,t_stjig_center.DATECHECK,t_stjig_center.DATEAPPROVE,t_stjig_center.MODIFYDATE");
                sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
                sb.Append(" LEFT  JOIN t_stjig_member M3 on  t_stjig_center.CHECKED = M3.empno");
                sb.Append(" LEFT  JOIN t_stjig_member M4 on  t_stjig_center.PREPARED = M4.empno");
                sb.Append(" LEFT  JOIN t_stjig_member M5 on  t_stjig_center.APPROVE = M5.empno");
                sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno ");
                sb.Append("   where  M4.WC = '" + WC + "' and M4.DEP = '" + Dep + "' and  t_stjig_center.image is  null  ORDER BY t_stjig_center.DATEPREPARED DESC");
            }
            else
            {
                sb.Remove(0, sb.Length);
                sb.Append("Select  t_stjig_center.MODEL,t_stjig_center.JIGRANK,t_stjig_center.status,t_stjig_center.DRAWING,t_stjig_center.center_id,t_stjig_center.catgory,t_stjig_center.jig_name,t_stjig_center.jig_code,t_stjig_center.rev,M1.FIRST_NAME as Designer,M2.FIRST_NAME as Modifier,t_stjig_center.drawing ");
                sb.Append(" ,M3.FIRST_NAME AS CHECKED,M4.FIRST_NAME AS PREPARED,M5.FIRST_NAME AS APPROVE");
                sb.Append(" ,t_stjig_center.DATEPREPARED,t_stjig_center.DATECHECK,t_stjig_center.DATEAPPROVE,t_stjig_center.MODIFYDATE");
                sb.Append(" from T_STJIG_CENTER  LEFT JOIN t_stjig_member M1  ON t_stjig_center.designer = M1.empno  ");
                sb.Append(" LEFT  JOIN t_stjig_member M3 on  t_stjig_center.CHECKED = M3.empno");
                sb.Append(" LEFT  JOIN t_stjig_member M4 on  t_stjig_center.PREPARED = M4.empno");
                sb.Append(" LEFT  JOIN t_stjig_member M5 on  t_stjig_center.APPROVE = M5.empno");
                sb.Append(" LEFT  JOIN t_stjig_member M2 on  t_stjig_center.modifier = M2.empno ");
                sb.Append(" where M4.WC = '" + WC + "' and M4.DEP = '" + Dep + "' and t_stjig_center.image is  null ORDER BY t_stjig_center.DATEPREPARED DESC");
            }
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }

        public DataTable GetWaitAttachEstCostFile()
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
            //sb.Append(" where t_stjig_center.CPQ is  null AND t_stjig_center.PREPARED = '"+ HttpContext.Current.Session["EMPNO"].ToString() + "' ORDER BY t_stjig_center.JIG_CODE");
            sb.Append(" where t_stjig_center.CPQ is  null  ORDER BY t_stjig_center.JIG_CODE");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }

        public DataTable GetAllDataRegister()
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
            //sb.Append(" where t_stjig_center.CPQ is  null AND t_stjig_center.PREPARED = '"+ HttpContext.Current.Session["EMPNO"].ToString() + "' ORDER BY t_stjig_center.JIG_CODE");
            sb.Append("  ORDER BY t_stjig_center.JIG_CODE");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }

        public DataTable GetWaitAttachInspectionFile()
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
            sb.Append(" where t_stjig_center.INS_FILE is  null  ORDER BY t_stjig_center.JIG_CODE");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));
            return dt;
        }

        public DataTable SearchWaitAttachPicuteRegister(String Dep, String WC,String Column, String keyword)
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
            sb.Append("   where  WCCode = '" + WC + "' and DepCode = '" + Dep + "' and  t_stjig_center.image is  null  ORDER BY t_stjig_center.JIG_CODE");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;
        }
    }
}