using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Location
{
    public class AddLocation
    {
        public bool Location(String Model,String Cell)
        {

            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"INSERT INTO T_STJIG_LOCATION (MODEL,CELL) values (:MODEL,:CELL)";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2, 255).Value = Model;
                    com.Parameters.Add(":CELL", OracleDbType.Varchar2, 255).Value = Cell;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex)
            { 
                return false;
            }
            finally { con.Close(); }
        }
    }
}