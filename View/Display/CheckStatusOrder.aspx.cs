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
    public partial class CheckStatusOrder1 : System.Web.UI.Page
    {
         
        public static DataTable dtExport;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxTest(String JIG_NAME, String JIG_CODE, String MODEL, String TYPE, String QTY, String PRNUMBER, String PONUMBER
            , String ORDERBY, String STATUS)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();

            GridView gv = new GridView();

            try
            {
                DataTable dt = new DataTable();
                dtExport = NewOrder.ExportListOrder(JIG_NAME, JIG_CODE, MODEL, TYPE, QTY, PRNUMBER, PONUMBER, ORDERBY, STATUS);
                //gv.DataSource = dtExport;
                //gv.DataBind();
                //Excel.Export("DataStock.xls", gv);


            }
            catch (Exception ex)
            {

            }
            return "";
        }
        [WebMethod]
        public static String AjaxGetListOrder(String Column, String Keyword)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            dtExport = NewOrder.ListOrder(Column, Keyword);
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

        

        protected void btnExport_Click1(object sender, EventArgs e)
        {

            GridView1.DataSource = dtExport;
            GridView1.DataBind();
            Excel.Export("DataOrder.xls", GridView1);
        }


        [WebMethod]
        public static String AjaxGetDeleteOrder(String Column, String Keyword)
        {
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock();
            var data = JsonConvert.SerializeObject(GetStock.Stock(Column, Keyword), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String DeleteOrder(String OrderID)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            DataTable dt = NewOrder.DetailOrder(OrderID);
            String[] Mounth = dt.Rows[0]["DELDATE"].ToString().Split('-');
            View.Order.ConvertAmount ConvertAmount = new View.Order.ConvertAmount();
            // reset value modify to normal
            if (dt.Rows[0]["TYPE"].ToString() == "MODIFY" || dt.Rows[0]["TYPE"].ToString() == "MODIFYCOMPARE")
            {
                SetOrder.DeleteOrderModify(OrderID);
            }

            if (dt.Rows[0]["TYPE_SUB"].ToString() == "INHOUSE_MODIFY")
            {
                SetOrder.DeleteOrderModify(OrderID);
            }



            if (dt.Rows[0]["TYPE"].ToString() != "PDE-I")
            {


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
                    var data = _Order.DeleteOrder(OrderID);
                    if (data == "true")
                    {
                        data = DeleteStock(OrderID);
                    }
                    return data;
                }
                else
                {
                    Model.Master.Order.Order _Order = new Model.Master.Order.Order();
                    var data = _Order.DeleteOrder(OrderID);
                    if (data == "true")
                    {
                        data = DeleteStock(OrderID);
                    }
                    return data;
                }
            }
            else
            {
                Model.Master.Order.Order _Order = new Model.Master.Order.Order();
                var data = _Order.DeleteOrder(OrderID);
                if (data == "true")
                {
                    data = DeleteStock(OrderID);
                }
                return data;
            }






        }


        public static String DeleteStock(String OrderID)
        {
            Model.Master.Order.Order _Order = new Model.Master.Order.Order();
            var data = _Order.DeleteStock(OrderID);
            return data;
        }


   
    }
}