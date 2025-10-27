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
    public partial class AttachDrawing : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        

        [WebMethod]
        public static String AjaxSearchDatWaitAttachDrawingRegister(String Dep, String WC,String JigCode)
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetSearchAttachDrawingRegister(Dep, WC,JigCode), Formatting.Indented);
            return data;
        }


        [WebMethod]
        public static String AjaxGetDataModifyOrNew(String Dep, String WC,String JigCode,String Status)
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetWaitAttachModifyOrNew(Dep, WC, JigCode, Convert.ToBoolean(Status)), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxAttachDrawingRegister(Entitry.AttachDrawing _AttachDrawing)
        {

            String pathPdf = HttpContext.Current.Server.MapPath("~/content/FileDrawing");
            String filenamePdf = string.Empty;
            String ret = null;
            try
            {

                if (_AttachDrawing.DRAWING != "0")
                {
                    filenamePdf = _AttachDrawing.JIG_CODE.Replace('-', '_');
                    filenamePdf = filenamePdf.Replace(':', '_');
                    filenamePdf = "Drawing_" + filenamePdf + "_REV" + _AttachDrawing.REV + ".pdf";
                    String[] arrBase64 = _AttachDrawing.DRAWING.Split(',');
                    File.WriteAllBytes(pathPdf + "/" + filenamePdf, Convert.FromBase64String(arrBase64[1]));
                    Model.Register.AttachDrawing AttachDrawing = new Model.Register.AttachDrawing();
                    var data = JsonConvert.SerializeObject(AttachDrawing.Drawing(_AttachDrawing, filenamePdf), Formatting.Indented);
                    ret = data;
                }


              
            }
            catch (Exception ex)
            {
                ret =  ex.Message.ToString();
            }

            return ret;


       }
         
    }
}