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
    public partial class IssuePartRequest : System.Web.UI.Page
    {
        public static string extraCode;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetProductGroup(String PayWC)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            var data = JsonConvert.SerializeObject(PartRequest.GetProductGroup(PayWC), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetRequestPay()
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            var data = JsonConvert.SerializeObject(PartRequest.GetRequestPay(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetRequestType(String ProductionGroup, string PayWC)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            var data = JsonConvert.SerializeObject(PartRequest.GetRequestType(ProductionGroup, PayWC), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetGetModel()
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            var data = JsonConvert.SerializeObject(PartRequest.GetModel(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetCheckBy(String Department)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.GetJ4Member(Department), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static string AjaxSetRequestPart(List<Model.Order.PropertyPartRequest> ListPropertyPartRequest, Model.Order.PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            string issueNumber = GetLastIssueNumber(PropertyCoverPartRequest);
            PropertyCoverPartRequest.ISSUE_NUMBER = issueNumber;
            PropertyCoverPartRequest.EXTRA = extraCode;
            string ret;
            String[] Mounth = PropertyCoverPartRequest.NEED_DATE.Split('-');
            if (issueNumber == "NG")
            {
                ret =  "Please check extra code !!!";
            }
            else
            {
                ret= PartRequest.SetPartRequest(ListPropertyPartRequest, PropertyCoverPartRequest);
                 
            }
            return ret;
        }


    

        [WebMethod]
        public static String AjaxGetSubledger(Model.Order.PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            var data = PartRequest.GetMasterExtraCode(PropertyCoverPartRequest,"subledger");
            string subledger = string.Empty;
            if (data.Rows.Count > 0)
            {
                if (PropertyCoverPartRequest.TYPE_ID == "2") {

                    if (Convert.ToDouble(PropertyCoverPartRequest.AMOUNT) >= 2000)
                    {
                        subledger = "104010";
                    }
                    else
                    {
                        subledger = "103000";
                    }
                }
                else
                {
                    subledger = data.Rows[0]["SUBLEDGER"].ToString();

                }
            }
            else { 
            
            }
            return subledger;
             
        }


        private  static String GetLastIssueNumber(Model.Order.PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            string extracode = string.Empty;
            string lastIssueNumber = string.Empty;
            var data = PartRequest.GetMasterExtraCode(PropertyCoverPartRequest,"issue");
            if (data.Rows.Count > 0)
            {
                extracode = data.Rows[0]["EXTRA_CODE"].ToString();

                extraCode = extracode;
                DataTable dt = PartRequest.GetMasteLastIssueNumber(extracode);
                if (dt.Rows.Count > 0)
                {
                    string[] arrIssueNumber = dt.Rows[0]["ISSUE_NUMBER"].ToString().Split('-');
                    lastIssueNumber = extracode+"-"+DateTime.Now.ToString("yy")+"-"+ (Convert.ToInt32(arrIssueNumber[2])+1).ToString("D3");
                }
                else 
                {
                    lastIssueNumber = extracode + "-" + DateTime.Now.ToString("yy") + "-" + "001";
                }
            }
            else
            {
                lastIssueNumber = "NG";

            }
            return lastIssueNumber;
        }



       




    }
}