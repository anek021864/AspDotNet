using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.MasterData
{
    public partial class MasterInspectionFile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetAlldataRegister()
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetAllDataRegister(), Formatting.Indented);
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
        public static String UploadInspectionFile(string Base64, String JigCode, String Type, String Rev)
        {

            Model.Register.AttachCPQ AttachCPQ = new Model.Register.AttachCPQ();
            String pathPdf = HttpContext.Current.Server.MapPath("~/content/FileInspection");
            String filenamePdf = string.Empty;

            try
            {
                filenamePdf = JigCode.Replace('-', '_');
                filenamePdf = filenamePdf.Replace(':', '_');
                filenamePdf = filenamePdf + "_REV" + Rev + "." + Type;
                String[] arrBase64 = Base64.Split(',');
                File.WriteAllBytes(pathPdf + "/" + filenamePdf, Convert.FromBase64String(arrBase64[1]));
                return AttachCPQ.InspectionFileByAdmin(filenamePdf, JigCode);
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }

        }
    }
}