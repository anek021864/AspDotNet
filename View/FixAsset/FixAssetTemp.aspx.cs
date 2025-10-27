using JIGCTRLONLINE_PHASE2_NEW.Model;
using JIGCTRLONLINE_PHASE2_NEW.View.PRIssue;
using Newtonsoft.Json;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.FixAsset
{
    public partial class FixAssetTemp : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxSetDataFixAssetTemp(String StockID, String TempFix)
        {
            Model.Stock.Receive Receive = new Model.Stock.Receive();
            return Receive.SetTempFixAsset(StockID, TempFix);
        }

        [WebMethod]
        public static String AjaxGetDataFixAssetTemp(String Column, String Keyword)
        {
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock();
            var data = JsonConvert.SerializeObject(GetStock.FixassetTemp(Column, Keyword), Formatting.Indented);
            return data;

        }

        protected void btnUploadFix_Click(object sender, EventArgs e)
        {
            this.FileUpload1.SaveAs(Server.MapPath("~/FilePR/" + FileUpload1.FileName));
            DataTable dtTemp = new DataTable();
            dtTemp = Model.IssuePR.ExcelSelect.Excel(Server.MapPath("~/FilePR/" + FileUpload1.FileName));
            OracleTransaction tran = null;
            Boolean CheckReceive = true;



          
            if (dtTemp.Rows.Count > 0)
            {
                var con = CONNECTION.ConnectionDBoracle();
                tran = con.BeginTransaction();
                for (int i = 1; i < dtTemp.Rows.Count; i++)
                {

                   
                    string barcode = dtTemp.Rows[i][1].ToString();
                    string tempFixAsset = dtTemp.Rows[i][8].ToString();
                    if (barcode == string.Empty) break;
                    string strSQL = null;
                    strSQL = @"UPDATE T_STJIG_STOCK SET  FIXASSET_TEMP =:FIXASSET_TEMP WHERE t_stjig_stock.stock_id ='" + barcode + "'";
                   
                    try
                    {
                        using (OracleCommand com = new OracleCommand(strSQL, con))
                        {
                            com.Parameters.Add(":FIXASSET_TEMP", OracleDbType.Varchar2).Value = tempFixAsset;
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
                MessageBox.Show(this.Page, "Upload success");
            }

            FileInfo FileIn = new FileInfo(Server.MapPath("~/FilePR/" + FileUpload1.FileName));
            if (FileIn.Exists)
            {
                FileIn.Delete();

            }
            else
            {
                MessageBox.Show(this.Page, "Delete fail");
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {

        }

        
    }
}