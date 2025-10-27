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
    public partial class FromDeptCheckTransfer : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetDetailTransfer(String stockID, String times)
        {
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
            var data = JsonConvert.SerializeObject(Transfer.GetDetailTransfer(stockID, times), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataFromDeptCheckTransfer()
        {
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
            var data = JsonConvert.SerializeObject(Transfer.GetDataFromDeptCheckTransfer(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxFromDeptCheckTransfer(Entitry.Tranfer Tranfer)
        {
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
            var data = Transfer.FromDeptCheckTransfer(Tranfer);
            return data;
        }
        [WebMethod]
        public static String AjaxFromDeptCancelCheckTransfer(Entitry.Tranfer Tranfer)
        {
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
            var data = Transfer.FromDeptCancelCheckTransfer(Tranfer);
            return data;
        }

    }
}