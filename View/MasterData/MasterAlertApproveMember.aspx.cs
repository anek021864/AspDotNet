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
    public partial class MasterAlertApproveMember : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataMemberWaitApprove(String Column, String Keyword)
        {
            Model.Master.Member.GetMember GetMember = new Model.Master.Member.GetMember();
            var data = JsonConvert.SerializeObject(GetMember.MemberWaitApprove(Column, Keyword), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String ApproveUser(Entitry.Master.Member Member)
        {
            Model.Master.Member.GetMember GetMember = new Model.Master.Member.GetMember();
            var data = GetMember.ApproveUserAccess(Member);
            return data;
        }

        [WebMethod]
        public static String CancelUser(Entitry.Master.Member Member)
        {
            Model.Master.Member.GetMember GetMember = new Model.Master.Member.GetMember();
            var data = GetMember.CancelUserAccess(Member);
            return data;
        }
    }
}