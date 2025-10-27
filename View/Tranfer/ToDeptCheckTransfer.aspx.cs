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
    public partial class ToDeptCheckTransfer : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataToDeptCheckTransfer()
        {
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
            var data = JsonConvert.SerializeObject(Transfer.GetDataToDeptCheckTransfer(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxToDeptCheckTransfer(Entitry.Tranfer Tranfer)
        {
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
            var data = Transfer.ToDeptCheckTransfer(Tranfer);
            return data;
        }
        [WebMethod]
        public static String AjaxToDeptCancelCheckTransfer(Entitry.Tranfer Tranfer)
        {
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
            var data = Transfer.ToDeptCancelCheckTransfer(Tranfer);
            return data;
        }

    }
}