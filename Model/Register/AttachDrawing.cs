using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Register
{
    public class AttachDrawing
    {
        String filename;
        public bool SaveFile(string destination,string jigcode,string Rev,string filetype)
        { 
            try
            {
                filename = jigcode.Replace('-', '_');
                filename = filename + "_REV" + Rev + "."+filetype;
                var map = HttpContext.Current.Server.MapPath("~/content/FileDrawing");
                var fileSavePath = System.IO.Path.Combine(map, filename);

                File.Copy(destination, fileSavePath, true);
                return true;
            }
            catch (Exception ex)
            {
                return false;
            }
           
            
        }

        public bool Drawing(Entitry.AttachDrawing AttachDrawing,String Filename)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"UPDATE t_stjig_center SET 
                                                DRAWING =:DRAWING,STATUS=:STATUS,DRAWING_BY=:DRAWING_BY,DRAWING_DATE=:DRAWING_DATE
                                            WHERE JIG_CODE ='" + AttachDrawing.JIG_CODE + "'";


            string strSQL1 = null;
            strSQL1 = @"insert into  T_STJIG_CENTER_HISTORY select * from T_STJIG_CENTER where T_STJIG_CENTER.JIG_CODE = :jig_code ";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    String []NameDrawing = AttachDrawing.DRAWING.Split('\\');

                    com.Parameters.Add(":DRAWING", OracleDbType.Varchar2).Value = Filename;
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = AttachDrawing.STATUS;
                    com.Parameters.Add(":DRAWING_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":DRAWING_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd") ;
                    com.ExecuteNonQuery();
                };
                 
                using (OracleCommand com = new OracleCommand(strSQL1, con))
                {
                    com.Parameters.Add(":jig_code", OracleDbType.Varchar2, 255).Value = AttachDrawing.JIG_CODE;
                    com.ExecuteNonQuery();

                }; 

                tran.Commit();
                return true;
            }
            catch (Exception ex)
            {
                tran.Rollback();
                return false;
            }
            finally { con.Close(); }
        }
    }
}