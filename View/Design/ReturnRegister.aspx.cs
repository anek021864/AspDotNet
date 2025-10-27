using JIGCTRLONLINE_PHASE2_NEW.Model.Login;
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
    public partial class ReturnRegister : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public static String AjaxGetCheckRegister(String Department)
        {
            Model.Register.GetCheckRegister GetCheckRegister = new Model.Register.GetCheckRegister();
            var data = JsonConvert.SerializeObject(GetCheckRegister.CheckRegister(Department), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetCheckRegisterAll(String Department)
        {
            Model.Register.GetCheckRegister GetCheckRegister = new Model.Register.GetCheckRegister();
            var data = JsonConvert.SerializeObject(GetCheckRegister.AllCheckRegister(Department), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataGroupJigControl()
        {
            Model.Register.DataGroupInventory DataGroupInventory = new Model.Register.DataGroupInventory();
            var data = JsonConvert.SerializeObject(DataGroupInventory.GetData(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataReturnRegister(String Prepare)
        { 
            Model.Register.GetReturnRegister GetReturnRegister = new Model.Register.GetReturnRegister();
            var data = JsonConvert.SerializeObject(GetReturnRegister.ReturnNewDesign(Prepare, ""), Formatting.Indented);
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
        public static String AjaxUpdateRegister__(Entitry.RegisterJig RegisterJig)
        {
            String filenameDrawing = string.Empty;
            String filenameDesignReview = string.Empty;
            String filenameEstimateCost = string.Empty;
            String filenameInspectionStandard = string.Empty;
            String filenameRequestSpecSheet = string.Empty;
            Model.Register.UpdateRegister UpdateRegister = new Model.Register.UpdateRegister();
            String pathPdf = HttpContext.Current.Server.MapPath("~/content/");
            String filenamePdf = string.Empty;
            String ret = null;
            try
            {
                if (RegisterJig.ESTCOSTFILE != "0")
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

                        filenameEstimateCost = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameEstimateCost = filenameEstimateCost.Replace(':', '_');
                        filenameEstimateCost = "EstimatCost_" + filenameEstimateCost + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_3 = RegisterJig.EstimateCostFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileEstCost" + "/" + filenameEstimateCost, Convert.FromBase64String(arrBase64_3[1]));

                        filenameInspectionStandard = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameInspectionStandard = filenameInspectionStandard.Replace(':', '_');
                        filenameInspectionStandard = "Inspection_" + filenameInspectionStandard + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_4 = RegisterJig.InspectionStandardFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileInspection" + "/" + filenameInspectionStandard, Convert.FromBase64String(arrBase64_4[1]));

                        filenameRequestSpecSheet = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameRequestSpecSheet = filenameRequestSpecSheet.Replace(':', '_');
                        filenameRequestSpecSheet = "RequestSpecSheet_" + filenameRequestSpecSheet + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_5 = RegisterJig.RequestSpecSheetFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileReqSpecSheet" + "/" + filenameRequestSpecSheet, Convert.FromBase64String(arrBase64_5[1]));

                    }
                    else
                    {
                        filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameDrawing = filenameDrawing.Replace(':', '_');
                        filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                        filenameEstimateCost = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameEstimateCost = filenameEstimateCost.Replace(':', '_');
                        filenameEstimateCost = "EstimatCost_" + filenameEstimateCost + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_3 = RegisterJig.EstimateCostFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileEstCost" + "/" + filenameEstimateCost, Convert.FromBase64String(arrBase64_3[1]));
                    }

                    RegisterJig.DrawingFile = filenameDrawing;
                    RegisterJig.DesignReviewFile = filenameDesignReview;
                    RegisterJig.EstimateCostFile = filenameEstimateCost;
                    RegisterJig.InspectionStandardFile = filenameInspectionStandard;
                    RegisterJig.RequestSpecSheetFile = filenameRequestSpecSheet;
                    ret = UpdateRegister.Reject(RegisterJig,filenamePdf);
                }
            }
            catch (Exception ex)
            {
                ret = ex.Message.ToString();
            }

            return ret;
        }

        [WebMethod]
        public static String AjaxUpdateRegister(Entitry.RegisterJig RegisterJig)
        {
           // Model.Register.SetRegister SetRegister = new Model.Register.SetRegister();
            Model.Register.UpdateRegister UpdateRegister = new Model.Register.UpdateRegister();
            String pathPdf = HttpContext.Current.Server.MapPath("~/content/");
            String filenamePdf = string.Empty;

            String filenameDrawing = string.Empty;
            String filenameSpecSheet = string.Empty;
            String filenameDesignReview = string.Empty;
            String filenameEstimateCost = string.Empty;
            String filenameInspectionStandard = string.Empty;
            String filenameRequestSpecSheet = string.Empty;

            String ret = null;
            try
            {

                if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                {
                    if (RegisterJig.TYPE_ATTACH == "3")
                    {

                        filenameSpecSheet = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameSpecSheet = filenameSpecSheet.Replace(':', '_');
                        filenameSpecSheet = "Spec_" + filenameSpecSheet + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileDesignSpecSheet" + "/" + filenameSpecSheet, Convert.FromBase64String(arrBase64_1[1]));

                        filenameEstimateCost = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameEstimateCost = filenameEstimateCost.Replace(':', '_');
                        filenameEstimateCost = "EstimatCost_" + filenameEstimateCost + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_3 = RegisterJig.EstimateCostFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileEstCost" + "/" + filenameEstimateCost, Convert.FromBase64String(arrBase64_3[1]));

                        filenameInspectionStandard = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameInspectionStandard = filenameInspectionStandard.Replace(':', '_');
                        filenameInspectionStandard = "Inspection_" + filenameInspectionStandard + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_4 = RegisterJig.InspectionStandardFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileInspection" + "/" + filenameInspectionStandard, Convert.FromBase64String(arrBase64_4[1]));
                    }
                    else if (RegisterJig.TYPE_ATTACH == "2")
                    {
                        filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameDrawing = filenameDrawing.Replace(':', '_');
                        filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                        if (RegisterJig.InspectionStandardFile != string.Empty)
                        {
                            filenameInspectionStandard = RegisterJig.JIG_CODE.Replace('-', '_');
                            filenameInspectionStandard = filenameInspectionStandard.Replace(':', '_');
                            filenameInspectionStandard = "Inspection_" + filenameInspectionStandard + "_REV" + RegisterJig.REV + ".pdf";
                            String[] arrBase64_4 = RegisterJig.InspectionStandardFile.Split(',');
                            File.WriteAllBytes(pathPdf + "FileInspection" + "/" + filenameInspectionStandard, Convert.FromBase64String(arrBase64_4[1]));
                        }

                        filenameEstimateCost = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameEstimateCost = filenameEstimateCost.Replace(':', '_');
                        filenameEstimateCost = "EstimatCost_" + filenameEstimateCost + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_3 = RegisterJig.EstimateCostFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileEstCost" + "/" + filenameEstimateCost, Convert.FromBase64String(arrBase64_3[1]));
                    }
                    else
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

                        filenameEstimateCost = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameEstimateCost = filenameEstimateCost.Replace(':', '_');
                        filenameEstimateCost = "EstimatCost_" + filenameEstimateCost + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_3 = RegisterJig.EstimateCostFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileEstCost" + "/" + filenameEstimateCost, Convert.FromBase64String(arrBase64_3[1]));

                        filenameInspectionStandard = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameInspectionStandard = filenameInspectionStandard.Replace(':', '_');
                        filenameInspectionStandard = "Inspection_" + filenameInspectionStandard + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_4 = RegisterJig.InspectionStandardFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileInspection" + "/" + filenameInspectionStandard, Convert.FromBase64String(arrBase64_4[1]));

                        filenameRequestSpecSheet = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameRequestSpecSheet = filenameRequestSpecSheet.Replace(':', '_');
                        filenameRequestSpecSheet = "RequestSpecSheet_" + filenameRequestSpecSheet + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_5 = RegisterJig.RequestSpecSheetFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileReqSpecSheet" + "/" + filenameRequestSpecSheet, Convert.FromBase64String(arrBase64_5[1]));

                    }
                    RegisterJig.DrawingFile = filenameDrawing;
                    RegisterJig.DesignReviewFile = filenameDesignReview;
                    RegisterJig.EstimateCostFile = filenameEstimateCost;
                    RegisterJig.InspectionStandardFile = filenameInspectionStandard;
                    RegisterJig.RequestSpecSheetFile = filenameRequestSpecSheet;
                    RegisterJig.SpecSheetFile = filenameSpecSheet;
                    // Model.Register.AttachDrawing AttachDrawing = new Model.Register.AttachDrawing();



                    CheckLogin _checklogin = new CheckLogin();

                    var brand = _checklogin.CheckBrandLogin(RegisterJig.CHECKED).Rows[0]["POSITION_ID"].ToString();

                    if (brand == "J4")
                    {
                        if (RegisterJig.TYPE_ATTACH == "1")// Cht Design
                        {
                            RegisterJig.STATUS = "Prepared";
                        }
                        else if (RegisterJig.TYPE_ATTACH == "2")// Oversea Design
                        {
                            RegisterJig.STATUS = "Prepared";
                        }
                        else if (RegisterJig.TYPE_ATTACH == "3")// Supplier Design
                        {
                            RegisterJig.STATUS = "J3Checked";
                        }
                        ret = UpdateRegister.RegisterJ4(RegisterJig, filenamePdf);
                    }
                    else if (brand == "J3")
                    {
                        RegisterJig.STATUS = "Prepared";
                        ret = UpdateRegister.RegisterJ3(RegisterJig, filenamePdf);
                    }
                }
                else
                {
                    filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                    filenameDrawing = filenameDrawing.Replace(':', '_');
                    filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                    String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                    File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                    filenameEstimateCost = RegisterJig.JIG_CODE.Replace('-', '_');
                    filenameEstimateCost = filenameEstimateCost.Replace(':', '_');
                    filenameEstimateCost = "EstimatCost_" + filenameEstimateCost + "_REV" + RegisterJig.REV + ".pdf";
                    String[] arrBase64_3 = RegisterJig.EstimateCostFile.Split(',');
                    File.WriteAllBytes(pathPdf + "FileEstCost" + "/" + filenameEstimateCost, Convert.FromBase64String(arrBase64_3[1]));

                    RegisterJig.DrawingFile = filenameDrawing;
                    RegisterJig.DesignReviewFile = filenameDesignReview;
                    RegisterJig.EstimateCostFile = filenameEstimateCost;
                    RegisterJig.InspectionStandardFile = filenameInspectionStandard;
                    RegisterJig.RequestSpecSheetFile = filenameRequestSpecSheet;
                    RegisterJig.SpecSheetFile = filenameSpecSheet;
                    // Model.Register.AttachDrawing AttachDrawing = new Model.Register.AttachDrawing();
                    RegisterJig.STATUS = "Prepared";
                    ret = UpdateRegister.RegisterJ3(RegisterJig, filenamePdf);

                }
            }
            catch (Exception ex)
            {
                ret = ex.Message.ToString();
            }

            return ret;
        }
        [WebMethod]
        public static String AjaxUpdateECNRegister__(Entitry.RegisterJig RegisterJig)
        {
            String filenameDrawing = string.Empty;
            String filenameDesignReview = string.Empty;
            String filenameEstimateCost = string.Empty;
            String filenameInspectionStandard = string.Empty;
            String filenameRequestSpecSheet = string.Empty;
            Model.Register.UpdateRegister UpdateRegister = new Model.Register.UpdateRegister();
            String pathPdf = HttpContext.Current.Server.MapPath("~/content/");
            String filenamePdf = string.Empty;
            String ret = null;
            try
            {
                if (RegisterJig.ESTCOSTFILE != "0")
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

                        filenameEstimateCost = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameEstimateCost = filenameEstimateCost.Replace(':', '_');
                        filenameEstimateCost = "EstimatCost_" + filenameEstimateCost + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_3 = RegisterJig.EstimateCostFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileEstCost" + "/" + filenameEstimateCost, Convert.FromBase64String(arrBase64_3[1]));

                        filenameInspectionStandard = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameInspectionStandard = filenameInspectionStandard.Replace(':', '_');
                        filenameInspectionStandard = "Inspection_" + filenameInspectionStandard + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_4 = RegisterJig.InspectionStandardFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileInspection" + "/" + filenameInspectionStandard, Convert.FromBase64String(arrBase64_4[1]));

                        filenameRequestSpecSheet = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameRequestSpecSheet = filenameRequestSpecSheet.Replace(':', '_');
                        filenameRequestSpecSheet = "RequestSpecSheet_" + filenameRequestSpecSheet + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_5 = RegisterJig.RequestSpecSheetFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileReqSpecSheet" + "/" + filenameRequestSpecSheet, Convert.FromBase64String(arrBase64_5[1]));

                    }
                    else
                    {
                        filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameDrawing = filenameDrawing.Replace(':', '_');
                        filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                        filenameEstimateCost = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameEstimateCost = filenameEstimateCost.Replace(':', '_');
                        filenameEstimateCost = "EstimatCost_" + filenameEstimateCost + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_3 = RegisterJig.EstimateCostFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileEstCost" + "/" + filenameEstimateCost, Convert.FromBase64String(arrBase64_3[1]));
                    }

                    RegisterJig.DrawingFile = filenameDrawing;
                    RegisterJig.DesignReviewFile = filenameDesignReview;
                    RegisterJig.EstimateCostFile = filenameEstimateCost;
                    RegisterJig.InspectionStandardFile = filenameInspectionStandard;
                    RegisterJig.RequestSpecSheetFile = filenameRequestSpecSheet;
                    //ret = UpdateRegister.Register(RegisterJig, filenamePdf);
                }
            }
            catch (Exception ex)
            {
                ret = ex.Message.ToString();
            }

            return ret;
        }

        [WebMethod]
        public static String AjaxUpdateECNRegister(Entitry.RegisterJig RegisterJig)
        {
            Model.Register.UpdateRegister UpdateRegister = new Model.Register.UpdateRegister();
            Model.Register.GetRegister GetRegister = new Model.Register.GetRegister();
            //DataTable DtRevOld = GetRegister.Register(RegisterJig.JIG_CODE);

            Model.Register.SetRegister SetRegister = new Model.Register.SetRegister();
            String pathPdf = HttpContext.Current.Server.MapPath("~/content/");
            String filenamePdf = string.Empty;
            String filenameDrawing = string.Empty;
            String filenameSpecSheet = string.Empty;
            String filenameDesignReview = string.Empty;
            String filenameEstimateCost = string.Empty;
            String filenameInspectionStandard = string.Empty;
            String filenameRequestSpecSheet = string.Empty;

            String ret = null;
            try
            {
                // Model.Register.AttachDrawing AttachDrawing = new Model.Register.AttachDrawing();

                if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                {
                    if (RegisterJig.TYPE_ATTACH == "3")
                    {

                        filenameSpecSheet = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameSpecSheet = filenameSpecSheet.Replace(':', '_');
                        filenameSpecSheet = "Spec_" + filenameSpecSheet + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileDesignSpecSheet" + "/" + filenameSpecSheet, Convert.FromBase64String(arrBase64_1[1]));

                        filenameEstimateCost = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameEstimateCost = filenameEstimateCost.Replace(':', '_');
                        filenameEstimateCost = "EstimatCost_" + filenameEstimateCost + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_3 = RegisterJig.EstimateCostFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileEstCost" + "/" + filenameEstimateCost, Convert.FromBase64String(arrBase64_3[1]));

                        filenameInspectionStandard = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameInspectionStandard = filenameInspectionStandard.Replace(':', '_');
                        filenameInspectionStandard = "Inspection_" + filenameInspectionStandard + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_4 = RegisterJig.InspectionStandardFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileInspection" + "/" + filenameInspectionStandard, Convert.FromBase64String(arrBase64_4[1]));
                    }
                    else if (RegisterJig.TYPE_ATTACH == "2")
                    {
                        filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameDrawing = filenameDrawing.Replace(':', '_');
                        filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                        //filenameDesignReview = RegisterJig.JIG_CODE.Replace('-', '_');
                        //filenameDesignReview = filenameDesignReview.Replace(':', '_');
                        //filenameDesignReview = "DesignReview_" + filenameDesignReview + "_REV" + RegisterJig.REV + ".pdf";
                        //String[] arrBase64_2 = RegisterJig.DesignReviewFile.Split(',');
                        //File.WriteAllBytes(pathPdf + "FileDesignReview" + "/" + filenameDesignReview, Convert.FromBase64String(arrBase64_2[1]));

                        filenameEstimateCost = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameEstimateCost = filenameEstimateCost.Replace(':', '_');
                        filenameEstimateCost = "EstimatCost_" + filenameEstimateCost + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_3 = RegisterJig.EstimateCostFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileEstCost" + "/" + filenameEstimateCost, Convert.FromBase64String(arrBase64_3[1]));
                    }
                    else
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

                        filenameEstimateCost = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameEstimateCost = filenameEstimateCost.Replace(':', '_');
                        filenameEstimateCost = "EstimatCost_" + filenameEstimateCost + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_3 = RegisterJig.EstimateCostFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileEstCost" + "/" + filenameEstimateCost, Convert.FromBase64String(arrBase64_3[1]));

                        filenameInspectionStandard = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameInspectionStandard = filenameInspectionStandard.Replace(':', '_');
                        filenameInspectionStandard = "Inspection_" + filenameInspectionStandard + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_4 = RegisterJig.InspectionStandardFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileInspection" + "/" + filenameInspectionStandard, Convert.FromBase64String(arrBase64_4[1]));

                        filenameRequestSpecSheet = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameRequestSpecSheet = filenameRequestSpecSheet.Replace(':', '_');
                        filenameRequestSpecSheet = "RequestSpecSheet_" + filenameRequestSpecSheet + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_5 = RegisterJig.RequestSpecSheetFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileReqSpecSheet" + "/" + filenameRequestSpecSheet, Convert.FromBase64String(arrBase64_5[1]));

                    }
                    RegisterJig.DrawingFile = filenameDrawing;
                    RegisterJig.DesignReviewFile = filenameDesignReview;
                    RegisterJig.EstimateCostFile = filenameEstimateCost;
                    RegisterJig.InspectionStandardFile = filenameInspectionStandard;
                    RegisterJig.RequestSpecSheetFile = filenameRequestSpecSheet;
                    RegisterJig.SpecSheetFile = filenameSpecSheet;

                }
                else
                {
                    filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                    filenameDrawing = filenameDrawing.Replace(':', '_');
                    filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                    String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                    File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                    filenameEstimateCost = RegisterJig.JIG_CODE.Replace('-', '_');
                    filenameEstimateCost = filenameEstimateCost.Replace(':', '_');
                    filenameEstimateCost = "EstimatCost_" + filenameEstimateCost + "_REV" + RegisterJig.REV + ".pdf";
                    String[] arrBase64_3 = RegisterJig.EstimateCostFile.Split(',');
                    File.WriteAllBytes(pathPdf + "FileEstCost" + "/" + filenameEstimateCost, Convert.FromBase64String(arrBase64_3[1]));
                }



                RegisterJig.DrawingFile = filenameDrawing;
                RegisterJig.DesignReviewFile = filenameDesignReview;
                RegisterJig.EstimateCostFile = filenameEstimateCost;
                RegisterJig.InspectionStandardFile = filenameInspectionStandard;
                RegisterJig.RequestSpecSheetFile = filenameRequestSpecSheet;


                CheckLogin _checklogin = new CheckLogin();

                var brand = _checklogin.CheckBrandLogin(RegisterJig.CHECKED).Rows[0]["POSITION_ID"].ToString();

                if (brand == "J4")
                {
                    RegisterJig.J4CHECK_BY = RegisterJig.CHECKED;
                    if (RegisterJig.TYPE_ATTACH == "1")// Cht Design
                    {
                        RegisterJig.STATUS = "Prepared";
                    }
                    else if (RegisterJig.TYPE_ATTACH == "2")// Oversea Design
                    {
                        RegisterJig.STATUS = "Prepared";
                    }
                    else if (RegisterJig.TYPE_ATTACH == "3")// Supplier Design
                    {
                        RegisterJig.STATUS = "J3Checked";
                    }
                    ret = UpdateRegister.RegisterJ4(RegisterJig, filenamePdf);
                }
                else if (brand == "J3")
                {
                    RegisterJig.STATUS = "Prepared";
                    ret = UpdateRegister.RegisterJ3(RegisterJig, filenamePdf);
                }


            }
            catch (Exception ex)
            {
                ret = ex.Message.ToString();
            }

            return ret;
        }
    }
}