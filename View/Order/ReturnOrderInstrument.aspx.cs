using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Order
{
    public partial class ReturnOrderInstrument : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetDataReturnOrderInstrument(String Empno)
        {
            Model.Order.GetReturnOrder GetReturnOrder = new Model.Order.GetReturnOrder();
            var data = JsonConvert.SerializeObject(GetReturnOrder.InstrumentOrderReturn(Empno), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDetailOrderInstrument(String OrderID)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.DetailOrderInstrument(OrderID), Formatting.Indented);
            return data;
        }


        [WebMethod]
        public static String AjaxEditOrder(List<Entitry.OrderSparePart> InstrumentTool)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            double ExchangRate = Convert.ToDouble(GetModel.ExchangeRate(InstrumentTool[0].CURRENCY).Rows[0]["EXCHANGE_RATE"]);
            String Year = DateTime.Now.ToString("yyyy");
            DataTable dt = new DataTable();
            String[] Mounth = InstrumentTool[0].DELDATE.Split('-');
            String Amount = string.Empty;

            String pathPdf = HttpContext.Current.Server.MapPath("~/content/");
            var filenameRne = "REN_" + InstrumentTool[0].ORDER_ID + ".pdf";
            String[] arrBase64_1 = InstrumentTool[0].UPBARCODE.Split(',');
            File.WriteAllBytes(pathPdf + "FileRNE" + "/" + filenameRne, Convert.FromBase64String(arrBase64_1[1]));
            var data = SetOrder.EditOrderOrderInstrumentTool(InstrumentTool);
            if (data.ToLower() == "ok")
            {
                foreach (var Value in InstrumentTool)
                {
                    if (Value.SUBLEDGER.ToString() == "001000")
                    {
                        if (Value.CURRENCY == "USD")
                        {
                            Amount = ((Convert.ToDouble(Value.AMOUNT) * ExchangRate) / 1000).ToString();
                            SetOrder.SetBudgetActual(Value.BUDGET, Value.MODEL, Mounth[1], Amount);
                        }
                        else if (Value.CURRENCY == "JPY")
                        {
                            Amount = ((Convert.ToDouble(Value.AMOUNT) / ExchangRate) / 1000).ToString();
                            SetOrder.SetBudgetActual(Value.BUDGET, Value.MODEL, Mounth[1], Amount);
                        }
                        else
                        {
                            SetOrder.SetBudgetActual(Value.BUDGET, Value.MODEL, Mounth[1], Value.AMOUNT);
                        }
                    }
                    else
                    {

                        if (Value.CURRENCY == "USD")
                        {
                            Amount = ((Convert.ToDouble(Value.AMOUNT) * ExchangRate) / 1000).ToString();
                            SetOrder.SetBudgetActualEP(Value.SUBLEDGER, Value.PAY, Mounth[1], Amount, Mounth[0]);
                        }
                        else if (Value.CURRENCY == "JPY")
                        {
                            Amount = ((Convert.ToDouble(Value.AMOUNT) / ExchangRate) / 1000).ToString();
                            SetOrder.SetBudgetActualEP(Value.SUBLEDGER, Value.PAY, Mounth[1], Amount, Mounth[0]);
                        }
                        else
                        {
                            SetOrder.SetBudgetActualEP(Value.SUBLEDGER, Value.PAY, Mounth[1], Value.AMOUNT, Mounth[0]);
                        }

                    }
                }
            }
            return data;
        }

    }
}