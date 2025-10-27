using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Stock
{
    public class RevisionNotComplete
    {
        private StringBuilder sb = new StringBuilder();
        Model.BindData BindData = new BindData();
        DataTable dt = new DataTable();
        public DataTable RevivsionNotComplete(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("select * from v_stock where TO_NUMBER(rev,'9G999D99') <> TO_NUMBER(rev_instock,'9G999D99')  ");

            if (Column != "0")
            {
                sb.Append(" and " + Column + " like '%" + Keyword + "%' ");
            }
            sb.Append(" order by jig_code,stock_id");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public DataTable ExportStock(String ID, String JigName, String JigCode, String Rev, String Rank, String Status, String Label, String Model, String Cell, String RegisBy)
        {
            sb.Remove(0, sb.Length);
            //sb.Append("Select STOCK_ID,ORDER_ID,JIG_NAME,JIG_CODE,JIGRANK,REV,REV_INSTOCK,STATUS,STATUS_STOCK,STATUSLABEL,UPBARCODE,N_RECEIVE ");
            //sb.Append(" DATE_RECEIVE,N_DEBUG,DATE_DEBUGING,N_SENDING,DATE_SENDING,WCCODE,DATE_USERRECEIVE,DATE_USERRECEIVE,N_UPDATE_LOCAT,DATE_USERINLINE");
            //sb.Append(" MODEL_INSTOCK,CELL_INSTOCK,DEP_INSTOCK,DEPT_ABB_NAME,WC_INSTOCK,MENU,MODIFYJIG");
            sb.Append("Select * From v_stock where  TO_NUMBER(rev,'9G999D99') <> TO_NUMBER(rev_instock,'9G999D99') ");


            if (ID != String.Empty)
            {

                sb.Append(" AND STOCK_ID LIKE '%" + ID + "%'  ");

            }
            //else
            //{
            //    if (JigName != String.Empty || JigCode != String.Empty || Rev != String.Empty || Rank != String.Empty || Status != String.Empty
            //           || Label != String.Empty || Model != String.Empty || Cell != String.Empty || RegisBy != String.Empty)
            //        sb.Append(" WHERE STOCK_ID LIKE '%" + "null" + "%'  ");
            //}

            int count = 0;
            if (JigName != String.Empty)
            {

                //if (count == 0)
                //{
                //    sb.Append(" OR");
                //}
                //else
                //{
                //    sb.Append(" AND");
                //}
                sb.Append(" AND  UPPER(JIG_NAME) LIKE '%" + JigName.ToUpper() + "%'");
                count++;
            }
            if (JigCode != String.Empty)
            {
                //if (count == 0)
                //{
                //    sb.Append(" OR");
                //}
                //else
                //{
                //    sb.Append(" AND");
                //}
                sb.Append(" AND UPPER(JIG_CODE) LIKE '%" + JigCode.ToUpper() + "%'");
                count++;
            }
            if (Rev != String.Empty)
            {
                //if (count == 0)
                //{
                //    sb.Append(" OR");
                //}
                //else
                //{
                //    sb.Append(" AND");
                //}
                sb.Append(" AND REV_INSTOCK LIKE '%" + Rev + "%'");
                count++;
            }
            if (Rank != String.Empty)
            {
                //if (count == 0)
                //{
                //    sb.Append(" OR");
                //}
                //else
                //{
                //    sb.Append(" AND");
                //}
                sb.Append("  AND UPPER(JIGRANK) LIKE '%" + Rank.ToUpper() + "%'");
                count++;
            }
            if (Status != String.Empty)
            {
                //if (count == 0)
                //{
                //    sb.Append(" OR");
                //}
                //else
                //{
                //    sb.Append(" AND");
                //}
                sb.Append(" AND UPPER(STATUS_STOCK) LIKE '%" + Status.ToUpper() + "%' ");
                count++;
            }
            if (Label != String.Empty)
            {
                //if (count == 0)
                //{
                //    sb.Append(" OR");
                //}
                //else
                //{
                //    sb.Append(" AND");
                //}
                sb.Append(" AND UPPER(STATUSLABEL) LIKE '%" + Label.ToUpper() + "%'");
                count++;
            }
            if (Model != String.Empty)
            {
                //if (count == 0)
                //{
                //    sb.Append(" OR");
                //}
                //else
                //{
                //    sb.Append(" AND");
                //}
                sb.Append(" AND  UPPER(MODEL_INSTOCK) LIKE '%" + Model.ToUpper() + "%'");
                count++;
            }
            if (Cell != String.Empty)
            {
                //if (count == 0)
                //{
                //    sb.Append(" OR");
                //}
                //else
                //{
                //    sb.Append(" AND");
                //}
                sb.Append(" AND  UPPER(CELL_INSTOCK) LIKE '%" + Cell.ToUpper() + "%'");
                count++;
            }
            if (RegisBy != String.Empty)
            {
                //if (count == 0)
                //{
                //    sb.Append(" OR");
                //}
                //else
                //{
                //    sb.Append(" AND");
                //}
                sb.Append(" AND UPPER(WCCODE) LIKE '%" + RegisBy.ToUpper() + "%'");
                count++;
            }


            sb.Append(" order by JIG_CODE,TO_NUMBER(JIGNUMBER, '999999') ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
    }
}