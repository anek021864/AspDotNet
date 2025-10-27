using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using Ionic.Zip;
using System.Data;
using System.Configuration;
namespace JIGCTRLONLINE_PHASE2_NEW.View.PRIssue
{
    public partial class LoadDrawing : System.Web.UI.Page
    {
        public static DataTable dtCopy = new DataTable();
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetDrawing()
        {
            Model.IssuePR.GetExportDrawing GetExportDrawing = new Model.IssuePR.GetExportDrawing();
            dtCopy = GetExportDrawing.Drawing();
            var data = JsonConvert.SerializeObject(dtCopy, Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String GetDrawing()
        {
            DataTable dtSt = new DataTable();
            dtSt = dtCopy;
            using (ZipFile zip = new ZipFile())
            {
                try
                {
                    for (int i = 0; i < dtSt.Rows.Count; i++)
                    {
                        try
                        {
                            if (dtSt.Rows[i]["TYPE_ATTACH"].ToString() == "1")
                            {
                                zip.AddFile(HttpContext.Current.Server.MapPath("~/content/FileDrawing/" + dtSt.Rows[i]["DRAWING"].ToString()), string.Empty);
                            }
                            else if (dtSt.Rows[i]["TYPE_ATTACH"].ToString() == "3")
                            {
                                zip.AddFile(HttpContext.Current.Server.MapPath("~/content/FileDesignSpecSheet/" + dtSt.Rows[i]["SPECSHEET_FILE"].ToString()), string.Empty);
                            }
                            else
                            {
                                zip.AddFile(HttpContext.Current.Server.MapPath("~/content/FileDrawing/" + dtSt.Rows[i]["DRAWING"].ToString()), string.Empty);
                            }
                        }
                        catch (Exception ex)
                        {

                        }
                        
                        
                    }

                    string savefile = HttpContext.Current.Server.MapPath("~/content/FileTemplete/"+"FileDrawing.zip");

                    zip.Save(savefile);
                    return "True";
                }
                catch (Exception ex)
                {
                    return ex.Message.ToString() ;
                }
                
            } 
          
        }

        [WebMethod]
        public static String GetInspection()
        {
            DataTable dtSt = new DataTable();
            dtSt = dtCopy;
            using (ZipFile zip = new ZipFile())
            {
                try
                {
                    for (int i = 0; i < dtSt.Rows.Count; i++)
                    {
                        try
                        {
                            zip.AddFile(HttpContext.Current.Server.MapPath("~/content/FileInspection/" + dtSt.Rows[i]["INS_FILE"].ToString()), string.Empty).FileName = "INS_"+ dtSt.Rows[i]["INS_FILE"].ToString();

                        }
                        catch (Exception ex)
                        {

                        }


                    }

                    string savefile = HttpContext.Current.Server.MapPath("~/content/FileTemplete/" + "INS_FILE.zip");

                    zip.Save(savefile);
                    return "True";
                }
                catch (Exception ex)
                {
                    return ex.Message.ToString();
                }

            }

        }
    }
}