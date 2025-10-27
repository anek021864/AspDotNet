using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Master.Position
{
    public class Position
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        BindData BindData = new BindData();

        public DataTable selectPosition(String Column, String Keyword)
        {
            sb.Remove(0, sb.Length);

            sb.Remove(0, sb.Length);
            sb.Append("Select * from T_STJIG_POSITION");
            if (Column != "0")
            {
                sb.Append(" WHERE "+Column+" = '" + Keyword + "'");
            }
            sb.Append(" order by ID ASC");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }

        public String UpdatePosition(Entitry.Master.Position Position)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_POSITION SET  BRAND =:BRAND,POSITION =:POSITION");

            sb.Append(" WHERE T_STJIG_POSITION.ID ='" + Position.ID + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":BRAND", OracleDbType.Varchar2, 255).Value = Position.BRAND;
                    com.Parameters.Add(":POSITION", OracleDbType.Varchar2, 255).Value = Position.POSITION;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }
            finally { con.Close(); }

        }

        public String InsertPosition(Entitry.Master.Position Position)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            sb.Remove(0, sb.Length);
            sb.Append(@"INSERT INTO T_STJIG_POSITION (ID,BRAND,POSITION) values (:ID,:BRAND,:POSITION)");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":ID", OracleDbType.Varchar2).Value = Position.ID;
                    com.Parameters.Add(":BRAND", OracleDbType.Varchar2).Value = Position.BRAND;
                    com.Parameters.Add(":POSITION", OracleDbType.Varchar2).Value = Position.POSITION;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }
            finally { con.Close(); }

        }

        public String DeletePosition(String ID)
        {
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                OracleCommand objCmd = new OracleCommand();
                String command = null; 
                command = "DELETE FROM T_STJIG_POSITION WHERE ID ='" + ID + "' ";
                objCmd = new OracleCommand(command, con);
                objCmd.ExecuteNonQuery();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }


        }

    }
}