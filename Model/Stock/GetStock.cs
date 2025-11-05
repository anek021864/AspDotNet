using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Stock
{
    public class GetStock
    {
        private StringBuilder sb = new StringBuilder();
        Model.BindData BindData = new BindData();
        DataTable dt = new DataTable();
        public DataTable AutoRunBarcode(String JigCode)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select stock_id,jignumber From v_stock where jig_code = '" + JigCode + "' order by TO_NUMBER(JIGNUMBER, '9999999') ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable ExportDataInven()
        {
            sb.Remove(0, sb.Length); 
            sb.Append("Select * From v_stock ");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
            public DataTable ExportStock(String ID, String FixOfficial,String FixTemp,String JigName, String JigCode, String Rev, String Rank, String Status,String Label, String Model, String Cell, String RegisBy)
        {
            sb.Remove(0, sb.Length);
            //sb.Append("Select STOCK_ID,ORDER_ID,JIG_NAME,JIG_CODE,JIGRANK,REV,REV_INSTOCK,STATUS,STATUS_STOCK,STATUSLABEL,UPBARCODE,N_RECEIVE ");
            //sb.Append(" DATE_RECEIVE,N_DEBUG,DATE_DEBUGING,N_SENDING,DATE_SENDING,WCCODE,DATE_USERRECEIVE,DATE_USERRECEIVE,N_UPDATE_LOCAT,DATE_USERINLINE");
            //sb.Append(" MODEL_INSTOCK,CELL_INSTOCK,DEP_INSTOCK,DEPT_ABB_NAME,WC_INSTOCK,MENU,MODIFYJIG");
            sb.Append("Select * From v_stock ");


            if (ID != String.Empty )
            {

                sb.Append(" WHERE STOCK_ID LIKE '%" + ID + "%'  ");
                 
            }
            else
            {
                if (FixOfficial != String.Empty || FixTemp != String.Empty || JigName != String.Empty || JigCode != String.Empty || Rev != String.Empty || Rank != String.Empty || Status != String.Empty
                       || Label != String.Empty || Model != String.Empty || Cell != String.Empty || RegisBy != String.Empty)
                sb.Append(" WHERE STOCK_ID LIKE '%" + "null" + "%'  ");
            }

            int count = 0;

            if (FixOfficial != String.Empty)
            {

                if (count == 0)
                {
                    sb.Append(" OR");
                }
                else
                {
                    sb.Append(" AND");
                }
                sb.Append("  UPPER(FIXASSET_OFFICIAL) LIKE '%" + FixOfficial.ToUpper() + "%'");
                count++;
            }
            if (FixTemp != String.Empty)
            {

                if (count == 0)
                {
                    sb.Append(" OR");
                }
                else
                {
                    sb.Append(" AND");
                }
                sb.Append("  UPPER(FIXASSET_TEMP) LIKE '%" + FixTemp.ToUpper() + "%'");
                count++;
            }

            if (JigName != String.Empty) {

                if (count == 0)
                {
                    sb.Append(" OR");
                }
                else
                {
                    sb.Append(" AND");
                }
                sb.Append("  UPPER(JIG_NAME) LIKE '%" + JigName.ToUpper() + "%'");
                count++; 
            }
            if (JigCode != String.Empty) {
                if (count == 0)
                {
                    sb.Append(" OR");
                }
                else
                {
                    sb.Append(" AND");
                }
                sb.Append("  UPPER(JIG_CODE) LIKE '%" + JigCode.ToUpper() + "%'");
                count++; 
            }
            if (Rev != String.Empty) {
                if (count == 0)
                {
                    sb.Append(" OR");
                }
                else
                {
                    sb.Append(" AND");
                }
                sb.Append("  REV_INSTOCK LIKE '%" + Rev + "%'");
                count++; 
            }
            if (Rank != String.Empty) {
                if (count == 0)
                {
                    sb.Append(" OR");
                }
                else
                {
                    sb.Append(" AND");
                }
                sb.Append("   UPPER(JIGRANK) LIKE '%" + Rank.ToUpper() + "%'"); 
                count++; 
            }
            if (Status != String.Empty) 
            {
                if (count == 0)
                {
                    sb.Append(" OR");
                }
                else
                {
                    sb.Append(" AND");
                }
                sb.Append("  UPPER(STATUS_STOCK) LIKE '%" + Status.ToUpper() + "%' ");
                count++; 
            }
            if (Label != String.Empty) 
            {
                if (count == 0)
                {
                    sb.Append(" OR");
                }
                else
                {
                    sb.Append(" AND");
                }
                sb.Append("  UPPER(STATUSLABEL) LIKE '%" + Label.ToUpper() + "%'");
                count++; 
            }
            if (Model != String.Empty) 
            {
                if (count == 0)
                {
                    sb.Append(" OR");
                }
                else
                {
                    sb.Append(" AND");
                }
                sb.Append("   UPPER(MODEL_INSTOCK) LIKE '%" + Model.ToUpper() + "%'");
                count++; 
            }
            if (Cell != String.Empty)
            {
                if (count == 0)
                {
                    sb.Append(" OR");
                }
                else
                {
                    sb.Append(" AND");
                }
                sb.Append("   UPPER(CELL_INSTOCK) LIKE '%" + Cell.ToUpper() + "%'");
                count++; 
            }
            if (RegisBy != String.Empty) 
            {
                if (count == 0)
                {
                    sb.Append(" OR");
                }
                else
                {
                    sb.Append(" AND");
                }
                sb.Append("  UPPER(WCCODE) LIKE '%" + RegisBy.ToUpper() + "%'");
                count++; 
            }


            sb.Append("order by JIG_CODE,TO_NUMBER(JIGNUMBER, '9999999') ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable Stock(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            //  sb.Append("Select * From v_stock ");
            sb.Append("Select  FIXASSET_OFFICIAL,FIXASSET_TEMP,STOCK_ID,ORDER_ID,JIG_NAME,JIG_CODE,JIGRANK,REV,REV_INSTOCK,STATUS,STATUS_STOCK,STATUSLABEL,UPBARCODE,USERORDER,N_RECEIVE,DATE_RECEIVE,");
            sb.Append(" N_DEBUG,DATE_DEBUGING,N_SENDING,DATE_SENDING,WCCODE,DATE_USERRECEIVE,DATE_USERRECEIVE,N_UPDATE_LOCAT,DATE_USERINLINE,MODEL_INSTOCK,");
            sb.Append(" CELL_INSTOCK,DEP_INSTOCK,DEPT_ABB_NAME,WC_INSTOCK,MENU,MODIFYJIG,COMPUTER_NAME,LOCATION,DOCUMENT");
            sb.Append(" From v_stock ");
            if (Column != "0")
            {
                sb.Append("where " + Column + " like '%" + Keyword + "%' ");
            }
            sb.Append("order by JIG_CODE,TO_NUMBER(JIGNUMBER, '99999999') ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }


        public DataTable FixassetTemp(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            //  sb.Append("Select * From v_stock ");
            sb.Append("Select  FIXASSET_OFFICIAL,FIXASSET_TEMP,STOCK_ID,ORDER_ID,JIG_NAME,JIG_CODE,JIGRANK,REV,REV_INSTOCK,STATUS,STATUS_STOCK,STATUSLABEL,UPBARCODE,USERORDER,N_RECEIVE,DATE_RECEIVE,");
            sb.Append(" N_DEBUG,DATE_DEBUGING,N_SENDING,DATE_SENDING,WCCODE,DATE_USERRECEIVE,DATE_USERRECEIVE,N_UPDATE_LOCAT,DATE_USERINLINE,MODEL_INSTOCK,");
            sb.Append(" CELL_INSTOCK,DEP_INSTOCK,DEPT_ABB_NAME,WC_INSTOCK,MENU,MODIFYJIG,COMPUTER_NAME,LOCATION,DOCUMENT");
            sb.Append(" From v_stock ");
            if (Column != "0")
            {
                sb.Append("where " + Column + " = '" + Keyword + "' ");
            }
            sb.Append("order by JIG_CODE,TO_NUMBER(JIGNUMBER, '9999999') ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable ChooseStock(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            //  sb.Append("Select * From v_stock ");
            sb.Append("Select  CURRENCY_ACTUAL,ACTUC_PRICE,USE,PRNUMBER,FIXASSET_OFFICIAL,FIXASSET_TEMP,STOCK_ID,ORDER_ID,JIG_NAME,JIG_CODE,JIGRANK,REV,REV_INSTOCK,STATUS,STATUS_STOCK,STATUSLABEL,UPBARCODE,USERORDER,N_RECEIVE,DATE_RECEIVE,");
            sb.Append(" N_DEBUG,DATE_DEBUGING,N_SENDING,DATE_SENDING,WCCODE,DATE_USERRECEIVE,DATE_USERRECEIVE,N_UPDATE_LOCAT,DATE_USERINLINE,MODEL_INSTOCK,");
            sb.Append(" CELL_INSTOCK,DEP_INSTOCK,DEPT_ABB_NAME,WC_INSTOCK,MENU,MODIFYJIG,COMPUTER_NAME,LOCATION,DOCUMENT");
            sb.Append(" From v_stock ");
            sb.Append(" WHERE (MODIFYJIG IS NULL OR  MODIFYJIG NOT IN('Modify'))  ");
            if (Column != "0")
            {
                sb.Append("AND " + Column + " = '" + Keyword + "' ");
            }
            sb.Append("order by JIG_CODE,TO_NUMBER(JIGNUMBER, '9999999') ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable ChooseStockToSpare(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            //  sb.Append("Select * From v_stock ");
            sb.Append("Select  CURRENCY_ACTUAL,ACTUC_PRICE,USE,PRNUMBER,FIXASSET_OFFICIAL,FIXASSET_TEMP,STOCK_ID,ORDER_ID,JIG_NAME,JIG_CODE,JIGRANK,REV,REV_INSTOCK,STATUS,STATUS_STOCK,STATUSLABEL,UPBARCODE,USERORDER,N_RECEIVE,DATE_RECEIVE,");
            sb.Append(" N_DEBUG,DATE_DEBUGING,N_SENDING,DATE_SENDING,WCCODE,DATE_USERRECEIVE,DATE_USERRECEIVE,N_UPDATE_LOCAT,DATE_USERINLINE,MODEL_INSTOCK,");
            sb.Append(" CELL_INSTOCK,DEP_INSTOCK,DEPT_ABB_NAME,WC_INSTOCK,MENU,MODIFYJIG,COMPUTER_NAME,LOCATION,DOCUMENT");
            sb.Append(" From v_stock ");
            sb.Append(" WHERE  ");
            if (Column != "0")
            {
                sb.Append( Column + " = '" + Keyword + "' ");
            }
            sb.Append("order by JIG_CODE,TO_NUMBER(JIGNUMBER, '9999999') ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }


        public DataTable ChooseFinishProcess(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            //  sb.Append("Select * From v_stock ");
            sb.Append("Select  USE,PRNUMBER,FIXASSET_OFFICIAL,FIXASSET_TEMP,STOCK_ID,ORDER_ID,JIG_NAME,JIG_CODE,JIGRANK,REV,REV_INSTOCK,STATUS,STATUS_STOCK,STATUSLABEL,UPBARCODE,USERORDER,N_RECEIVE,DATE_RECEIVE,");
            sb.Append(" N_DEBUG,DATE_DEBUGING,N_SENDING,DATE_SENDING,WCCODE,DATE_USERRECEIVE,DATE_USERRECEIVE,N_UPDATE_LOCAT,DATE_USERINLINE,MODEL_INSTOCK,");
            sb.Append(" CELL_INSTOCK,DEP_INSTOCK,DEPT_ABB_NAME,WC_INSTOCK,MENU,MODIFYJIG,COMPUTER_NAME,LOCATION,DOCUMENT");
            sb.Append(" From v_stock ");
            sb.Append(" WHERE MODIFYJIG  IN('Modify') ");
            if (Column != "0")
            {
                sb.Append("AND " + Column + " = '" + Keyword + "' ");
            }
            sb.Append("order by JIG_CODE,TO_NUMBER(JIGNUMBER, '9999999') ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable StockForFixasset(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            //  sb.Append("Select * From v_stock ");
            sb.Append("Select  PRNUMBER,FIXASSET_OFFICIAL,FIXASSET_TEMP,STOCK_ID,ORDER_ID,JIG_NAME,JIG_CODE,JIGRANK,REV,REV_INSTOCK,STATUS,STATUS_STOCK,STATUSLABEL,UPBARCODE,USERORDER,N_RECEIVE,DATE_RECEIVE,");
            sb.Append(" N_DEBUG,DATE_DEBUGING,N_SENDING,DATE_SENDING,WCCODE,DATE_USERRECEIVE,DATE_USERRECEIVE,N_UPDATE_LOCAT,DATE_USERINLINE,MODEL_INSTOCK,");
            sb.Append(" CELL_INSTOCK,DEP_INSTOCK,DEPT_ABB_NAME,WC_INSTOCK,MENU,MODIFYJIG,COMPUTER_NAME,LOCATION,DOCUMENT");
            sb.Append(" From v_stock ");

            sb.Append("where  STOCK_ID LIKE '%" + Keyword + "%' OR PRNUMBER  LIKE '%" + Keyword + "%'");

            sb.Append("order by JIG_CODE,TO_NUMBER(JIGNUMBER, '9999999') ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public DataTable StockForFixassetNew(String Column, String Keyword)
        {
            DataTable dtCurrency = new DataTable();
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            dtCurrency = GetModel.Currency();

            if (dtCurrency.Rows.Count > 0)
            {

                string JPYRate = dtCurrency.Rows[0]["EXCHANGE_RATE"].ToString();
                string THBRate = dtCurrency.Rows[1]["EXCHANGE_RATE"].ToString();
                string USDRate = dtCurrency.Rows[2]["EXCHANGE_RATE"].ToString();

                sb.Remove(0, sb.Length);
                sb.Append(" SELECT STOCK_ID,JIG_NAME,JIG_CODE,ACTUC_PRICE,CURRENCY_ACTUAL,FIXASSET_TEMP,PRNUMBER,DATEORDER,STATUS,ORDER_ID,ACTUC_PRICE,CURRENCY_ACTUAL FROM V_STOCK WHERE ");
                sb.Append(" (STATUS = 'completed_receiving_acceptance' OR STATUS = 'ordered') AND ");
                sb.Append(" (FIXASSET_TEMP IS NULL) AND  ");
                sb.Append(" ( (CURRENCY_ACTUAL ='THB' AND ACTUC_PRICE >=20000) OR (CURRENCY_ACTUAL ='USD' AND ACTUC_PRICE * "+USDRate+" >=20000) OR (CURRENCY_ACTUAL ='JPY' AND ACTUC_PRICE / "+JPYRate+" >=20000))");
                sb.Append(" ORDER BY DATEORDER");
                dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            }
            else
            { 
            
            }


          
            return dt;
        }


        public DataTable ReadmoreStock(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * From v_stock ");
           
            if (Column != "0")
            {
                sb.Append("where " + Column + " like '%" + Keyword + "%' ");
            }
            sb.Append("order by JIG_CODE,TO_NUMBER(JIGNUMBER, '9999999') ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable UpdateBy()
        {
            sb.Remove(0, sb.Length);
            sb.Append("select empno,first_name,last_name from  t_stjig_member where status='Approve' order by first_name");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
    }
}