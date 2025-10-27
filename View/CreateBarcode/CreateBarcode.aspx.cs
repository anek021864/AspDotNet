using JIGCTRLONLINE_PHASE2_NEW.Model;
using Newtonsoft.Json;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.CreateBarcode
{
    public partial class CreateBarcode : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String setBarcode(List<Entitry.Barcode> Barcode)
        {
            OracleTransaction tran = null;
            Boolean CheckRegister = true;
            //Model.Barcode.GetRegisterFinish GetRegisterFinish = new Model.Barcode.GetRegisterFinish();
            //var data = JsonConvert.SerializeObject(GetRegisterFinish.RegisterFinish(JigCode), Formatting.Indented);
            string strSQL = null;
            strSQL = @"INSERT INTO T_STJIG_ORDERJIG(ORDER_ID,CENTER_ID,TYPE,QTY,CLASSIFIER,PRICE,SUBLEDGER,AMOUNT,DELDATE,SUPPLIER,REQ,USE,PAY,COUNTRY,STATUS,REQUESTBY,MODEL,PHASE,DEBUGDATE,SENDINGDATE,S1,S2,S3,ACTUALSUP,FREE,REMARK,SENDINGCHECK,DATEORDER,MODIFYFIX,CURRENCY,BUDGET,CHECKORDERDATE,UPBARCODE,PRNUMBER) 
                                     values (:ORDER_ID,:CENTER_ID,:TYPE,:QTY,:CLASSIFIER,:PRICE,:SUBLEDGER,:AMOUNT,:DELDATE,:SUPPLIER,:REQ,:USE,:PAY,:COUNTRY,:STATUS,:REQUESTBY,:MODEL,:PHASE,:DEBUGDATE,:SENDINGDATE,:S1,:S2,:S3,:ACTUALSUP,:FREE,:REMARK,:SENDINGCHECK,:DATEORDER,:MODIFYFIX,:CURRENCY,:BUDGET,:CHECKORDERDATE,:UPBARCODE,:PRNUMBER)";

            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in Barcode)
            {
               
                try
                {

                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":ORDER_ID", OracleDbType.Varchar2).Value = Value.ORDER_ID;
                        com.Parameters.Add(":CENTER_ID", OracleDbType.Varchar2).Value = Value.CENTER_ID;
                        com.Parameters.Add(":TYPE", OracleDbType.Varchar2).Value = "CURRENT";
                        com.Parameters.Add(":QTY", OracleDbType.Varchar2).Value = Value.QTY;
                        com.Parameters.Add(":CLASSIFIER", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":PRICE", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":SUBLEDGER", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":AMOUNT", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":DELDATE", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":SUPPLIER", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":REQ", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":USE", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":PAY", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":COUNTRY", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = Value.STATUS;
                        com.Parameters.Add(":REQUESTBY", OracleDbType.Varchar2).Value = Value.REQUESTBY;
                        com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = Value.MODEL_INSTOCK;
                        com.Parameters.Add(":PHASE", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":DEBUGDATE", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":SENDINGDATE", OracleDbType.Varchar2).Value = Value.SENDINGDATE;
                        com.Parameters.Add(":S1", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":S2", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":S3", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":ACTUALSUP", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":FREE", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":REMARK", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":SENDINGCHECK", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":DATEORDER", OracleDbType.Varchar2).Value = Value.ORDERDATE;
                        com.Parameters.Add(":MODIFYFIX", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":CURRENCY", OracleDbType.Varchar2).Value = String.Empty;
                        com.Parameters.Add(":BUDGET", OracleDbType.Varchar2).Value = Value.BUDGET;
                        com.Parameters.Add(":CHECKORDERDATE", OracleDbType.Varchar2).Value = "";
                        com.Parameters.Add(":UPBARCODE", OracleDbType.Varchar2).Value = "CURRENT";
                        com.Parameters.Add(":PRNUMBER", OracleDbType.Varchar2).Value = String.Empty;
                        com.ExecuteNonQuery();
                    };

                  CheckRegister =  RunBarcode(Value.ORDER_ID, Value.QTY, Value.JIG_CODE, Value.REV,Value.MODEL_INSTOCK,Value.CELL_INSTOCK,Value.WC_INSTOCK,Value.DEP_INSTOCK);
                }
                catch (Exception ex)
                {
                    CheckRegister = false;
                    break;
                }

            }
            if (CheckRegister)
            {
                tran.Commit();

            }
            else
            {
                tran.Rollback();
            }
            con.Close();

            
            return CheckRegister.ToString();




           
        }

        [WebMethod]
        public static String AjaxRegisterFinish(String JigCode)
        {
            Model.Barcode.GetRegisterFinish GetRegisterFinish = new Model.Barcode.GetRegisterFinish();
            var data = JsonConvert.SerializeObject(GetRegisterFinish.RegisterFinish(JigCode), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetWC()
        {
            Model.Register.GetWorkCenter GetWC = new Model.Register.GetWorkCenter();
            var data = JsonConvert.SerializeObject(GetWC.Workcenter(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDepartment(String Department)
        {
            Model.Register.GetDepartment GetDepartment = new Model.Register.GetDepartment();
            var data = JsonConvert.SerializeObject(GetDepartment.Department(Department), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetModel()
        {
            Model.Location.GetLocation GetLocation = new Model.Location.GetLocation();
            var data = JsonConvert.SerializeObject(GetLocation.Model(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetCell(String Model)
        {
            Model.Location.GetLocation GetLocation = new Model.Location.GetLocation();
            var data = JsonConvert.SerializeObject(GetLocation.Cell(Model), Formatting.Indented);
            return data;
        }


        public static Boolean RunBarcode(String OrderID, String Qty, String JigCode, String RevInStock,String Model_INSTOCK,String Cell_INSTOCK,String WC,String DEP)
        {
            Boolean Ret = true;
            string runbarcode = null;
            string[] runnumber;
            String jigCode = JigCode.Replace("-", "");
            DataTable dtRunbarcode = new DataTable();
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock();
            dtRunbarcode = GetStock.AutoRunBarcode(JigCode);
            if (dtRunbarcode.Rows.Count > 0)
            {
                runbarcode = dtRunbarcode.Rows[dtRunbarcode.Rows.Count - 1]["jignumber"].ToString();
                runnumber = runbarcode.Split('-');
                OracleTransaction tran = null;
                string strSQL = null;
                strSQL = @"INSERT INTO t_stjig_stock (STOCK_ID,JIGNUMBER,ORDER_ID,REV_INSTOCK,DATEINSTOCK,STATUS_STOCK,STATUS_LABEL,MODEL_INSTOCK,CELL_INSTOCK,WC_INSTOCK,DEP_INSTOCK,LOCATION) values (:STOCK_ID,:JIGNUMBER,:ORDER_ID,:REV_INSTOCK,:DATEINSTOCK,:STATUS_STOCK,:STATUS_LABEL,:MODEL_INSTOCK,:CELL_INSTOCK,:WC_INSTOCK,:DEP_INSTOCK,:LOCATION)";

                var con = Model.CONNECTION.ConnectionDBoracle();
                tran = con.BeginTransaction();
                try
                {
                    for (int i = 1; i <= Convert.ToInt32(Qty); i++)
                    {
                        using (OracleCommand com = new OracleCommand(strSQL, con))
                        {
                            com.Parameters.Add(":STOCK_ID", OracleDbType.Varchar2).Value = (jigCode + "-" + (Convert.ToInt32(runnumber[runnumber.Length - 1]) + i).ToString("D2"));
                            com.Parameters.Add(":JIGNUMBER", OracleDbType.Varchar2).Value = (Convert.ToInt32(runnumber[runnumber.Length - 1]) + i);
                            com.Parameters.Add(":ORDER_ID", OracleDbType.Varchar2).Value = OrderID;
                            com.Parameters.Add(":REV_INSTOCK", OracleDbType.Varchar2).Value = RevInStock;
                            com.Parameters.Add(":DATEINSTOCK", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                            com.Parameters.Add(":STATUS_STOCK", OracleDbType.Varchar2).Value = "InLine";
                            com.Parameters.Add(":STATUS_LABEL", OracleDbType.Varchar2).Value = "3";
                            com.Parameters.Add(":MODEL_INSTOCK", OracleDbType.Varchar2).Value = Model_INSTOCK;
                            com.Parameters.Add(":CELL_INSTOCK", OracleDbType.Varchar2).Value = Cell_INSTOCK;
                            com.Parameters.Add(":WC_INSTOCK", OracleDbType.Varchar2).Value = WC;
                            com.Parameters.Add(":DEP_INSTOCK", OracleDbType.Varchar2).Value = DEP;
                            com.Parameters.Add(":LOCATION", OracleDbType.Varchar2).Value = "Using";
                            com.ExecuteNonQuery();
                        };

                    }
                    tran.Commit();
                }
                catch (Exception ex)
                {
                    Ret = false;
                    tran.Rollback();
                }
                finally
                {
                   // con.Close();
                }

            }
            else
            {
                OracleTransaction tran = null;
                string strSQL = null;
               // strSQL = @"INSERT INTO t_stjig_stock (STOCK_ID,JIGNUMBER,ORDER_ID,REV_INSTOCK,DATEINSTOCK,STATUS_STOCK,STATUS_LABEL,MODEL_INSTOCK,CELL_INSTOCK,WC_INSTOCK,DEP_INSTOCK) values (:STOCK_ID,:JIGNUMBER,:ORDER_ID,:REV_INSTOCK,:DATEINSTOCK,:STATUS_STOCK,:STATUS_LABEL,:MODEL_INSTOCK,:CELL_INSTOCK,:WC_INSTOCK,:DEP_INSTOCK)";
                strSQL = @"INSERT INTO t_stjig_stock (STOCK_ID,JIGNUMBER,ORDER_ID,REV_INSTOCK,DATEINSTOCK,STATUS_STOCK,STATUS_LABEL,MODEL_INSTOCK,CELL_INSTOCK,WC_INSTOCK,DEP_INSTOCK,LOCATION) values (:STOCK_ID,:JIGNUMBER,:ORDER_ID,:REV_INSTOCK,:DATEINSTOCK,:STATUS_STOCK,:STATUS_LABEL,:MODEL_INSTOCK,:CELL_INSTOCK,:WC_INSTOCK,:DEP_INSTOCK,:LOCATION)";
                var con = Model.CONNECTION.ConnectionDBoracle();
                tran = con.BeginTransaction();
                try
                {
                    for (int i = 1; i <= Convert.ToInt32(Qty); i++)
                    {
                        using (OracleCommand com = new OracleCommand(strSQL, con))
                        {
                            com.Parameters.Add(":STOCK_ID", OracleDbType.Varchar2).Value = (jigCode + "-" + i.ToString("D2"));
                            com.Parameters.Add(":JIGNUMBER", OracleDbType.Varchar2).Value = i;
                            com.Parameters.Add(":ORDER_ID", OracleDbType.Varchar2).Value = OrderID;
                            com.Parameters.Add(":REV_INSTOCK", OracleDbType.Varchar2).Value = RevInStock;
                            com.Parameters.Add(":DATEINSTOCK", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                            com.Parameters.Add(":STATUS_STOCK", OracleDbType.Varchar2).Value = "InLine";
                            com.Parameters.Add(":STATUS_LABEL", OracleDbType.Varchar2).Value = "3";
                            com.Parameters.Add(":MODEL_INSTOCK", OracleDbType.Varchar2).Value = Model_INSTOCK;
                            com.Parameters.Add(":CELL_INSTOCK", OracleDbType.Varchar2).Value = Cell_INSTOCK;
                            com.Parameters.Add(":WC_INSTOCK", OracleDbType.Varchar2).Value = WC;
                            com.Parameters.Add(":DEP_INSTOCK", OracleDbType.Varchar2).Value = DEP;
                            com.Parameters.Add(":LOCATION", OracleDbType.Varchar2).Value = "Using";
                            com.ExecuteNonQuery();
                        };

                    }
                    tran.Commit();
                }
                catch (Exception ex)
                {
                    Ret = false;
                    tran.Rollback();
                }
                finally
                {
                    con.Close();
                }
            } 
            

            return Ret;

        }

    }
}