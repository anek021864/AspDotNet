using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.CreateBarcode
{
    public partial class OueuePrintBarcode : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetdataQueue()
        {
            Model.Barcode.QueuePrintBarcode QueuePrintBarcode = new Model.Barcode.QueuePrintBarcode();
            var data = JsonConvert.SerializeObject(QueuePrintBarcode.GetDataQueue(), Formatting.Indented);
            return data;
        }
    }
}