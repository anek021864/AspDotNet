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
    public partial class AttachCPQ : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetDatWaitAttachCPQ()
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetWaitAttachEstCostFile(), Formatting.Indented);
            return data;
        }

       

        [WebMethod]
        public static String AjaxSetDataAttachCPQ(CPQ CPQ)
        {
            String path = HttpContext.Current.Server.MapPath("~/content/FileCPQ");
            Model.Register.AttachCPQ AttachCPQ = new Model.Register.AttachCPQ();
            String filename;
            filename = (CPQ.JIG_CODE.Replace('-', '_')).Replace('/', '_');
            filename = filename + "."+ CPQ.FILETYPE;
            try
            {
                String[] arrBase64 = CPQ.CPQFILE.Split(',');
                File.WriteAllBytes(path + "/" + filename, Convert.FromBase64String(arrBase64[1]));
                return  AttachCPQ.CPQ(filename, CPQ.JIG_CODE);
               
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }

        }
    }
    public class CPQ
    {
        public string JIG_CODE { get; set; }
        public string CPQFILE { get; set; } 
        public string FILETYPE { get; set; }

    }
}