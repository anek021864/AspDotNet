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
    public partial class MasterInventory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void BtnImportFile_Click(object sender, EventArgs e)
        {
            //DataTable dtTempDataInventory = new DataTable();
            //Model.Location.UpdateLocation UpdateLocation = new Model.Location.UpdateLocation();
            //if (this.FileUpload1.HasFile)
            //{
            //    this.FileUpload1.SaveAs(Server.MapPath("~/content/TempFile/" + FileUpload1.FileName));
            //    dtTempDataInventory = Model.Master.JigList.JigList.ExcelSelectInventory(Server.MapPath("~/content/TempFile/" + FileUpload1.FileName));

            //    List<Entitry.LocationByExcel> lacation = new List<Entitry.LocationByExcel>();
            //    for (int i = 1; i < dtTempDataInventory.Rows.Count; i++)
            //    {
            //        if (dtTempDataInventory.Rows[i][1].ToString() == String.Empty)
            //        {
            //            break;
            //        }

            //        Entitry.LocationByExcel tempLaction = new Entitry.LocationByExcel();
            //        tempLaction.STOCK_ID = dtTempDataInventory.Rows[i][1].ToString();
            //        tempLaction.FIXASSET_OFFICIAL = dtTempDataInventory.Rows[i][2].ToString();
            //        tempLaction.USERINLINE = dtTempDataInventory.Rows[i][3].ToString();
            //        tempLaction.DATE_INVEN = Convert.ToDateTime(dtTempDataInventory.Rows[i][4]).ToString("yyyy-MM-dd");
            //        tempLaction.WC_INSTOCK = dtTempDataInventory.Rows[i][5].ToString();
            //        tempLaction.DEP_INSTOCK = dtTempDataInventory.Rows[i][6].ToString();
            //        tempLaction.MODEL_INSTOCK = dtTempDataInventory.Rows[i][7].ToString();
            //        tempLaction.CELL_INSTOCK = dtTempDataInventory.Rows[i][8].ToString();

                  

            //        lacation.Add(tempLaction);


            //    }
            //    var data = UpdateLocation.LocationByExcel(lacation);
            //    if (data)
            //    {
            //        //HttpContext.Current.Response.Write("<script>alert('Import inventory file complete !!!,"+lacation.Count.ToString()+" Rows');</script>");
            //        MessageBox.Show(this.Page, "Import inventory file complete !!!," + lacation.Count.ToString() + " Rows");
            //    }
            //    else
            //    {
            //        //HttpContext.Current.Response.Write("<script>alert('Import inventory file error !!!');</script>");
            //        MessageBox.Show(this.Page, "Import inventory file error !!!");
            //    }
            //}
            //else
            //{
            //   // HttpContext.Current.Response.Write("<script>alert('Please select file inventory!!!');</script>");
            //    MessageBox.Show(this.Page, "Please select file inventory!!! " );
            //}
        }

        protected void BtnImportFileF2_Click(object sender, EventArgs e)
        {
            //bool check = true;
            //DataTable dtTempDataInventory = new DataTable();
            //Model.Location.UpdateLocation UpdateLocation = new Model.Location.UpdateLocation();
            //if (this.FileUpload2.HasFile)
            //{
            //    this.FileUpload2.SaveAs(Server.MapPath("~/content/TempFile/" + FileUpload2.FileName));
            //    dtTempDataInventory = Model.Master.JigList.JigList.ExcelSelectInventoryF2(Server.MapPath("~/content/TempFile/" + FileUpload2.FileName));

            //    List<Entitry.LocationByExcel> lacation = new List<Entitry.LocationByExcel>();
            //    for (int i = 4; i < dtTempDataInventory.Rows.Count; i++)
            //    {
            //        if (dtTempDataInventory.Rows[i][5].ToString() == String.Empty)
            //        {
            //            break;
            //        }

            //        Entitry.LocationByExcel tempLaction = new Entitry.LocationByExcel();
            //        tempLaction.STOCK_ID = dtTempDataInventory.Rows[i][5].ToString();
            //        //tempLaction.FIXASSET_OFFICIAL = dtTempDataInventory.Rows[i][2].ToString();
            //        tempLaction.USERINLINE = dtTempDataInventory.Rows[1][9].ToString();
            //        tempLaction.DATE_INVEN = DateTime.Now.ToString("yyyy-MM-dd");
            //        tempLaction.WC_INSTOCK = dtTempDataInventory.Rows[i][2].ToString();
            //        tempLaction.DEP_INSTOCK = dtTempDataInventory.Rows[i][2].ToString();
            //        tempLaction.MODEL_INSTOCK = "WAIT DELETE";
            //        tempLaction.CELL_INSTOCK = "WAIT DELETE";

            //        if (dtTempDataInventory.Rows[1][9].ToString() == string.Empty)
            //        {
            //           // HttpContext.Current.Response.Write("<script>alert('Not found respont by !!!," + lacation.Count.ToString() + " Rows');</script>");
            //            MessageBox.Show(this.Page, "Not found respont by!!!, " + lacation.Count.ToString() + " Rows");
            //            check = false;
            //            break;
            //        }
            //        else
            //        {
            //            lacation.Add(tempLaction);

            //        }




            //    }
            //    var data = false;
            //    if (check)
            //    {
            //         data = UpdateLocation.LocationByExcelFunction2(lacation);

            //    }
            //    if (data)
            //    {
            //       // HttpContext.Current.Response.Write("<script>alert('Import inventory file complete !!!," + lacation.Count.ToString() + " Rows');</script>");


            //        MessageBox.Show(this.Page, "Import inventory file complete!!!, " + lacation.Count.ToString() + " Rows");
            //    }
            //    else
            //    {

            //        MessageBox.Show(this.Page, "Import inventory file error !!!"); 
            //    }
            //}
            //else
            //{
            //    MessageBox.Show(this.Page, "Please select file inventory!!!");
              
            //}
        }

        protected void btnScrap_Click(object sender, EventArgs e)
        {

            bool check = true;
            DataTable dtTempDataInventory = new DataTable();
            Model.Location.UpdateLocation UpdateLocation = new Model.Location.UpdateLocation();
            Model.Scrap.ScarpJig ScarpJig = new Model.Scrap.ScarpJig();
            if (this.FileUpload3.HasFile)
            {
                this.FileUpload3.SaveAs(Server.MapPath("~/content/TempFile/" + FileUpload3.FileName));
                dtTempDataInventory = Model.Master.JigList.JigList.ExcelSelectInventoryF2(Server.MapPath("~/content/TempFile/" + FileUpload3.FileName));

                List<Entitry.Scrap> ListScrap = new List<Entitry.Scrap>();
                for (int i = 4; i < dtTempDataInventory.Rows.Count; i++)
                {
                    if (dtTempDataInventory.Rows[i][5].ToString() == String.Empty)
                    {
                        break;
                    }

                    Entitry.Scrap Scrap = new Entitry.Scrap();
                    Scrap.STATUS_STOCK = "WaitScrap";
                    Scrap.STOCK_ID = dtTempDataInventory.Rows[i][5].ToString();
                    Scrap.MEMBER_SCRAP = dtTempDataInventory.Rows[1][9].ToString();
                    Scrap.DATESCRAP = DateTime.Now.ToString("yyyy-MM-dd");
                    Scrap.REMARK = dtTempDataInventory.Rows[i][12].ToString();  
                    if (dtTempDataInventory.Rows[1][9].ToString() == string.Empty)
                    {
                        // HttpContext.Current.Response.Write("<script>alert('Not found respont by !!!," + lacation.Count.ToString() + " Rows');</script>");
                        MessageBox.Show(this.Page, "Not found respont by!!!, " + ListScrap.Count.ToString() + " Rows");
                        check = false;
                        break;
                    }
                    else
                    {

                         

                        ListScrap.Add(Scrap);

                    }




                }
                var data = false;
                if (check)
                {

                    data=  ScarpJig.ScrapStep1(ListScrap);
                    //data = UpdateLocation.LocationByExcelFunction2(lacation);

                }
                if (data)
                {
                    // HttpContext.Current.Response.Write("<script>alert('Import inventory file complete !!!," + lacation.Count.ToString() + " Rows');</script>");


                    MessageBox.Show(this.Page, "Import inventory file complete!!!, " + ListScrap.Count.ToString() + " Rows");
                }
                else
                {

                    MessageBox.Show(this.Page, "Import inventory file error !!!");
                }
            }
            else
            {
                MessageBox.Show(this.Page, "Please select file inventory!!!");

            }
        }

        protected void btnUploadInventory_Click(object sender, EventArgs e)
        {
            bool check = true;
            DataTable dtTempDataInventory = new DataTable();
            Model.Location.UpdateLocation UpdateLocation = new Model.Location.UpdateLocation();
            if (this.FileUploadInventory.HasFile)
            {
                this.FileUploadInventory.SaveAs(Server.MapPath("~/content/TempFile/" + FileUploadInventory.FileName));
                dtTempDataInventory = Model.Master.JigList.JigList.ExcelSelectInventory(Server.MapPath("~/content/TempFile/" + FileUploadInventory.FileName));

                List<Entitry.LocationByExcel> lacation = new List<Entitry.LocationByExcel>();
                for (int i = 4; i < dtTempDataInventory.Rows.Count; i++)
                {
                    if (dtTempDataInventory.Rows[i][1].ToString() == String.Empty)
                    {
                        break;
                    }

                    Entitry.LocationByExcel tempLaction = new Entitry.LocationByExcel();
                    tempLaction.STOCK_ID = dtTempDataInventory.Rows[i][1].ToString();
                    //tempLaction.FIXASSET_OFFICIAL = dtTempDataInventory.Rows[i][2].ToString();
                    tempLaction.USERINLINE = dtTempDataInventory.Rows[i][17].ToString();
                    // tempLaction.DATE_INVEN = DateTime.Now.ToString("yyyy-MM-dd");

                    tempLaction.DATE_INVEN = dtTempDataInventory.Rows[i][18].ToString();
                    tempLaction.WC_INSTOCK = dtTempDataInventory.Rows[i][15].ToString();
                    tempLaction.DEP_INSTOCK = dtTempDataInventory.Rows[i][14].ToString();
                    tempLaction.MODEL_INSTOCK = dtTempDataInventory.Rows[i][16].ToString();
                    tempLaction.CELL_INSTOCK = dtTempDataInventory.Rows[i][16].ToString();
                    lacation.Add(tempLaction);
                    //if (dtTempDataInventory.Rows[1][9].ToString() == string.Empty)
                    //{
                    //    // HttpContext.Current.Response.Write("<script>alert('Not found respont by !!!," + lacation.Count.ToString() + " Rows');</script>");
                    //    MessageBox.Show(this.Page, "Not found respont by!!!, " + lacation.Count.ToString() + " Rows");
                    //    check = false;
                    //    break;
                    //}
                    //else
                    //{
                       

                    //}




                }
                string data = string.Empty;
                if (check)
                {
                    data = UpdateLocation.LocationByExcelFunction2(lacation);

                }
                if (data =="true")
                {
                    // HttpContext.Current.Response.Write("<script>alert('Import inventory file complete !!!," + lacation.Count.ToString() + " Rows');</script>");


                    MessageBox.Show(this.Page, "Import inventory file complete!!!, " + lacation.Count.ToString() + " Rows");
                }
                else
                {

                    MessageBox.Show(this.Page, "error : "+ data);
                }
            }
            else
            {
                MessageBox.Show(this.Page, "Please select file inventory!!!");

            }
        }
    }
}