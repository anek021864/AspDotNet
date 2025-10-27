using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.OleDb;
using System.Linq;
using System.Text;
using System.Web;
using Excel = Microsoft.Office.Interop.Excel;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Master.JigList
{
    public class JigList
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        // Model.BindData _BindData = new BindData();

        BindData BindData = new BindData();
        public DataTable SelectTable_name()
        {
            sb.Remove(0, sb.Length); 
            sb.Append("SELECT table_name FROM cols where table_name like '%T_STJIG_JIGLIST%' group by table_name ");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }


        public bool DeleteJigList(String TableName)
        {
            var con = CONNECTION.ConnectionDBoracle();
            try
            {
                OracleCommand objCmd = new OracleCommand();
                String strSQL = null;
                strSQL = "DELETE FROM " + TableName + " ";
                objCmd = new OracleCommand(strSQL, con);
                objCmd.ExecuteNonQuery();
                return true;
            }
            catch { return false; }
            finally { con.Close(); }
           
        }

        public void InsertJigList(Entitry.Master.JigList JigList, String TableName)
        {

            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"INSERT INTO " + TableName + " (jig_id,jig_name,jig_code,updatedate,status,CATGORY,SUB_CATGORY,JIGRANK,REV) values (:jig_id,:JIG_NAME,:JIG_CODE,:UPDATEDATE,:STATUS,:CATGORY,:SUB_CATGORY,:JIGRANK,:REV)";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":jig_id", OracleDbType.Varchar2).Value = JigList.JIG_CODE;
                    com.Parameters.Add(":JIG_NAME", OracleDbType.Varchar2).Value = JigList.JIG_NAME;
                    com.Parameters.Add(":JIG_CODE", OracleDbType.Varchar2).Value = JigList.JIG_CODE;
                    com.Parameters.Add(":UPDATEDATE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy/MM/dd");
                    com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = JigList.STATUS;
                    com.Parameters.Add(":CATGORY", OracleDbType.Varchar2).Value = JigList.CATGORY;
                    com.Parameters.Add(":SUB_CATGORY", OracleDbType.Varchar2).Value = JigList.SUBCATGORY;
                    com.Parameters.Add(":JIGRANK", OracleDbType.Varchar2).Value = JigList.JIGRANK;
                    com.Parameters.Add(":REV", OracleDbType.Varchar2).Value = JigList.REV;

                    com.ExecuteNonQuery();
                };
                tran.Commit();

            }
            catch (Exception) { }
            finally { con.Close(); }

        }


        ///-----------------
        ///

        public static DataTable ExcelSelectInventory(string path)
        {

            DataTable exDT = new DataTable();

            //Add Reference Excel 12.0
            string connStr = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + path + ";Extended Properties=\"Excel 12.0;HDR=No;IMEX=1;Header=True;\"";
            //string connStr = "Provider=Microsoft.Jet.OLEDB.4.0;Data Source=" + path + ";Extended Properties=\"Excel 12.0;HDR=No;IMEX=1;Header=True;\"";
            //connStr = Provider=Microsoft.ACE.OLEDB.12.0;Data Source=D:\work\ztest.xlsx;Extended Properties="Excel 12.0;HDR=No;IMEX=1;Header=True;"
            //DataTable dt = new DataTable("dtExcel");

            DataSet ds = new DataSet();
            using (OleDbConnection excelCon = new OleDbConnection(connStr))
            {
                try
                {
                    excelCon.Open();
                    //string strQuery = "SELECT * From [" + sheetNames[0] + "B1:B5]";
                    string strQuery = "SELECT * From [Master$]";//Input 1-1 ｪﾗ靉 sheet

                    using (OleDbDataAdapter exDA = new OleDbDataAdapter(strQuery, excelCon))
                    {

                        exDA.Fill(exDT);

                    }
                }
                catch (OleDbException oledb)
                {
                    HttpContext.Current.Response.Write("<script>alert('" + oledb.Message.ToString() + "');</script>");
                }
                finally
                {
                    excelCon.Close();
                }
            }

            return exDT;
        }


        public static DataTable ExcelSelectTDMData(string path)
        {

            DataTable exDT = new DataTable();

            //Add Reference Excel 12.0
            string connStr = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + path + ";Extended Properties=\"Excel 12.0;HDR=No;IMEX=1;Header=True;\"";
            //string connStr = "Provider=Microsoft.Jet.OLEDB.4.0;Data Source=" + path + ";Extended Properties=\"Excel 12.0;HDR=No;IMEX=1;Header=True;\"";
            //connStr = Provider=Microsoft.ACE.OLEDB.12.0;Data Source=D:\work\ztest.xlsx;Extended Properties="Excel 12.0;HDR=No;IMEX=1;Header=True;"
            //DataTable dt = new DataTable("dtExcel");

            DataSet ds = new DataSet();
            using (OleDbConnection excelCon = new OleDbConnection(connStr))
            {
                try
                {
                    excelCon.Open();
                    //string strQuery = "SELECT * From [" + sheetNames[0] + "B1:B5]";
                    string strQuery = "SELECT * From [TDM$]";//Input 1-1 ｪﾗ靉 sheet

                    using (OleDbDataAdapter exDA = new OleDbDataAdapter(strQuery, excelCon))
                    {

                        exDA.Fill(exDT);

                    }
                }
                catch (OleDbException oledb)
                {
                    HttpContext.Current.Response.Write("<script>alert('" + oledb.Message.ToString() + "');</script>");
                }
                finally
                {
                    excelCon.Close();
                }
            }

            return exDT;
        }

        public static DataTable ExcelSelectInventoryF2(string path)
        {

            DataTable exDT = new DataTable();

            //Add Reference Excel 12.0
            string connStr = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + path + ";Extended Properties=\"Excel 12.0;HDR=No;IMEX=1;Header=True;\"";
            //string connStr = "Provider=Microsoft.Jet.OLEDB.4.0;Data Source=" + path + ";Extended Properties=\"Excel 12.0;HDR=No;IMEX=1;Header=True;\"";
            //connStr = Provider=Microsoft.ACE.OLEDB.12.0;Data Source=D:\work\ztest.xlsx;Extended Properties="Excel 12.0;HDR=No;IMEX=1;Header=True;"
            //DataTable dt = new DataTable("dtExcel");

            DataSet ds = new DataSet();
            using (OleDbConnection excelCon = new OleDbConnection(connStr))
            {
                try
                {
                    excelCon.Open();
                    //string strQuery = "SELECT * From [" + sheetNames[0] + "B1:B5]";
                    string strQuery = "SELECT * From [01$]";//Input 1-1 ｪﾗ靉 sheet

                    using (OleDbDataAdapter exDA = new OleDbDataAdapter(strQuery, excelCon))
                    {

                        exDA.Fill(exDT);

                    }
                }
                catch (OleDbException oledb)
                {
                    HttpContext.Current.Response.Write("<script>alert('" + oledb.Message.ToString() + "');</script>");
                }
                finally
                {
                    excelCon.Close();
                }
            }

            return exDT;
        }

        public static DataTable ExcelSelectLinkFixPDEP(string path)
        {

            DataTable exDT = new DataTable();

            //Add Reference Excel 12.0
            string connStr = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + path + ";Extended Properties=\"Excel 12.0;HDR=No;IMEX=1;Header=True;\"";
            //string connStr = "Provider=Microsoft.Jet.OLEDB.4.0;Data Source=" + path + ";Extended Properties=\"Excel 12.0;HDR=No;IMEX=1;Header=True;\"";
            //connStr = Provider=Microsoft.ACE.OLEDB.12.0;Data Source=D:\work\ztest.xlsx;Extended Properties="Excel 12.0;HDR=No;IMEX=1;Header=True;"
            //DataTable dt = new DataTable("dtExcel");

            DataSet ds = new DataSet();
            using (OleDbConnection excelCon = new OleDbConnection(connStr))
            {
                try
                {
                    excelCon.Open();
                    //string strQuery = "SELECT * From [" + sheetNames[0] + "B1:B5]";
                    string strQuery = "SELECT * From [DATA$]";//Input 1-1 ｪﾗ靉 sheet

                    using (OleDbDataAdapter exDA = new OleDbDataAdapter(strQuery, excelCon))
                    {

                        exDA.Fill(exDT);

                    }
                }
                catch (OleDbException oledb)
                {
                    HttpContext.Current.Response.Write("<script>alert('" + oledb.Message.ToString() + "');</script>");
                }
                finally
                {
                    excelCon.Close();
                }
            }

            return exDT;
        }
        public static DataTable ExcelSelectLinkFixID(string path)
        {

            DataTable exDT = new DataTable();

            //Add Reference Excel 12.0
            string connStr = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + path + ";Extended Properties=\"Excel 12.0;HDR=No;IMEX=1;Header=True;\"";
            //string connStr = "Provider=Microsoft.Jet.OLEDB.4.0;Data Source=" + path + ";Extended Properties=\"Excel 12.0;HDR=No;IMEX=1;Header=True;\"";
            //connStr = Provider=Microsoft.ACE.OLEDB.12.0;Data Source=D:\work\ztest.xlsx;Extended Properties="Excel 12.0;HDR=No;IMEX=1;Header=True;"
            //DataTable dt = new DataTable("dtExcel");

            DataSet ds = new DataSet();
            using (OleDbConnection excelCon = new OleDbConnection(connStr))
            {
                try
                {
                    excelCon.Open();
                    //string strQuery = "SELECT * From [" + sheetNames[0] + "B1:B5]";
                    string strQuery = "SELECT * From [Master$]";//Input 1-1 ｪﾗ靉 sheet

                    using (OleDbDataAdapter exDA = new OleDbDataAdapter(strQuery, excelCon))
                    {

                        exDA.Fill(exDT);

                    }
                }
                catch (OleDbException oledb)
                {
                    HttpContext.Current.Response.Write("<script>alert('" + oledb.Message.ToString() + "');</script>");
                }
                finally
                {
                    excelCon.Close();
                }
            }

            return exDT;
        }

        public static DataTable ExcelSelect(string path)
        {

            DataTable exDT = new DataTable();

            //Add Reference Excel 12.0
            string connStr = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + path + ";Extended Properties=\"Excel 12.0;HDR=No;IMEX=1;Header=True;\"";
            //string connStr = "Provider=Microsoft.Jet.OLEDB.4.0;Data Source=" + path + ";Extended Properties=\"Excel 12.0;HDR=No;IMEX=1;Header=True;\"";
            //connStr = Provider=Microsoft.ACE.OLEDB.12.0;Data Source=D:\work\ztest.xlsx;Extended Properties="Excel 12.0;HDR=No;IMEX=1;Header=True;"
            //DataTable dt = new DataTable("dtExcel");

            DataSet ds = new DataSet();
            using (OleDbConnection excelCon = new OleDbConnection(connStr))
            {
                try
                {
                    excelCon.Open();
                    //string strQuery = "SELECT * From [" + sheetNames[0] + "B1:B5]";
                    string strQuery = "SELECT * From [List$]";//Input 1-1 ｪﾗ靉 sheet

                    using (OleDbDataAdapter exDA = new OleDbDataAdapter(strQuery, excelCon))
                    {

                        exDA.Fill(exDT);

                    }
                }
                catch (OleDbException oledb)
                {
                    HttpContext.Current.Response.Write("<script>alert('" + oledb.Message.ToString() + "');</script>");
                }
                finally
                {
                    excelCon.Close();
                }
            }

            return exDT;
        }

        public static DataTable ExcelSelectCurrent(string path)
        {

            DataTable exDT = new DataTable();

            //Add Reference Excel 12.0
            string connStr = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + path + ";Extended Properties=\"Excel 12.0;HDR=No;IMEX=1;Header=True;\"";
            //connStr = Provider=Microsoft.ACE.OLEDB.12.0;Data Source=D:\work\ztest.xlsx;Extended Properties="Excel 12.0;HDR=No;IMEX=1;Header=True;"
            //DataTable dt = new DataTable("dtExcel");

            DataSet ds = new DataSet();
            using (OleDbConnection excelCon = new OleDbConnection(connStr))
            {
                try
                {
                    excelCon.Open();
                    //string strQuery = "SELECT * From [" + sheetNames[0] + "B1:B5]";
                    string strQuery = "SELECT * From [Sheet1$]";//Input 1-1 ｪﾗ靉 sheet

                    using (OleDbDataAdapter exDA = new OleDbDataAdapter(strQuery, excelCon))
                    {

                        exDA.Fill(exDT);

                    }
                }
                catch (OleDbException oledb)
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

        public static DataTable ExcelSelectUpPR(string path)
        {

            DataTable exDT = new DataTable();

            //Add Reference Excel 12.0
            string connStr = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + path + ";Extended Properties=\"Excel 12.0;HDR=YES;IMEX=1;Header=True;\"";
            //connStr = Provider=Microsoft.ACE.OLEDB.12.0;Data Source=D:\work\ztest.xlsx;Extended Properties="Excel 12.0;HDR=No;IMEX=1;Header=True;"
            //DataTable dt = new DataTable("dtExcel");

            DataSet ds = new DataSet();
            using (OleDbConnection excelCon = new OleDbConnection(connStr))
            {
                try
                {
                    excelCon.Open();
                    //string strQuery = "SELECT * From [" + sheetNames[0] + "B1:B5]";
                    string strQuery = "SELECT * From [Master$]";//Input 1-1 ｪﾗ靉 sheet



                    using (OleDbDataAdapter exDA = new OleDbDataAdapter(strQuery, excelCon))
                    {

                        exDA.Fill(exDT);

                    }
                }
                catch (OleDbException oledb)
                {
                    //throw new Exception(oledb.Message.ToString());

                    HttpContext.Current.Response.Write("<script>alert('" + oledb.Message.ToString() + "');</script>");
                    exDT = null;
                }
                finally
                {
                    excelCon.Close();
                }
            }

            return exDT;
        }

        public static void ExcelToDataTable(string path)
        {
            string strFileName = "UploadChamp2.xls"; ;
            //var newfile = new FileInfo(Server.MapPath("~/Myfiles/" + strFileName));
            //string strfile = Server.MapPath("~/Myfiles/" + strFileName);



            Excel.Application xlApp;
            Excel.Workbook xlWorkBook;
            Excel.Worksheet xlWorkSheet;
            object mis = Type.Missing;



            xlApp = new Excel.Application();

            xlWorkBook = xlApp.Workbooks.Open(path);
            xlWorkBook.Application.Visible = false;

            xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(2);
            xlWorkSheet.Name = "work sheet";

            //xlWorkBook = xlApp.Workbooks.Open(strTemplate, 0, true, 5, "", "", true, Microsoft.Office.Interop.Excel.XlPlatform.xlWindows, "\t", false, false, 0, true, 1, 0);

            //xlWorkSheet = (Excel.Worksheet)xlWorkBook.Worksheets.get_Item(2);
            //xlWorkSheet.Name = "work sheet";
            int i = 2;
            while (i < xlWorkSheet.Rows.Count)
            {
                string t = xlWorkSheet.Cells.Item[i, 1].Value.ToString();
                if (xlWorkSheet.Cells.Item[i, 1].Value.ToString() == "")
                {
                    break;
                }
                i++;
            }


        }
    }
}