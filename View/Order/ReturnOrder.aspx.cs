using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Order
{
    public partial class ReturnOrder : System.Web.UI.Page
    {
        //public static String Amount = string.Empty;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String DeleteOrder(String OrderID)
        {
            Model.Master.Order.Order _Order = new Model.Master.Order.Order();
            var data = _Order.DeleteOrder(OrderID);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataReturnOrder(String JigCode, String RequestBy)
        {
            Model.Order.GetReturnOrder GetReturnOrder = new Model.Order.GetReturnOrder();
            var data = JsonConvert.SerializeObject(GetReturnOrder.NewOrderReturn(JigCode, RequestBy), Formatting.Indented);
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
        public static String AjaxGetExchangeRate(String Currency)
        {
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            var data = JsonConvert.SerializeObject(GetModel.ExchangeRate(Currency), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxCheckBudget(Entitry.NewOrder NewOrder)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            DataTable dt = new DataTable();
            String[] Mounth = NewOrder.DELDATE.Split('-');
            String Year = DateTime.Now.ToString("yyyy");


            if (NewOrder.TYPE.ToString() != "PDE-I")// Order PDE-I not use budget
            {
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
            else
            {
                return "OK";
            }
        }

        [WebMethod]
        public static String AjaxEditOrder(Entitry.NewOrder NewOrder, List<Entitry.Modify> Modify)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            String Year = DateTime.Now.ToString("yyyy");
            DataTable dt = new DataTable();
            String[] Mounth = NewOrder.DELDATE.Split('-');
            ConvertAmount ConvertAmount = new ConvertAmount();
            Double DesignCost = Convert.ToDouble(NewOrder.DESIGN_COST);
            Double CostMarking = ConvertAmount.ConAmount(NewOrder.CURRENCY, Convert.ToDouble(NewOrder.AMOUNT));
            Double CostOrder = CostMarking;
            var data = SetOrder.EditOrderJig(NewOrder);
            var filenameOther = string.Empty;
            if (NewOrder.TYPE_SUB == "INHOUSE_MODIFY" || NewOrder.TYPE_SUB == "INHOUSE_REPAIR")
            {
                if (data == "true")
                {
                    try
                    {
                        String fileNameDrawing = string.Empty,
                        filenameEst = string.Empty,
                        filenameInsp = string.Empty;
                        string[] arrYear = NewOrder.ORDER_ID.Split('-');
                        string year = arrYear[1].Substring(0, 4);
                        var ServerTDM = ConfigurationManager.ConnectionStrings["ServerTDM"].ToString();
                        String filePathDrawing = ServerTDM + @"\Website\JobFile\Y" + year + @"\" + NewOrder.ORDER_ID;
                        String filePathEstimatcost = ServerTDM + @"\Website\JobFile\Y" + year + @"\" + NewOrder.ORDER_ID;
                        String filePathInspection = ServerTDM + @"\Website\JobFile\Y" + year + @"\" + NewOrder.ORDER_ID;

                        fileNameDrawing = "dwg_" + NewOrder.ORDER_ID + "." + "pdf";
                        filenameEst = "est_" + NewOrder.ORDER_ID + "." + "pdf";
                        filenameInsp = "insp_" + NewOrder.ORDER_ID + "." + "pdf";

                        if (!Directory.Exists(filePathDrawing))
                        {
                            System.IO.Directory.CreateDirectory(filePathDrawing);

                        }
                        String[] arrBase64_DWG = NewOrder.DRAWING_FILE.Split(',');
                        File.WriteAllBytes(filePathDrawing + "/" + fileNameDrawing, Convert.FromBase64String(arrBase64_DWG[1]));

                        if (!Directory.Exists(filePathInspection))
                        {
                            System.IO.Directory.CreateDirectory(filePathInspection);

                        }
                        String[] arrBase64_INSP = NewOrder.INSP_FILE.Split(',');
                        File.WriteAllBytes(filePathInspection + "/" + filenameInsp, Convert.FromBase64String(arrBase64_INSP[1]));

                        if (!Directory.Exists(filePathEstimatcost))
                        {
                            System.IO.Directory.CreateDirectory(filePathEstimatcost);

                        }
                        String[] arrBase643_EST = NewOrder.EST_FILE.Split(',');
                        File.WriteAllBytes(filePathEstimatcost + "/" + filenameEst, Convert.FromBase64String(arrBase643_EST[1]));


                        if (NewOrder.OTHER_FILE != "0" && NewOrder.OTHER_FILE != null)
                        {
                            String filePathOther = ServerTDM + @"\Website\JobFile\Y" + year + @"\" + NewOrder.ORDER_ID;
                            filenameOther = "more_" + NewOrder.ORDER_ID + "." + "pdf";
                            if (!Directory.Exists(filePathOther))
                            {
                                System.IO.Directory.CreateDirectory(filePathOther);

                            }
                            String[] arrBase64_Other = NewOrder.OTHER_FILE.Split(',');
                            File.WriteAllBytes(filePathOther + "/" + filenameOther, Convert.FromBase64String(arrBase64_Other[1]));
                        }


                        SetOrder.SetModifyJjig(Modify);
                    }
                    catch (Exception ex)
                    {

                    }
                }
            }
            if (NewOrder.DESIGN_COST != "0")
            {
                if (NewOrder.TYPE.ToString() != "PDE-I")// Order PDE-I not use budget
                {
                    if (NewOrder.SUBLEDGER.ToString() == "001000")
                    {
                        if (NewOrder.CURRENCY == "USD")
                        {
                            //Amount = ((Convert.ToDouble(NewOrder.AMOUNT) * 31) / 1000).ToString();
                            SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], CostOrder.ToString());
                        }
                        else if (NewOrder.CURRENCY == "JPY")
                        {
                            // Amount = ((Convert.ToDouble(NewOrder.AMOUNT) / 3.46) / 1000).ToString();
                            SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], CostOrder.ToString());
                        }
                        else
                        {
                            SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], CostOrder.ToString());
                        }
                    }
                    else
                    {

                        if (NewOrder.CURRENCY == "USD")
                        {
                            // Amount = ((Convert.ToDouble(NewOrder.AMOUNT) * 31) / 1000).ToString();
                            SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], CostOrder.ToString(), Mounth[0]);
                        }
                        else if (NewOrder.CURRENCY == "JPY")
                        {
                            //Amount = ((Convert.ToDouble(NewOrder.AMOUNT) / 3.46) / 1000).ToString();
                            SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], CostOrder.ToString(), Mounth[0]);
                        }
                        else
                        {
                            SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], CostOrder.ToString(), Mounth[0]);
                        }

                    }
                }

            }
            else
            {
                if (NewOrder.TYPE.ToString() != "PDE-I")// Order PDE-I not use budget
                {
                    if (NewOrder.SUBLEDGER.ToString() == "001000")
                    {
                        if (NewOrder.CURRENCY == "USD")
                        {
                            //Amount = ((Convert.ToDouble(NewOrder.AMOUNT) * 31) / 1000).ToString();
                            SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], CostMarking.ToString());
                        }
                        else if (NewOrder.CURRENCY == "JPY")
                        {
                            // Amount = ((Convert.ToDouble(NewOrder.AMOUNT) / 3.46) / 1000).ToString();
                            SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], CostMarking.ToString());
                        }
                        else
                        {
                            SetOrder.SetBudgetActual(NewOrder.BUDGET, NewOrder.MODEL, Mounth[1], CostMarking.ToString());
                        }
                    }
                    else
                    {

                        if (NewOrder.CURRENCY == "USD")
                        {
                            //Amount = ((Convert.ToDouble(NewOrder.AMOUNT) * 31) / 1000).ToString();
                            SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], CostMarking.ToString(), Mounth[0]);
                        }
                        else if (NewOrder.CURRENCY == "JPY")
                        {
                            //Amount = ((Convert.ToDouble(NewOrder.AMOUNT) / 3.46) / 1000).ToString();
                            SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], CostMarking.ToString(), Mounth[0]);
                        }
                        else
                        {
                            SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], CostMarking.ToString(), Mounth[0]);
                        }

                    }
                }
            }

            return data;
        }

    }
}