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
    public partial class MasterRequest : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetDataRequest()
        {
            Model.Master.Request.Request Request = new Model.Master.Request.Request();
            var data = JsonConvert.SerializeObject(Request.GetRequest(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxSetDataRequest(String RequestWC, String RequestName)
        {
            Model.Master.Request.Request Request = new Model.Master.Request.Request();
            var data = Request.SetRequest(RequestWC, RequestName);
            return data;
        }


        [WebMethod]
        public static String AjaxUpdateDataRequest(String RequestWC, String RequestName)
        {
            Model.Master.Request.Request Request = new Model.Master.Request.Request();
            var data = Request.UpdateRequest(RequestWC, RequestName);
            return data;
        }

        [WebMethod]
        public static String AjaxDeleteDataRequest(String RequestWC)
        {
            Model.Master.Request.Request Request = new Model.Master.Request.Request();
            var data = Request.DeleteRequest(RequestWC);
            return data;
        }
    }
}