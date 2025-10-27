using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model
{
    public class CONNECTION
    {
        public static string strcon;
        public static OracleConnection ConnectionDBoracle()
        {
            strcon = ConfigurationManager.ConnectionStrings["ConnectionStringStockJig"].ToString();// เรียก String จาก ไฟล์ Webconfig
            OracleConnection Conn = new OracleConnection(strcon);
            try
            {
                Conn.Open();
                return Conn;
            }
            catch (Exception ex)
            {
                return Conn;
            }

        }



        public static OracleConnection ConnectionDBoracleActual()
        {
            strcon = ConfigurationManager.ConnectionStrings["ConnectionStringDBActual"].ToString();// เรียก String จาก ไฟล์ Webconfig
            OracleConnection Conn = new OracleConnection(strcon);
            try
            {
                Conn.Open();
                return Conn;
            }
            catch (Exception ex)
            {
                return Conn;
            }

        }
    }
}