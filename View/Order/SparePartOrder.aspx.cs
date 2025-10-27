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
    public partial class SparePartOrder : System.Web.UI.Page
    {
        public static String Amount = string.Empty;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxCheckLogin(String Empno, String Password)
        {
            Model.Login.CheckLogin CheckLogin = new Model.Login.CheckLogin();
            DataTable dtMember = new DataTable();
            dtMember = CheckLogin.Login(Empno, Password);
            if (dtMember.Rows.Count > 0)
            {
                if (dtMember.Rows[0]["POSITION_ID"].ToString() == "J4" || dtMember.Rows[0]["POSITION_ID"].ToString() == "Admin")
                {
                    return "OK";
                }
                else
                {
                    return "NG";
                }
            }
            else {
                return "NG";
            }
           
           
        }
        [WebMethod]
        public static String AjaxCheckBudget(Entitry.OrderSparePart SparePart)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            DataTable dt = new DataTable();
            String[] Mounth = SparePart.DELDATE.Split('-');
            String Year = DateTime.Now.ToString("yyyy");
            if (SparePart.SUBLEDGER.ToString() == "001000")
            {
                dt = SetOrder.GetBudget(SparePart.BUDGET, SparePart.MODEL, Mounth[1]);
            }
            else
            {
                dt = SetOrder.GetBudgetEP(SparePart.SUBLEDGER, SparePart.PAY, Mounth[1], Mounth[0]);
            }
            if (dt.Rows.Count > 0)
            {
                if (dt.Rows[0]["BUDGET"].ToString() != string.Empty)
                {
                    ConvertAmount ConvertAmount = new ConvertAmount();
                    if ((Convert.ToDouble(dt.Rows[0]["BUDGET"]) - ConvertAmount.ConAmount(SparePart.CURRENCY, Convert.ToDouble(SparePart.AMOUNT))) > 0
                         && (Convert.ToDouble(dt.Rows[0]["BUDGET_ACTUAL"]) - ConvertAmount.ConAmount(SparePart.CURRENCY, Convert.ToDouble(SparePart.AMOUNT))) > 0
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
        public static String AjaxSetOrder(Entitry.OrderSparePart SparePart)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            double ExchangRate = Convert.ToDouble(GetModel.ExchangeRate(SparePart.CURRENCY).Rows[0]["EXCHANGE_RATE"]);
            String Year = DateTime.Now.ToString("yyyy");
            DataTable dt = new DataTable();
            String[] Mounth = SparePart.DELDATE.Split('-');
            String Amount = string.Empty;
            var data = SetOrder.OrderJigSparePart(SparePart);
            if (data == "true")
            {


                if (SparePart.SUBLEDGER.ToString() == "001000")
                {
                    if (SparePart.CURRENCY == "USD")
                    {
                        Amount = ((Convert.ToDouble(SparePart.AMOUNT) * ExchangRate) / 1000).ToString();
                        SetOrder.SetBudgetActual(SparePart.BUDGET, SparePart.MODEL, Mounth[1], Amount);
                    }
                    else if (SparePart.CURRENCY == "JPY")
                    {
                        Amount = ((Convert.ToDouble(SparePart.AMOUNT) / ExchangRate) / 1000).ToString();
                        SetOrder.SetBudgetActual(SparePart.BUDGET, SparePart.MODEL, Mounth[1], Amount);
                    }
                    else
                    {
                        SetOrder.SetBudgetActual(SparePart.BUDGET, SparePart.MODEL, Mounth[1], SparePart.AMOUNT);
                    }
                }
                else
                {

                    if (SparePart.CURRENCY == "USD")
                    {
                        Amount = ((Convert.ToDouble(SparePart.AMOUNT) * ExchangRate) / 1000).ToString();
                        SetOrder.SetBudgetActualEP(SparePart.SUBLEDGER, SparePart.PAY, Mounth[1], Amount, Mounth[0]);
                    }
                    else if (SparePart.CURRENCY == "JPY")
                    {
                        Amount = ((Convert.ToDouble(SparePart.AMOUNT) / ExchangRate) / 1000).ToString();
                        SetOrder.SetBudgetActualEP(SparePart.SUBLEDGER, SparePart.PAY, Mounth[1], Amount, Mounth[0]);
                    }
                    else
                    {
                        SetOrder.SetBudgetActualEP(SparePart.SUBLEDGER, SparePart.PAY, Mounth[1], SparePart.AMOUNT, Mounth[0]);
                    }

                }
            }
            return data;
        }
    }
}