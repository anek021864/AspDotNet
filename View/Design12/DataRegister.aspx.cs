using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Design
{
    public partial class DataRegister : System.Web.UI.Page
    {

       static DataTable dtCoyp = new DataTable();
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataRegisterSuccess(String Column, String Keyword)
        {
            Model.Register.GetRegister GetRegister = new Model.Register.GetRegister();

            dtCoyp = GetRegister.SearchRegister(Column, Keyword);
            var data = JsonConvert.SerializeObject(dtCoyp, Formatting.Indented);
            return data;

        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            GridView1.DataSource = dtCoyp;
            GridView1.DataBind();

            Model.ExcelExport.Excel.Export("DataRegister.xls", GridView1);
        }
    }
}