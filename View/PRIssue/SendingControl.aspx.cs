using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.PRIssue
{
    public partial class SendingControl : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetDataSendingNumber()
        {

            Model.IssuePR.DocSending DocSending = new Model.IssuePR.DocSending();
            var data = JsonConvert.SerializeObject(DocSending.selectSendingNumber(), Formatting.Indented);
            return data;
        }
    }
}