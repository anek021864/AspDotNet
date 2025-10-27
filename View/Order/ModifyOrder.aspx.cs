using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Order
{
    public partial class ModifyOrder : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetIDFinishProcess(string column, string jigcode)
        {
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock();
            var data = JsonConvert.SerializeObject(GetStock.ChooseFinishProcess(column, jigcode), Formatting.Indented);
            return data;

        }

        [WebMethod]
        public static String AjaxGetDataRevision(String JigCode)
        {
            Model.Order.SetOrder checkRev = new Model.Order.SetOrder();
            var data = JsonConvert.SerializeObject(checkRev.GetDataRevision(JigCode), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataRegisterSuccess(String Keyword)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.Register(Keyword), Formatting.Indented);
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



        //[WebMethod]
        //public static String AjaxCheckBudget(Entitry.NewOrder NewOrder)
        //{
        //    Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();

        //    DataTable dt = new DataTable();

        //    String[] Mounth = NewOrder.DELDATE.Split('-');
        //    dt = SetOrder.GetBudget(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1]);
        //    if (dt.Rows.Count > 0)
        //    {
        //        if (dt.Rows[0]["BUDGET"].ToString() != string.Empty)
        //        {
        //            if (Convert.ToInt32(dt.Rows[0]["BUDGET"]) > 0)
        //            {
        //                return "OK";
        //            }
        //            else
        //            {
        //                return "NG";
        //            }
        //        }
        //        else
        //        {
        //            return "NO";
        //        }
        //    }
        //    else
        //    {
        //        return "NO";
        //    }

        //    //var data = JsonConvert.SerializeObject(SetOrder.OrderJig(NewOrder), Formatting.Indented);


        //    //return data;
        //}

        //[WebMethod]
        //public static String AjaxSetOrder(Entitry.NewOrder NewOrder)
        //{
        //    Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
        //    DataTable dt = new DataTable();
        //    String[] Mounth = NewOrder.DELDATE.Split('-');
        //    SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], NewOrder.AMOUNT);
        //    var data = JsonConvert.SerializeObject(SetOrder.OrderJig(NewOrder), Formatting.Indented);
        //    return data;
        //}

        [WebMethod]
        public static String AjaxCheckBudget(Entitry.NewOrder NewOrder)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder(); 
            DataTable dt = new DataTable(); 
            String[] Mounth = NewOrder.DELDATE.Split('-');
            String Year = DateTime.Now.ToString("yyyy");




            if (NewOrder.SUBLEDGER.ToString() == "001000")
            {
                dt = SetOrder.GetBudget(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1]);
            }
            else
            {
                dt = SetOrder.GetBudgetEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], Mounth[0]);
            }

            if (dt.Rows.Count > 0)
            {
                if (dt.Rows[0]["BUDGET"].ToString() != string.Empty)
                {
                    ConvertAmount ConvertAmount = new ConvertAmount();
                    if ((Convert.ToDouble(dt.Rows[0]["BUDGET"]) - ConvertAmount.ConAmount(NewOrder.CURRENCY, Convert.ToDouble(NewOrder.AMOUNT))) > 0
                        && (Convert.ToDouble(dt.Rows[0]["BUDGET_ACTUAL"]) - ConvertAmount.ConAmount(NewOrder.CURRENCY, Convert.ToDouble(NewOrder.AMOUNT))) > 0
                        )
                    {
                        if (Convert.ToDouble(dt.Rows[0]["BUDGET"]) > 0 || Convert.ToDouble(dt.Rows[0]["BUDGET_ACTUAL"]) > 0)
                        {
                            return "OK";
                        }
                        else
                        {
                            return "NG";
                        }
                    }
                    else
                    {
                        return "NG";
                    }
                }
                else
                {
                    return "NO";
                }
            }
            else
            {
                return "NO";
            }


        }


        [WebMethod]
        public static String AjaxSetOrder(Entitry.NewOrder NewOrder, List<Entitry.Modify> Modify)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            double ExchangRate = Convert.ToDouble(GetModel.ExchangeRate(NewOrder.CURRENCY).Rows[0]["EXCHANGE_RATE"]);

            String Year = DateTime.Now.ToString("yyyy");
            DataTable dt = new DataTable();
            String[] Mounth = NewOrder.DELDATE.Split('-'); 
            String Amount = string.Empty;
            var data = SetOrder.OrderECNJig(NewOrder);
            if (data == "true")
            {
                SetOrder.SetModifyJjig(Modify);
            }

            if (data == "true")
            {
                if (NewOrder.SUBLEDGER.ToString() == "001000")
                {
                    if (NewOrder.CURRENCY == "USD")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) * ExchangRate) / 1000).ToString();
                        SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], Amount);
                    }
                    else if (NewOrder.CURRENCY == "JPY")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) / ExchangRate) / 1000).ToString();
                        SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], Amount);
                    }
                    else
                    {
                        SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], NewOrder.AMOUNT);
                    }
                }
                else
                {

                    if (NewOrder.CURRENCY == "USD")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) * ExchangRate) / 1000).ToString();
                        SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], Amount, Mounth[0]);
                    }
                    else if (NewOrder.CURRENCY == "JPY")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) / ExchangRate) / 1000).ToString();
                        SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], Amount, Mounth[0]);
                    }
                    else
                    {
                        SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], NewOrder.AMOUNT, Mounth[0]);
                    }

                }
            }
          
            return data;
        }

        [WebMethod]
        public static String AjaxSetOrderRepair(Entitry.NewOrder NewOrder)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            double ExchangRate = Convert.ToDouble(GetModel.ExchangeRate(NewOrder.CURRENCY).Rows[0]["EXCHANGE_RATE"]);

            String Year = DateTime.Now.ToString("yyyy");
            DataTable dt = new DataTable();
            String[] Mounth = NewOrder.DELDATE.Split('-');
            String Amount = string.Empty;
            var data = SetOrder.OrderECNJig(NewOrder);
            //if (data == "true")
            //{
            //    SetOrder.SetModifyJjig(Modify);
            //}

            if (data == "true")
            {
                if (NewOrder.SUBLEDGER.ToString() == "001000")
                {
                    if (NewOrder.CURRENCY == "USD")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) * ExchangRate) / 1000).ToString();
                        SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], Amount);
                    }
                    else if (NewOrder.CURRENCY == "JPY")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) / ExchangRate) / 1000).ToString();
                        SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], Amount);
                    }
                    else
                    {
                        SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], NewOrder.AMOUNT);
                    }
                }
                else
                {

                    if (NewOrder.CURRENCY == "USD")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) * ExchangRate) / 1000).ToString();
                        SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], Amount, Mounth[0]);
                    }
                    else if (NewOrder.CURRENCY == "JPY")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) / ExchangRate) / 1000).ToString();
                        SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], Amount, Mounth[0]);
                    }
                    else
                    {
                        SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], NewOrder.AMOUNT, Mounth[0]);
                    }

                }
            }

            return data;
        }


        [WebMethod]
        public static String AjaxSetNotModify(String StockID,String Remark)
        {
            Model.Stock.SetNotModify SetNotModify = new Model.Stock.SetNotModify();
            var data = SetNotModify.NotModify(StockID, Remark);
            return data;
        }

        [WebMethod]
        public static String AjaxSetFinishProcessModify(String StockID, String Remark)
        {
            Model.Stock.SetNotModify SetNotModify = new Model.Stock.SetNotModify();
            var data = SetNotModify.FinishProcessModify(StockID, Remark);
            return data;
        }
    }
}