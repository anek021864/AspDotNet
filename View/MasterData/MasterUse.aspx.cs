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
    public partial class MasterUse : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataUse()
        {
            Model.Master.Use.MasterUse MasterUse = new Model.Master.Use.MasterUse();
            var data = JsonConvert.SerializeObject(MasterUse.GetUse(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxSetDataUse(String UseWC, String UseName)
        {
            Model.Master.Use.MasterUse MasterUse = new Model.Master.Use.MasterUse();
            var data = MasterUse.SetUse(UseWC, UseName);
            return data;
        }


        [WebMethod]
        public static String AjaxUpdateDataUse(String UseWC, String UseName)
        {
            Model.Master.Use.MasterUse MasterUse = new Model.Master.Use.MasterUse();
            var data = MasterUse.UpdateUse(UseWC, UseName);
            return data;
        }

        [WebMethod]
        public static String AjaxDeleteDataUse(String UseWC)
        {
            Model.Master.Use.MasterUse MasterUse = new Model.Master.Use.MasterUse();
            var data = MasterUse.DeleteUse(UseWC);
            return data;
        }
    }
}