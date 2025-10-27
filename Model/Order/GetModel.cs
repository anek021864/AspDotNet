using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Order
{
    public class GetModel
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData();

        public DataTable ModelAdmin()
        {


            String StatusModel = ConfigurationManager.ConnectionStrings["MODEL_NOW"].ToString();
            sb.Remove(0, sb.Length);
            sb.Append("Select distinct(model) ");
            sb.Append(" From T_STJIG_MODEL"); 
            sb.Append(" ORDER BY MODEL");

            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable Model()
        {


           String StatusModel = ConfigurationManager.ConnectionStrings["MODEL_NOW"].ToString();
            sb.Remove(0, sb.Length);
            sb.Append("Select distinct(model) ");
            sb.Append(" From T_STJIG_MODEL");
            if (StatusModel == "true")
            {
                sb.Append(" WHERE DATEADD >= TO_CHAR(SYSDATE, 'YYYY')-1 ");
            }
            sb.Append(" ORDER BY MODEL");

            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable ModelNew()
        {

            sb.Remove(0, sb.Length);
            sb.Append(" SELECT * FROM T_STJIG_MODEL_NAME");
            sb.Append(" ORDER BY MODEL_ID");

            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable BudgetAdmin(String Model)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" select bg,amount,wc from t_stjig_model where model = '" + Model + "'  ");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable Budget(String Model)
        { 
            sb.Remove(0, sb.Length);
            sb.Append(" select bg,amount,wc from t_stjig_model where model = '" + Model + "'  AND DATEADD >= TO_CHAR(SYSDATE, 'YYYY')-1"); 
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable Currency()
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * From T_STJIG_CURRENCY ORDER BY CURRENCY");
             dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable ExchangeRate(String Currency)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select EXCHANGE_RATE From T_STJIG_CURRENCY WHERE CURRENCY = '" + Currency + "'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }



        public DataTable TDMCategory()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT DISTINCT(T_STJIG_TDM_CATEGORY.CATEGORY_ID),T_STJIG_TDM_CATEGORY.CATEGORY_NAME  FROM  T_STJIG_TDM_JOIN ");
            sb.Append(" LEFT JOIN T_STJIG_TDM_CATEGORY ON T_STJIG_TDM_JOIN.CATE_ID = T_STJIG_TDM_CATEGORY.CATEGORY_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_PROD_DETAIL ON T_STJIG_TDM_JOIN.DETAIL_ID = T_STJIG_TDM_PROD_DETAIL.DETAIL_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_PROD_FUNCTION ON T_STJIG_TDM_JOIN.FUNCTION_ID = T_STJIG_TDM_PROD_FUNCTION.FUNCTION_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_PROD_STEP ON T_STJIG_TDM_JOIN.STEP_ID = T_STJIG_TDM_PROD_STEP.STEP_ID");
            sb.Append(" ORDER BY TO_NUMBER(T_STJIG_TDM_CATEGORY.CATEGORY_ID, '9G999D99')");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable TDMTypeJig()
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT * FROM T_STJIG_TDM_TYPE ORDER BY TDM_TYPE_NAME");
          
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }


        public DataTable TDMDetail(string categoryID)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT DISTINCT(T_STJIG_TDM_PROD_DETAIL.DETAIL_ID),T_STJIG_TDM_PROD_DETAIL.DETAIL_NAME  FROM  T_STJIG_TDM_JOIN ");
            sb.Append(" LEFT JOIN T_STJIG_TDM_CATEGORY ON T_STJIG_TDM_JOIN.CATE_ID = T_STJIG_TDM_CATEGORY.CATEGORY_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_PROD_DETAIL ON T_STJIG_TDM_JOIN.DETAIL_ID = T_STJIG_TDM_PROD_DETAIL.DETAIL_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_PROD_FUNCTION ON T_STJIG_TDM_JOIN.FUNCTION_ID = T_STJIG_TDM_PROD_FUNCTION.FUNCTION_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_PROD_STEP ON T_STJIG_TDM_JOIN.STEP_ID = T_STJIG_TDM_PROD_STEP.STEP_ID");
            sb.Append(" WHERE T_STJIG_TDM_CATEGORY.CATEGORY_ID = '" + categoryID + "' ORDER BY TO_NUMBER(T_STJIG_TDM_PROD_DETAIL.DETAIL_ID, '9G999D99')");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable TDMFunction(string detailID)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT DISTINCT(T_STJIG_TDM_PROD_FUNCTION.FUNCTION_ID),T_STJIG_TDM_PROD_FUNCTION.FUNCTION_NAME  FROM  T_STJIG_TDM_JOIN ");
            sb.Append(" LEFT JOIN T_STJIG_TDM_CATEGORY ON T_STJIG_TDM_JOIN.CATE_ID = T_STJIG_TDM_CATEGORY.CATEGORY_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_PROD_DETAIL ON T_STJIG_TDM_JOIN.DETAIL_ID = T_STJIG_TDM_PROD_DETAIL.DETAIL_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_PROD_FUNCTION ON T_STJIG_TDM_JOIN.FUNCTION_ID = T_STJIG_TDM_PROD_FUNCTION.FUNCTION_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_PROD_STEP ON T_STJIG_TDM_JOIN.STEP_ID = T_STJIG_TDM_PROD_STEP.STEP_ID");
            sb.Append("  WHERE T_STJIG_TDM_PROD_DETAIL.DETAIL_ID = '"+detailID+"' ORDER BY TO_NUMBER(T_STJIG_TDM_PROD_FUNCTION.FUNCTION_ID, '9G999D99')");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable TDMStep(string functionID)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT DISTINCT(T_STJIG_TDM_PROD_STEP.STEP_ID),T_STJIG_TDM_PROD_STEP.STEP_NAME  FROM  T_STJIG_TDM_JOIN ");
            sb.Append(" LEFT JOIN T_STJIG_TDM_CATEGORY ON T_STJIG_TDM_JOIN.CATE_ID = T_STJIG_TDM_CATEGORY.CATEGORY_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_PROD_DETAIL ON T_STJIG_TDM_JOIN.DETAIL_ID = T_STJIG_TDM_PROD_DETAIL.DETAIL_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_PROD_FUNCTION ON T_STJIG_TDM_JOIN.FUNCTION_ID = T_STJIG_TDM_PROD_FUNCTION.FUNCTION_ID");
            sb.Append(" LEFT JOIN T_STJIG_TDM_PROD_STEP ON T_STJIG_TDM_JOIN.STEP_ID = T_STJIG_TDM_PROD_STEP.STEP_ID");
            sb.Append(" WHERE T_STJIG_TDM_PROD_FUNCTION.FUNCTION_ID = '" + functionID + "' ORDER BY TO_NUMBER(T_STJIG_TDM_PROD_STEP.STEP_ID, '9G999D99')");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }


        public string TDMJoin(string cateID,string detailID,string functionID,string stepID)
        {
            sb.Remove(0, sb.Length);
            sb.Append(" SELECT *  FROM  T_STJIG_TDM_JOIN  WHERE CATE_ID = '"+cateID+ "' AND DETAIL_ID = '"+detailID+ "' AND FUNCTION_ID='"+functionID+ "' AND STEP_ID= '"+stepID+"'");         
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));

            if (dt.Rows.Count > 0)
            {
                return dt.Rows[0]["JOIN_ID"].ToString();

            }
            else
            {
                return "";
            }
          
        }

    }
}