using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Report
{
    public class GetReport
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable getLengeWeek()
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT  TO_CHAR(to_date( sysdate),'YYMMDD') today,TO_CHAR(TRUNC(to_date( sysdate), 'D'),'YYYY-MM-DD') startofweek,TO_CHAR(TRUNC(to_date( sysdate), 'D') + 6 ,'YYYY-MM-DD')endofweek FROM DUAL  ");

            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }


        public DataTable getMount()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" select jig_code,jig_name,rev,jigrank,dateprepared,t_stjig_member.first_name as Prepared from t_stjig_center left join t_stjig_member on t_stjig_center.prepared = t_stjig_member.empno");
            sb.Append("  where SUBSTR( dateprepared,0,7) = TO_CHAR(to_date( sysdate),'YYYY-MM') group by jig_code,jig_name,dateprepared,t_stjig_member.first_name,rev,jigrank order by dateprepared");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
        public DataTable getWeek()
        {

            DataTable dtWeekly = new DataTable();
            dtWeekly = getLengeWeek();

            sb.Remove(0, sb.Length);
            sb.Append(" select jig_code,jig_name,rev,jigrank,dateprepared,t_stjig_member.first_name as Prepared from t_stjig_center left join t_stjig_member on t_stjig_center.prepared = t_stjig_member.empno");
            sb.Append("  where dateprepared between '" + dtWeekly.Rows[0]["startofweek"] + "' and '" + dtWeekly.Rows[0]["endofweek"] + "' group by jig_code,jig_name,dateprepared,t_stjig_member.first_name,rev,jigrank order by dateprepared");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
        public DataTable getToday()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" select jig_code,jig_name,rev,jigrank,dateprepared,t_stjig_member.first_name as Prepared from t_stjig_center left join t_stjig_member on t_stjig_center.prepared = t_stjig_member.empno");
            sb.Append("  where dateprepared = TO_CHAR(SYSDATE,'YYYY-MM-DD') group by jig_code,jig_name,dateprepared,t_stjig_member.first_name,rev,jigrank order by dateprepared");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }



        public DataTable getTodayOrder()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" select jig_code,jig_name,qty,prnumber,dateorder,userorder,status from v_join");
            sb.Append("  where dateorder = TO_CHAR(SYSDATE,'YYYY-MM-DD')  and budget !='Current' group by jig_code,jig_name,qty,prnumber,userorder,status,dateorder order by dateorder asc");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
        public DataTable getWeekOrder()
        {
            DataTable dtWeekly = new DataTable();
            dtWeekly = getLengeWeek();
            sb.Remove(0, sb.Length);
            sb.Append(" select jig_code,jig_name,qty,prnumber,dateorder,userorder,status from v_join ");
            sb.Append(" where dateorder between '" + dtWeekly.Rows[0]["startofweek"] + "' and '" + dtWeekly.Rows[0]["endofweek"] + "' and budget !='Current' group by jig_code,jig_name,qty,prnumber,userorder,status,dateorder order by dateorder asc");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
        public DataTable getMountOrder()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" select jig_code,jig_name,qty,prnumber,dateorder,userorder,status from v_join where SUBSTR( dateorder,0,7) = TO_CHAR(to_date( sysdate),'YYYY-MM')");
            sb.Append("  and budget !='Current' group by jig_code,jig_name,qty,prnumber,userorder,status,dateorder order by dateorder asc");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }


        public DataTable getTodayRecive()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" select jig_code,jig_name,dateprepared,rev_instock,jigrank,N_RECEIVE,date_receive,status_stock,status from v_stock ");
            sb.Append(" where dateorder = TO_CHAR(SYSDATE,'YYYY-MM-DD') and status_stock='Received' order by date_receive");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
        public DataTable getWeekRecive()
        {
            DataTable dtWeekly = new DataTable();
            dtWeekly = getLengeWeek();
            sb.Remove(0, sb.Length);
            sb.Remove(0, sb.Length);
            sb.Append(" select jig_code,jig_name,dateprepared,rev_instock,jigrank,N_RECEIVE,date_receive,status_stock,status from v_stock ");
            sb.Append(" where dateorder between '" + dtWeekly.Rows[0]["startofweek"] + "' and '" + dtWeekly.Rows[0]["endofweek"] + "' and status_stock='Received' order by date_receive");

            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
        public DataTable getMountRecive()
        {
            sb.Remove(0, sb.Length);

            sb.Remove(0, sb.Length);
            sb.Append(" select jig_code,jig_name,dateprepared,rev_instock,jigrank,N_RECEIVE,date_receive,status_stock,status from v_stock ");
            sb.Append(" where SUBSTR( dateorder,0,7) = TO_CHAR(to_date( sysdate),'YYYY-MM') and status_stock='Received' order by date_receive");

            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }


        public DataTable getTodaySending()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" select jig_code,jig_name,dateprepared,rev_instock,jigrank,n_sending,date_sending,status_stock,status from v_stock ");
            sb.Append(" where dateorder = TO_CHAR(SYSDATE,'YYYY-MM-DD') and status_stock='Sending' order by date_receive");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
        public DataTable getWeekSending()
        {
            DataTable dtWeekly = new DataTable();
            dtWeekly = getLengeWeek();
            sb.Remove(0, sb.Length);
            sb.Remove(0, sb.Length);
            sb.Append(" select jig_code,jig_name,dateprepared,rev_instock,jigrank,n_sending,date_sending,status_stock,status from v_stock ");
            sb.Append(" where dateorder between '" + dtWeekly.Rows[0]["startofweek"] + "' and '" + dtWeekly.Rows[0]["endofweek"] + "' and status_stock='Sending' order by date_receive");

            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
        public DataTable getMountSending()
        {
            sb.Remove(0, sb.Length);

            sb.Remove(0, sb.Length);
            sb.Append(" select jig_code,jig_name,dateprepared,rev_instock,jigrank,n_sending,date_sending,status_stock,status from v_stock ");
            sb.Append(" where SUBSTR( dateorder,0,7) = TO_CHAR(to_date( sysdate),'YYYY-MM') and status_stock='Sending' order by date_receive");

            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
    }
}