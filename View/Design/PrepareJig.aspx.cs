using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Design
{
    public partial class PrepareJig : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
       

        [WebMethod]
        public static String AjaxGetDataJiglist(String Table,String JigCode)
        {
            Model.RegisterJigList.GetJiglist GetJiglist = new Model.RegisterJigList.GetJiglist();
            var data = JsonConvert.SerializeObject(GetJiglist.Jiglist(JigCode,Table), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataRegisterSuccess(String JigCode)
        {
            Model.Register.GetRegister GetRegister = new Model.Register.GetRegister();
            var data = JsonConvert.SerializeObject(GetRegister.Register(JigCode), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDesigner(String Department)
        {
            Model.Register.GetDesigner GetDesigner = new Model.Register.GetDesigner();
            var data = JsonConvert.SerializeObject(GetDesigner.Designer(Department), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetCheckRegister(String Department)
        {
            Model.Register.GetCheckRegister GetCheckRegister = new Model.Register.GetCheckRegister();
            var data = JsonConvert.SerializeObject(GetCheckRegister.CheckRegister(Department), Formatting.Indented);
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
        //[WebMethod]
        //public static string AjaxSetRegister(List <Entitry.RegisterJig> RegisterJig)
        //{
        //    Model.Register.SetRegister SetRegister = new Model.Register.SetRegister();
        //    return SetRegister.Register(RegisterJig,"");
        //}
        [WebMethod]
        public static String AjaxUpdateRegister(Entitry.RegisterJig RegisterJig)
        {
            Model.Register.UpdateRegister UpdateRegister = new Model.Register.UpdateRegister();
            //return UpdateRegister.Register(RegisterJig,"");

            return "";
        }
    }
}