using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Scrap
{
    public class SetCheckScrap
    {
        public bool CheckScrap(List<Entitry.CheckScrap> CheckScrap,String MemberLogin)
        {
             
            OracleTransaction tran = null;
            Boolean CheckRegister = true;
        
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in CheckScrap)
            {
                string strSQL = null;
                strSQL = "UPDATE T_STJIG_STOCK SET  STATUS_STOCK =:STATUS_STOCK,MEMBER_CHECKSCRAP=:MEMBER_CHECKSCRAP,DATE_CHECKSCRAP=:DATE_CHECKSCRAP WHERE T_STJIG_STOCK.STOCK_ID= '"+Value.STOCK_ID+"'";
                try
                {

                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":STATUS_STOCK", OracleDbType.Varchar2).Value = "CheckScrap";
                        com.Parameters.Add(":MEMBER_CHECKSCRAP", OracleDbType.Varchar2).Value = MemberLogin;
                        com.Parameters.Add(":DATE_CHECKSCRAP", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd"); ;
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

        public bool ApproveScrap(List<Entitry.CheckScrap> CheckScrap, String MemberLogin)
        {

            OracleTransaction tran = null;
            Boolean CheckRegister = true;

            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in CheckScrap)
            {
                //DeleteStock(Value.STOCK_ID);
                string strSQL = null;
                strSQL = "UPDATE T_STJIG_STOCK SET  STATUS_STOCK =:STATUS_STOCK,MEMBER_APPROVESCRAP=:MEMBER_APPROVESCRAP,DATE_APPROVESCRAP=:DATE_APPROVESCRAP WHERE T_STJIG_STOCK.STOCK_ID='" + Value.STOCK_ID + "'";
                try
                {

                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":STATUS_STOCK", OracleDbType.Varchar2).Value = "Scrap";
                        com.Parameters.Add(":MEMBER_APPROVESCRAP", OracleDbType.Varchar2).Value = MemberLogin;
                        com.Parameters.Add(":DATE_APPROVESCRAP", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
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
                //InsertScrap(CheckScrap);

                DeletePMPlan(CheckScrap);
               
            }
            else
            {
                tran.Rollback();
            }
            con.Close();       
            return CheckRegister;

        }


        public bool DeletePMPlan(List<Entitry.CheckScrap> CheckScrap)
        {
            OracleTransaction tran = null;
            Boolean CheckRegister = true;
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            string datetime = DateTime.Now.ToString("MM-yyyy");
            foreach (var Value in CheckScrap)
            {
                string strSQL = null;
                strSQL = @"delete from t_pm_plan_list where stock_id='" + Value.STOCK_ID + "' and  t_pm_plan_list.plan >= '"+ datetime + "'";
                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.ExecuteNonQuery();
                    };

                    CheckRegister = true;
                }
                catch (Exception ex) { CheckRegister = false; }
                finally { }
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

        public bool InsertScrap(List<Entitry.CheckScrap> CheckScrap)
        {
            OracleTransaction tran = null;
            Boolean CheckRegister = true; 
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in CheckScrap)
            {
                string strSQL = null;
                strSQL = @"Insert Into t_stjig_scrap Select * from t_stjig_stock where stock_id='" + Value.STOCK_ID + "'";
                try
                {

                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.ExecuteNonQuery();
                    };

                    CheckRegister =  true;
                }
                catch (Exception ex) { CheckRegister=  false; }
                finally { }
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

        public bool DeleteStock(List<Entitry.CheckScrap> CheckScrap)
        {
            
            Boolean CheckRegister = true;
            OracleTransaction tran = null; 
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in CheckScrap)
            { 
                string strSQL = null;
                strSQL = @"DELETE FROM T_STJIG_STOCK WHERE STOCK_ID ='" + Value.STOCK_ID + "'";
                try
                {
                   
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.ExecuteNonQuery();
                    };

                    CheckRegister =true;
                }
                catch (Exception ex) { CheckRegister =false; }

                finally {  }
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