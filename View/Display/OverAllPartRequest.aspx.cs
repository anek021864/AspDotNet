using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Display
{
    public partial class OverAllPartRequest : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetAllCoverDataPartRequest()
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            var data = JsonConvert.SerializeObject(PartRequest.GetAllCoverPartRequestNew(), Formatting.Indented);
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
    }
}