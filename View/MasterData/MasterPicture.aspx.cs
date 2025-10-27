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
    public partial class MasterPicture : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDataPictureRegister(String Column, String Keyword)
        {
            Model.Master.Picture.Picture Picture = new Model.Master.Picture.Picture();
            var data = JsonConvert.SerializeObject(Picture.selectPicture(Column, Keyword), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String UploadImage(string Base64, String JigCode, String Type, String Rev)
        {
            String path = HttpContext.Current.Server.MapPath("~/content/FilePicture");
            Model.Register.AttachPicture AttachPicture = new Model.Register.AttachPicture();
            String filename;
            filename = JigCode.Replace('-', '_');
            filename = filename + "_REV" + Rev + "." + Type;
            try
            {
                String[] arrBase64 = Base64.Split(',');
                File.WriteAllBytes(path + "/" + filename, Convert.FromBase64String(arrBase64[1]));
                JsonConvert.SerializeObject(AttachPicture.Picture(filename, JigCode), Formatting.Indented);
                return "true";
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }

        }
    }
}