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
    public partial class InhouseTDM_PDEI : System.Web.UI.Page
    {
        public static String Amount = string.Empty;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetTDMCategory()
        {
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            var data = JsonConvert.SerializeObject(GetModel.TDMCategory(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetTDMTypeJig()
        {
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            var data = JsonConvert.SerializeObject(GetModel.TDMTypeJig(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetTDMDetail(string categoryID)
        {
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            var data = JsonConvert.SerializeObject(GetModel.TDMDetail(categoryID), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetTDMFunction(string detailID)
        {
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            var data = JsonConvert.SerializeObject(GetModel.TDMFunction(detailID), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetTDMStep(string functionID)
        {
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            var data = JsonConvert.SerializeObject(GetModel.TDMStep(functionID), Formatting.Indented);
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
        public static String AjaxSetOrder(Entitry.NewOrder NewOrder, List<Entitry.Modify> Modify)
        {
           

            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            String Year = DateTime.Now.ToString("yyyy");
            DataTable dt = new DataTable();
            String[] Mounth = NewOrder.DELDATE.Split('-');
            if (NewOrder.TYPE.ToString() != "PDE-I")// Order PDE-I not use budget
            {
                if (NewOrder.SUBLEDGER.ToString() == "001000")
                {
                    if (NewOrder.CURRENCY == "USD")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) * 31) / 1000).ToString();
                        SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], Amount);
                    }
                    else if (NewOrder.CURRENCY == "JPY")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) / 3.46) / 1000).ToString();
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
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) * 31) / 1000).ToString();
                        SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], Amount, Mounth[0]);
                    }
                    else if (NewOrder.CURRENCY == "JPY")
                    {
                        Amount = ((Convert.ToDouble(NewOrder.AMOUNT) / 3.46) / 1000).ToString();
                        SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], Amount, Mounth[0]);
                    }
                    else
                    {
                        SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], NewOrder.AMOUNT, Mounth[0]);
                    }

                }
            }
           
            var data = JsonConvert.SerializeObject(SetOrder.OrderJigInhouse(NewOrder), Formatting.Indented);

            if (NewOrder.TYPE_SUB == "INHOUSE_MODIFY")
            {
                if (data == "true")
                {
                    SetOrder.SetModifyJjig(Modify);
                }
            }
            return data;
        }

        [WebMethod]
        public static String AjaxGetTDMJoin(string cateID, string detailID, string functionID, string stepID)
        {
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            var data = GetModel.TDMJoin(cateID, detailID, functionID, stepID);
            return data;
        }
    }
}