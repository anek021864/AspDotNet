using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Location
{
    public class UpdateLocation
    {
        private StringBuilder sb = new StringBuilder();
        public bool LinkFixedAssetLinkID(List<Entitry.FixedAssetKink> FixedAssetKink)
        {

           
            OracleTransaction tran = null;
            Boolean CheckReceive = true;
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in FixedAssetKink)
            {
                string strSQL = null;

                sb.Remove(0, sb.Length);
                sb.Append(" UPDATE T_STJIG_STOCK SET FIXASSET_TEMP = :FIXASSET_TEMP, FIXASSET_OFFICIAL = :FIXASSET_OFFICIAL");
                sb.Append(" WHERE STOCK_ID = '" + Value.STOCK_ID.Trim() + "'");
                //strSQL = @"UPDATE T_STJIG_STOCK SET   
                //                                 FIXASSET_TEMP = :FIXASSET_TEMP,
                //                                 FIXASSET_OFFICIAL = :FIXASSET_OFFICIAL
                //                                 WHERE STOCK_ID = '" + Value.STOCK_ID + "' ";

                try
                {
                    using (OracleCommand com = new OracleCommand(String.Format(sb.ToString()), con))
                    {
                        com.Parameters.Add(":FIXASSET_TEMP", OracleDbType.Varchar2).Value = Value.FIXASSET_TEMP;
                        com.Parameters.Add(":FIXASSET_OFFICIAL", OracleDbType.Varchar2).Value = Value.FIXASSET_OFFICIAL;
                       
                        com.ExecuteNonQuery();
                    };
                }
                catch (Exception ex)
                {
                    CheckReceive = false;
                    break;
                }

            }
            if (CheckReceive)
            {
                tran.Commit();

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckReceive;

        }
        public bool LinkFixedAssetPDEP(List<Entitry.FixedAssetKink> FixedAssetKink)
        {
            OracleTransaction tran = null;
            Boolean CheckReceive = true;  
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in FixedAssetKink)
            {
                string strSQL = null;
                strSQL = @"UPDATE T_STJIG_STOCK SET   
                                                 FIXASSET_OFFICIAL = :FIXASSET_OFFICIAL
                                                 WHERE t_stjig_stock.FIXASSET_TEMP ='" + Value.FIXASSET_TEMP + "' AND FIXASSET_OFFICIAL IS NULL";

                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    { 
                        com.Parameters.Add(":FIXASSET_OFFICIAL", OracleDbType.Varchar2).Value = Value.FIXASSET_OFFICIAL;
                        com.ExecuteNonQuery();
                    };
                }
                catch (Exception ex)
                {
                    CheckReceive = false;
                    break;
                }

            }
            if (CheckReceive)
            {
                tran.Commit();

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckReceive;

        }

        public string LocationByFilePDEP(List<Entitry.Location> Location)
        {
            OracleTransaction tran = null;
            Boolean CheckReceive = true;
            Int32 count = 0;
            string ret = string.Empty;

            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            Int32 i = 0;
            foreach (var Value in Location)
            {
                string strSQL = null;
                strSQL = @"UPDATE T_STJIG_STOCK SET  
                                                 USERINLINE =:USERINLINE,
                                                 DATE_USERINLINE =:DATE_USERINLINE,
                                                 MODEL_INSTOCK =:MODEL_INSTOCK,
                                                 CELL_INSTOCK =:CELL_INSTOCK,
                                                 WC_INSTOCK = :WC_INSTOCK,
                                                 DEP_INSTOCK = :DEP_INSTOCK
                                                 WHERE FIXASSET_OFFICIAL ='" + Value.FIXASSET_OFFICIAL + "'";

                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        // com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "InLine";
                        com.Parameters.Add(":USERINLINE", OracleDbType.Varchar2).Value = Value.USERINLINE;
                        com.Parameters.Add(":DATE_USERINLINE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                        com.Parameters.Add(":MODEL_INSTOCK", OracleDbType.Varchar2).Value = Value.MODEL_INSTOCK;
                        com.Parameters.Add(":CELL_INSTOCK", OracleDbType.Varchar2).Value = Value.CELL_INSTOCK;
                        com.Parameters.Add(":WC_INSTOCK", OracleDbType.Varchar2).Value = Value.WC_INSTOCK;
                        com.Parameters.Add(":DEP_INSTOCK", OracleDbType.Varchar2).Value = Value.DEP_INSTOCK;
                        var t =  com.ExecuteNonQuery();
                        i++;
                        if (t > 0)
                        {
                            count++;
                            ret = count.ToString();
                        }
                    };
                }
                catch (Exception ex)
                {
                    CheckReceive = false;
                    break;
                }

            }
            if (CheckReceive)
            {
               tran.Commit();

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return ret;

        }

        public bool Location(List<Entitry.Location> Location)
        {
            OracleTransaction tran = null;
            Boolean CheckReceive = true;



            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in Location)
            {
                string strSQL = null;
                strSQL = @"UPDATE T_STJIG_STOCK SET  
                                                 USERINLINE =:USERINLINE,
                                                 DATE_USERINLINE =:DATE_USERINLINE,
                                                 MODEL_INSTOCK =:MODEL_INSTOCK,
                                                 CELL_INSTOCK =:CELL_INSTOCK, 
                                                 FIXASSET_OFFICIAL = :FIXASSET_OFFICIAL
                                                 WHERE t_stjig_stock.stock_id ='" + Value.STOCK_ID + "'";

                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                       // com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "InLine";
                        com.Parameters.Add(":USERINLINE", OracleDbType.Varchar2).Value = Value.USERINLINE;
                        com.Parameters.Add(":DATE_USERINLINE", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                        com.Parameters.Add(":MODEL_INSTOCK", OracleDbType.Varchar2).Value = Value.MODEL_INSTOCK;
                        com.Parameters.Add(":CELL_INSTOCK", OracleDbType.Varchar2).Value = Value.CELL_INSTOCK;
                       // com.Parameters.Add(":WC_INSTOCK", OracleDbType.Varchar2).Value = Value.WC_INSTOCK;
                       // com.Parameters.Add(":DEP_INSTOCK", OracleDbType.Varchar2).Value = Value.DEP_INSTOCK;
                        com.Parameters.Add(":FIXASSET_OFFICIAL", OracleDbType.Varchar2).Value = Value.FIXASSET_OFFICIAL;
                        com.ExecuteNonQuery();
                    };
                }
                catch (Exception ex)
                {
                    CheckReceive = false;
                    break;
                }

            }
            if (CheckReceive)
            {
                tran.Commit();

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckReceive;

        }

        public bool LocationByExcel(List<Entitry.LocationByExcel> Location)
        {
            OracleTransaction tran = null;
            Boolean CheckReceive = true;



            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in Location)
            {
                string strSQL = null;
                strSQL = @"UPDATE T_STJIG_STOCK SET  
                                                 USERINLINE =:USERINLINE,
                                                 DATE_USERINLINE =:DATE_USERINLINE,
                                                 MODEL_INSTOCK =:MODEL_INSTOCK,
                                                 CELL_INSTOCK =:CELL_INSTOCK,
                                                 WC_INSTOCK = :WC_INSTOCK,
                                                 DEP_INSTOCK = :DEP_INSTOCK,
                                                    FIXASSET_OFFICIAL = :FIXASSET_OFFICIAL,
                                                    FIXASSET =:FIXASSET
                                                 WHERE t_stjig_stock.stock_id ='" + Value.STOCK_ID + "'";

                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        //com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "InLine";
                        com.Parameters.Add(":USERINLINE", OracleDbType.Varchar2).Value = Value.USERINLINE;
                        com.Parameters.Add(":DATE_USERINLINE", OracleDbType.Varchar2).Value = Value.DATE_INVEN;
                        com.Parameters.Add(":MODEL_INSTOCK", OracleDbType.Varchar2).Value = Value.MODEL_INSTOCK;
                        com.Parameters.Add(":CELL_INSTOCK", OracleDbType.Varchar2).Value = Value.CELL_INSTOCK;
                        com.Parameters.Add(":WC_INSTOCK", OracleDbType.Varchar2).Value = Value.WC_INSTOCK;
                        com.Parameters.Add(":DEP_INSTOCK", OracleDbType.Varchar2).Value = Value.DEP_INSTOCK;
                        com.Parameters.Add(":FIXASSET_OFFICIAL", OracleDbType.Varchar2).Value = Value.FIXASSET_OFFICIAL;
                        com.Parameters.Add(":FIXASSET", OracleDbType.Varchar2).Value = "Offline";
                        com.ExecuteNonQuery();
                    };
                }
                catch (Exception ex)
                {
                    CheckReceive = false;
                    break;
                }

            }
            if (CheckReceive)
            {
                tran.Commit();

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckReceive;

        }

        public string LocationByExcelFunction2(List<Entitry.LocationByExcel> Location)
        {
            OracleTransaction tran = null;
            Boolean CheckReceive = true;
            string strReturn = string.Empty;


            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in Location)
            {
                string strSQL = null;
                strSQL = @"UPDATE T_STJIG_STOCK SET  
                                                 USERINLINE =:USERINLINE,
                                                 DATE_USERINLINE =:DATE_USERINLINE,
                                                 MODEL_INSTOCK =:MODEL_INSTOCK,
                                                 CELL_INSTOCK =:CELL_INSTOCK,
                                                 WC_INSTOCK = :WC_INSTOCK,
                                                 DEP_INSTOCK = :DEP_INSTOCK
                                                
                                                 WHERE t_stjig_stock.stock_id ='" + Value.STOCK_ID + "'";

                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                       // com.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "InLine";
                        com.Parameters.Add(":USERINLINE", OracleDbType.Varchar2).Value = Value.USERINLINE;
                        com.Parameters.Add(":DATE_USERINLINE", OracleDbType.Varchar2).Value = Value.DATE_INVEN;
                        com.Parameters.Add(":MODEL_INSTOCK", OracleDbType.Varchar2).Value = Value.MODEL_INSTOCK;
                        com.Parameters.Add(":CELL_INSTOCK", OracleDbType.Varchar2).Value = Value.CELL_INSTOCK;
                        com.Parameters.Add(":WC_INSTOCK", OracleDbType.Varchar2).Value = Value.WC_INSTOCK;
                        com.Parameters.Add(":DEP_INSTOCK", OracleDbType.Varchar2).Value = Value.DEP_INSTOCK;
                       
                        com.ExecuteNonQuery();
                        strReturn = "true";
                    };
                }
                catch (Exception ex)
                {
                    strReturn = ex.Message.ToString();
                    break;
                }

            }
            if (CheckReceive)
            {
                tran.Commit();

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return strReturn;

        }

        public bool StatusUsing(List<Entitry.Location> Location)
        {
            OracleTransaction tran = null;
            Boolean CheckReceive = true;



            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in Location)
            {
                string strSQL = null;
                strSQL = @"UPDATE T_STJIG_STOCK SET  COMPUTER_NAME =:COMPUTER_NAME,
                                                 USERINLINE =:USERINLINE,
                                                 LOCATION =:LOCATION,
                                                 DOCUMENT =:DOCUMENT,
                                                 MODEL_INSTOCK =:MODEL_INSTOCK,
                                                 CELL_INSTOCK =:CELL_INSTOCK
                                                 WHERE t_stjig_stock.stock_id ='" + Value.STOCK_ID + "'";

                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":COMPUTER_NAME", OracleDbType.Varchar2).Value = Value.USERINLINE;
                        com.Parameters.Add(":USERINLINE", OracleDbType.Varchar2).Value = Value.USERINLINE;
                      
                        com.Parameters.Add(":LOCATION", OracleDbType.Varchar2).Value = Value.WC_INSTOCK+"-WAIT";// Status use/stop use
                        com.Parameters.Add(":DOCUMENT", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                        com.Parameters.Add(":MODEL_INSTOCK", OracleDbType.Varchar2).Value = Value.MODEL_INSTOCK;
                        com.Parameters.Add(":CELL_INSTOCK", OracleDbType.Varchar2).Value = Value.CELL_INSTOCK;
                        com.ExecuteNonQuery();
                    };
                }
                catch (Exception ex)
                {
                    CheckReceive = false;
                    break;
                }

            }
            if (CheckReceive)
            {
                tran.Commit();

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckReceive;

        }

        public bool UserUpdateLocation(List<Entitry.Location> Location)
        {
            OracleTransaction tran = null;
            Boolean CheckReceive = true;



            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            foreach (var Value in Location)
            {
                string strSQL = null;
                strSQL = @"UPDATE T_STJIG_STOCK SET  STATUS_STOCK =:STATUS,
                                                 USERINLINE =:USERINLINE,
                                                 DATE_USERINLINE =:DATE_USERINLINE,
                                                 MODEL_INSTOCK =:MODEL_INSTOCK,
                                                 CELL_INSTOCK =:CELL_INSTOCK, 
                                                 WHERE t_stjig_stock.stock_id ='" + Value.STOCK_ID + "'";

                try
                {
                    using (OracleCommand com = new OracleCommand(strSQL, con))
                    {
                        com.Parameters.Add(":STATUS", OracleDbType.Varchar2, 255).Value = "InLine";
                        com.Parameters.Add(":USERINLINE", OracleDbType.Varchar2, 255).Value = Value.USERINLINE;
                        com.Parameters.Add(":DATE_USERINLINE", OracleDbType.Varchar2, 255).Value = DateTime.Now.ToString("yyyy-MM-dd");
                        com.Parameters.Add(":MODEL_INSTOCK", OracleDbType.Varchar2, 255).Value = Value.MODEL_INSTOCK;
                        com.Parameters.Add(":CELL_INSTOCK", OracleDbType.Varchar2, 255).Value = Value.CELL_INSTOCK; 
                        com.ExecuteNonQuery();
                    };
                }
                catch (Exception ex)
                {
                    CheckReceive = false;
                    break;
                }

            }
            if (CheckReceive)
            {
                tran.Commit();

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return CheckReceive;

        }

        public string ConfirmStatusUsing(string StockID,string status)
        {
            OracleTransaction tran = null; 
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            string []arrStatus = status.Split('-');
            string strSQL = null;
            strSQL = @"UPDATE T_STJIG_STOCK SET  LOCATION =:LOCATION,
                                                 MEMBERCHECK_MODIFY =:MEMBERCHECK_MODIFY,
                                                 DATEMODIFY =:DATEMODIFY
                                                 WHERE t_stjig_stock.stock_id ='" +StockID + "'";

            try
            {
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":LOCATION", OracleDbType.Varchar2).Value =arrStatus[0];
                    com.Parameters.Add(":MEMBERCHECK_MODIFY", OracleDbType.Varchar2).Value = HttpContext.Current.Session["EMPNO"];
                    com.Parameters.Add(":DATEMODIFY", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.ExecuteNonQuery();
                };
                tran.Commit();
                return "OK";
            }
            catch (Exception ex)
            {
                tran.Rollback();
                return ex.Message.ToString();
            }


            
            
           
        }
    }
}