using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.MasterData
{
    public partial class MasterSupplier : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataSuppiler(String Column, String Keyword)
        {
            Model.Master.Supplier.Suppiler Suppiler = new Model.Master.Supplier.Suppiler();
            var data = JsonConvert.SerializeObject(Suppiler.selectSupplier(Column, Keyword), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxUpdateSuppiler(Entitry.Master.Supplier Suppiler)
        {
            Model.Master.Supplier.Suppiler _Suppiler = new Model.Master.Supplier.Suppiler();
            var data = _Suppiler.UpdateSupplier(Suppiler);
            return data;
        }

        [WebMethod]
        public static String AjaxInsertSuppiler(Entitry.Master.Supplier Suppiler)
        {
            Model.Master.Supplier.Suppiler _Suppiler = new Model.Master.Supplier.Suppiler();
            var data = _Suppiler.InsertSupplier(Suppiler);
            return data;
        }

        [WebMethod]
        public static String AjaxDeleteSuppiler(String SUP_ID)
        {
            Model.Master.Supplier.Suppiler _Suppiler = new Model.Master.Supplier.Suppiler();
            var data = _Suppiler.DeleteSupplier(SUP_ID);
            return data;
        }
    }
}