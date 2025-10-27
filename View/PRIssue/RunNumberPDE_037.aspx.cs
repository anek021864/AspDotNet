
using JIGCTRLONLINE_PHASE2_NEW.Model.Master.Order;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.PRIssue
{
    public partial class RunNumberPDE_037 : System.Web.UI.Page
    {
        public static String _Number;
        public static String _ControlNumber;
        public static String _P1;
        public static String _P2;
        public static String _P3;
        public static String _Model;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDatWaitRunNumberPDE037()
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetWaitRunNumberDeisgnSpecSheetPDE037(), Formatting.Indented);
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
        public static String AjaxGetNumberPDE037(String Model)
        {
            Model.Master.Sending.Sendinig Sendinig = new Model.Master.Sending.Sendinig();

            DataTable dtFormat = Sendinig.GetDataSendingFormat(Model);
          
            if (dtFormat.Rows.Count > 0)
            {
                var P1 ="E";
                var P2 = dtFormat.Rows[0]["POSITION2"].ToString();
                var P3 = dtFormat.Rows[0]["POSITION3"].ToString();
                Model.ControlNumber.PDE037 PDE037 = new Model.ControlNumber.PDE037();
                var data = PDE037.GetLastNumber(P1, P2, P3);

                if (data.Rows.Count > 0)
                {
                    String LastNumber = (Convert.ToInt32(data.Rows[0]["RUN_NUMBER"].ToString()) + 1).ToString("D3");
                    var runNumber = P1 + P2 +" "+ P3 +" "+ DateTime.Now.ToString("yy-MM") +"-"+ LastNumber;
                    _P1 = P1;
                    _P2 = P2;
                    _P3 = P3;
                    _Number = LastNumber;
                    _ControlNumber = runNumber;

                }
                else
                {
                    String LastNumber = "001";
                    var runNumber = P1 + P2 + " " + P3 + " " + DateTime.Now.ToString("yy-MM") + "-" + LastNumber;
                    _P1 = P1;
                    _P2 = P2;
                    _P3 = P3;
                    _Number = LastNumber;
                    _ControlNumber = runNumber;
                }


                return _ControlNumber;
            }
            else
            {
                return "ยังไม่ได้ลง Format Number Sending";
            }
        }




        [WebMethod]
        public static string AjaxSaveRunNumber(Entitry.RegisterJig RegisterJig)
        {

            String pathPdf = HttpContext.Current.Server.MapPath("~/content/");
            String filenameDrawing = string.Empty;
            String filenameDesignReview = string.Empty;
            String filenameSpecSheet = string.Empty;
            var ret = "";
            try
            {
                if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                {
                    filenameSpecSheet = RegisterJig.JIG_CODE.Replace('-', '_');
                    filenameSpecSheet = filenameSpecSheet.Replace(':', '_');
                    filenameSpecSheet = "Spec_" + filenameSpecSheet + "_REV" + RegisterJig.REV + ".pdf";
                    String[] arrBase64_1 = RegisterJig.SpecSheetFile.Split(',');
                    File.WriteAllBytes(pathPdf + "FileDesignSpecSheet" + "/" + filenameSpecSheet, Convert.FromBase64String(arrBase64_1[1]));

                }
                else
                {
                    filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                    filenameDrawing = filenameDrawing.Replace(':', '_');
                    filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                    String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                    File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));


                }

                Entitry.Master.T_STJIG_NUMBER_CONTROL T_STJIG_NUMBER_CONTROL = new Entitry.Master.T_STJIG_NUMBER_CONTROL();
                T_STJIG_NUMBER_CONTROL.POSITION1 = _P1;
                T_STJIG_NUMBER_CONTROL.POSITION2 = _P2;
                T_STJIG_NUMBER_CONTROL.POSITION3 = _P3;
                T_STJIG_NUMBER_CONTROL.RUN_NUMBER = _Number;
                T_STJIG_NUMBER_CONTROL.CONTROL_NUMBER = _ControlNumber;
                T_STJIG_NUMBER_CONTROL.JIG_CODE = RegisterJig.JIG_CODE;
                T_STJIG_NUMBER_CONTROL.MODEL = RegisterJig.MODEL;


                DataTable dt = new DataTable();
                Model.Register.CheckRegister _check = new Model.Register.CheckRegister();
                return _check.SaveRunNumber(T_STJIG_NUMBER_CONTROL);

            }
            catch (Exception ex)
            {
                ret = ex.Message.ToString();
            }
            return ret;
        }
    }
}