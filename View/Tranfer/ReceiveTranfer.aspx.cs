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
    public partial class ReceiveTranfer : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        // [WebMethod]
        //public static String AjaxGetWaitReceive(String Column, String Keyword, String WC, String Dept)
        //{
        //    Model.Tranfer.Tranfer_ Tranfer = new Model.Tranfer.Tranfer_();
        //    var data = JsonConvert.SerializeObject(Tranfer.WaitReceive(Column, Keyword,WC,Dept), Formatting.Indented);
        //    return data;
        //}
        // [WebMethod]
        // public static String setReceiveTranferJig(List<Entitry.Tranfer> Tranfer)
        // {
        //     Model.Tranfer.Tranfer_ _Tranfer = new Model.Tranfer.Tranfer_();
        //     var data = _Tranfer.ReceieTranferJig(Tranfer);
        //     return data;
        // }
    }
}