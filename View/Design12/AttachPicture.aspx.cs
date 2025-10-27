using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Script.Services;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Design
{
    public partial class AttachPicture : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                //UploadFile(sender, e);
            }
            
        }
        [WebMethod]
        public static String UploadImage(string Base64,String JigCode,String Type,String Rev)
        {
            String path = HttpContext.Current.Server.MapPath("~/content/FilePicture");
            Model.Register.AttachPicture AttachPicture = new Model.Register.AttachPicture();
            String filename;
            filename = (JigCode.Replace('-', '_')).Replace('/','_');
            filename = filename + "_REV" + Rev + "." + Type;
            try
            {
                String[] arrBase64 = Base64.Split(',');
                File.WriteAllBytes(path + "/"+filename, Convert.FromBase64String(arrBase64[1]));
                JsonConvert.SerializeObject(AttachPicture.Picture(filename, JigCode), Formatting.Indented);
                return "true";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }
            
        }
        [WebMethod]
        public static String AjaxGetDatWaitAttachPictureRegister(String Dep, String WC, String JigCode)
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetWaitAttachPicuteRegister(Dep, WC, JigCode), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxSearchDatWaitAttachPictureRegister(String Dep, String WC, String Column, String Keyword)
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.SearchWaitAttachPicuteRegister(Dep, WC, Column, Keyword), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static string AjaxAttachPictureRegister(HttpPostedFile File)
        {
            Model.Register.AttachPicture AttachPicture = new Model.Register.AttachPicture();
            // if (AttachPicture.SaveFile(_AttachPicture.PICTURE, _AttachPicture.JIG_CODE, _AttachPicture.REV, _AttachPicture.FILETYPE))
            // {
            //var data = AttachPicture.SaveFile(_AttachPicture.PICTURE, _AttachPicture.JIG_CODE, _AttachPicture.REV, _AttachPicture.FILETYPE);
            //   // var data = JsonConvert.SerializeObject(AttachPicture.Picture(_AttachPicture), Formatting.Indented);
            //if (data=="true")
            //{  
            //    return JsonConvert.SerializeObject(AttachPicture.Picture(_AttachPicture), Formatting.Indented);
            //}
            //else
            //{
            //    return data;
            //}

            return "";

        }

    }
}