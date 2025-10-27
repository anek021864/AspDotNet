using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Tranfer
{
    public partial class OverAllTransfer : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetDataOverAllTransfer()
        {
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
            var data = JsonConvert.SerializeObject(Transfer.GetDataOverAllTransfer(), Formatting.Indented);
            return data;
        }
    }
}