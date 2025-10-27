using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Profile
{
    public partial class SettingProfile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataMember(String Column, String Keyword)
        {
            Model.Master.Member.GetMember GetMember = new Model.Master.Member.GetMember();
            var data = JsonConvert.SerializeObject(GetMember.Member(Column, Keyword), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxUpdateProfileMember(Entitry.Master.Member Member)
        { 
            String pathImage = HttpContext.Current.Server.MapPath("~/images/Member"); 
             String filenameImg=string.Empty;
             try
             {
                 if (Member.DEP != "0")
                 {

                     filenameImg = Member.EMPNO + "." + Member.PICTURE;
                     String[] arrBase64 = Member.DEP.Split(',');
                     File.WriteAllBytes(pathImage + "/" + filenameImg, Convert.FromBase64String(arrBase64[1]));
                 }
                 Model.Member.SetMember SetMember = new Model.Member.SetMember();
                  return SetMember.UpdateProfile(Member);
             }
             catch (Exception ex)
             {
                 return ex.Message.ToString();
             }
            
        }
    }
}