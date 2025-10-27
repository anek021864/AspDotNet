using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Windows.Input;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Order
{
    public partial class ReplaceOrder : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetDataRegisterSuccess(String Keyword)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.Register(Keyword), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataOrder(String JigCode)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.CheckOrder(JigCode), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetHistoryOrder(String Keyword)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.HistoryOrder(Keyword), Formatting.Indented);
            return data;
        }


        [WebMethod]
        public static String AjaxGetExchangeRate(String Currency)
        {
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            var data = JsonConvert.SerializeObject(GetModel.ExchangeRate(Currency), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetModel()
        {
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            var data = JsonConvert.SerializeObject(GetModel.Model(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetBudget(String _Model)
        {
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            var data = JsonConvert.SerializeObject(GetModel.Budget(_Model), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetCurrency()
        {
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            var data = JsonConvert.SerializeObject(GetModel.Currency(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetSupplier()
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.Supplier(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetSupplier1(String T)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.Supplier1(T), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetSupplier2(String T, String T1)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.Supplier2(T, T1), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetUse()
        {
            Model.Register.GetWorkCenter GetWC = new Model.Register.GetWorkCenter();
            var data = JsonConvert.SerializeObject(GetWC.UseWorkcenter(), Formatting.Indented);
            return data;
        }



        [WebMethod]
        public static String AjaxGetCheckRegister(String Department)
        {
            Model.Register.GetCheckRegister GetCheckRegister = new Model.Register.GetCheckRegister();
            var data = JsonConvert.SerializeObject(GetCheckRegister.CheckRegister(Department), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDetailOrder(String OrderID)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.DetailOrder(OrderID), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxSetOrder(Entitry.NewOrder NewOrder)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            var data = JsonConvert.SerializeObject(SetOrder.OrderJig(NewOrder), Formatting.Indented);
            return data;
        }
    }
}