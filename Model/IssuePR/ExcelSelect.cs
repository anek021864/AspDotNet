using System;
using System.Collections.Generic;
using System.Data;
using System.Data.OleDb;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.IssuePR
{
    public class ExcelSelect
    {
        public static DataTable Excel(string path)
        {

            DataTable exDT = new DataTable();
            System.IO.Path.GetExtension(path);
            string connStr = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + path + ";Extended Properties=\"Excel 12.0;HDR=No;IMEX=1;Header=True;\"";
            DataSet ds = new DataSet();
            using (OleDbConnection excelCon = new OleDbConnection(connStr))
            {
                try
                {
                    excelCon.Open();
                    string strQuery = "SELECT * From [Master$]";
                    using (OleDbDataAdapter exDA = new OleDbDataAdapter(strQuery, excelCon))
                    {

                        exDA.Fill(exDT);

                    }
                }
                catch (Exception oledb)
                {
                    throw new Exception(oledb.Message.ToString());
                   
                }
                finally
                {
                    excelCon.Close();
                }
            }

            return exDT;
        }
    }
}