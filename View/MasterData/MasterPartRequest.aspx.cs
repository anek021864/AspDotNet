using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
 

namespace JIGCTRLONLINE_PHASE2_NEW.View.MasterData
{
    public partial class MasterPartRequest : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetAllCoverDataPartRequest()
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            var data = JsonConvert.SerializeObject(PartRequest.GetAllCoverPartRequest(), Formatting.Indented);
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
        public static String AjaxCancelPartRequest(String IssueNumber)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();

            var data = PartRequest.GetCoverPartRequest(IssueNumber);
            if (data.Rows.Count > 0)
            {
                String[] Mounth = data.Rows[0]["NEED_DATE"].ToString().Split('-');
                View.Order.ConvertAmount ConvertAmount = new View.Order.ConvertAmount();

                bool checkDeleteBG = false;
                if (data.Rows[0]["STATUS"].ToString().ToLower() != "reject")
                {
                    checkDeleteBG = SetOrder.DeleteBudgetActualEP(data.Rows[0]["SUBLEDGER"].ToString(), data.Rows[0]["PAY_WC"].ToString(), Mounth[1], ConvertAmount.ConAmount("THB", Convert.ToDouble(data.Rows[0]["AMOUNT"].ToString()) / 1000).ToString(), Mounth[0]);
                }

                if (checkDeleteBG)
                {
                    PartRequest.DeleteCoverPartRequest(IssueNumber);
                }

                return "success";
            }
            else
            {
                return "Not found the part request.";
            }


            
        }
       
        
    }
}