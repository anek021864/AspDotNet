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

namespace JIGCTRLONLINE_PHASE2_NEW.View.Display
{
    public partial class CheckStatusOrder : System.Web.UI.Page
    {
        public static DataTable dtExport;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetListOrder(String Column, String Keyword)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();

            dtExport = NewOrder.ListOrder(Column,Keyword);
            var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDetailOrder(String OrderID)
        { 
             
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.DetailOrder(OrderID), Formatting.Indented);
            return data;
        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            GridView1.DataSource = dtExport;
            GridView1.DataBind();

            Excel.Export("DataOrder.xls", GridView1);
        }
    }
}