using JIGCTRLONLINE_PHASE2_NEW.Model.ExcelExport;
using JIGCTRLONLINE_PHASE2_NEW.Model.Mail;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Net.Mail;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Order
{
    public partial class MgrApprove : System.Web.UI.Page
    {
        public static DataTable dtExport;
        public static DataTable dtExportSparePart;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetDataWaitCheckOrder(String Empno, String JigCode)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            dtExport = NewOrder.MgrCheckOrder(Empno, JigCode);
            var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataWaitCheckOrderSpare(String Empno, String JigCode)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            dtExportSparePart = NewOrder.MgrCheckOrderSpare(Empno, JigCode);
            var data = JsonConvert.SerializeObject(dtExportSparePart, Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxSetDataCheckOrderSpare(SetOrderSparePart SetOrderSparePart)
        {
            Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
            var data = CheckOrder.MgrApproveOrderJigSpare(SetOrderSparePart.OrderID, SetOrderSparePart.ApproveBy);

            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            DataTable dtOrder = NewOrder.DetailOrderSpare(SetOrderSparePart.OrderID);
            sendEmail(dtOrder.Rows[0]["ORDER_ID"].ToString(),
                dtOrder.Rows[0]["QTY"].ToString(), dtOrder.Rows[0]["JIGCODE"].ToString(),
                dtOrder.Rows[0]["JIGNAME"].ToString(), dtOrder.Rows[0]["FIRST_NAME"].ToString());

            return data;
        }

        


        [WebMethod]
        public static String AjaxSetDataCheckOrder(String OrderID, String Qty, String JigCode, String RevInStock, String Type, String ApproveBy, String Subbarcode)
        {
            Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
            var data = CheckOrder.MgrApproveOrderJig(OrderID, ApproveBy);
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            DataTable dtOrder = NewOrder.DetailOrder(OrderID);
            sendEmail(dtOrder.Rows[0]["ORDER_ID"].ToString(),
                dtOrder.Rows[0]["QTY"].ToString(), dtOrder.Rows[0]["JIG_CODE"].ToString(),
                dtOrder.Rows[0]["JIG_NAME"].ToString(), dtOrder.Rows[0]["FIRST_NAME"].ToString());
            return data;
        }

        private static string sendEmail(string OrderID, string Qty, string JigCode, String JigName, String OrderBy)
        {
            DataTable dt = new DataTable();
            Model.Member.GetMember GetMember = new Model.Member.GetMember();
            dt = GetMember.MemberJapan();
            try
            {
                Mail _MAILBODY = new Mail();
                MailMessage mail = new MailMessage();
                SmtpClient SmtpServer = new SmtpClient(_MAILBODY.Host_POP3_Server);
                //SmtpClient SmtpServer = new SmtpClient("10.129.15.201"); //OnServer
                SmtpServer.DeliveryMethod = SmtpDeliveryMethod.Network;
                String strMail = String.Empty;
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    try
                    {
                        strMail += dt.Rows[i]["EMAIL"].ToString();
                        if (i != dt.Rows.Count - 1)
                        {
                            strMail += ",";
                        }
                    }
                    catch (Exception ex)
                    {

                    }
                }
                mail.From = new MailAddress("IT_PROJECT_PDE@mail.canon");
                mail.To.Add(strMail);
                mail.Subject = "Request Order Jig/Tool";
                mail.Body = _MAILBODY.Head;
                mail.Body += " Order ID :" + OrderID;
                mail.Body += "\n Qty :" + Qty;
                mail.Body += "\n JigCode :" + JigCode + " JigName :" + JigName;
                mail.Body += "\n Order By :" + OrderBy;
                mail.Body += _MAILBODY.Signature;
                SmtpServer.Send(mail);
                return "True";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }


        }


        #region Instrument Toool

        [WebMethod]
        public static String AjaxGetDataWaitCheckOrderInstrument(String Empno, String JigCode)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            dtExportSparePart = NewOrder.WaitMgrCheckOrderInstrument(Empno, JigCode);
            var data = JsonConvert.SerializeObject(dtExportSparePart, Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String MgrApproveOrderInstrument(List<string> listOrderId)
        {
            Model.Order.CheckOrder CheckOrder = new Model.Order.CheckOrder();
            var data = CheckOrder.MgrApproveOrderInstrumentTool(listOrderId);

            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            DataTable dtOrder = NewOrder.DetailOrderSpare(listOrderId[0]);
            sendEmail(dtOrder.Rows[0]["ORDER_ID"].ToString(),
                dtOrder.Rows[0]["QTY"].ToString(), dtOrder.Rows[0]["JIGCODE"].ToString(),
                dtOrder.Rows[0]["JIGNAME"].ToString(), dtOrder.Rows[0]["FIRST_NAME"].ToString());

            return data;
        }
        #endregion


        #region part request 
        private static string sendEmailPartRequest(String IssueNumber)
        {
            DataTable dt = new DataTable();
            Model.Member.GetMember GetMember = new Model.Member.GetMember();
            dt = GetMember.MemberGM();
            try
            {
                Mail _MAILBODY = new Mail();
                MailMessage mail = new MailMessage();
                SmtpClient SmtpServer = new SmtpClient(_MAILBODY.Host_POP3_Server);
                //SmtpClient SmtpServer = new SmtpClient("10.129.15.201"); //OnServer
                SmtpServer.DeliveryMethod = SmtpDeliveryMethod.Network;
                String strMail = String.Empty;
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    try
                    {
                        strMail += dt.Rows[i]["EMAIL"].ToString();
                        if (i != dt.Rows.Count - 1)
                        {
                            strMail += ",";
                        }
                    }
                    catch (Exception ex)
                    {

                    }
                }
                mail.From = new MailAddress("IT_PROJECT_PDE@mail.canon");
                mail.To.Add(strMail);
                mail.Subject = "[Jig ID Control ] Please approve the parts request. ";
                mail.Body = _MAILBODY.Head;
                mail.Body += "\r\nPlease approve the parts request.";
                mail.Body += "\r\nIssue number :" + IssueNumber;
                Uri url = HttpContext.Current.Request.Url;
                string _url = url.Authority;
                mail.Body += "\r\nLink : " + "http://" + _url;
                mail.Body += _MAILBODY.Signature;
                SmtpServer.Send(mail);
                return "true";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }


        }
        [WebMethod]
        public static String AjaxGetWaitCheckCoverDataPartRequest(String _Status, String CheckBy)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            var data = JsonConvert.SerializeObject(PartRequest.GetWaitCheckCoverPartRequest(_Status, CheckBy), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataPartRequestCover(String IssueNumber)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            var data = JsonConvert.SerializeObject(PartRequest.GetCoverPartRequest(IssueNumber), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataListPartRequest(String IssueNumber)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            var data = JsonConvert.SerializeObject(PartRequest.GetRequestPartList(IssueNumber), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxApprvedPartRequestCover(Model.Order.PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            var data = PartRequest.Approved1PartRequest(PropertyCoverPartRequest);
            sendEmailPartRequest(PropertyCoverPartRequest.ISSUE_NUMBER);
            return data;
        }

        [WebMethod]
        public static String AjaxRejectedPartRequestCover(Model.Order.PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            DataTable dt = PartRequest.GetCoverPartRequest(PropertyCoverPartRequest.ISSUE_NUMBER);
            String[] Mounth = dt.Rows[0]["NEED_DATE"].ToString().Split('-');
            ConvertAmount ConvertAmount = new ConvertAmount();
            if (dt.Rows[0]["SUBLEDGER"].ToString() == "001000")
            {
                //SetOrder.DeleteBudgetActual(dt.Rows[0]["BUDGET"].ToString(), dt.Rows[0]["MODEL"].ToString(), Mounth[1], ConvertAmount.ConAmount(dt.Rows[0]["CURRENCY"].ToString(), Convert.ToDouble(dt.Rows[0]["AMOUNT"].ToString())).ToString());
            }
            else
            {
                SetOrder.DeleteBudgetActualEP(dt.Rows[0]["SUBLEDGER"].ToString(), dt.Rows[0]["PAY_WC"].ToString(), Mounth[1], ConvertAmount.ConAmount("THB", Convert.ToDouble(dt.Rows[0]["AMOUNT"].ToString()) / 1000).ToString(), Mounth[0]);

            }


            var data = PartRequest.RejectByApprove1(PropertyCoverPartRequest);
            return data;
        }

        #endregion

        protected void btnExportSpare_Click(object sender, EventArgs e)
        {
            GridViewNew.DataSource = dtExport;
            GridViewNew.DataBind();
            Excel.Export("DataOrder.xls", GridViewNew);
        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            GridViewSparePart.DataSource = dtExportSparePart;
            GridViewSparePart.DataBind();
            Excel.Export("DataOrder.xls", GridViewSparePart);
        }
    }
}