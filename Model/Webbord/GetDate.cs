using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Webbord
{
    public class GetDate
    {

        private StringBuilder sb = new StringBuilder();
        Model.BindData BindData = new BindData();
        DataTable dt = new DataTable();

        public DataTable TopicWebbordAlert( )
        {
            sb.Remove(0, sb.Length);

            sb.Append("SELECT * FROM(");
            sb.Append(" SELECT * FROM T_STJIG_TOPIC   ORDER BY RECORDDATE DESC)T1");
            sb.Append(" LEFT JOIN ");
            sb.Append(" (SELECT TID,COUNT(REPLYNO) AS REPLY FROM T_STJIG_REPLY  GROUP BY TID)T2");
            sb.Append(" ON T1.TID=T2.TID WHERE NVL(T2.REPLY,0) < 1"); 
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable TopicWebbord(String TIP)
        {
            sb.Remove(0, sb.Length);
            //sb.Append("SELECT * FROM T_STJIG_TOPIC  ");
            //if (TIP != String.Empty)
            //{
            //    sb.Append(" WHERE TID = '" + TIP+"'");
            //}
            //sb.Append(" ORDER BY RECORDDATE DESC");

            

           
            if (TIP != String.Empty)
            {
                sb.Append("SELECT * FROM(");
                sb.Append(" SELECT * FROM T_STJIG_TOPIC   WHERE TID = '"+TIP+"' ORDER BY RECORDDATE DESC)T1");
                sb.Append(" LEFT JOIN ");
                sb.Append(" (SELECT TID,COUNT(REPLYNO) AS REPLY FROM T_STJIG_REPLY WHERE TID ='" + TIP + "' GROUP BY TID)T2");
                sb.Append(" ON T1.TID=T2.TID");
            }
            else
            {
                sb.Append("SELECT * FROM(");
                sb.Append(" SELECT * FROM T_STJIG_TOPIC   ORDER BY RECORDDATE DESC)T1");
                sb.Append(" LEFT JOIN ");
                sb.Append(" (SELECT TID,COUNT(REPLYNO) AS REPLY FROM T_STJIG_REPLY  GROUP BY TID)T2");
                sb.Append(" ON T1.TID=T2.TID");
            }
          

            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable CountTopicViewWebbord(String PID)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM( SELECT VIEWCOUNT FROM T_STJIG_TOPIC WHERE TID='" + PID + "' ORDER BY TO_NUMBER(VIEWCOUNT) DESC) WHERE ROWNUM =1");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable CountTopicWebbord(String PID)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM( SELECT TID FROM T_STJIG_TOPIC ORDER BY TO_NUMBER(TID) DESC) WHERE ROWNUM =1");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable ReplyWebbord(String PID)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM T_STJIG_REPLY WHERE TID='"+PID+"' ORDER BY REPLYDATE ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable ReplyWebbordLastID(String PID)
        {
            sb.Remove(0, sb.Length);
            sb.Append("SELECT * FROM( SELECT REPLYNO FROM T_STJIG_REPLY WHERE TID='" + PID + "' ORDER BY TO_NUMBER(REPLYNO) DESC) WHERE ROWNUM =1");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
    }
}