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
    public partial class ToDeptApproveTransfer : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetDataToDeptApproveTransfer()
        {
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
            var data = JsonConvert.SerializeObject(Transfer.GetDataToDeptApproveTransfer(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxToDeptApproveTransfer(Entitry.Tranfer Tranfer)
        {
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
            var data = Transfer.ToDeptApproveTransfer(Tranfer);
            return data;
        }
        [WebMethod]
        public static String AjaxToDeptCancelApproveTransfer(Entitry.Tranfer Tranfer)
        {
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
            var data = Transfer.ToDeptCancelApproveTransfer(Tranfer);
            return data;
        }
    }
}