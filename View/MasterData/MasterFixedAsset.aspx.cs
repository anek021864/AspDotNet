using JIGCTRLONLINE_PHASE2_NEW.View.PRIssue;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.MasterData
{
    public partial class MasterFixedAsset : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void BtnImportFile_Click(object sender, EventArgs e)
        {
            bool check = true;
            DataTable dtTempDataFixedAsset = new DataTable();
            List<Entitry.FixedAssetKink> listFixedAssetKink = new List<Entitry.FixedAssetKink>();
            Model.Location.UpdateLocation UpdateLocation = new Model.Location.UpdateLocation();
            if (this.FileUpload1.HasFile)
            {
                this.FileUpload1.SaveAs(Server.MapPath("~/content/TempFile/" + FileUpload1.FileName));
                dtTempDataFixedAsset = Model.Master.JigList.JigList.ExcelSelectLinkFixPDEP(Server.MapPath("~/content/TempFile/" + FileUpload1.FileName));

                for (int i = 1; i < dtTempDataFixedAsset.Rows.Count; i++)
                {
                    if (dtTempDataFixedAsset.Rows[i][0].ToString() == String.Empty)
                    {
                        break;
                    }
                    Entitry.FixedAssetKink FixedAssetKink = new Entitry.FixedAssetKink();
                    FixedAssetKink.STOCK_ID = string.Empty; 
                    FixedAssetKink.FIXASSET_OFFICIAL = dtTempDataFixedAsset.Rows[i][0].ToString();
                    FixedAssetKink.FIXASSET_TEMP = dtTempDataFixedAsset.Rows[i][17].ToString();
                    listFixedAssetKink.Add(FixedAssetKink);
                   
                }
                var data = false;
                if (check)
                {
                    data = UpdateLocation.LinkFixedAssetPDEP(listFixedAssetKink);

                }
                if (data)
                {
                    // HttpContext.Current.Response.Write("<script>alert('Import inventory file complete !!!," + lacation.Count.ToString() + " Rows');</script>");


                    MessageBox.Show(this.Page, "Import Fixed asset file complete!!!, " + listFixedAssetKink.Count.ToString() + " Rows");
                }
                else
                {

                    MessageBox.Show(this.Page, "Import Fixed asset file error !!!");
                }
            }
            else
            {
                MessageBox.Show(this.Page, "Please select file Fixed asset!!!");

            }
        }

        protected void btnLink_Click(object sender, EventArgs e)
        {
            bool check = true;
            DataTable dtTempDataFixedAsset = new DataTable();
            List<Entitry.FixedAssetKink> listFixedAssetKink = new List<Entitry.FixedAssetKink>();
            Model.Location.UpdateLocation UpdateLocation = new Model.Location.UpdateLocation();
            if (this.FileUpload2.HasFile)
            {
                this.FileUpload2.SaveAs(Server.MapPath("~/content/TempFile/" + FileUpload2.FileName));
                dtTempDataFixedAsset = Model.Master.JigList.JigList.ExcelSelectLinkFixID(Server.MapPath("~/content/TempFile/" + FileUpload2.FileName));

                for (int i = 1; i < dtTempDataFixedAsset.Rows.Count; i++)
                {
                    if (dtTempDataFixedAsset.Rows[i][0].ToString() == String.Empty)
                    {
                        break;
                    }
                    Entitry.FixedAssetKink FixedAssetKink = new Entitry.FixedAssetKink();
                    FixedAssetKink.STOCK_ID = dtTempDataFixedAsset.Rows[i][1].ToString(); ;
                    FixedAssetKink.FIXASSET_TEMP = dtTempDataFixedAsset.Rows[i][8].ToString();
                    FixedAssetKink.FIXASSET_OFFICIAL = dtTempDataFixedAsset.Rows[i][9].ToString();
                    listFixedAssetKink.Add(FixedAssetKink); 
                }

                var data = false;
                if (check)
                {
                    data = UpdateLocation.LinkFixedAssetLinkID(listFixedAssetKink);

                }
                if (data)
                {
                    MessageBox.Show(this.Page, "Import Fixed asset file complete!!!, " + listFixedAssetKink.Count.ToString() + " Rows");
                }
                else
                {

                    MessageBox.Show(this.Page, "Import Fixed asset file error !!!");
                }

            }
            else
            {
                MessageBox.Show(this.Page, "Please select file Fixed asset!!!");

            }
        }

        protected void btnLinkLocation_Click(object sender, EventArgs e)
        {
            bool check = true;
            DataTable dtTempDataFixedAsset = new DataTable();
            List<Entitry.Location> listLocation = new List<Entitry.Location>();
            Model.Location.UpdateLocation UpdateLocation = new Model.Location.UpdateLocation();
        
            if (this.FileUpload3.HasFile)
            {
                this.FileUpload3.SaveAs(Server.MapPath("~/content/TempFile/" + FileUpload3.FileName));
                dtTempDataFixedAsset = Model.Master.JigList.JigList.ExcelSelectLinkFixPDEP(Server.MapPath("~/content/TempFile/" + FileUpload3.FileName));

                for (int i = 1; i < dtTempDataFixedAsset.Rows.Count; i++)
                {
                    if (dtTempDataFixedAsset.Rows[i][0].ToString() == String.Empty)
                    {
                        break;
                    }
                    Entitry.Location Location = new Entitry.Location();
                    Location.USERINLINE = HttpContext.Current.Session["EMPNO"].ToString();
                    Location.MODEL_INSTOCK = dtTempDataFixedAsset.Rows[i][20].ToString();
                    Location.CELL_INSTOCK = dtTempDataFixedAsset.Rows[i][20].ToString();
                    Location.DEP_INSTOCK = dtTempDataFixedAsset.Rows[i][2].ToString();
                    Location.WC_INSTOCK = dtTempDataFixedAsset.Rows[i][2].ToString();
                    Location.FIXASSET_OFFICIAL = dtTempDataFixedAsset.Rows[i][0].ToString();
                    listLocation.Add(Location);

                }
                string data =string.Empty;
                if (check)
                {
                    data = UpdateLocation.LocationByFilePDEP(listLocation);

                }
                if (data != string.Empty)
                {
                    // HttpContext.Current.Response.Write("<script>alert('Import inventory file complete !!!," + lacation.Count.ToString() + " Rows');</script>");


                    MessageBox.Show(this.Page, "Import Fixed asset file complete!!!, " + data + " Rows");
                }
                else
                {

                    MessageBox.Show(this.Page, "Import Fixed asset file error !!!");
                }
            }
            else
            {
                MessageBox.Show(this.Page, "Please select file Fixed asset!!!");

            }
        }
    }
}