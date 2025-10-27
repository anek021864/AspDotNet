using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.IssuePR
{
    public class SendingRoute
    {

       


        public string Process1(List<Entitry.SendingRoute> SendingRoute)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in SendingRoute)
            {
                string strSQL = null;
                strSQL = @"UPDATE T_STJIG_SENDING_CONTROL SET SEND1_BY=:SEND1_BY,SEND1_DATE=:SEND1_DATE,MEMBER_RECEIVE1_BY=:MEMBER_RECEIVE1_BY
,MEMBER_RECEIVE1_DATE=:RECEIVE1_DATE,ROUTE_STATUS=:ROUTE_STATUS WHERE SENDING_NUMBER = '" + Value.SENDING_NUMBER+"'";
                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":SEND1_BY", OracleDbType.Varchar2).Value = Value.SEND1_BY;
                        com.Parameters.Add(":SEND1_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                        com.Parameters.Add(":MEMBER_RECEIVE1_BY", OracleDbType.Varchar2).Value = Value.RECEIVE1_BY;
                        com.Parameters.Add(":MEMBER_RECEIVE1_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                        com.Parameters.Add(":ROUTE_STATUS", OracleDbType.Varchar2).Value = Value.ROUTE_STATUS; 
                        com.ExecuteNonQuery();
                    };
                }
                catch (Exception ex)
                {
                    CheckReceive = ex.Message;
                    break;
                }

            }
            if (CheckReceive == "true")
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
        public string Process2(List<Entitry.SendingRoute> SendingRoute)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in SendingRoute)
            {
                if (Value.FAM_REQ == "1")
                {
                    Value.ROUTE_STATUS = "3";
                    string strSQL = null;
                    strSQL = @"UPDATE T_STJIG_SENDING_CONTROL SET ROUTE_STATUS=:ROUTE_STATUS,ADMIN_RECEIVE1_BY=:ADMIN_RECEIVE1_BY,ADMIN_RECEIVE1_DATE=:ADMIN_RECEIVE1_DATE
WHERE SENDING_NUMBER = '" + Value.SENDING_NUMBER + "'";
                    try
                    {
                        using (OracleCommand com = new OracleCommand(strSQL, con))
                        { 
                           
                            com.Parameters.Add(":ROUTE_STATUS", OracleDbType.Varchar2).Value = Value.ROUTE_STATUS;
                            com.Parameters.Add(":ADMIN_RECEIVE1_BY", OracleDbType.Varchar2).Value = Value.ADMIN_RECEIVE1_BY;
                            com.Parameters.Add(":ADMIN_RECEIVE1_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                            com.ExecuteNonQuery();
                        };
                    }
                    catch (Exception ex)
                    {
                        CheckReceive = ex.Message;
                        break;
                    }
                }
                else
                {
                    Value.ROUTE_STATUS = "4";
                    string strSQL = null;
                    strSQL = @"UPDATE T_STJIG_SENDING_CONTROL SET REQUEST_FAM_BY=:REQUEST_FAM_BY,REQUEST_FAM_DATE=:REQUEST_FAM_DATE,ROUTE_STATUS=:ROUTE_STATUS 
 WHERE SENDING_NUMBER = '" + Value.SENDING_NUMBER + "'";
                    try
                    {
                        using (OracleCommand com = new OracleCommand(strSQL, con))
                        {
                            com.Parameters.Add(":REQUEST_FAM_BY", OracleDbType.Varchar2).Value = Value.REQUEST_FAM_BY;
                            com.Parameters.Add(":REQUEST_FAM_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy"); 
                            com.Parameters.Add(":ROUTE_STATUS", OracleDbType.Varchar2).Value = Value.ROUTE_STATUS;
                            com.ExecuteNonQuery();
                        };
                    }
                    catch (Exception ex)
                    {
                        CheckReceive = ex.Message;
                        break;
                    }
                }

             

            }
            if (CheckReceive == "true")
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
        public string Process3(List<Entitry.SendingRoute> SendingRoute)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in SendingRoute)
            {

                Value.ROUTE_STATUS = "3";
                string strSQL = null;
                strSQL = @"UPDATE T_STJIG_SENDING_CONTROL SET RECEIVE_FAM_BY=:RECEIVE_FAM_BY,RECEIVE_FAM_DATE=:RECEIVE_FAM_DATE
,ROUTE_STATUS=:ROUTE_STATUS WHERE SENDING_NUMBER = '" + Value.SENDING_NUMBER + "'";
                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":RECEIVE_FAM_BY", OracleDbType.Varchar2).Value = Value.RECEIVE_FAM_BY;
                        com.Parameters.Add(":RECEIVE_FAM_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy"); 
                        com.Parameters.Add(":ROUTE_STATUS", OracleDbType.Varchar2).Value = Value.ROUTE_STATUS;
                        com.ExecuteNonQuery();
                    };
                }
                catch (Exception ex)
                {
                    CheckReceive = ex.Message;
                    break;
                }

            }
            if (CheckReceive == "true")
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
        public string Process4(List<Entitry.SendingRoute> SendingRoute)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in SendingRoute)
            {
                string strSQL = null;
                strSQL = @"UPDATE T_STJIG_SENDING_CONTROL SET SEND2_BY=:SEND2_BY,SEND2_DATE=:SEND2_DATE,RECEIVE2_BY=:RECEIVE2_BY
,RECEIVE2_DATE=:RECEIVE2_DATE,ROUTE_STATUS=:ROUTE_STATUS WHERE SENDING_NUMBER = '" + Value.SENDING_NUMBER + "'";
                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":SEND2_BY", OracleDbType.Varchar2).Value = Value.SEND2_BY;
                        com.Parameters.Add(":SEND2_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                        com.Parameters.Add(":RECEIVE2_BY", OracleDbType.Varchar2).Value = Value.RECEIVE2_BY;
                        com.Parameters.Add(":RECEIVE2_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                        com.Parameters.Add(":ROUTE_STATUS", OracleDbType.Varchar2).Value = Value.ROUTE_STATUS;
                        com.ExecuteNonQuery();
                    };
                }
                catch (Exception ex)
                {
                    CheckReceive = ex.Message;
                    break;
                }

            }
            if (CheckReceive == "true")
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
        public string Process5(List<Entitry.SendingRoute> SendingRoute)
        {
            OracleTransaction tran = null;
            String CheckReceive = "true";
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in SendingRoute)
            {
                string strSQL = null;
                strSQL = @"UPDATE T_STJIG_SENDING_CONTROL SET COMPLETED_BY=:COMPLETED_BY,COMPLETED_DATE=:COMPLETED_DATE
,ROUTE_STATUS=:ROUTE_STATUS WHERE SENDING_NUMBER = '" + Value.SENDING_NUMBER + "'";
                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":COMPLETED_BY", OracleDbType.Varchar2).Value = Value.COMPLETED_BY;
                        com.Parameters.Add(":COMPLETED_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("dd-MM-yyy");
                        com.Parameters.Add(":ROUTE_STATUS", OracleDbType.Varchar2).Value = Value.ROUTE_STATUS;
                        com.ExecuteNonQuery();
                    };
                }
                catch (Exception ex)
                {
                    CheckReceive = ex.Message;
                    break;
                }

            }
            if (CheckReceive == "true")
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
    }
}