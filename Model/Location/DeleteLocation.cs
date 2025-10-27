using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Location
{
    public class DeleteLocation
    {
        public bool Delete(String Model,String Cell)
        {
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                OracleCommand objCmd = new OracleCommand();
                String command = null;

                Cell = Cell.Replace("'", "''");
                Model = Model.Replace("'", "''");

                command = "DELETE FROM T_STJIG_LOCATION WHERE MODEL ='" + Model + "' and CELL = '" + Cell + "'";
                objCmd = new OracleCommand(command, con);
                objCmd.ExecuteNonQuery();
                return true;
            }
            catch(Exception ex) { 
                return false; 
            }
            finally { con.Close(); }
        }
    }
}