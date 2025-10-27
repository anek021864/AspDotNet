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
    public partial class CheckStatusOrderSpare : System.Web.UI.Page
    {
        public static DataTable dtExport;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            GridView1.DataSource = dtExport;
            GridView1.DataBind();

            Excel.Export("DataOrderSpare.xls", GridView1);
        }
        [WebMethod]
        public static String AjaxGetListOrderSpare(String Column, String Keyword)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();

            dtExport = NewOrder.ListOrderSpare(Column, Keyword);
            var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDetailOrder(String OrderID)
        {

            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.DetailOrderSpare(OrderID), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String DeleteOrder(String OrderID)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            DataTable dt = NewOrder.DetailOrderSpare(OrderID);
            String[] Mounth = dt.Rows[0]["DELDATE"].ToString().Split('-');
            View.Order.ConvertAmount ConvertAmount = new View.Order.ConvertAmount();
            if (dt.Rows[0]["STATUS"].ToString() != "Rejected")
            {
                if (dt.Rows[0]["SUBLEDGER"].ToString() == "001000")
                {
                    SetOrder.DeleteBudgetActual(dt.Rows[0]["BUDGET"].ToString(), dt.Rows[0]["MODEL"].ToString(), Mounth[1], ConvertAmount.ConAmount(dt.Rows[0]["CURRENCY"].ToString(), Convert.ToDouble(dt.Rows[0]["AMOUNT"].ToString())).ToString());
                }
                else
                {
                    SetOrder.DeleteBudgetActualEP(dt.Rows[0]["SUBLEDGER"].ToString(), dt.Rows[0]["PAY"].ToString(), Mounth[1], ConvertAmount.ConAmount(dt.Rows[0]["CURRENCY"].ToString(), Convert.ToDouble(dt.Rows[0]["AMOUNT"].ToString())).ToString(), Mounth[0]);
                }
                Model.Master.Order.Order _Order = new Model.Master.Order.Order();
                var data = _Order.DeleteOrderSparepart(OrderID);
                return data;
            }
            else
            {
                Model.Master.Order.Order _Order = new Model.Master.Order.Order();
                var data = _Order.DeleteOrderSparepart(OrderID);
                return data;
            }


        }
    }
}