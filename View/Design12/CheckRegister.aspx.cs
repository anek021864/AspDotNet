using JIGCTRLONLINE_PHASE2_NEW.Entitry;
using JIGCTRLONLINE_PHASE2_NEW.Model.Register;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Windows;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Design
{
    public partial class CheckRegister : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxRejectRegister__(String JigCode, String Status, String Remark)
        {
            Model.Register.RejectRegister RejectRegister = new Model.Register.RejectRegister();
            String pathPdf = HttpContext.Current.Server.MapPath("~/content/");
            String filenameDrawing = string.Empty;
            String filenameDesignReview = string.Empty;
            String filenameSpecSheet = string.Empty;
            var ret = "";
            //if (RegisterJig.JIGRANK.ToLower() != "c")
            //{
            //    // Rank B2up ต้องมี Maintenance,Japan อนุมัติด้วย
            //    if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
            //    {
            //        if (RegisterJig.TYPE_ATTACH == "1")// Cht Design
            //        {
            //            if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
            //            {
            //                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
            //                filenameDrawing = filenameDrawing.Replace(':', '_');
            //                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
            //                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
            //                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

            //                filenameDesignReview = RegisterJig.JIG_CODE.Replace('-', '_');
            //                filenameDesignReview = filenameDesignReview.Replace(':', '_');
            //                filenameDesignReview = "DesignReview_" + filenameDesignReview + "_REV" + RegisterJig.REV + ".pdf";
            //                String[] arrBase64_2 = RegisterJig.DesignReviewFile.Split(',');
            //                File.WriteAllBytes(pathPdf + "FileDesignReview" + "/" + filenameDesignReview, Convert.FromBase64String(arrBase64_2[1]));
            //                RegisterJig.DrawingFile = filenameDrawing;
            //                RegisterJig.DesignReviewFile = filenameDesignReview;
            //                RegisterJig.STATUS = "J3Checked";
            //            }
            //            else
            //            {
            //                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
            //                filenameDrawing = filenameDrawing.Replace(':', '_');
            //                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
            //                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
            //                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

            //                /// RegisterJig.DrawingFile = filenameDrawing;
            //                RegisterJig.DesignReviewFile = filenameDesignReview;
            //                RegisterJig.STATUS = "Checked";
            //            }

            //        }
            //        else if (RegisterJig.TYPE_ATTACH == "2")// Oversea Design
            //        {
            //            if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
            //            {
            //                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
            //                filenameDrawing = filenameDrawing.Replace(':', '_');
            //                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
            //                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
            //                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));


            //            }
            //            else
            //            {
            //                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
            //                filenameDrawing = filenameDrawing.Replace(':', '_');
            //                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
            //                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
            //                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

            //                /// RegisterJig.DrawingFile = filenameDrawing;
            //                RegisterJig.DesignReviewFile = filenameDesignReview;

            //            }
            //            RegisterJig.STATUS = "Checked";
            //        }
            //        else if (RegisterJig.TYPE_ATTACH == "3")// Supplier Design
            //        {
            //            if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
            //            {
            //                filenameSpecSheet = RegisterJig.JIG_CODE.Replace('-', '_');
            //                filenameSpecSheet = filenameSpecSheet.Replace(':', '_');
            //                filenameSpecSheet = "Spec_" + filenameSpecSheet + "_REV" + RegisterJig.REV + ".pdf";
            //                String[] arrBase64_1 = RegisterJig.SpecSheetFile.Split(',');
            //                File.WriteAllBytes(pathPdf + "FileDesignSpecSheet" + "/" + filenameSpecSheet, Convert.FromBase64String(arrBase64_1[1]));
            //            }
            //            else
            //            {
            //                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
            //                filenameDrawing = filenameDrawing.Replace(':', '_');
            //                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
            //                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
            //                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

            //                /// RegisterJig.DrawingFile = filenameDrawing;
            //                RegisterJig.DesignReviewFile = filenameDesignReview;

            //            }
            //            RegisterJig.STATUS = "WaitJPCheck";
            //        }

            //    }
            //    else
            //    {
            //        RegisterJig.STATUS = "Checked";
            //        RegisterJig.J4CHECK_BY = string.Empty;
            //    }


            //}
            //else // Rank C
            //{
            //    if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
            //    {
            //        if (RegisterJig.TYPE_ATTACH == "1")// Cht Design
            //        {
            //            if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
            //            {
            //                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
            //                filenameDrawing = filenameDrawing.Replace(':', '_');
            //                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
            //                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
            //                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

            //                filenameDesignReview = RegisterJig.JIG_CODE.Replace('-', '_');
            //                filenameDesignReview = filenameDesignReview.Replace(':', '_');
            //                filenameDesignReview = "DesignReview_" + filenameDesignReview + "_REV" + RegisterJig.REV + ".pdf";
            //                String[] arrBase64_2 = RegisterJig.DesignReviewFile.Split(',');
            //                File.WriteAllBytes(pathPdf + "FileDesignReview" + "/" + filenameDesignReview, Convert.FromBase64String(arrBase64_2[1]));
            //                RegisterJig.DrawingFile = filenameDrawing;
            //                RegisterJig.DesignReviewFile = filenameDesignReview;
            //            }
            //            else
            //            {
            //                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
            //                filenameDrawing = filenameDrawing.Replace(':', '_');
            //                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
            //                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
            //                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

            //                /// RegisterJig.DrawingFile = filenameDrawing;
            //                RegisterJig.DesignReviewFile = filenameDesignReview;

            //            }
            //            RegisterJig.STATUS = "J3Checked";
            //        }
            //        else if (RegisterJig.TYPE_ATTACH == "2")// Oversea Design
            //        {

            //            if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
            //            {
            //                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
            //                filenameDrawing = filenameDrawing.Replace(':', '_');
            //                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
            //                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
            //                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));


            //            }
            //            else
            //            {
            //                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
            //                filenameDrawing = filenameDrawing.Replace(':', '_');
            //                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
            //                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
            //                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

            //                /// RegisterJig.DrawingFile = filenameDrawing;
            //                RegisterJig.DesignReviewFile = filenameDesignReview;

            //            }
            //            RegisterJig.STATUS = "Checked";
            //        }
            //        else if (RegisterJig.TYPE_ATTACH == "3")// Supplier Design
            //        {
            //            if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
            //            {
            //                filenameSpecSheet = RegisterJig.JIG_CODE.Replace('-', '_');
            //                filenameSpecSheet = filenameSpecSheet.Replace(':', '_');
            //                filenameSpecSheet = "Spec_" + filenameSpecSheet + "_REV" + RegisterJig.REV + ".pdf";
            //                String[] arrBase64_1 = RegisterJig.SpecSheetFile.Split(',');
            //                File.WriteAllBytes(pathPdf + "FileDesignSpecSheet" + "/" + filenameSpecSheet, Convert.FromBase64String(arrBase64_1[1]));
            //            }
            //            else
            //            {
            //                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
            //                filenameDrawing = filenameDrawing.Replace(':', '_');
            //                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
            //                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
            //                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

            //                /// RegisterJig.DrawingFile = filenameDrawing;
            //                RegisterJig.DesignReviewFile = filenameDesignReview;

            //            }
            //            RegisterJig.STATUS = "WaitJPCheck";
            //        }

            //    }
            //    else
            //    {
            //        RegisterJig.STATUS = "Checked";
            //        RegisterJig.J4CHECK_BY = string.Empty;
            //    }
            //    // RegisterJig.STATUS = "WaitJPCheck";
            //}







            return RejectRegister.Reject(JigCode, Status, Remark);
        }

        [WebMethod]
        public static String AjaxRejectRegister(Entitry.RegisterJig RegisterJig)
        {
            Model.Register.RejectRegister RejectRegister = new Model.Register.RejectRegister();
            String pathPdf = HttpContext.Current.Server.MapPath("~/content/");
            String filenameDrawing = string.Empty;
            String filenameDesignReview = string.Empty;
            String filenameSpecSheet = string.Empty;
            var ret = "";

            try
            {

                if (RegisterJig.JIGRANK.ToLower() != "c")
                {
                    // Rank B2up ต้องมี Maintenance,Japan อนุมัติด้วย
                    if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                    {
                        if (RegisterJig.TYPE_ATTACH == "1")// Cht Design
                        {
                            if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                                filenameDesignReview = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDesignReview = filenameDesignReview.Replace(':', '_');
                                filenameDesignReview = "DesignReview_" + filenameDesignReview + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_2 = RegisterJig.DesignReviewFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDesignReview" + "/" + filenameDesignReview, Convert.FromBase64String(arrBase64_2[1]));
                                RegisterJig.DrawingFile = filenameDrawing;
                                RegisterJig.DesignReviewFile = filenameDesignReview;
                               // RegisterJig.STATUS = "J3Checked";
                            }
                            else
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                                /// RegisterJig.DrawingFile = filenameDrawing;
                                RegisterJig.DesignReviewFile = filenameDesignReview;
                               // RegisterJig.STATUS = "Checked";
                            }

                        }
                        else if (RegisterJig.TYPE_ATTACH == "2")// Oversea Design
                        {
                            if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));


                            }
                            else
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                                /// RegisterJig.DrawingFile = filenameDrawing;
                                RegisterJig.DesignReviewFile = filenameDesignReview;

                            }
                            //RegisterJig.STATUS = "Checked";
                        }
                        else if (RegisterJig.TYPE_ATTACH == "3")// Supplier Design
                        {
                            if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                            {
                                filenameSpecSheet = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameSpecSheet = filenameSpecSheet.Replace(':', '_');
                                filenameSpecSheet = "Spec_" + filenameSpecSheet + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.SpecSheetFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDesignSpecSheet" + "/" + filenameSpecSheet, Convert.FromBase64String(arrBase64_1[1]));
                            }
                            else
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                                /// RegisterJig.DrawingFile = filenameDrawing;
                                RegisterJig.DesignReviewFile = filenameDesignReview;

                            }
                            //RegisterJig.STATUS = "WaitJPCheck";
                        }

                    }
                    else
                    {
                        RegisterJig.STATUS = "Checked";
                        RegisterJig.J4CHECK_BY = string.Empty;
                    }


                }
                else // Rank C
                {
                    if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                    {
                        if (RegisterJig.TYPE_ATTACH == "1")// Cht Design
                        {
                            if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                                filenameDesignReview = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDesignReview = filenameDesignReview.Replace(':', '_');
                                filenameDesignReview = "DesignReview_" + filenameDesignReview + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_2 = RegisterJig.DesignReviewFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDesignReview" + "/" + filenameDesignReview, Convert.FromBase64String(arrBase64_2[1]));
                                RegisterJig.DrawingFile = filenameDrawing;
                                RegisterJig.DesignReviewFile = filenameDesignReview;
                            }
                            else
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                                /// RegisterJig.DrawingFile = filenameDrawing;
                                RegisterJig.DesignReviewFile = filenameDesignReview;

                            }
                            RegisterJig.STATUS = "J3Checked";
                        }
                        else if (RegisterJig.TYPE_ATTACH == "2")// Oversea Design
                        {

                            if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));


                            }
                            else
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                                /// RegisterJig.DrawingFile = filenameDrawing;
                                RegisterJig.DesignReviewFile = filenameDesignReview;

                            }
                            RegisterJig.STATUS = "Checked";
                        }
                        else if (RegisterJig.TYPE_ATTACH == "3")// Supplier Design
                        {
                            if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                            {
                                filenameSpecSheet = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameSpecSheet = filenameSpecSheet.Replace(':', '_');
                                filenameSpecSheet = "Spec_" + filenameSpecSheet + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.SpecSheetFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDesignSpecSheet" + "/" + filenameSpecSheet, Convert.FromBase64String(arrBase64_1[1]));
                            }
                            else
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                                /// RegisterJig.DrawingFile = filenameDrawing;
                                RegisterJig.DesignReviewFile = filenameDesignReview;

                            }
                            RegisterJig.STATUS = "WaitJPCheck";
                        }

                    }
                    else
                    {
                        RegisterJig.STATUS = "Checked";
                        RegisterJig.J4CHECK_BY = string.Empty;
                    }
                    // RegisterJig.STATUS = "WaitJPCheck";
                }
            }
            catch(Exception ex) { 
            
            }
            RegisterJig.STATUS = "Rejected";
            return RejectRegister.Reject(RegisterJig.JIG_CODE, RegisterJig.STATUS, RegisterJig.REMARKCENTER);
        }
        //[WebMethod]
        //public static string __AjaxCheckRegister(String JigCode, String Status)
        //{
        //    Model.Register.CheckRegister CheckRegister = new Model.Register.CheckRegister();
        //    return CheckRegister.Check(JigCode, Status);
        //}

        [WebMethod]
        public static string AjaxCheckRegister(Entitry.RegisterJig RegisterJig)
        {

            String pathPdf = HttpContext.Current.Server.MapPath("~/content/");
            String filenameDrawing = string.Empty;
            String filenameDesignReview = string.Empty;
            String filenameSpecSheet = string.Empty;
            var ret = "";
            try
            {
                if (RegisterJig.JIGRANK.ToLower() != "c")
                {
                    // Rank B2up ต้องมี Maintenance,Japan อนุมัติด้วย
                    if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                    {
                        if (RegisterJig.TYPE_ATTACH == "1")// Cht Design
                        {
                            if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600" )
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                                filenameDesignReview = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDesignReview = filenameDesignReview.Replace(':', '_');
                                filenameDesignReview = "DesignReview_" + filenameDesignReview + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_2 = RegisterJig.DesignReviewFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDesignReview" + "/" + filenameDesignReview, Convert.FromBase64String(arrBase64_2[1]));
                                RegisterJig.DrawingFile = filenameDrawing;
                                RegisterJig.DesignReviewFile = filenameDesignReview;
                                RegisterJig.STATUS = "J3Checked";
                            }
                            else
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                                /// RegisterJig.DrawingFile = filenameDrawing;
                                RegisterJig.DesignReviewFile = filenameDesignReview;
                                RegisterJig.STATUS = "Checked";
                            }
                           
                        }
                        else if (RegisterJig.TYPE_ATTACH == "2")// Oversea Design
                        {
                            if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                               
                            }
                            else
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                                /// RegisterJig.DrawingFile = filenameDrawing;
                                RegisterJig.DesignReviewFile = filenameDesignReview;

                            }
                            RegisterJig.STATUS = "Checked";
                        }
                        else if (RegisterJig.TYPE_ATTACH == "3")// Supplier Design
                        {
                            if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                            {
                                filenameSpecSheet = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameSpecSheet = filenameSpecSheet.Replace(':', '_');
                                filenameSpecSheet = "Spec_" + filenameSpecSheet + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.SpecSheetFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDesignSpecSheet" + "/" + filenameSpecSheet, Convert.FromBase64String(arrBase64_1[1]));
                            }
                            else
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                                /// RegisterJig.DrawingFile = filenameDrawing;
                                RegisterJig.DesignReviewFile = filenameDesignReview;

                            }
                            RegisterJig.STATUS = "WaitJPCheck";
                        }

                    }
                    else
                    {
                        filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameDrawing = filenameDrawing.Replace(':', '_');
                        filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));
                        RegisterJig.STATUS = "Checked";
                        RegisterJig.J4CHECK_BY = string.Empty;
                    }

                 
                }
                else // Rank C
                {
                    if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                    {
                        if (RegisterJig.TYPE_ATTACH == "1")// Cht Design
                        {
                            if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                                filenameDesignReview = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDesignReview = filenameDesignReview.Replace(':', '_');
                                filenameDesignReview = "DesignReview_" + filenameDesignReview + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_2 = RegisterJig.DesignReviewFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDesignReview" + "/" + filenameDesignReview, Convert.FromBase64String(arrBase64_2[1]));
                                RegisterJig.DrawingFile = filenameDrawing;
                                RegisterJig.DesignReviewFile = filenameDesignReview;
                            }
                            else
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                                /// RegisterJig.DrawingFile = filenameDrawing;
                                RegisterJig.DesignReviewFile = filenameDesignReview;

                            }
                            RegisterJig.STATUS = "J3Checked";
                        }
                        else if (RegisterJig.TYPE_ATTACH == "2")// Oversea Design
                        {

                            if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));


                            }
                            else
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                                /// RegisterJig.DrawingFile = filenameDrawing;
                                RegisterJig.DesignReviewFile = filenameDesignReview;

                            }
                            RegisterJig.STATUS = "Checked";
                        }
                        else if (RegisterJig.TYPE_ATTACH == "3")// Supplier Design
                        {
                            if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                            {
                                filenameSpecSheet = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameSpecSheet = filenameSpecSheet.Replace(':', '_');
                                filenameSpecSheet = "Spec_" + filenameSpecSheet + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.SpecSheetFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDesignSpecSheet" + "/" + filenameSpecSheet, Convert.FromBase64String(arrBase64_1[1]));
                            }
                            else
                            {
                                filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                                filenameDrawing = filenameDrawing.Replace(':', '_');
                                filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                                String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                                File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                                /// RegisterJig.DrawingFile = filenameDrawing;
                                RegisterJig.DesignReviewFile = filenameDesignReview;

                            }
                            RegisterJig.STATUS = "WaitJPCheck";
                        }

                    }
                    else
                    {
                        filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameDrawing = filenameDrawing.Replace(':', '_');
                        filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));
                        RegisterJig.STATUS = "Checked";
                        RegisterJig.J4CHECK_BY = string.Empty;
                    }
                   // RegisterJig.STATUS = "WaitJPCheck";
                }
               
                // Model.Register.AttachDrawing AttachDrawing = new Model.Register.AttachDrawing();
                Model.Register.CheckRegister CheckRegister = new Model.Register.CheckRegister();
                ret = CheckRegister.CheckJ3(RegisterJig.JIG_CODE, RegisterJig.STATUS,RegisterJig.J4CHECK_BY);


            }
            catch (Exception ex)
            {
                ret = ex.Message.ToString();
            }
            return ret;
        }


       



        [WebMethod]
        public static String AjaxGetDatWaitCheckRegister(String CheckBy)
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetWaitCheckRegister(CheckBy), Formatting.Indented);

            return data;
        }

        [WebMethod]
        public static String AjaxGetDatPrapareRegister(String Dep, String WC)
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetPrepareRegister(Dep, WC), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetJ4CheckRegister(String Department)
        {
            Model.Register.GetCheckRegister GetCheckRegister = new Model.Register.GetCheckRegister();
            var data = JsonConvert.SerializeObject(GetCheckRegister.J4CheckRegister(Department), Formatting.Indented);
            return data;
        }
    }
}