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
    public partial class AttachEstCostFile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDatWaitAttachEstCostFile()
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetWaitAttachEstCostFile(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String UploadEstCostFile(string Base64, String JigCode, String Type, String Rev)
        {
            
            Model.Register.AttachCPQ AttachCPQ = new Model.Register.AttachCPQ();
            String pathPdf = HttpContext.Current.Server.MapPath("~/content/FileEstCost");
            String filenamePdf = string.Empty;
        
            try
            { 
                filenamePdf = JigCode.Replace('-', '_');
                filenamePdf = filenamePdf.Replace(':', '_');
                filenamePdf = filenamePdf + "_REV" + Rev + "." + Type;
                String[] arrBase64 = Base64.Split(',');
                File.WriteAllBytes(pathPdf + "/" + filenamePdf, Convert.FromBase64String(arrBase64[1]));
                return AttachCPQ.CPQ(filenamePdf, JigCode);
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }

        }
    }
}