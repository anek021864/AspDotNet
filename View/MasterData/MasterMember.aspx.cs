using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.MasterData
{
    public partial class MasterMember : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                UploadFile(sender, e);
            }
        }

        
        protected void UploadFile(object sender, EventArgs e)
        {
            HttpContext postedContext = HttpContext.Current;
            HttpFileCollection fileCollection = postedContext.Request.Files;
            for (int i = 0; i < fileCollection.Count; i++)
            {
                HttpPostedFile upload = fileCollection[i];
                string filename = Server.MapPath("~/content/FilePicture/test11111.jpg");
                upload.SaveAs(filename);
            }
        }


        

        [WebMethod]
        public static String AjaxUpdateDataMember(Entitry.Master.Member Member)
        {
            Model.Member.SetMember SetMember = new Model.Member.SetMember();
            var data = SetMember.UpdateMember(Member);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataMember(String Column, String Keyword)
        {
            Model.Master.Member.GetMember GetMember = new Model.Master.Member.GetMember();
            var data = JsonConvert.SerializeObject(GetMember.Member(Column, Keyword), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetWC()
        {
            Model.Register.GetWorkCenter GetWC = new Model.Register.GetWorkCenter();
            var data = JsonConvert.SerializeObject(GetWC.Workcenter(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDepartment(String Department)
        {
            Model.Register.GetDepartment GetDepartment = new Model.Register.GetDepartment();
            var data = JsonConvert.SerializeObject(GetDepartment.Department(Department), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetBrand(String BrandID)
        {
            Model.Member.GetBrand GetBrand = new Model.Member.GetBrand();
            var data = JsonConvert.SerializeObject(GetBrand.Position(BrandID), Formatting.Indented);
            return data;
        }

       
    }
}