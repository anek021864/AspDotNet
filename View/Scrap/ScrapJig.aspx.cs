using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Scrap
{
    public partial class ScrapJig : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataScrap(String StockID)
        {
            Model.Scrap.ScarpJig ScarpJig = new Model.Scrap.ScarpJig();
            var data = JsonConvert.SerializeObject(ScarpJig.Scrap(StockID), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String ScrapStep1(List<Entitry.Scrap> Scrap)
        {
            Model.Scrap.ScarpJig ScarpJig = new Model.Scrap.ScarpJig();
            var data = JsonConvert.SerializeObject(ScarpJig.ScrapStep1(Scrap), Formatting.Indented);
            return data;
        }
    }
}