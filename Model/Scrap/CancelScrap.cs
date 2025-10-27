using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Scrap
{
    public class CancelScrap
    {
        public bool Cancel(List<Entitry.CheckScrap> CheckScrap)
        {

            OracleTransaction tran = null;
            Boolean CheckRegister = true;



            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in CheckScrap)
            {
                string strSQL = null;
                strSQL = "UPDATE T_STJIG_STOCK SET  STATUS_STOCK =:STATUS_STOCK,MEMBER_CHECKSCRAP=:MEMBER_CHECKSCRAP,DATE_CHECKSCRAP=:DATE_CHECKSCRAP WHERE T_STJIG_STOCK.STOCK_ID= '" + Value.STOCK_ID + "'";
                try
                {

                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {

                        com.Parameters.Add(":STATUS_STOCK", OracleDbType.Varchar2).Value = "InLine";
                        com.Parameters.Add(":MEMBER_CHECKSCRAP", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":DATE_CHECKSCRAP", OracleDbType.Varchar2).Value = String.Empty ;
                        com.ExecuteNonQuery();
                    };


                }
                catch (Exception ex)
                {
                    CheckRegister = false;
                    break;
                }

            }
            if (CheckRegister)
            {
                tran.Commit();

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckRegister;

        }


        public bool ManagerCancelScrap(List<Entitry.CheckScrap> CheckScrap)
        {

            OracleTransaction tran = null;
            Boolean CheckRegister = true;



            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in CheckScrap)
            {
                //DeleteStock(Value.STOCK_ID);
                string strSQL = null;
                strSQL = "UPDATE T_STJIG_STOCK SET  STATUS_STOCK =:STATUS_STOCK,MEMBER_CHECKSCRAP=:MEMBER_CHECKSCRAP,DATE_CHECKSCRAP=:DATE_CHECKSCRAP,MEMBER_APPROVESCRAP=:MEMBER_APPROVESCRAP,DATE_APPROVESCRAP=:DATE_APPROVESCRAP WHERE T_STJIG_STOCK.STOCK_ID='" + Value.STOCK_ID + "'";
                try
                {

                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":STATUS_STOCK", OracleDbType.Varchar2).Value = "InLine";
                        com.Parameters.Add(":MEMBER_CHECKSCRAP", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":DATE_CHECKSCRAP", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":MEMBER_APPROVESCRAP", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":DATE_APPROVESCRAP", OracleDbType.Varchar2).Value = String.Empty;
                        com.ExecuteNonQuery();
                    };


                }
                catch (Exception ex)
                {
                    CheckRegister = false;
                    break;
                }

            }
            if (CheckRegister)
            {

                tran.Commit();
              

            }
            else
            {
                tran.Rollback();
            }
            con.Close();

            return CheckRegister;

        }
    }
}