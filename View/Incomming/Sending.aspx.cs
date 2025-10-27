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
    public partial class Sending : System.Web.UI.Page
    {
        public static DataTable dtExport;
        protected void Page_Load(object sender, EventArgs e)
        {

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
        public static String AjaxGetMemberReceive(String WC)
        {
            Model.Member.GetMember GetMember = new Model.Member.GetMember();
            var data = JsonConvert.SerializeObject(GetMember.MemberReceiveJig(WC), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataStock(String Column, String Keyword)
        {
            Model.Stock.Sending Sending = new Model.Stock.Sending();
            dtExport = new DataTable();
            dtExport = Sending.GetSending(Column, Keyword);
            var data = JsonConvert.SerializeObject(dtExport, Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static Boolean AjaxSetSending(List<Entitry.Sending> Sending)
        {
            Model.Stock.Sending _Sending = new Model.Stock.Sending();
            return _Sending.SetSending(Sending);
        }

        protected void lbtnExport_Click(object sender, EventArgs e)
        {
            GridView1.DataSource = dtExport;
            GridView1.DataBind();

            Excel.Export("DataReceive.xls", GridView1);
        }
    }
}