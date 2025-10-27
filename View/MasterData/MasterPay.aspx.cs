using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.MasterData
{
    public partial class MasterPay : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetDataPay()
        {
            Model.Master.Pay.Pay Pay = new Model.Master.Pay.Pay();
            var data = JsonConvert.SerializeObject(Pay.GetPay(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxSetDataPay(String PayID,String PayName)
        {
            Model.Master.Pay.Pay Pay = new Model.Master.Pay.Pay();
            var data = Pay.SetPay(PayID, PayName);
            return data;
        }


        [WebMethod]
        public static String AjaxUpdateDataPay(String PayID, String PayName)
        {
            Model.Master.Pay.Pay Pay = new Model.Master.Pay.Pay();
            var data = Pay.UpdatePay(PayID, PayName);
            return data;
        }

        [WebMethod]
        public static String AjaxDeleteDataPay(String PayID)
        {
            Model.Master.Pay.Pay Pay = new Model.Master.Pay.Pay();
            var data = Pay.DeletePay(PayID);
            return data;
        }
    }
}