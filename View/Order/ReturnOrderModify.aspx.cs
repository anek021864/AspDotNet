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
    public partial class ReturnOrderModify : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataReturnOrder(String JigCode, String RequestBy)
        {
            Model.Order.GetReturnOrder GetReturnOrder = new Model.Order.GetReturnOrder();
            var data = JsonConvert.SerializeObject(GetReturnOrder.ModOrderReturn(JigCode, RequestBy), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDetailOrder(String Order_ID)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.DetailOrder(Order_ID), Formatting.Indented);
            return data;
        }
     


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
        public static String AjaxEditOrder(Entitry.NewOrder NewOrder, List<Entitry.Modify> Modify)
        {
             
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            double ExchangRate = Convert.ToDouble(GetModel.ExchangeRate(NewOrder.CURRENCY).Rows[0]["EXCHANGE_RATE"]);
            String Year = DateTime.Now.ToString("yyyy");
            DataTable dt = new DataTable();
            String[] Mounth = NewOrder.DELDATE.Split('-');
            String Amount = string.Empty;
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
            var data = SetOrder.EditOrderECNJig(NewOrder);
            if (data == "true")
            {
                SetOrder.SetModifyJjig(Modify);
            }
            return data;
        }


        [WebMethod]
        public static String AjaxEditOrderRepair(Entitry.NewOrder NewOrder)
        {

            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            double ExchangRate = Convert.ToDouble(GetModel.ExchangeRate(NewOrder.CURRENCY).Rows[0]["EXCHANGE_RATE"]);
            String Year = DateTime.Now.ToString("yyyy");
            DataTable dt = new DataTable();
            String[] Mounth = NewOrder.DELDATE.Split('-');
            String Amount = string.Empty;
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
            var data = SetOrder.EditOrderECNJig(NewOrder);
            return data;
        }
    }
}