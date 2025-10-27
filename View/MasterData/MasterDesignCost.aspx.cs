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
    public partial class MasterDesignCost : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataDesignCost()
        {
            Model.Master.DesignCost.DesignCost DesignCost = new Model.Master.DesignCost.DesignCost();
            var data = JsonConvert.SerializeObject(DesignCost.GetDesignCost(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxUpdateDataDesignCost(String DesignCostID, String DesignCostName)
        {
            Model.Master.DesignCost.DesignCost DesignCost = new Model.Master.DesignCost.DesignCost();
            var data = DesignCost.UpdateDesignCost(DesignCostID, DesignCostName);
            return data;
        }
    }
}