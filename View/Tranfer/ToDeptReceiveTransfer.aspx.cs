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
    public partial class ToDeptReceiveTransfer : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataToDeptReceiveTransfer()
        {
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
            var data = JsonConvert.SerializeObject(Transfer.GetDataToDeptReceiveTransfer(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxToDeptReceiveTransfer(Entitry.Tranfer Tranfer)
        {
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
            var data = Transfer.ToDeptReceiveTransfer(Tranfer);
            return data;
        }
        [WebMethod]
        public static String AjaxToDeptCancelReceiveTransfer(Entitry.Tranfer Tranfer)
        {
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
            var data = Transfer.ToDeptCancelReceiveTransfer(Tranfer);
            return data;
        }
    }
}