using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.PRIssue
{
    public partial class CRNSFinalCheck : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String GetDataWaiFinalCheckCRNSJig(String CheckBy)
        {
            Model.IssuePR.CRNS CRNS = new Model.IssuePR.CRNS();
            var data = JsonConvert.SerializeObject(CRNS.GetDataWaitFinalCheckCRNSJig(CheckBy), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String GetDataWaiFinalCheckCRNSNewInstrument(String CheckBy)
        {
            Model.IssuePR.CRNS CRNS = new Model.IssuePR.CRNS();
            var data = JsonConvert.SerializeObject(CRNS.GetDataWaitFinalCheckCRNSSparePart(CheckBy), Formatting.Indented);
            return data;
        }


        [WebMethod]
        public static String FinalCheckCRNSJig(Entitry.NewOrder NewOrder)
        {
            try
            {
                Model.IssuePR.CRNS CRNS = new Model.IssuePR.CRNS(); 
                var ret = CRNS.FinalCheckCRNSJig(NewOrder);
                return ret;
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }
        }
        [WebMethod]
        public static String FinalCheckCRNSNewInstrument(Entitry.OrderSparePart OrderSparePart)
        {
            try
            {
                Model.IssuePR.CRNS CRNS = new Model.IssuePR.CRNS();
                var ret = CRNS.FinalCheckCRNSNewInstrument(OrderSparePart);
                return ret;
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }
        }
    }
}