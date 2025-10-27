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
    public partial class JPCheckRegister : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetDatWaitJPCheckRegister(String Dep, String WC)
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetWaitJPCheckRegister(Dep, WC), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxApproveRegister(Entitry.RegisterJig RegisterJig)
        {
            String pathPdf = HttpContext.Current.Server.MapPath("~/content/");
            String filenameDrawing = string.Empty;
            String filenameDesignReview = string.Empty;
            String filenameSpecSheet = string.Empty;
            var ret = "";
            try
            {
                //filenameDesignReview = RegisterJig.JIG_CODE.Replace('-', '_');
                //filenameDesignReview = filenameDesignReview.Replace(':', '_');
                //filenameDesignReview = "DesignReview_" + filenameDesignReview + "_REV" + RegisterJig.REV + ".pdf";
                //String[] arrBase64_2 = RegisterJig.DesignReviewFile.Split(',');
                //File.WriteAllBytes(pathPdf + "FileDesignReview" + "/" + filenameDesignReview, Convert.FromBase64String(arrBase64_2[1]));



                //RegisterJig.DrawingFile = filenameDrawing;
                //RegisterJig.DesignReviewFile = filenameDesignReview;
                //RegisterJig.STATUS = "Checked";


                // Rank B2up ต้องมี Maintenance,Japan อนุมัติด้วย
                if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                {
                    if (RegisterJig.TYPE_ATTACH == "1")// Cht Design
                    {
                       
                            //filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                            //filenameDrawing = filenameDrawing.Replace(':', '_');
                            //filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                            //String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                            //File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                            filenameDesignReview = RegisterJig.JIG_CODE.Replace('-', '_');
                            filenameDesignReview = filenameDesignReview.Replace(':', '_');
                            filenameDesignReview = "DesignReview_" + filenameDesignReview + "_REV" + RegisterJig.REV + ".pdf";
                            String[] arrBase64_2 = RegisterJig.DesignReviewFile.Split(',');
                            File.WriteAllBytes(pathPdf + "FileDesignReview" + "/" + filenameDesignReview, Convert.FromBase64String(arrBase64_2[1]));
                            RegisterJig.DrawingFile = filenameDrawing;
                            RegisterJig.DesignReviewFile = filenameDesignReview;
                            RegisterJig.STATUS = "Checked";
                       

                    }
                    else if (RegisterJig.TYPE_ATTACH == "2")// Oversea Design
                    {
                        //if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                        //{
                        //    filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                        //    filenameDrawing = filenameDrawing.Replace(':', '_');
                        //    filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                        //    String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                        //    File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                        //    filenameDesignReview = RegisterJig.JIG_CODE.Replace('-', '_');
                        //    filenameDesignReview = filenameDesignReview.Replace(':', '_');
                        //    filenameDesignReview = "DesignReview_" + filenameDesignReview + "_REV" + RegisterJig.REV + ".pdf";
                        //    String[] arrBase64_2 = RegisterJig.DesignReviewFile.Split(',');
                        //    File.WriteAllBytes(pathPdf + "FileDesignReview" + "/" + filenameDesignReview, Convert.FromBase64String(arrBase64_2[1]));
                        //    RegisterJig.DrawingFile = filenameDrawing;
                        //    RegisterJig.DesignReviewFile = filenameDesignReview;
                        //}
                        //else
                        //{
                        //    filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                        //    filenameDrawing = filenameDrawing.Replace(':', '_');
                        //    filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                        //    String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                        //    File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                        //    /// RegisterJig.DrawingFile = filenameDrawing;
                        //    RegisterJig.DesignReviewFile = filenameDesignReview;

                        //}
                        RegisterJig.STATUS = "Checked";
                    }
                    else if (RegisterJig.TYPE_ATTACH == "3")// Supplier Design
                    {

                        filenameSpecSheet = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameSpecSheet = filenameSpecSheet.Replace(':', '_');
                        filenameSpecSheet = "Spec_" + filenameSpecSheet + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_1 = RegisterJig.SpecSheetFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileDesignSpecSheet" + "/" + filenameSpecSheet, Convert.FromBase64String(arrBase64_1[1]));

                        RegisterJig.STATUS = "Checked";
                    }

                }
                else
                {
                    RegisterJig.STATUS = "Checked";
                    RegisterJig.J4CHECK_BY = string.Empty;
                }




                Model.Register.ApproveRegister ApproveRegister = new Model.Register.ApproveRegister();
                ret = ApproveRegister.JapanCheckRegister(RegisterJig.JIG_CODE, RegisterJig.STATUS, RegisterJig.APPROVED);


            }
            catch (Exception ex)
            {
                ret = ex.Message.ToString();
            }



            return ret;
        }
    }
}