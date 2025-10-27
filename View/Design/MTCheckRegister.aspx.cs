using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Design
{
    public partial class MTCheckRegister : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDatWaitMTCheckRegister(String Dep, String WC)
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetWaitMTCheckRegister(Dep, WC), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxApproveRegister(Entitry.RegisterJig RegisterJig)
        {
            String pathPdf = HttpContext.Current.Server.MapPath("~/content/");
            String filenameDrawing = string.Empty;
            String filenameDesignReview = string.Empty;
            var ret = "";
            try
            {
                filenameDesignReview = RegisterJig.JIG_CODE.Replace('-', '_');
                filenameDesignReview = filenameDesignReview.Replace(':', '_');
                filenameDesignReview = "DesignReview_" + filenameDesignReview + "_REV" + RegisterJig.REV + ".pdf";
                String[] arrBase64_2 = RegisterJig.DesignReviewFile.Split(',');
                File.WriteAllBytes(pathPdf + "FileDesignReview" + "/" + filenameDesignReview, Convert.FromBase64String(arrBase64_2[1]));

              //  RegisterJig.DrawingFile = filenameDrawing;
                RegisterJig.DesignReviewFile = filenameDesignReview;
                RegisterJig.STATUS = "WaitJPCheck";

                // Model.Register.AttachDrawing AttachDrawing = new Model.Register.AttachDrawing();

                Model.Register.ApproveRegister ApproveRegister = new Model.Register.ApproveRegister();
                ret = ApproveRegister.MaintenanceCheckRegister(RegisterJig.JIG_CODE, RegisterJig.STATUS, RegisterJig.APPROVED);


            }
            catch (Exception ex)
            {
                ret = ex.Message.ToString();
            }
            return ret;
        }
    }
}