using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Member
{
    public class SetMember
    {
        String filename;
        public bool SaveFile(string destination, string jigcode, string Rev, string filetype)
        {
            try
            {
                filename = jigcode.Replace('-', '_');
                filename = filename + "_REV" + Rev + "." + filetype;
                var map = HttpContext.Current.Server.MapPath("~/content/FilePicture");
                var fileSavePath = System.IO.Path.Combine(map, filename);

                File.Copy(destination, fileSavePath, true);
                return true;
            }
            catch (Exception ex)
            {
                return false;
            }


        }

        public bool CreateMember(Entitry.Master.Member Member)
        {

            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"INSERT INTO T_STJIG_MEMBER (EMPNO,SALUTATION,FIRST_NAME,LAST_NAME,POSITION_ID,EMAIL,CHT,PASSWORD,DEP,PICTURE,PHONNUMBER,WC,status) 
values (:EMPNO,:SALUTATION,:FIRST_NAME,:LAST_NAME,:POSITION_ID,:EMAIL,:CHT,:PASSWORD,:DEP,:PICTURE,:PHONNUMBER,:WC,:status)";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":EMPNO", OracleDbType.Varchar2, 255).Value = Member.EMPNO;
                    com.Parameters.Add(":SALUTATION", OracleDbType.Varchar2, 255).Value = Member.SALUTATION;
                    com.Parameters.Add(":FIRST_NAME", OracleDbType.Varchar2, 255).Value = Member.FIRST_NAME;
                    com.Parameters.Add(":LAST_NAME", OracleDbType.Varchar2, 255).Value = Member.LAST_NAME;
                    com.Parameters.Add(":POSITION_ID", OracleDbType.Varchar2, 255).Value = Member.POSITION_ID;
                    com.Parameters.Add(":EMAIL", OracleDbType.Varchar2, 255).Value = Member.EMAIL;
                    com.Parameters.Add(":CHT", OracleDbType.Varchar2, 255).Value = Member.CHT;
                    com.Parameters.Add(":PASSWORD", OracleDbType.Varchar2, 255).Value = Member.PASSWORD;
                    com.Parameters.Add(":DEP", OracleDbType.Varchar2, 255).Value = Member.DEP;
                    com.Parameters.Add(":PICTURE", OracleDbType.Varchar2, 255).Value = Member.PICTURE;
                    com.Parameters.Add(":PHONNUMBER", OracleDbType.Varchar2, 255).Value = Member.PHONNUMBER;
                    com.Parameters.Add(":WC", OracleDbType.Varchar2, 255).Value = Member.WC;
                    com.Parameters.Add(":status", OracleDbType.Varchar2).Value ="Wait";
                    com.ExecuteNonQuery();
                    
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }

        }
        public String UpdateMember(Entitry.Master.Member Member)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_MEMBER SET  FIRST_NAME =:FIRST_NAME,LAST_NAME =:LAST_NAME,EMAIL=:EMAIL,PASSWORD=:PASSWORD,PHONNUMBER=:PHONNUMBER,WC=:WC,DEP=:DEP,POSITION_ID=:POSITION_ID");
            if (Member.PICTURE != "")
            {
                sb.Append(",PICTURE=:PICTURE ");
            }
            sb.Append(" WHERE T_STJIG_MEMBER.EMPNO ='" + Member.EMPNO + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":FIRST_NAME", OracleDbType.Varchar2, 255).Value = Member.FIRST_NAME;
                    com.Parameters.Add(":LAST_NAME", OracleDbType.Varchar2, 255).Value = Member.LAST_NAME;
                    com.Parameters.Add(":EMAIL", OracleDbType.Varchar2, 255).Value = Member.EMAIL;
                    com.Parameters.Add(":PASSWORD", OracleDbType.Varchar2, 255).Value = Member.PASSWORD;
                    com.Parameters.Add(":PHONNUMBER", OracleDbType.Varchar2, 255).Value = Member.PHONNUMBER;
                    com.Parameters.Add(":WC", OracleDbType.Varchar2, 255).Value = Member.WC;
                    com.Parameters.Add(":DEP", OracleDbType.Varchar2, 255).Value = Member.DEP;
                    com.Parameters.Add(":POSITION_ID", OracleDbType.Varchar2, 255).Value = Member.POSITION_ID;
                    if (Member.PICTURE != "")
                    {
                        com.Parameters.Add(":PICTURE", OracleDbType.Varchar2, 255).Value = Member.PICTURE;
                    }
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }

        }


        public String UpdateProfile(Entitry.Master.Member Member)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_MEMBER SET  FIRST_NAME =:FIRST_NAME,LAST_NAME =:LAST_NAME,EMAIL=:EMAIL,PASSWORD=:PASSWORD,PHONNUMBER=:PHONNUMBER");
            if (Member.DEP != "0")
            {
                sb.Append(",PICTURE=:PICTURE ");
            }
            sb.Append(" WHERE T_STJIG_MEMBER.EMPNO ='" + Member.EMPNO + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":FIRST_NAME", OracleDbType.Varchar2, 255).Value = Member.FIRST_NAME;
                    com.Parameters.Add(":LAST_NAME", OracleDbType.Varchar2, 255).Value = Member.LAST_NAME;
                    com.Parameters.Add(":EMAIL", OracleDbType.Varchar2, 255).Value = Member.EMAIL;
                    com.Parameters.Add(":PASSWORD", OracleDbType.Varchar2, 255).Value = Member.PASSWORD;
                    com.Parameters.Add(":PHONNUMBER", OracleDbType.Varchar2, 255).Value = Member.PHONNUMBER;

                    if (Member.DEP != "0")
                    {
                        com.Parameters.Add(":PICTURE", OracleDbType.Varchar2, 255).Value = Member.EMPNO + "." + Member.PICTURE;
                    }
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message.ToString(); }
            finally { con.Close(); }

        } 
    }
}