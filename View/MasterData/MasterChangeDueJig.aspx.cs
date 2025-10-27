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
    public partial class MasterChangeDueJig : System.Web.UI.Page
    {
        public static String Amount = string.Empty;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxSetOrder(Entitry.NewOrder NewOrder)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            String Year = DateTime.Now.ToString("yyyy");
            DataTable dt = new DataTable();
            String[] Mounth = NewOrder.CHANG_DUE.Split('-');
            String[] OldMounth = NewOrder.DELDATE.Split('-');
            if (NewOrder.TYPE.ToString() != "PDE-I")// Order PDE-I not use budget
            {
                if (NewOrder.SUBLEDGER.ToString() == "001000")
                {
                    if (NewOrder.CURRENCY == "USD")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) * 31) / 1000).ToString();
                        SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], Amount);
                        SetOrder.ReturnBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, OldMounth[1], Amount);
                        SetOrder.UpdateDueDateJig(NewOrder.ORDER_ID, NewOrder.CHANG_DUE);
                    }
                    else if (NewOrder.CURRENCY == "JPY")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) / 3.46) / 1000).ToString();
                        SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], Amount);
                        SetOrder.ReturnBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, OldMounth[1], Amount);
                        SetOrder.UpdateDueDateJig(NewOrder.ORDER_ID, NewOrder.CHANG_DUE);
                    }
                    else
                    {
                        SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], NewOrder.AMOUNT);
                        SetOrder.ReturnBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, OldMounth[1], NewOrder.AMOUNT);
                        SetOrder.UpdateDueDateJig(NewOrder.ORDER_ID, NewOrder.CHANG_DUE);
                    }
                }
                else
                {

                    if (NewOrder.CURRENCY == "USD")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) * 31) / 1000).ToString();
                        SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], Amount, Mounth[0]);
                        SetOrder.ReturnBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, OldMounth[1], Amount, OldMounth[0]);
                        SetOrder.UpdateDueDateJig(NewOrder.ORDER_ID, NewOrder.CHANG_DUE);
                    }
                    else if (NewOrder.CURRENCY == "JPY")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) / 3.46) / 1000).ToString();
                        SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], Amount, Mounth[0]);
                        SetOrder.ReturnBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, OldMounth[1], Amount, OldMounth[0]);
                        SetOrder.UpdateDueDateJig(NewOrder.ORDER_ID, NewOrder.CHANG_DUE);
                    }
                    else
                    {
                        SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], NewOrder.AMOUNT, Mounth[0]);
                        SetOrder.ReturnBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, OldMounth[1], NewOrder.AMOUNT, OldMounth[0]);
                        SetOrder.UpdateDueDateJig(NewOrder.ORDER_ID, NewOrder.CHANG_DUE);
                    }

                }
            }

            return "true";
        }

        [WebMethod]
        public static String AjaxSetOrderSpare(Entitry.NewOrder NewOrder)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            String Year = DateTime.Now.ToString("yyyy");
            DataTable dt = new DataTable();
            String[] Mounth = NewOrder.CHANG_DUE.Split('-');
            String[] OldMounth = NewOrder.DELDATE.Split('-');
            if (NewOrder.TYPE.ToString() != "PDE-I")// Order PDE-I not use budget
            {
                if (NewOrder.SUBLEDGER.ToString() == "001000")
                {
                    if (NewOrder.CURRENCY == "USD")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) * 31) / 1000).ToString();
                        SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], Amount);
                        SetOrder.ReturnBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, OldMounth[1], Amount);
                        SetOrder.UpdateDueDateSpare(NewOrder.ORDER_ID, NewOrder.CHANG_DUE);
                    }
                    else if (NewOrder.CURRENCY == "JPY")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) / 3.46) / 1000).ToString();
                        SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], Amount);
                        SetOrder.ReturnBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, OldMounth[1], Amount);
                        SetOrder.UpdateDueDateSpare(NewOrder.ORDER_ID, NewOrder.CHANG_DUE);
                    }
                    else
                    {
                        SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], NewOrder.AMOUNT);
                        SetOrder.ReturnBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, OldMounth[1], NewOrder.AMOUNT);
                        SetOrder.UpdateDueDateSpare(NewOrder.ORDER_ID, NewOrder.CHANG_DUE);
                    }
                }
                else
                {

                    if (NewOrder.CURRENCY == "USD")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) * 31) / 1000).ToString();
                        SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], Amount, Mounth[0]);
                        SetOrder.ReturnBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, OldMounth[1], Amount, OldMounth[0]);
                        SetOrder.UpdateDueDateSpare(NewOrder.ORDER_ID, NewOrder.CHANG_DUE);
                    }
                    else if (NewOrder.CURRENCY == "JPY")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) / 3.46) / 1000).ToString();
                        SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], Amount, Mounth[0]);
                        SetOrder.ReturnBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, OldMounth[1], Amount, OldMounth[0]);
                        SetOrder.UpdateDueDateSpare(NewOrder.ORDER_ID, NewOrder.CHANG_DUE);
                    }
                    else
                    {
                        SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], NewOrder.AMOUNT, Mounth[0]);
                        SetOrder.ReturnBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, OldMounth[1], NewOrder.AMOUNT, OldMounth[0]);
                        SetOrder.UpdateDueDateSpare(NewOrder.ORDER_ID, NewOrder.CHANG_DUE);
                    }

                }
            }

            return "true";
        }
    }
}