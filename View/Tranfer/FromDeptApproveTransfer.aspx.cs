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
    public partial class FromDeptApproveTransfer : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetDataFromDeptApproveTransfer()
        {
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
            var data = JsonConvert.SerializeObject(Transfer.GetDataFromDeptApproveTransfer(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxFromDeptApproveTransfer(Entitry.Tranfer Tranfer)
        {
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
            var data = Transfer.FromDeptApproveTransfer(Tranfer);
            return data;
        }
        [WebMethod]
        public static String AjaxFromDeptCancelApproveTransfer(Entitry.Tranfer Tranfer)
        {
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
            var data = Transfer.FromDeptCancelApproveTransfer(Tranfer);
            return data;
        }
    }
}