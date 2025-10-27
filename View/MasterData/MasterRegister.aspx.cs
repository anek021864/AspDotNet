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

namespace JIGCTRLONLINE_PHASE2_NEW.View.MasterData
{
    public partial class MasterRegister : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }
        public static void test()
        { 
       
        }
        [WebMethod]
        public static String EOLJig(String Column, String Keyword)
        {
            DataTable dt = new DataTable();
            Model.Master.Order.Order Order = new Model.Master.Order.Order();
            Model.Master.Register.Register Register = new Model.Master.Register.Register();
            dt = Register.selectOrder(Column, Keyword);
            for (int i = 0; i < dt.Rows.Count; i++)
            {
                Order.DeleteOrder(dt.Rows[i]["ORDER_ID"].ToString());
                Order.DeleteStock(dt.Rows[i]["ORDER_ID"].ToString());
            }
            Register.DeleteJig(Keyword);
            return "true";

        }
        [WebMethod]
        public static String EditRegister(Entitry.Master.Register Register)
        {
            String pathImage = HttpContext.Current.Server.MapPath("~/content/FilePicture");
            String pathPdf = HttpContext.Current.Server.MapPath("~/content/FileDrawing");
            Model.Master.Register.Register ObjRegister = new Model.Master.Register.Register();
            String filenameImg=string.Empty, filenamePdf=string.Empty;
            try
            {
                if (Register.IMGFILE != "0")
                {
                    filenameImg = Register.JIG_CODE.Replace('-', '_');
                    filenameImg = filenameImg + "_REV" + Register.REV + "." + Register.TYPEIMG;
                    String[] arrBase64 = Register.IMGFILE.Split(',');
                    File.WriteAllBytes(pathImage + "/" + filenameImg, Convert.FromBase64String(arrBase64[1]));
                }

                if (Register.PDFFILE != "0")
                {
                    filenamePdf = Register.JIG_CODE.Replace('-', '_');
                    filenamePdf = filenamePdf.Replace(':', '_');
                    filenamePdf = "Drawing_" + filenamePdf + "_REV" + Register.REV + "." + Register.TYPEPDF;
                   // filenamePdf = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                    String[] arrBase64PDF = Register.PDFFILE.Split(',');
                    File.WriteAllBytes(pathPdf + "/" + filenamePdf, Convert.FromBase64String(arrBase64PDF[1]));
                }

                var ret = ObjRegister.UpdateRegister(Register, filenamePdf, filenameImg);
              
               // JsonConvert.SerializeObject(AttachPicture.Picture(filename, JigCode), Formatting.Indented);
                return ret;
            }
            catch (Exception ex)
            {
                return ex.Message.ToString();
            }

        }


        [WebMethod]
        public static String AjaxGetDataRegister(String Column, String Keyword)
        {
            Model.Master.Register.Register Register = new Model.Master.Register.Register();
            var data = JsonConvert.SerializeObject(Register.selectRegister(Column,Keyword), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDesigner(String Department)
        {
            Model.Register.GetDesigner GetDesigner = new Model.Register.GetDesigner();
            var data = JsonConvert.SerializeObject(GetDesigner.AllDesigner(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetWC()
        {
            Model.Register.GetWorkCenter GetWC = new Model.Register.GetWorkCenter();
            var data = JsonConvert.SerializeObject(GetWC.Workcenter(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDepartment(String Department)
        {
            Model.Register.GetDepartment GetDepartment = new Model.Register.GetDepartment();
            var data = JsonConvert.SerializeObject(GetDepartment.Department(Department), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetCheckRegister(String Department)
        {
            Model.Register.GetCheckRegister GetCheckRegister = new Model.Register.GetCheckRegister();
            var data = JsonConvert.SerializeObject(GetCheckRegister.AllCheckRegister(Department), Formatting.Indented);
            return data;
        }
    }
}