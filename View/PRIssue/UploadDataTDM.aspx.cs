using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.PRIssue
{
    public partial class UploadDataTDM : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnUploadDataTDM_Click(object sender, EventArgs e)
        {
            bool check = true;
            DataTable dtTempDataTDM = new DataTable();
            Model.Location.UpdateLocation UpdateLocation = new Model.Location.UpdateLocation();
            if (this.FileUploadDataTDM.HasFile)
            {
                this.FileUploadDataTDM.SaveAs(Server.MapPath("~/content/TempFile/" + FileUploadDataTDM.FileName));
                dtTempDataTDM = Model.Master.JigList.JigList.ExcelSelectTDMData(Server.MapPath("~/content/TempFile/" + FileUploadDataTDM.FileName));

                List<Entitry.NewOrder> listOrder = new List<Entitry.NewOrder>();
                for (int i = 6; i < dtTempDataTDM.Rows.Count; i++)
                {
                    if (dtTempDataTDM.Rows[i][1].ToString() == String.Empty)
                    {
                        break;
                    }

                    Entitry.NewOrder order = new Entitry.NewOrder();
                    order.PRNUMBER = dtTempDataTDM.Rows[i][1].ToString();
                    order.PO_NUMBER= dtTempDataTDM.Rows[i][21].ToString();
                    listOrder.Add(order);

                  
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
                    //data = UpdateLocation.LocationByExcelFunction2(lacation);

                }
                if (data == "true")
                {
                    // HttpContext.Current.Response.Write("<script>alert('Import inventory file complete !!!," + lacation.Count.ToString() + " Rows');</script>");


                    MessageBox.Show(this.Page, "Import inventory file complete!!!, " + listOrder.Count.ToString() + " Rows");
                }
                else
                {

                    MessageBox.Show(this.Page, "error : " + data);
                }
            }
            else
            {
                MessageBox.Show(this.Page, "Please select file inventory!!!");

            }
        }
    }
}