using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Tranfer
{
    public partial class Tranfer : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        //[WebMethod]
        //public static String setTranferJig(List<Entitry.Tranfer> Tranfer)
        //{
        //    Model.Tranfer.Tranfer_ _Tranfer = new Model.Tranfer.Tranfer_();
        //    var data = _Tranfer.TranferJig(Tranfer);
        //    return data;
        //}
        //[WebMethod]
        //public static String AjaxGetWC()
        //{
        //    Model.Register.GetWorkCenter GetWC = new Model.Register.GetWorkCenter();
        //    var data = JsonConvert.SerializeObject(GetWC.Workcenter(), Formatting.Indented);
        //    return data;
        //}
        //[WebMethod]
        //public static String AjaxGetDepartment(String Department)
        //{
        //    Model.Register.GetDepartment GetDepartment = new Model.Register.GetDepartment();
        //    var data = JsonConvert.SerializeObject(GetDepartment.Department(Department), Formatting.Indented);
        //    return data;
        //}
        //[WebMethod]
        //public static String AjaxGetDataStock(String Column, String Keyword)
        //{
        //    Model.Stock.MoveLocation MoveLocation = new Model.Stock.MoveLocation();
        //    var data = JsonConvert.SerializeObject(MoveLocation.Stock(Column, Keyword), Formatting.Indented);
        //    return data;
        //}
    }
}