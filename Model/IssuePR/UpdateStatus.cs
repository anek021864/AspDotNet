using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.IssuePR
{
    public class UpdateStatus
    {
        public bool Step3(DataTable dt)
        {
            OracleTransaction tran = null;
            Boolean CheckReceive = true;
             
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            for (int i = 0; i < dt.Rows.Count; i++)
            {
                string strSQL = null;
                strSQL = "UPDATE T_STJIG_ORDERJIG SET  STATUS =:STATUS WHERE T_STJIG_ORDERJIG.ORDER_ID='" +dt.Rows[i]["ORDER_ID"]+ "'";
                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":STATUS", OracleDbType.Varchar2, 255).Value = "UploadChamp"; 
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

        public bool Step3Modify(DataTable dt)
        {
            OracleTransaction tran = null;
            Boolean CheckReceive = true;

            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            for (int i = 0; i < dt.Rows.Count; i++)
            {
                string strSQL = null;
                strSQL = "UPDATE T_STJIG_ORDERJIG SET  STATUS =:STATUS WHERE T_STJIG_ORDERJIG.ORDER_ID='" + dt.Rows[i]["ORDER_ID"] + "'";
                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":STATUS", OracleDbType.Varchar2, 255).Value = "UploadChampMod";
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

        public bool Step2Spare(DataTable dt)
        {
            OracleTransaction tran = null;
            Boolean CheckReceive = true;

            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            for (int i = 0; i < dt.Rows.Count; i++)
            {
                string strSQL = null;
                strSQL = "UPDATE T_STJIG_ORDERJIG_SPARE SET  STATUS =:STATUS WHERE T_STJIG_ORDERJIG_SPARE.ORDER_ID='" + dt.Rows[i]["ORDER_ID"] + "'";
                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":STATUS", OracleDbType.Varchar2, 255).Value = "UploadChamp";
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

       
    }
}