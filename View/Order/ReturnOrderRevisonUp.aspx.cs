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
    public partial class ReturnOrderRevisonUp : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetDataReturnOrderRevisionUp(String JigCode, String RequestBy)
        {
            Model.Order.GetReturnOrder GetReturnOrder = new Model.Order.GetReturnOrder();
            var data = JsonConvert.SerializeObject(GetReturnOrder.RevisionUpOrderReturn(JigCode, RequestBy), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxEditOrderRevisionUp(Entitry.NewOrder NewOrder, List<Entitry.Modify> Modify)
        {
            Model.Order.SetOrder SetOrder = new Model.Order.SetOrder();
            String Year = DateTime.Now.ToString("yyyy");
            var data = SetOrder.EditOrderJig(NewOrder);
            if (data == "true")
            {
                SetOrder.SetModifyJjig(Modify);
            }
            return data;
        }
    }
}