using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.PRIssue
{
    public partial class CRNSAttachJig : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String GetDataWaitAttachCRNSJig()
        {
            Model.IssuePR.CRNS CRNS = new Model.IssuePR.CRNS();
            var data = JsonConvert.SerializeObject(CRNS.GetDataWaitAttachCRNSJig(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String GetDataWaitAttachCRNSSparePart()
        {
            Model.IssuePR.CRNS CRNS = new Model.IssuePR.CRNS();
            var data = JsonConvert.SerializeObject(CRNS.GetDataWaitAttachCRNSSparePart(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetSendToCheck(String Department)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.GetJ4Member(Department), Formatting.Indented);
            return data;
        }


        [WebMethod]
        public static String AttachFileCRNS(Entitry.NewOrder NewOrder)
        {
            try
            {
                String pathPdf = HttpContext.Current.Server.MapPath("~/content/");
                Model.IssuePR.CRNS CRNS = new Model.IssuePR.CRNS();
                var fileName = NewOrder.ORDER_ID;
                fileName = "CRNS_" + fileName + ".pdf";
                String[] arrBase64_2 = NewOrder.CRNS_FILE.Split(',');
                File.WriteAllBytes(pathPdf + "FileCRNS" + "/" + fileName, Convert.FromBase64String(arrBase64_2[1]));
                NewOrder.CRNS_FILE = fileName;
                NewOrder.CRNS_ISSUE_DATE = DateTime.Now.ToString("d/m/yyyy");
                var ret = CRNS.AttachCRNSJig(NewOrder);
                return ret;
            }
            catch (Exception ex) 
            {
                return ex.Message.ToString();
            }
        }
        [WebMethod]
        public static String AttachFileCRNSNewInstrument(Entitry.OrderSparePart OrderSparePart)
        {
            try
            {
                String pathPdf = HttpContext.Current.Server.MapPath("~/content/");
                Model.IssuePR.CRNS CRNS = new Model.IssuePR.CRNS();
                var fileName = OrderSparePart.ORDER_ID;
                fileName = "CRNS_" + fileName + ".pdf";
                String[] arrBase64_2 = OrderSparePart.CRNS_FILE.Split(',');
                File.WriteAllBytes(pathPdf + "FileCRNS" + "/" + fileName, Convert.FromBase64String(arrBase64_2[1]));
                OrderSparePart.CRNS_FILE = fileName;
                OrderSparePart.CRNS_ISSUE_DATE = DateTime.Now.ToString("d/m/yyyy");
                var ret = CRNS.AttachCRNSSparePart(OrderSparePart);
                return ret;
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }
        }

    }
}