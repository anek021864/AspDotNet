using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Register
{
    public class AttachPicture
    {
        String filename;

        


        public String SaveFile(string destination, string jigcode, string Rev, string filetype)
        {


        
            try
            { 
                filename = jigcode.Replace('-', '_');
                filename = filename + "_REV" + Rev + "." + filetype;
                var map = HttpContext.Current.Server.MapPath("~/content/FilePicture");
                var fileSavePath = System.IO.Path.Combine(map, filename);

                File.Copy(destination, fileSavePath, true);

              
                return "true";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString() ;
            }


        }

        public bool Picture(String Picture,String JigCode)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"UPDATE t_stjig_center SET  IMAGE =:IMAGE,PICTURE_BY=:PICTURE_BY,PICTURE_DATE=:PICTURE_DATE WHERE jig_code ='" + JigCode + "'";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":IMAGE", OracleDbType.Varchar2).Value = Picture;
                    com.Parameters.Add(":PICTURE_BY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":PICTURE_DATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd"); ;
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }
        }

         
    }
}