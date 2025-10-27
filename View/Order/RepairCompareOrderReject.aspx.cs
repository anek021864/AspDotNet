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
    public partial class RepairCompareOrderReject : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataReturnOrder(String JigCode, String RequestBy)
        {
            Model.Order.GetReturnOrder GetReturnOrder = new Model.Order.GetReturnOrder();
            var data = JsonConvert.SerializeObject(GetReturnOrder.RepairCompareOrderReturn(JigCode, RequestBy), Formatting.Indented);
            return data;
        }
    }
}