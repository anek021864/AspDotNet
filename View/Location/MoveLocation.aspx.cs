using JIGCTRLONLINE_PHASE2_NEW.Model.ExcelExport;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Location
{
    public partial class MoveLocation : System.Web.UI.Page
    {
        public static DataTable dtExport;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        

        [WebMethod]
        public static String AjaxGetWC()
        {
            Model.Register.GetWorkCenter GetWC = new Model.Register.GetWorkCenter();
            var data = JsonConvert.SerializeObject(GetWC.WorkcenterForInventory(), Formatting.Indented);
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
        [WebMethod]
        public static String AjaxGetDataStock(String Column, String Keyword)
        {
            Model.Stock.MoveLocation MoveLocation = new Model.Stock.MoveLocation();
            var data = JsonConvert.SerializeObject(MoveLocation.Stock(Column, Keyword), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String setUpdateLocation(List<Entitry.Location> Location)
        {
            Model.Location.UpdateLocation UpdateLocation = new Model.Location.UpdateLocation();
            var data = JsonConvert.SerializeObject(UpdateLocation.Location(Location), Formatting.Indented);
            return data;
        }

      
        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock();

            GridView1.DataSource = GetStock.ExportDataInven();
            GridView1.DataBind();

            Excel.Export("data_inventory.xls", GridView1);
        }
    }
}