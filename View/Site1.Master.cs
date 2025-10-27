using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (!IsPostBack)
                {
                    Model.Webbord.GetDate GetDate = new Model.Webbord.GetDate();
                    lbCountWebbrod.Text = GetDate.TopicWebbordAlert().Rows.Count.ToString();

                    //Design Drawing
                    Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
                    lbCountWaitCheckDrawing.Text = GetIndex.GetWaitCheckRegister(HttpContext.Current.Session["EMPNO"].ToString()).Rows.Count.ToString();
                    if (lbCountWaitCheckDrawing.Text == "0")
                    {
                        lbCountWaitCheckDrawing.Text = GetIndex.GetPrepareRegister(HttpContext.Current.Session["DEP"].ToString(), HttpContext.Current.Session["WC"].ToString()).Rows.Count.ToString();
                    }

                    lbCountWaitJ4CheckDrawing.Text = GetIndex.GetWaitJ4CheckRegister(HttpContext.Current.Session["EMPNO"].ToString(), HttpContext.Current.Session["DEP"].ToString(), HttpContext.Current.Session["WC"].ToString()).Rows.Count.ToString();
                    if (lbCountWaitJ4CheckDrawing.Text == "0")
                    {
                        lbCountWaitJ4CheckDrawing.Text = GetIndex.GetWaitJ4CheckRegister(String.Empty, HttpContext.Current.Session["DEP"].ToString(), HttpContext.Current.Session["WC"].ToString()).Rows.Count.ToString();
                    }


                   
                    lbCountWaitMTCheckDrawing.Text = GetIndex.GetWaitMTCheckRegister(HttpContext.Current.Session["WC"].ToString(), HttpContext.Current.Session["DEP"].ToString()).Rows.Count.ToString();
                    lbCountWaitJPCheckDrawing.Text = GetIndex.GetWaitJPCheckRegister(HttpContext.Current.Session["WC"].ToString(), HttpContext.Current.Session["DEP"].ToString()).Rows.Count.ToString();
                    lbCountWaitApproveDrawing.Text = GetIndex.GetWaitApproveRegister(HttpContext.Current.Session["WC"].ToString(), HttpContext.Current.Session["DEP"].ToString()).Rows.Count.ToString();
                    lbCountReturnNewDesign.Text = GetIndex.GetReturnRegisterNewDesign(HttpContext.Current.Session["EMPNO"].ToString(), "").Rows.Count.ToString();
                    lbCountReturnECN.Text = GetIndex.GetReturnRegisterECN(HttpContext.Current.Session["EMPNO"].ToString(), "").Rows.Count.ToString();
                    lbCountWaitAttachDrawing.Text = GetIndex.GetSearchAttachDrawingRegister(HttpContext.Current.Session["WC"].ToString(), HttpContext.Current.Session["DEP"].ToString(),"").Rows.Count.ToString();
                    lbCountWaitAttachPicture.Text = GetIndex.GetWaitAttachPicuteRegister(HttpContext.Current.Session["WC"].ToString(), HttpContext.Current.Session["DEP"].ToString(), string.Empty).Rows.Count.ToString();
                    lbCountAllDrawing.Text = (
                          Convert.ToInt32(lbCountWaitCheckDrawing.Text) 
                        + Convert.ToInt32(lbCountWaitApproveDrawing.Text)
                        + Convert.ToInt32(lbCountWaitMTCheckDrawing.Text)
                        + Convert.ToInt32(lbCountWaitJ4CheckDrawing.Text)
                        + Convert.ToInt32(lbCountWaitJPCheckDrawing.Text)
                        ).ToString();



                    lbCountAllAttachFile.Text = (Convert.ToInt32(lbCountWaitAttachDrawing.Text) +
                        Convert.ToInt32(lbCountWaitAttachPicture.Text)
                        
                        ).ToString();

                    lbCountAllReturnRegister.Text = (Convert.ToInt32(lbCountReturnNewDesign.Text) + Convert.ToInt32(lbCountReturnECN.Text)).ToString();


                    //Request barcode
                    Model.Barcode.QueuePrintBarcode QueuePrintBarcode = new Model.Barcode.QueuePrintBarcode();

                    lbCountQueuePrintBarcode.Text = QueuePrintBarcode.GetDataQueue().Rows.Count.ToString();
                    lbCountAllQueuePrintBarcode.Text = lbCountQueuePrintBarcode.Text;

                    //Order
                    Model.Order.GetReturnOrder GetReturnOrder = new Model.Order.GetReturnOrder();
                    Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
                    Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();


                    lbCountWaitApproveOrder.Text = (NewOrder.CheckOrder(HttpContext.Current.Session["EMPNO"].ToString(), String.Empty).Rows.Count +
                        NewOrder.CheckOrderSpare(HttpContext.Current.Session["EMPNO"].ToString(), String.Empty).Rows.Count +
                        NewOrder.WaitCheckOrderInstrument(HttpContext.Current.Session["EMPNO"].ToString(), String.Empty).Rows.Count +
                        PartRequest.GetWaitCheckCoverPartRequest("Prepare", HttpContext.Current.Session["EMPNO"].ToString()).Rows.Count).ToString();

                    lbCountWaitMgrApproveOrder.Text = (NewOrder.MgrCheckOrder(HttpContext.Current.Session["EMPNO"].ToString(), String.Empty).Rows.Count
                        + NewOrder.MgrCheckOrderSpare(HttpContext.Current.Session["EMPNO"].ToString(), String.Empty).Rows.Count +
                        NewOrder.WaitMgrCheckOrderInstrument(HttpContext.Current.Session["EMPNO"].ToString(), String.Empty).Rows.Count +
                         PartRequest.GetWaitCheckCoverPartRequest("J4Checked", "").Rows.Count
                        ).ToString();

                    lbCountWaitHelperApproveOrder.Text = (NewOrder.HelperCheckOrder(HttpContext.Current.Session["EMPNO"].ToString(), String.Empty).Rows.Count
                        + NewOrder.HelperCheckOrderSpare(HttpContext.Current.Session["EMPNO"].ToString(), String.Empty).Rows.Count
                        + NewOrder.WaitHelperCheckOrderInstrument(HttpContext.Current.Session["EMPNO"].ToString(), String.Empty).Rows.Count
                         ).ToString();

                    lbCountWaitGMApproveOrder.Text = PartRequest.GetWaitCheckCoverPartRequest("MgrCheck", "").Rows.Count.ToString();




                    if (lbCountWaitApproveOrder.Text == "0")
                    {
                        lbCountWaitApproveOrder.Text = (NewOrder.CheckOrder(String.Empty, String.Empty).Rows.Count +
                            NewOrder.CheckOrderSpare(String.Empty, String.Empty).Rows.Count+
                             PartRequest.GetWaitCheckCoverPartRequest("Prepare", "").Rows.Count).ToString();
                    }
                    
                    lbCountAllOrder.Text = (Convert.ToInt32(lbCountWaitMgrApproveOrder.Text) + Convert.ToInt32(lbCountWaitApproveOrder.Text) + Convert.ToInt32(lbCountWaitHelperApproveOrder.Text)+ Convert.ToInt32(lbCountWaitGMApproveOrder.Text)).ToString();



                    //Return Order
                    //lbCountReturnOrderModCompare.Text = GetReturnOrder.ModCompareOrderReturn("", HttpContext.Current.Session["EMPNO"].ToString()).Rows.Count.ToString();
                

                    lbCountReturnOrder.Text = GetReturnOrder.NewOrderReturn(String.Empty, HttpContext.Current.Session["EMPNO"].ToString()).Rows.Count.ToString();
                    lbCountReturnOrderRep.Text = GetReturnOrder.RepOrderReturn(String.Empty, HttpContext.Current.Session["EMPNO"].ToString()).Rows.Count.ToString();
                    lbCountReturnOrderMod.Text = GetReturnOrder.ModOrderReturn(String.Empty, HttpContext.Current.Session["EMPNO"].ToString()).Rows.Count.ToString();
                    lbCountReturnOrderSpare.Text = GetReturnOrder.SpareOrderReturn(String.Empty, HttpContext.Current.Session["EMPNO"].ToString()).Rows.Count.ToString();
                    lbCountReturnOrderRevisionUp.Text = GetReturnOrder.RevisionUpOrderReturn("", HttpContext.Current.Session["EMPNO"].ToString()).Rows.Count.ToString();
                    lbCountReturnOrderTDM.Text = GetReturnOrder.TDM_PDEIOrdeReturn("", HttpContext.Current.Session["EMPNO"].ToString()).Rows.Count.ToString();
                    lbCountRepairReject.Text = GetReturnOrder.RepairOrderReturn("", HttpContext.Current.Session["EMPNO"].ToString()).Rows.Count.ToString();
                    lbCountReturnInstrument.Text = GetReturnOrder.InstrumentOrderReturn(HttpContext.Current.Session["EMPNO"].ToString()).Rows.Count.ToString();
                    //lbCountRepairCompareReject.Text = GetReturnOrder.RepairCompareOrderReturn("", HttpContext.Current.Session["EMPNO"].ToString()).Rows.Count.ToString();
                    lbCountReturnPartRequest.Text = PartRequest.GetRejectCheckCoverPartRequest(HttpContext.Current.Session["EMPNO"].ToString()).Rows.Count.ToString();
                    lbCountAllReturn.Text = (
                          Convert.ToInt32(lbCountReturnOrder.Text)
                        + Convert.ToInt32(lbCountReturnOrderRep.Text)
                        + Convert.ToInt32(lbCountReturnOrderMod.Text)
                        + Convert.ToInt32(lbCountReturnOrderSpare.Text)
                        + Convert.ToInt32(lbCountReturnOrderTDM.Text)
                        + Convert.ToInt32(lbCountRepairReject.Text)
                        + Convert.ToInt32(lbCountReturnPartRequest.Text)
                        + Convert.ToInt32(lbCountReturnInstrument.Text)
                        ).ToString();
                    //+ Convert.ToInt32(lbCountRepairCompareReject.Text);
                    //+ Convert.ToInt32(lbCountReturnOrderModCompare.Text)).ToString();
                    lbCountAllRevUp.Text = lbCountReturnOrderRevisionUp.Text;
                    //Sending
                    Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
                    lbCountWaitSendingTDM.Text = DocSending.selectSendingTDM("0", "").Rows.Count.ToString();
                  //  lbCountWaitTDM.Text = DocSending.selectTDMNew("0", "").Rows.Count.ToString();
                   // lbCountWaitLoadDesignFeeInsite.Text = DocSending.selectDesignFeeInsite("0", "").Rows.Count.ToString();
                    lbAllTDM.Text = (
                       Convert.ToInt32(lbCountWaitSendingTDM.Text)
                     
                     ).ToString();
                    //Issue PR
                    Model.Order.PartRequest _PartRequest = new Model.Order.PartRequest();
                    Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
                    Model.IssuePR.GetExportDrawing GetExportDrawing = new Model.IssuePR.GetExportDrawing();
                    lbCountWaitLoadPR.Text = (GetWaitPR.WaitIssueAll("0", "").Rows.Count + GetWaitPR.WaitIssuePRSpare("0","").Rows.Count
                        + GetWaitPR.WaitIssuePRSpareZOrder("0","").Rows.Count).ToString();
                    lbCountWaitIssuePR.Text = lbCountWaitLoadPR.Text;
                   // lbCountWaitInputPR.Text = GetWaitPR.WaitIssueAll("0", "").Rows.Count.ToString();
                    lbCountWaitLoadDrawing.Text = GetExportDrawing.Drawing().Rows.Count.ToString();
                    
                    

                    lbCountWaitControlNumber.Text = GetIndex.GetWaitRunNumberDeisgnSpecSheetPDE037().Rows.Count.ToString(); 
                    lbAllCountWaitControlNumber.Text = lbCountWaitControlNumber.Text;


                    lbCountWaitInputPR.Text = (GetWaitPR.WaitInputPR().Rows.Count + GetWaitPR.WaitInputPRSpare().Rows.Count).ToString();
                    lbCountWaitLoadSending.Text = DocSending.selectSendingPDEP("0", "").Rows.Count.ToString();
                    lbCountSending.Text = lbCountWaitLoadSending.Text;
                    lbCountWaitLoadSendingSpartPart.Text = DocSending.selectSendingPDEPSparePart("0", "").Rows.Count.ToString();
                    lbCountWaitLoadDesignFee.Text = DocSending.selectDesignFeeOutsite("0", "").Rows.Count.ToString();
                    lbcountWaitLoadPartRequest.Text = _PartRequest.GetDataDownloadFilePartRequest().Rows.Count.ToString();
                    lbCountAllPR.Text = (Convert.ToInt32(lbCountWaitLoadPR.Text)
                        + Convert.ToInt32(lbCountWaitLoadDesignFee.Text)
                        + Convert.ToInt32(lbCountWaitLoadDrawing.Text) 
                        + Convert.ToInt32(lbCountWaitInputPR.Text)
                        + Convert.ToInt32(lbCountWaitLoadSending.Text)
                        + Convert.ToInt32(lbCountWaitLoadSendingSpartPart.Text)
                        + Convert.ToInt32(lbcountWaitLoadPartRequest.Text)).ToString();

                    //Incoming 
                    Model.Stock.Receive Receive = new Model.Stock.Receive();
                    Model.Stock.Debug Debug = new Model.Stock.Debug();
                    Model.Stock.Sending Sending = new Model.Stock.Sending();
                   // lbCountWaitReceive.Text = Receive.GetReceiveJigTool("0", String.Empty).Rows.Count.ToString();
                    //lbCountWaitDebug.Text = Debug.Stock("0", String.Empty).Rows.Count.ToString();
                    //lbCountWaitSeding.Text = Sending.GetSending("0", String.Empty).Rows.Count.ToString();
                   // lbCountAllIncomming.Text = (Convert.ToInt32(lbCountWaitLoadPR.Text) + Convert.ToInt32(lbCountWaitReceive.Text) + Convert.ToInt32(lbCountWaitSeding.Text)).ToString();
                    Model.Stock.UserReceive UserReceive = new Model.Stock.UserReceive();
                    lbCountWaitUserReceive.Text = UserReceive.Stock("0", string.Empty).Rows.Count.ToString();
                    //Scrap
                    // Convert.ToInt32(("tt"));

                    Model.Scrap.GetWaitCheckScrap GetWaitCheckScrap = new Model.Scrap.GetWaitCheckScrap();
                    Model.Scrap.GetDataWaitApproveScrap GetDataWaitApproveScrap = new Model.Scrap.GetDataWaitApproveScrap();
                    lbCountWaitCheckScrap.Text = GetWaitCheckScrap.WaitScrap(HttpContext.Current.Session["WC"].ToString(), HttpContext.Current.Session["DEP"].ToString()).Rows.Count.ToString();
                    lbCountWaitApproveScrap.Text = GetDataWaitApproveScrap.getDataWaitApproveScrap("0","",HttpContext.Current.Session["WC"].ToString(), HttpContext.Current.Session["DEP"].ToString()).Rows.Count.ToString();
                    lbCountAllScrap.Text = (Convert.ToInt32(lbCountWaitCheckScrap.Text) + Convert.ToInt32(lbCountWaitApproveScrap.Text)).ToString();

                    Model.Stock.GetStock GetStock = new Model.Stock.GetStock();
                    lbCountWaitFA.Text = GetStock.StockForFixassetNew("","").Rows.Count.ToString();
                    lbCountAllWaitFA.Text = lbCountWaitFA.Text;


                    Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
                    lbUserApproveStop.Text = StopRestart.GetUserCheckStopUse().Rows.Count.ToString();
                    lbPDEApproveStop.Text = StopRestart.GetJ3UpPDECheckStopUse().Rows.Count.ToString();
                    lbMgrPDEApproveStop.Text = StopRestart.GetMgrPDEApproveStopUse().Rows.Count.ToString();
                    lbStopComplete.Text = StopRestart.GetCompletedStopUseAllt().Rows.Count.ToString();

                    Int32 countStopUser = (Convert.ToInt32(lbUserApproveStop.Text) + Convert.ToInt32(lbPDEApproveStop.Text) + Convert.ToInt32(lbMgrPDEApproveStop.Text) + Convert.ToInt32(lbStopComplete.Text));
                    lbCountAllStopUse.Text = countStopUser.ToString();

                    lbUserCheckRestart.Text = StopRestart.GetUserCheckRestart().Rows.Count.ToString();
                    lbPDEApproveRestart.Text = StopRestart.GetJ3UpPDEApproveRestart().Rows.Count.ToString();
                    lbCompleteRestart.Text = StopRestart.GetAllCompletedRestart().Rows.Count.ToString();

                    Int32 countRestartUse = Convert.ToInt32(lbUserCheckRestart.Text) + Convert.ToInt32(lbPDEApproveRestart.Text) + Convert.ToInt32(lbCompleteRestart.Text);
                    lbCountAllRestartUse.Text = countRestartUse.ToString();


                    //Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
                    //lbFromCheckTransfer.Text = Transfer.GetDataFromDeptCheckTransfer().Rows.Count.ToString();
                    //lbFromApproveTransfer.Text = Transfer.GetDataFromDeptApproveTransfer().Rows.Count.ToString();
                    //lbCountAllFromTransfer.Text =( Convert.ToInt32(lbFromCheckTransfer.Text) + Convert.ToInt32(lbFromApproveTransfer.Text)).ToString();

                    //lbToCheckTransfer.Text = Transfer.GetDataToDeptCheckTransfer().Rows.Count.ToString();
                    //lbToApproveTransfer.Text = Transfer.GetDataToDeptApproveTransfer().Rows.Count.ToString();
                    //lbToReceiveTransfer.Text = Transfer.GetDataToDeptReceiveTransfer().Rows.Count.ToString();
                    //lbCountAllToTransfer.Text = (Convert.ToInt32(lbToCheckTransfer.Text) + Convert.ToInt32(lbToApproveTransfer.Text) + Convert.ToInt32(lbToReceiveTransfer.Text)).ToString();

                    //Count CRNS
                    Model.IssuePR.CRNS CRNS = new Model.IssuePR.CRNS();
                    var crnsJig = CRNS.GetDataWaitAttachCRNSJig().Rows.Count;
                    var crnsNewInstrument = CRNS.GetDataWaitAttachCRNSSparePart().Rows.Count;
                    lbCountWaitAttachCRNS.Text = (crnsJig + crnsNewInstrument).ToString();

                    var CheckCrnsJig = CRNS.GetDataWaitFinalCheckCRNSJig(HttpContext.Current.Session["EMPNO"].ToString()).Rows.Count;
                    var CheckCrnsNewInstrument = CRNS.GetDataWaitFinalCheckCRNSSparePart(HttpContext.Current.Session["EMPNO"].ToString()).Rows.Count;
                    lbCountWaitFinalCRNS.Text = (CheckCrnsJig + CheckCrnsNewInstrument).ToString();

                    lbCountAllCRNS.Text = (Convert.ToUInt32(lbCountWaitAttachCRNS.Text)
                        + Convert.ToUInt32(lbCountWaitFinalCRNS.Text)).ToString();
                }
            }
            catch(Exception ex) {
                //HttpContext.Current.Response.Write("<script>alert('หมดเวลาการเข้าใช้งาน กรุณาเข้าใหม่อีกครั้ง');</script>");
                //Server.Transfer("../../View/Login.aspx");
                Page.ClientScript.RegisterStartupScript(this.GetType(), "CallMyFunction", "Alert('"+ex.Message.ToString()+"')", true);
              //  ScriptManager.RegisterStartupScript(this.Page, Page.GetType(), "confirm", "Alert('หมดเวลาการเข้าใช้งาน กรุณาเข้าใหม่อีกครั้ง!!!')", true); 
            }
           
        }
        [WebMethod]
        public static String AjaxGetDatWaitCheckRegister(String CheckBy)
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetWaitCheckRegister(CheckBy), Formatting.Indented);
            return data;
        }
        
    }
}