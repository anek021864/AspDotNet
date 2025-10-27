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
    public partial class MasterPhase : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataPhase()
        {
            Model.Master.PhaseOrder.PhaseOrder PhaseOrder = new Model.Master.PhaseOrder.PhaseOrder();
            var data = JsonConvert.SerializeObject(PhaseOrder.GetPhase(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxSetDataPhase(String PHASE_ID, String PHASE_NAME)
        {
            Model.Master.PhaseOrder.PhaseOrder PhaseOrder = new Model.Master.PhaseOrder.PhaseOrder();
            var data = PhaseOrder.SetPhase(PHASE_ID, PHASE_NAME);
            return data;
        }


        [WebMethod]
        public static String AjaxUpdateDataPhase(String PHASE_ID, String PHASE_NAME)
        {
            Model.Master.PhaseOrder.PhaseOrder PhaseOrder = new Model.Master.PhaseOrder.PhaseOrder();
            var data = PhaseOrder.UpdatePhase(PHASE_ID, PHASE_NAME);
            return data;
        }

        [WebMethod]
        public static String AjaxDeleteDataPhase(String PHASE_ID)
        {
            Model.Master.PhaseOrder.PhaseOrder PhaseOrder = new Model.Master.PhaseOrder.PhaseOrder();
            var data = PhaseOrder.DeletePhase(PHASE_ID);
            return data;
        }
    }
}