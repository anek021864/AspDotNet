using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Order
{
    public partial class PartRequestReject : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetRejectCoverDataPartRequest( String PrepareBy)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            var data = JsonConvert.SerializeObject(PartRequest.GetRejectCheckCoverPartRequest(PrepareBy), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static string AjaxUpdateRequestPart(List<Model.Order.PropertyPartRequest> ListPropertyPartRequest, Model.Order.PropertyCoverPartRequest PropertyCoverPartRequest)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            return PartRequest.UpdatePartRequestCover(ListPropertyPartRequest, PropertyCoverPartRequest);
            //return "";

        }


        [WebMethod]
        public static string AjaxUpdatePartListRequest(Model.Order.PropertyPartRequest PartListRequset, Model.Order.PropertyCoverPartRequest PartRequestCover)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            return PartRequest.UpdatePartListRequest(PartListRequset, PartRequestCover);
           
            
            //return "";

        }

        [WebMethod]
        public static string AjaxDeleteRequestPart(Model.Order.PropertyPartRequest PropertyPartRequest)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            return PartRequest.DeletePartRequest(PropertyPartRequest);
            //return "";

        }

        [WebMethod]
        public static string AjaxDeleteCoverRequestPart(String IssueNumber)
        {
            Model.Order.PartRequest PartRequest = new Model.Order.PartRequest();
            return PartRequest.DeleteCoverPartRequest(IssueNumber);
            //return "";

        }
    }
}