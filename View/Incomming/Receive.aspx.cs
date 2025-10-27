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

namespace JIGCTRLONLINE_PHASE2_NEW.View.Incomming
{
    public partial class Receive : System.Web.UI.Page
    {
        public static DataTable dtExport;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataStock(String Column, String Keyword)
        {
            Model.Stock.Receive Receive = new Model.Stock.Receive();
            dtExport = new DataTable();
            dtExport = Receive.GetReceiveJigTool(Column, Keyword);
            var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static Boolean AjaxSetReceive(List<Entitry.Receive> Receive)
        {
            Model.Stock.Receive _Receive = new Model.Stock.Receive();
            return _Receive.ReceiveJig(Receive);
        }

        protected void lbtnExport_Click(object sender, EventArgs e)
        {
            GridView1.DataSource = dtExport;
            GridView1.DataBind();

            Excel.Export("DataReceive.xls", GridView1);
        }
    }
}