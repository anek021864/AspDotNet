using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Report
{
    public class GetControlAction
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();
        public DataTable getDataUserMarking()
        {
            sb.Remove(0, sb.Length);
            sb.Append("select * from (");
            sb.Append(" select t1.menu,t1.Total,t2.RankA,t3.RankB1,t4.RankB2,t5.RankC from ");
            sb.Append(" (select count(distinct(jig_code)) AS Total,nvl( menu,'Orther') as menu  from v_stock where WC != '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' group by menu order by menu)t1 ");
            sb.Append(" left join (select count(distinct(jig_code)) as RankA,nvl( menu,'Orther') as menu from v_stock where WC != '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' and jigrank = 'A' group by menu order by menu)t2 on t1.menu=t2.menu");
            sb.Append(" left join (select count(distinct(jig_code)) as RankB1,nvl( menu,'Orther') as menu  from v_stock where WC != '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' and jigrank = 'B1' group by menu order by menu)t3 on t1.menu=t3.menu");
            sb.Append(" left join (select count(distinct(jig_code)) as RankB2,nvl( menu,'Orther') as menu  from v_stock where WC != '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' and jigrank = 'B2' group by menu order by menu)t4 on t1.menu=t4.menu");
            sb.Append(" left join (select count(distinct(jig_code)) as RankC,nvl( menu,'Orther') as menu  from v_stock where WC != '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' and (jigrank = 'C' or jigrank = 'c' or jigrank is null) group by menu order by menu)t5 on t1.menu=t5.menu");
            sb.Append(" order by t1.menu)tt1");
            sb.Append(" left join");
            sb.Append(" (select t1.menu,t1.Total,t2.RankA,t3.RankB1,t4.RankB2,t5.RankC from ");
            sb.Append(" (select count(stock_id) AS Total,nvl( menu,'Orther') as menu  from v_stock where WC != '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' group by menu order by menu)t1");
            sb.Append(" left join (select count(stock_id) as RankA,nvl( menu,'Orther') as menu from v_stock where WC != '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' and jigrank = 'A' group by menu order by menu)t2 on t1.menu=t2.menu");
            sb.Append(" left join (select count(stock_id) as RankB1,nvl( menu,'Orther') as menu  from v_stock where WC != '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' and jigrank = 'B1' group by menu order by menu)t3 on t1.menu=t3.menu");
            sb.Append(" left join (select count(stock_id) as RankB2,nvl( menu,'Orther') as menu  from v_stock where WC != '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' and jigrank = 'B2' group by menu order by menu)t4 on t1.menu=t4.menu");
            sb.Append(" left join (select count(stock_id) as RankC,nvl( menu,'Orther') as menu  from v_stock where WC != '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' and (jigrank = 'C' or jigrank = 'c' or jigrank is null) group by menu order by menu)t5 on t1.menu=t5.menu");
            sb.Append(" order by t1.menu)tt2 on tt1.menu = tt2.menu");

            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }
        public DataTable getDataPdeMarking()
        {
            sb.Remove(0, sb.Length);
            sb.Append("select * from (");
            sb.Append(" select t1.menu,t1.Total,t2.RankA,t3.RankB1,t4.RankB2,t5.RankC from ");
            sb.Append(" (select count(distinct(jig_code)) AS Total,nvl( menu,'Orther') as menu  from v_stock where WC = '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' group by menu order by menu)t1 ");
            sb.Append(" left join (select count(distinct(jig_code)) as RankA,nvl( menu,'Orther') as menu from v_stock where WC = '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' and jigrank = 'A' group by menu order by menu)t2 on t1.menu=t2.menu");
            sb.Append(" left join (select count(distinct(jig_code)) as RankB1,nvl( menu,'Orther') as menu  from v_stock where WC = '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' and jigrank = 'B1' group by menu order by menu)t3 on t1.menu=t3.menu");
            sb.Append(" left join (select count(distinct(jig_code)) as RankB2,nvl( menu,'Orther') as menu  from v_stock where WC = '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' and jigrank = 'B2' group by menu order by menu)t4 on t1.menu=t4.menu");
            sb.Append(" left join (select count(distinct(jig_code)) as RankC,nvl( menu,'Orther') as menu  from v_stock where WC = '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' and (jigrank = 'C' or jigrank = 'c' or jigrank is null) group by menu order by menu)t5 on t1.menu=t5.menu");
            sb.Append(" order by t1.menu)tt1");
            sb.Append(" left join");
            sb.Append(" (select t1.menu,t1.Total,t2.RankA,t3.RankB1,t4.RankB2,t5.RankC from ");
            sb.Append(" (select count(stock_id) AS Total,nvl( menu,'Orther') as menu  from v_stock where WC = '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' group by menu order by menu)t1");
            sb.Append(" left join (select count(stock_id) as RankA,nvl( menu,'Orther') as menu from v_stock where WC = '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' and jigrank = 'A' group by menu order by menu)t2 on t1.menu=t2.menu");
            sb.Append(" left join (select count(stock_id) as RankB1,nvl( menu,'Orther') as menu  from v_stock where WC = '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' and jigrank = 'B1' group by menu order by menu)t3 on t1.menu=t3.menu");
            sb.Append(" left join (select count(stock_id) as RankB2,nvl( menu,'Orther') as menu  from v_stock where WC = '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' and jigrank = 'B2' group by menu order by menu)t4 on t1.menu=t4.menu");
            sb.Append(" left join (select count(stock_id) as RankC,nvl( menu,'Orther') as menu  from v_stock where WC = '" + ConfigurationManager.ConnectionStrings["CHT"].ToString() + "' and (jigrank = 'C' or jigrank = 'c' or jigrank is null) group by menu order by menu)t5 on t1.menu=t5.menu");
            sb.Append(" order by t1.menu)tt2 on tt1.menu = tt2.menu");
            dt = BindData.BindDataOracleCommand(string.Format(sb.ToString()));

            return dt;

        }

    }
}