using Newtonsoft.Json;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model
{
    public class BindData
    {
         
        public DataTable BindDataOracleCommand(string str)
        {
            DataTable dt = new DataTable();

            OracleDataReader dr;
            OracleDataReader dr1;
            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                using (OracleCommand com = new OracleCommand(str, con))
                {
                    dr = com.ExecuteReader();
                   
                    dt.Load(dr);
                    dr.Close();
                };
                //using (OracleDataAdapter com = new OracleDataAdapter(str, con))
                //{

                //    com.Fill(dt);
                //    //dr.Close();
                //};
                return dt;
                
            }
            catch (Exception ex) { dt = null; }
            finally
            {
                con.Close();
            }
            return dt;
        }

        public DataTable BindDataOracleCommandActual(string str)
        {
            DataTable dt = new DataTable();

            OracleDataReader dr;
            OracleDataReader dr1;
            var con = CONNECTION.ConnectionDBoracleActual();
            try
            {

                using (OracleCommand com = new OracleCommand(str, con))
                {
                    dr = com.ExecuteReader();

                    dt.Load(dr);
                    dr.Close();
                };
                //using (OracleDataAdapter com = new OracleDataAdapter(str, con))
                //{

                //    com.Fill(dt);
                //    //dr.Close();
                //};
                return dt;

            }
            catch (Exception ex) { dt = null; }
            finally
            {
                con.Close();
            }
            return dt;
        }

        public String ToJson(OracleDataReader rdr)
        {
            StringBuilder sb = new StringBuilder();
            StringWriter sw = new StringWriter(sb);

            using (JsonWriter jsonWriter = new JsonTextWriter(sw))
            {
                jsonWriter.WriteStartArray();

                while (rdr.Read())
                {
                    jsonWriter.WriteStartObject();

                    int fields = rdr.FieldCount;

                    for (int i = 0; i < fields; i++)
                    {
                        jsonWriter.WritePropertyName(rdr.GetName(i));
                        jsonWriter.WriteValue(rdr[i]);
                    }

                    jsonWriter.WriteEndObject();
                }

                jsonWriter.WriteEndArray();

                return sw.ToString();
            }
        }
    }
}