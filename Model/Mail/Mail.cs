using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Mail
{
    public class Mail
    {
        public string Signature
        {
            get
            {
                return "\r\n\r\n-------------------------------------\r\n" +
                       "System auto Email IT Project PDE \r\n" +
                       "Develop by Dept: PDE-RA " +
                       "Canon Hi-Tech(Thailand) Ltd. \r\n" +
                       "\r\nUnder\r\n" +
                       "SOMYOS PADUNGCHAY     Tel 5388 <somyos@mail.canon>r\n" +
                       "JANYA KHOTPUTORN      Tel 3021 <janya496@mail.canon>r\n" +
                       "Anek Kansanthia       Tel 1332 <anek358@mail.canon>\r\n" +
                       //"Panams Srisook   Tel 1332      <panumas_s@cht.canon.co.th>\r\n" +
                       "-------------------------------------\r\n";
            }
        }
        public string Head
        {
            get
            {
                return "This's  Email From IT Project PDE " +
                       "Generate of " + DateTime.Now.ToString("dd-MM-yyyy HH:mm:yyyy") + "\r\n" +
                       "-------------------------------------\r\n\r\n";
            }

        }
        public string HeadReject
        {
            get
            {
                return "This's Email Reject Order JIG From IT Project PDE " +
                       "Generate of " + DateTime.Now.ToString("dd-MM-yyyy HH:mm:yyyy") + "\r\n" +
                       "-------------------------------------\r\n\r\n";
            }

        }
        public string Subject
        {
            get
            {
                return "Return Order (" + DateTime.Now.ToString("dd-MM-yyy HH:mm:ss") + ")";
            }

        }
        public string To
        {
            get
            {
                /*ATDDataContext context2 = new ATDDataContext();
                string Mail_To = "";
                var result = from r in context2.MailNotifications
                             select r;
                foreach (var mail in result)
                {
                    Mail_To+=mail.Mail+',';
                }
                Mail_To = Mail_To.Substring(0, Mail_To.Length - 1);
                
                return Mail_To;*/
                return null;
            }
        }
        public string Cc
        {
            get
            {
                return "udomsak@cht.canon.co.th," +
                       "panus@cht.canon.co.th," +
                       "thanawut@cht.canon.co.th";
            }
        }
        public string NetworkCredential_User
        {
            get
            {
                return "C021864";
            }
        }
        public string NetworkCredential_Pass
        {
            get
            {
                return "anek";
            }
        }
        public string Host_POP3_Server
        {
            get
            {
                // return "10.129.15.201";
                return "nonauth-smtp.global.canon.co.jp";
               // return "192.168.225.75";

                // return "10.129.15.206";
                //return "it-sc-sv";
            }
        }
        public string Host_SMTP_Server
        {
            get
            {
                //return "10.129.15.201";
                return "10.129.15.206";
                //return "it-sc-sv";
            }
        }
        public string From
        {
            get
            {
                return "ITProjectPDE-J@cht.canon.co.th";
            }
        }
    }
}