using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Report
{
    public class GetBudget
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        //public DataTable sumaryBudget(String budgerYear)
        //{
        //    sb.Remove(0, sb.Length);
        //    sb.Append("select T1.model,T1.qty,T1.amount,ROUND(NVL(T1.Use_AmountTHB,0)+NVL(T2.Use_AmountJPY,0)+NVL(T3.Use_AmountUSD,0),2) AS UseAmount,ROUND((T1.amount-(NVL(T1.Use_AmountTHB,0)+NVL(T2.Use_AmountJPY,0)+NVL(T3.Use_AmountUSD,0))),2) as Balance  from");
        //    sb.Append(" ( select t_stjig_model.model,sum(t_stjig_orderjig.qty) as Qty,t_stjig_model.amount,ROUND(sum(t_stjig_orderjig.amount),2)as Use_AmountTHB from t_stjig_orderjig left join t_stjig_model on t_stjig_orderjig.model=t_stjig_orderjig.model and t_stjig_orderjig.budget = t_stjig_model.bg");
        //    sb.Append(" where t_stjig_orderjig.status != 'Wait' and t_stjig_orderjig.status != 'Approve'");
        //    sb.Append(" and t_stjig_orderjig.status != 'Rejected' and t_stjig_model.dateadd='"+budgerYear+"' and t_stjig_orderjig.currency = 'THB'");
        //    sb.Append(" group by t_stjig_model.model,t_stjig_model.amount  order by t_stjig_model.model asc) T1 left join");
        //    sb.Append(" (");
        //    sb.Append(" select t_stjig_model.model,((ROUND(sum(t_stjig_orderjig.amount),2))/3)/1000as Use_AmountJPY  from t_stjig_orderjig left join t_stjig_model on t_stjig_orderjig.model=t_stjig_orderjig.model and t_stjig_orderjig.budget = t_stjig_model.bg  ");
        //    sb.Append(" where t_stjig_orderjig.status != 'Wait' and t_stjig_orderjig.status != 'Approve'");
        //    sb.Append(" and t_stjig_orderjig.status != 'Rejected' and t_stjig_model.dateadd='" + budgerYear + "' and t_stjig_orderjig.currency = 'JPY' ");
        //    sb.Append(" group by t_stjig_model.model,t_stjig_model.amount  order by t_stjig_model.model asc) T2 on T1.model = T2.model ");
        //    sb.Append(" left join (");
        //    sb.Append(" select t_stjig_model.model,((ROUND(sum(t_stjig_orderjig.amount),2))*30)/1000as Use_AmountUSD  from t_stjig_orderjig left join t_stjig_model on t_stjig_orderjig.model=t_stjig_orderjig.model and t_stjig_orderjig.budget = t_stjig_model.bg  ");
        //    sb.Append(" where t_stjig_orderjig.status != 'Wait' and t_stjig_orderjig.status != 'Approve' ");
        //    sb.Append(" and t_stjig_orderjig.status != 'Rejected' and t_stjig_model.dateadd='" + budgerYear + "' and t_stjig_orderjig.currency = 'USD'");
        //    sb.Append(" group by t_stjig_model.model,t_stjig_model.amount  order by t_stjig_model.model asc)T3 on T1.model = T3.model order by T1.model asc");
            
        //    dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

        //    return dt;
            
        //}

        public DataTable sumaryBudget(String budgerYear)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" select  TT1.model,ROUND(NVL(TT1.amount,0),2) as AMOUNT,NVL(TT2.CountOrder,0) AS COUNTORDER,ROUND(NVL(TT2.UseAmount,0),2)AS USEAMOUNT from (");
            sb.Append(" (select T1.model,T1.amount from(( select model,sum(amount) amount from t_stjig_model ");
            if (budgerYear != "0")
            {
                sb.Append(" where dateadd='" + budgerYear + "'");
            }
            sb.Append(" group by model order by model)T1 left join t_stjig_orderjig on T1.model = t_stjig_orderjig.model )");
            sb.Append(" group by T1.model,T1.amount order by model)TT1 left join"); 
         
            sb.Append(" ((select model,count(order_id) as CountOrder,sum(amount)as UseAmount from t_stjig_orderjig where price >=20 and currency='THB' and budget!='Current' ");
            sb.Append(" and status != 'Wait' and status != 'Approve' and status != 'Rejected'");
            sb.Append(" group by model order by model))TT2 on TT1.model=TT2.model) order by model desc"); 
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }

        public DataTable YearBudget()
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select distinct(dateadd)  From T_STJIG_MODEL order by dateadd desc");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString())); 
            return dt;
        }
    }
}