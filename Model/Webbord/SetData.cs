using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Webbord
{
    public class SetData
    {
        public bool Reply(Model.Webbord.StructureReply StructureReply)
        {

            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"INSERT INTO T_STJIG_REPLY(TID,REPLYNO,REPLYNAME,REPLYDATE,ANSWER) 
                                     values (:TID,:REPLYNO,:REPLYNAME,:REPLYDATE,:ANSWER)";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":TID", OracleDbType.Varchar2).Value = StructureReply.TID;
                    com.Parameters.Add(":REPLYNO", OracleDbType.Varchar2).Value = StructureReply.REPLYNO;
                    com.Parameters.Add(":REPLYNAME", OracleDbType.Varchar2).Value = StructureReply.REPLYNAME;
                    com.Parameters.Add(":REPLYDATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":ANSWER", OracleDbType.Clob).Value = StructureReply.ANSWER;

                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }

        }

        public bool Topic(Model.Webbord.StructureTopic StructureTopic)
        {

            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"INSERT INTO T_STJIG_TOPIC(TID,TOPIC,VIEWCOUNT,USERTOPIC,RECORDDATE) 
                                     values (:TID,:TOPIC,:VIEWCOUNT,:USERTOPIC,:RECORDDATE)";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":TID", OracleDbType.Varchar2).Value = StructureTopic.TID;
                    com.Parameters.Add(":TOPIC", OracleDbType.Varchar2).Value = StructureTopic.TOPIC;
                    com.Parameters.Add(":VIEWCOUNT", OracleDbType.Varchar2).Value = "0";
                    com.Parameters.Add(":USERTOPIC", OracleDbType.Varchar2).Value = StructureTopic.USERTOPIC;
                    com.Parameters.Add(":RECORDDATE", OracleDbType.Clob).Value = DateTime.Now.ToString("yyyy-MM-dd");

                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }

        }

        public bool CountViewTopic(String Count, String TID)
        {
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            sb.Remove(0, sb.Length);
            sb.Append("UPDATE T_STJIG_TOPIC SET ");
            sb.Append(" VIEWCOUNT =:VIEWCOUNT ");

            sb.Append("  WHERE TID ='" + TID + "'");
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                {
                    com.Parameters.Add(":VIEWCOUNT", OracleDbType.Varchar2).Value = Count; 
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return true;
            }
            catch (Exception ex) { return false; }
            finally { con.Close(); }
        }
    }
    public class StructureReply
    {
        public string TID { get; set; }
        public string REPLYNO { get; set; }
        public string REPLYNAME { get; set; }
        public string ANSWER { get; set; }
    }

    public class StructureTopic
    {
        public string TID { get; set; }
        public string TOPIC { get; set; }
        public string DESCRIPTION { get; set; }
        public string USERTOPIC { get; set; }
        public string VIEWCOUNT { get; set; } 
    }
}