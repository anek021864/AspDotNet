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
    public partial class MasterControlSending : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataModel(String Column, String Keyword)
        {
            Model.Master.Sending.Sendinig Sendinig = new Model.Master.Sending.Sendinig();
            var data = JsonConvert.SerializeObject(Sendinig.GetDataModelForSending(Column, Keyword), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataModelNew(String Column, String Keyword)
        {
            Model.Master.Sending.Sendinig Sendinig = new Model.Master.Sending.Sendinig();
            var data = JsonConvert.SerializeObject(Sendinig.GetDataModelForSendingNew(Column, Keyword), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataSending(String Model)
        {
            Model.Master.Sending.Sendinig Sendinig = new Model.Master.Sending.Sendinig();
            var data = JsonConvert.SerializeObject(Sendinig.GetDataSendingFormat(Model), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxSetDataFormatSending(Entitry.Master.SendingFormat SendingFormat)
        {
            Model.Master.Sending.Sendinig Sendinig = new Model.Master.Sending.Sendinig();
            var data = Sendinig.InsertFormatSending(SendingFormat);
            return data;
        }
        [WebMethod]
        public static String AjaxUpdateDataFormatSending(Entitry.Master.SendingFormat SendingFormat)
        {
            Model.Master.Sending.Sendinig Sendinig = new Model.Master.Sending.Sendinig();
            var data = Sendinig.UpdateFormatSending(SendingFormat);
            return data;
        }
    }
}