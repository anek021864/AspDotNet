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
    public partial class WaitPR : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
          


        }

        [WebMethod]
        public static String AjaxGetDataWaitIssuePR()
        {
            Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
            var data = JsonConvert.SerializeObject(GetWaitPR.WaitIssueAll("0", ""), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataWaitIssuePRSpare()
        {
            Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
            var data = JsonConvert.SerializeObject(GetWaitPR.WaitIssuePRSpare("0", ""), Formatting.Indented);
            return data;
        }
    }
}