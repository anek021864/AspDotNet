 using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Sumary
{
    public partial class ReportViewer : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetWeek()
        {
            Model.Report.GetReport GetReport = new Model.Report.GetReport();
            var data = JsonConvert.SerializeObject(GetReport.getWeek(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetToday()
        {

            Model.Report.GetReport GetReport = new Model.Report.GetReport();
            var data = JsonConvert.SerializeObject(GetReport.getToday(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetMount()
        {
            Model.Report.GetReport GetReport = new Model.Report.GetReport();
            var data = JsonConvert.SerializeObject(GetReport.getMount(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetMountOrder()
        {
            Model.Report.GetReport GetReport = new Model.Report.GetReport();
            var data = JsonConvert.SerializeObject(GetReport.getMountOrder(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetWeekOrder()
        {
            Model.Report.GetReport GetReport = new Model.Report.GetReport();
            var data = JsonConvert.SerializeObject(GetReport.getWeekOrder(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetTodayOrder()
        {
            Model.Report.GetReport GetReport = new Model.Report.GetReport();
            var data = JsonConvert.SerializeObject(GetReport.getTodayOrder(), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetMountReceive()
        {
            Model.Report.GetReport GetReport = new Model.Report.GetReport();
            var data = JsonConvert.SerializeObject(GetReport.getMountRecive(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetWeekReceive()
        {
            Model.Report.GetReport GetReport = new Model.Report.GetReport();
            var data = JsonConvert.SerializeObject(GetReport.getWeekRecive(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetTodayReceive()
        {
            Model.Report.GetReport GetReport = new Model.Report.GetReport();
            var data = JsonConvert.SerializeObject(GetReport.getTodayRecive(), Formatting.Indented);
            return data;
        }
    }
}