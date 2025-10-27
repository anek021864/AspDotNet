using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Stock
{
    public class Receive
    {
        private StringBuilder sb = new StringBuilder();
        Model.BindData BindData = new BindData();
        DataTable dt = new DataTable();
        public DataTable GetReceiveJigTool(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * From v_stock ");
            sb.Append(" where  (STATUS_STOCK = 'Start' AND (MODIFYJIG = 'Modify' OR MODIFYJIG IS NULL)) and (STATUS ='ordered' or STATUS ='completed_receiving_acceptance')");
            if (Column != "0")
            {
                sb.Append(" and " + Column + " = '" + Keyword + "' ");
            }
            sb.Append(" order by JIG_CODE,TO_NUMBER(JIGNUMBER, '999999') ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
        public bool ReceiveJig(List<Entitry.Receive> Receive)
        {
            OracleTransaction tran = null;
            Boolean CheckReceive = true;
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in Receive)
            {
                string strSQL = null;
                strSQL = @"UPDATE T_STJIG_STOCK SET  STATUS_STOCK =:STATUS,MEMBER_RECEIVE=:MEMBER_RECEIVE,DATE_RECEIVE=:DATE_RECEIVE,
JUDGEMENT_PLAN=:JUDGEMENT_PLAN,COMPUTER_NAME =:COMPUTER_NAME,LOCATION =:LOCATION,DOCUMENT =:DOCUMENT
WHERE t_stjig_stock.stock_id ='" + Value.STOCK_ID + "'";
                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = Value.STATUS;
                        com.Parameters.Add(":MEMBER_RECEIVE", OracleDbType.Varchar2).Value = Value.MEMBER_RECEIVE;
                        com.Parameters.Add(":DATE_RECEIVE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                        com.Parameters.Add(":JUDGEMENT_PLAN", OracleDbType.Varchar2).Value = Value.JUDGEMENT_PLAN;
                        com.Parameters.Add(":COMPUTER_NAME", OracleDbType.Varchar2).Value = Value.MEMBER_RECEIVE;
                        com.Parameters.Add(":LOCATION", OracleDbType.Varchar2).Value = "Use";
                        com.Parameters.Add(":DOCUMENT", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                        com.ExecuteNonQuery();
                    };
                }
                catch (Exception ex)
                {
                    CheckReceive = false;
                    break;
                }

            }
            if (CheckReceive)
            {
                tran.Commit();

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckReceive;

        }


        public String SetTempFixAsset(String StockID, String FixAssetTemp)
        {
            OracleTransaction tran = null;  
            var con = CONNECTION.ConnectionDBoracle();



            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_STOCK SET  FIXASSET_TEMP =:FIXASSET_TEMP
WHERE t_stjig_stock.stock_id ='" + StockID + "'";

            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":FIXASSET_TEMP", OracleDbType.Varchar2).Value = FixAssetTemp;
                    com.ExecuteNonQuery();

                };
                tran.Commit();
                return "Input Complete !!";
            }
            catch (Exception ex)
            {
                return ex.Message;

            }
            finally
            {
                con.Close();
            }



        }

        public String SetOfficialFixAsset(String StockID, String FixAssetOfficial, String FixAssetTemp)
        {
            OracleTransaction tran = null;  
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction(); 
            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_STOCK SET  FIXASSET_OFFICIAL =:FIXASSET_OFFICIAL,FIXASSET_TEMP =:FIXASSET_TEMP
WHERE t_stjig_stock.stock_id ='" + StockID + "'";

            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":FIXASSET_OFFICIAL", OracleDbType.Varchar2).Value = FixAssetOfficial;
                    com.Parameters.Add(":FIXASSET_TEMP", OracleDbType.Varchar2).Value = FixAssetTemp;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "Input Complete !!";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();

            }
            finally {
                con.Close();
            } 

        }
    }
}