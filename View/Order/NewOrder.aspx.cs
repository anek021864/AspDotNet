using JIGCTRLONLINE_PHASE2_NEW.Model.Master.Order;
using JIGCTRLONLINE_PHASE2_NEW.View.Design;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Windows.Controls;
using System.Windows.Shapes;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Order
{
    public partial class NewOrder : System.Web.UI.Page
    {

        public static String Amount = string.Empty;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetModelNew()
        {
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            var data = JsonConvert.SerializeObject(GetModel.ModelNew(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataStock(String JigCode)
        {
            Model.Stock.GetStock GetStock = new Model.Stock.GetStock();
            var data = JsonConvert.SerializeObject(GetStock.AutoRunBarcode(JigCode), Formatting.Indented);

            return data;
        }


        [WebMethod]
        public static String AjaxGetDesignRate()
        {
            Model.ControlBudget.DesignCost DesignCost = new Model.ControlBudget.DesignCost();
            var data = JsonConvert.SerializeObject(DesignCost.GetDesignCost(), Formatting.Indented);
            return data;
        }



        [WebMethod]
        public static String AjaxGetDataCPDRejectByCode(String JigCode)
        {
            Model.Order.SetOrder cpdReject = new Model.Order.SetOrder();
            var data = JsonConvert.SerializeObject(cpdReject.GetDataCPDRejectByCode(JigCode), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String DeleteOrder(String OrderID)
        {
            Model.Master.Order.Order _Order = new Model.Master.Order.Order();
            var data = _Order.DeleteOrder(OrderID);
            if (data == "true")
            {
                data = DeleteStock(OrderID);
            }
            return data;
        }

        public static String DeleteStock(String OrderID)
        {
            Model.Master.Order.Order _Order = new Model.Master.Order.Order();
            var data = _Order.DeleteStock(OrderID);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataCPDReject(String OrderBy)
        {
            Model.Order.SetOrder CPDReject = new Model.Order.SetOrder();
            var data = JsonConvert.SerializeObject(CPDReject.GetDataCPDReject(OrderBy), Formatting.Indented);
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

        [WebMethod]
        public static String AjaxGetCheckRegister(String Department)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.GetJ4Member(Department), Formatting.Indented);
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
        public static String AjaxCheckBudgetNewDesign(Entitry.NewOrder NewOrder)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            DataTable dt = new DataTable();
            String[] Mounth = NewOrder.DELDATE.Split('-');
            String Year = DateTime.Now.ToString("yyyy");
            if (NewOrder.TYPE.ToString() != "PDE-I") // Order PDE-I not use budget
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

                        if (NewOrder.DESIGN_COST != "0")
                        {

                            ConvertAmount ConvertAmount = new ConvertAmount();
                            Double DesignCost = Convert.ToDouble(NewOrder.DESIGN_COST);
                            Double CostMarking = ConvertAmount.ConAmount(NewOrder.CURRENCY, Convert.ToDouble(NewOrder.AMOUNT));
                            Double CostOrder = CostMarking;


                            if (Convert.ToDouble(dt.Rows[0]["BUDGET"]) - CostOrder > 0 && Convert.ToDouble(dt.Rows[0]["BUDGET_ACTUAL"]) - CostOrder > 0)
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
        public static String AjaxSetOrder(Entitry.NewOrder NewOrder)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            double ExchangRate = Convert.ToDouble(GetModel.ExchangeRate(NewOrder.CURRENCY).Rows[0]["EXCHANGE_RATE"]);
            String Year = DateTime.Now.ToString("yyyy");
            DataTable dt = new DataTable();
            String[] Mounth = NewOrder.DELDATE.Split('-');

            //if (NewOrder.UPBARCODE.Length > 20)
            //{
            //    String pathPdf = HttpContext.Current.Server.MapPath("~/content/");
            //    var filenameRne = "REN_" + NewOrder.ORDER_ID + ".pdf";
            //    String[] arrBase64_1 = NewOrder.UPBARCODE.Split(',');
            //    File.WriteAllBytes(pathPdf + "FileRNE" + "/" + filenameRne, Convert.FromBase64String(arrBase64_1[1]));
            //}

            var data = SetOrder.OrderJig(NewOrder);
            if (data == "true")
            {
                if (NewOrder.TYPE.ToString() != "PDE-I")// Order PDE-I not use budget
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
            }
            return data;
        }
        [WebMethod]
        public static String AjaxSetOrderNewDesign(Entitry.NewOrder NewOrder, List<Entitry.Modify> Modify)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            String Year = DateTime.Now.ToString("yyyy");
            DataTable dt = new DataTable();
            String[] Mounth = NewOrder.DELDATE.Split('-');
            ConvertAmount ConvertAmount = new ConvertAmount();
            Double DesignCost = Convert.ToDouble(NewOrder.DESIGN_COST);
            Double CostMarking = ConvertAmount.ConAmount(NewOrder.CURRENCY, Convert.ToDouble(NewOrder.AMOUNT));
            Double CostOrder = CostMarking;
            var data = SetOrder.OrderJig(NewOrder);
            String fileNameDrawing = string.Empty,
                       filenameEst = string.Empty,
                       filenameInsp = string.Empty,
                        filenameOther = string.Empty;
            string[] arrYear = NewOrder.ORDER_ID.Split('-');
            string year = arrYear[1].Substring(0, 4);

            // RNE attach file
            if (NewOrder.UPBARCODE.Length > 40)
            {
                String pathPdf = HttpContext.Current.Server.MapPath("~/content/");
                var filenameRne = "REN_" + NewOrder.ORDER_ID + ".pdf";
                String[] arrBase64_1 = NewOrder.UPBARCODE.Split(',');
                File.WriteAllBytes(pathPdf + "FileRNE" + "/" + filenameRne, Convert.FromBase64String(arrBase64_1[1]));
            }
            var ServerTDM = ConfigurationManager.ConnectionStrings["ServerTDM"].ToString();

            if (NewOrder.TYPE_SUB == "INHOUSE_MODIFY" || NewOrder.TYPE_SUB == "INHOUSE_REPAIR")
            {
                if (data == "true")
                {
                    try
                    {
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


                    }
                    catch (Exception ex)
                    {
                        return ex.Message;
                    }
                    SetOrder.SetModifyJjig(Modify);
                }
            }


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


            if (data == "true")
            {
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
                                // Amount = ((Convert.ToDouble(NewOrder.AMOUNT) / 3.46) / 1000).ToString();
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
                                Amount = ((Convert.ToDouble(NewOrder.AMOUNT) * 31) / 1000).ToString();
                                SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], CostMarking.ToString(), Mounth[0]);
                            }
                            else if (NewOrder.CURRENCY == "JPY")
                            {
                                Amount = ((Convert.ToDouble(NewOrder.AMOUNT) / 3.46) / 1000).ToString();
                                SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], CostMarking.ToString(), Mounth[0]);
                            }
                            else
                            {
                                SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], CostMarking.ToString(), Mounth[0]);
                            }

                        }
                    }
                }

            }
            return data;
        }


        [WebMethod]
        public static String AjaxSetRequestPart(Entitry.NewOrder NewOrder, List<Entitry.Modify> Modify)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            String Year = DateTime.Now.ToString("yyyy");
            DataTable dt = new DataTable();
            String[] Mounth = NewOrder.DELDATE.Split('-');
            ConvertAmount ConvertAmount = new ConvertAmount();
            Double DesignCost = Convert.ToDouble(NewOrder.DESIGN_COST);
            Double CostMarking = ConvertAmount.ConAmount(NewOrder.CURRENCY, Convert.ToDouble(NewOrder.AMOUNT));
            Double CostOrder = CostMarking;
            var data = SetOrder.OrderJig(NewOrder);

            if (data == "true")
            {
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
                                // Amount = ((Convert.ToDouble(NewOrder.AMOUNT) / 3.46) / 1000).ToString();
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
                                Amount = ((Convert.ToDouble(NewOrder.AMOUNT) * 31) / 1000).ToString();
                                SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], CostMarking.ToString(), Mounth[0]);
                            }
                            else if (NewOrder.CURRENCY == "JPY")
                            {
                                Amount = ((Convert.ToDouble(NewOrder.AMOUNT) / 3.46) / 1000).ToString();
                                SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], CostMarking.ToString(), Mounth[0]);
                            }
                            else
                            {
                                SetOrder.SetBudgetActualEP(NewOrder.SUBLEDGER, NewOrder.PAY, Mounth[1], CostMarking.ToString(), Mounth[0]);
                            }

                        }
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
    }
}