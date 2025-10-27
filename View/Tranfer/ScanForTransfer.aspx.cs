using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Tranfer
{
    public partial class ScanForTransfer : System.Web.UI.Page
    {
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
        public static String AjaxGetDataStcok(String StockID)
        {
            var data = string.Empty;
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer();
            DataTable dt = new DataTable();
            dt = Transfer.GetDataHistoryTransfer(StockID);
            if (dt.Rows.Count > 0)
            {
                if (dt.Rows[0]["STATUS_TRANSFER"].ToString() == "6" || dt.Rows[0]["STATUS_TRANSFER"].ToString() == "7")
                {
                    data = JsonConvert.SerializeObject(Transfer.GetDataStock(StockID), Formatting.Indented);
                }
                else
                {
                    data = "OnProcess";
                }
            }
            else
            {
                data = JsonConvert.SerializeObject(Transfer.GetDataStock(StockID), Formatting.Indented);
            }
            return data;
        }

        [WebMethod]
        public static string AjaxSetRequestTransfer(List<Entitry.Tranfer> Tranfer)
        {
            Model.Tranfer.Transfer Transfer = new Model.Tranfer.Transfer(); 
            return Transfer.RequestTransfer(Tranfer);
        }
    }
}