using JIGCTRLONLINE_PHASE2_NEW.Model.ExcelExport;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Location
{
    public partial class UserReceiveJig : System.Web.UI.Page
    {
        public static DataTable dtExport;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        

        [WebMethod]
        public static String AjaxGetDataStock(String Column, String Keyword)
        {
            Model.Stock.UserReceive UserReceive = new Model.Stock.UserReceive();
            dtExport = new DataTable();
            dtExport = UserReceive.Stock(Column, Keyword);
            var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static Boolean AjaxSetUserReceive(List<Entitry.UserReceive> UserReceive)
        {
            Model.Stock.UserReceive _UserReceive = new Model.Stock.UserReceive(); 
            return _UserReceive.SetUserReceive(UserReceive);
        }

        protected void lbtnExport_Click(object sender, EventArgs e)
        {
            GridView1.DataSource = dtExport;
            GridView1.DataBind();
            Excel.Export("DataReceive.xls", GridView1);
        }
    }
}