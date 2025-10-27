using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Display
{
    public partial class DataRegister : System.Web.UI.Page
    {


      
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        [WebMethod]
        public static String AjaxGetDataRegisterSuccess(String Column,String Keyword)
        { 
            Model.Register.GetRegister GetRegister = new Model.Register.GetRegister();
            var data = JsonConvert.SerializeObject(GetRegister.SearchRegister(Column,Keyword), Formatting.Indented);
            return data;
            
        }


       

        
    }
}