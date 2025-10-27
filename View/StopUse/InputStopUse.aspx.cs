using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.StopUse
{
    public partial class InputStopUse : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataStcok(String StockID)
        {
            Model.Scrap.ScarpJig ScarpJig = new Model.Scrap.ScarpJig();
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            DataTable dt = new DataTable();
            dt = StopRestart.GetLabelIDForStopUse(StockID);
            var data = string.Empty;
            if (dt.Rows.Count > 0)
            {
                if (dt.Rows[0]["STATUS_USING"].ToString() == "9" || dt.Rows[0]["STATUS_USING"].ToString() == "10")
                {
                    data = JsonConvert.SerializeObject(ScarpJig.Scrap(StockID), Formatting.Indented);
                }
                else
                {
                    data = "On process Stop Use";
                }
            }
            else
            {
                data = JsonConvert.SerializeObject(ScarpJig.Scrap(StockID), Formatting.Indented);
            }

          //  var data = JsonConvert.SerializeObject(ScarpJig.Scrap(StockID), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static string AjaxSetStopUse(List<Entitry.StopUse> StopUse)
        {
            Model.Using.StopRestart StopRestart = new Model.Using.StopRestart();
            return  StopRestart.RequestStopUse(StopUse);
        }
    }
}