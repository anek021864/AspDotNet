using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Design
{
    public partial class DataCPQ : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataCPQ()
        {
            Model.Register.GetDataCPQ GetDataCPQ = new Model.Register.GetDataCPQ();
            var data = JsonConvert.SerializeObject(GetDataCPQ.CPQ(), Formatting.Indented);
            return data;
        }
    }
}