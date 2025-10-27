using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.MasterData
{
    public partial class MasterOrder : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetCheckRegister(String Department)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.GetJ4Member(Department), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataOrder(String Column, String Keyword)
        {
            Model.Master.Order.Order Order = new Model.Master.Order.Order();
            var data = JsonConvert.SerializeObject(Order.selectOrder(Column, Keyword), Formatting.Indented);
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
            var data = JsonConvert.SerializeObject(GetModel.ModelAdmin(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetBudget(String _Model)
        {
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            var data = JsonConvert.SerializeObject(GetModel.BudgetAdmin(_Model), Formatting.Indented);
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
        public static String AjaxGetRequest()
        {
            Model.Register.GetWorkCenter GetWC = new Model.Register.GetWorkCenter();
            var data = JsonConvert.SerializeObject(GetWC.RequestWorkcenter(), Formatting.Indented);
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
        public static String AjaxGetPay()
        {
            Model.Register.GetWorkCenter GetWC = new Model.Register.GetWorkCenter();
            var data = JsonConvert.SerializeObject(GetWC.PayWorkcenter(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDeleteOrder(String Column,String Keyword)
        {
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock();
            var data = JsonConvert.SerializeObject(GetStock.Stock(Column,Keyword), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String UpdateOrder(Entitry.NewOrder Order)
        {
            Model.Master.Order.Order _Order = new Model.Master.Order.Order();
            var data = _Order.EditOrderJigMaster(Order);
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
                if (dt.Rows[0]["TYPE"].ToString() == "CURRENT")
                {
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

        [WebMethod]
        public static String AjaxGetClassifier()
        {
            Model.Master.Classifier.Classifier Classifier = new Model.Master.Classifier.Classifier();
            var data = JsonConvert.SerializeObject(Classifier.GetClassifier(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetPhase()
        {
            Model.Master.PhaseOrder.PhaseOrder PhaseOrder = new Model.Master.PhaseOrder.PhaseOrder();
            var data = JsonConvert.SerializeObject(PhaseOrder.GetPhase(), Formatting.Indented);
            return data;
        }
    }
}