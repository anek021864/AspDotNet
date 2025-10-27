using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Scrap
{
    public partial class J3CheckScrap : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }


        [WebMethod]
        public static String AjaxGetDataWaitCheckScrap(String Column, String Keyword, String WC, String Dept)
        {
            Model.Scrap.ScarpJig ScarpJig = new Model.Scrap.ScarpJig();
            var data = JsonConvert.SerializeObject(ScarpJig.WaitCheckScrap(Column,Keyword,WC,Dept), Formatting.Indented);
            return data;
        }
      
        [WebMethod]
        public static String CheckedScrap(List<Entitry.CheckScrap> CheckScrap,String MemberLogin)
        {
            Model.Scrap.SetCheckScrap SetCheckScrap = new Model.Scrap.SetCheckScrap();
            var data = JsonConvert.SerializeObject(SetCheckScrap.CheckScrap(CheckScrap, MemberLogin), Formatting.Indented);
            return data;
        }


        [WebMethod]
        public static String Cancel(List<Entitry.CheckScrap> CheckScrap)
        {
            Model.Scrap.CancelScrap CancelScrap = new Model.Scrap.CancelScrap();
            var data = JsonConvert.SerializeObject(CancelScrap.Cancel(CheckScrap), Formatting.Indented);
            return data;
        }


    }
}