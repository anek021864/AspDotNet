using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Net;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Runtime.InteropServices;
using System.Security.Principal;
using System.Configuration;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Design
{

    public class ImpersonateException : Exception
    {
        public ImpersonateException(string Message) : base(Message)
        {

        }
    }

    public class Impersonate : IDisposable
    {
        private const int LOGON32_LOGON_INTERACTIVE = 2;
        private const int LOGON32_PROVIDER_DEFAULT = 0;
        #region windows API calls
        [DllImport("advapi32.dll")]
        private static extern int LogonUserA(String lpszUserName,
            String lpszDomain,
            String lpszPassword,
            int dwLogonType,
            int dwLogonProvider,
            ref IntPtr phToken);
        [DllImport("advapi32.dll", CharSet = CharSet.Auto, SetLastError = true)]
        private static extern int DuplicateToken(IntPtr hToken,
            int impersonationLevel,
            ref IntPtr hNewToken);

        [DllImport("advapi32.dll", CharSet = CharSet.Auto, SetLastError = true)]
        private static extern bool RevertToSelf();

        [DllImport("kernel32.dll", CharSet = CharSet.Auto)]
        private static extern bool CloseHandle(IntPtr handle);
        #endregion

        readonly WindowsImpersonationContext impersonationContext;

        public Impersonate(string userName, string domain, string password)
        {
            IntPtr token = IntPtr.Zero;
            IntPtr tokenDuplicate = IntPtr.Zero;
            // firstly force any current Impersonation to revert to the default security context  
            if (RevertToSelf())
            {
                // Call the LogonUserA to authenticate the user and get the users token
                if (LogonUserA(userName, domain, password, LOGON32_LOGON_INTERACTIVE,
                    LOGON32_PROVIDER_DEFAULT, ref token) != 0)
                {

                    //The DuplicateToken function creates an impersonation token which can be used when creating a new windows identity 
                    if (DuplicateToken(token, 2, ref tokenDuplicate) != 0)
                    {
                        WindowsIdentity tempWindowsIdentity;
                        tempWindowsIdentity = new WindowsIdentity(tokenDuplicate);
                        impersonationContext = tempWindowsIdentity.Impersonate();
                        // we have the impersonationContext so we can close the handles to the tokens
                        if (impersonationContext != null)
                        {
                            CloseHandle(token);
                            CloseHandle(tokenDuplicate);
                        }
                    }
                    else
                    {
                        if (token != IntPtr.Zero)
                            CloseHandle(token);
                        if (tokenDuplicate != IntPtr.Zero)
                            CloseHandle(tokenDuplicate);
                        throw new ImpersonateException(string.Format("Impersonation Failed - DuplicateToken ({0})", userName));
                    }
                }
                else
                {
                    if (token != IntPtr.Zero)
                        CloseHandle(token);
                    throw new ImpersonateException(string.Format("Impersonation Failed - LogonUserA ({0})", userName));
                }
            }
            else
            {
                throw new ImpersonateException("Impersonation Failed - RevertToSelf");
            }
        }
        public void Dispose()
        {
            impersonationContext.Undo();
        }
    }
    public partial class ApproveRegister : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetDatWaitApproveRegister(String Dep, String WC)
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetWaitApproveRegister(Dep, WC), Formatting.Indented);
            return data;
        }
        //[WebMethod]
        //public static String __AjaxApproveRegister(String JigCode, String Status, String ApproveBy)
        //{
        //    Model.Register.ApproveRegister ApproveRegister = new Model.Register.ApproveRegister();
        //    var data = ApproveRegister.Approve(JigCode, Status, ApproveBy);
        //    return data;
        //}

        [WebMethod]
        public static String AjaxApproveRegister(Entitry.RegisterJig RegisterJig)
        {

            //WebClient client = new WebClient();
            // ตั้งค่าชื่อผู้ใช้และรหัสผ่าน
            var username = "C024554";
            var password = "noona1001**";

            var userRA = ConfigurationManager.ConnectionStrings["UserRA"].ToString();// เรียก String จาก ไฟล์ Webconfig
            var passRA = ConfigurationManager.ConnectionStrings["PassRA"].ToString();// เรียก String จาก ไฟล์ Webconfig

            var userHT = ConfigurationManager.ConnectionStrings["UserHT"].ToString();// เรียก String จาก ไฟล์ Webconfig
            var passHT = ConfigurationManager.ConnectionStrings["PassHT"].ToString();// เรียก String จาก ไฟล์ Webconfig


            //client.Credentials = new NetworkCredential(username, password);

            String pathPdf = HttpContext.Current.Server.MapPath("~/content/");
            String filenameDrawing = string.Empty;
            String filenameDesignReview = string.Empty;
            String filenameSpecSheet = string.Empty;
            var ret = "";
            try
            {

                //filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                //filenameDrawing = filenameDrawing.Replace(':', '_');
                //filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                //String[] arrBase64_11 = RegisterJig.DrawingFile.Split(',');
                //File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_11[1]));

                //filenameDesignReview = RegisterJig.JIG_CODE.Replace('-', '_');
                //filenameDesignReview = filenameDesignReview.Replace(':', '_');
                //filenameDesignReview = "DesignReview_" + filenameDesignReview + "_REV" + RegisterJig.REV + ".pdf";
                //String[] arrBase64_21 = RegisterJig.DesignReviewFile.Split(',');
                //File.WriteAllBytes(pathPdf + "FileDesignReview" + "/" + filenameDesignReview, Convert.FromBase64String(arrBase64_21[1]));


                if (HttpContext.Current.Session["WC"].ToString() == "N560")
                {
                    username = userRA;
                    password = passRA;
                }
                else
                {
                    username = userHT;
                    password = passHT;
                }


                if (RegisterJig.WCCODE == "N560" || RegisterJig.WCCODE == "5600")
                {
                    //filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                    //filenameDrawing = filenameDrawing.Replace(':', '_');
                    //filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                    //String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                    //File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                    if (RegisterJig.TYPE_ATTACH == "1")// Cht Design
                    {

                        filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameDrawing = filenameDrawing.Replace(':', '_');
                        filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                        NetworkCredential Con = new NetworkCredential(username, password, "CHT-DM");
                        using (new Impersonate(Con.UserName, Con.Domain, Con.Password))
                        {
                            string path = "";
                            if (HttpContext.Current.Session["WC"].ToString() == "N560")
                            {
                                 path = @"\\it-dwg-sv\DRAWING\N560\=001=Drawing_PDF_Approved\" + DateTime.Now.ToString("yyyy") + " PDF Drawing Approved" + @"\" + RegisterJig.MODEL + @"\" + RegisterJig.JIGTYPE + @"\" + RegisterJig.JIG_NAME;

                            }
                            else
                            {
                                path = @"\\It-dwg-sv\drawing\5600\Drawing Scan\Jig & Tool\" + RegisterJig.MODEL + @"\" + RegisterJig.JIGTYPE + @"\" + RegisterJig.JIG_NAME;
                            }
                            if (!Directory.Exists(path))
                            {
                                Directory.CreateDirectory(path);
                            }

                            File.WriteAllBytes(@path + @"\" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));
                        }


                        filenameDesignReview = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameDesignReview = filenameDesignReview.Replace(':', '_');
                        filenameDesignReview = "DesignReview_" + filenameDesignReview + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_2 = RegisterJig.DesignReviewFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileDesignReview" + "/" + filenameDesignReview, Convert.FromBase64String(arrBase64_2[1]));
                        RegisterJig.DrawingFile = filenameDrawing;
                        RegisterJig.DesignReviewFile = filenameDesignReview;
                        RegisterJig.STATUS = "Approved";


                    }
                    else if (RegisterJig.TYPE_ATTACH == "2")// Oversea Design
                    {

                        filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameDrawing = filenameDrawing.Replace(':', '_');
                        filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                        RegisterJig.STATUS = "Checked";
                    }
                    else if (RegisterJig.TYPE_ATTACH == "3")// Supplier Design
                    {

                        filenameSpecSheet = RegisterJig.JIG_CODE.Replace('-', '_');
                        filenameSpecSheet = filenameSpecSheet.Replace(':', '_');
                        filenameSpecSheet = "Spec_" + filenameSpecSheet + "_REV" + RegisterJig.REV + ".pdf";
                        String[] arrBase64_1 = RegisterJig.SpecSheetFile.Split(',');
                        File.WriteAllBytes(pathPdf + "FileDesignSpecSheet" + "/" + filenameSpecSheet, Convert.FromBase64String(arrBase64_1[1]));


                        RegisterJig.SpecSheetFile = filenameSpecSheet;
                       // RegisterJig.DesignReviewFile = filenameDesignReview;
                        RegisterJig.STATUS = "Approved";
                         
                    }
                    RegisterJig.STATUS = "Approved";
                }
                else
                {
                    filenameDrawing = RegisterJig.JIG_CODE.Replace('-', '_');
                    filenameDrawing = filenameDrawing.Replace(':', '_');
                    filenameDrawing = "Drawing_" + filenameDrawing + "_REV" + RegisterJig.REV + ".pdf";
                    String[] arrBase64_1 = RegisterJig.DrawingFile.Split(',');
                    File.WriteAllBytes(pathPdf + "FileDrawing" + "/" + filenameDrawing, Convert.FromBase64String(arrBase64_1[1]));

                    RegisterJig.DrawingFile = filenameDrawing;
                   // RegisterJig.DesignReviewFile = filenameDesignReview;
                    RegisterJig.STATUS = "Approved";

                }
                // Model.Register.AttachDrawing AttachDrawing = new Model.Register.AttachDrawing();

                Model.Register.ApproveRegister ApproveRegister = new Model.Register.ApproveRegister();
                ret = ApproveRegister.Approve(RegisterJig.JIG_CODE, RegisterJig.STATUS, RegisterJig.APPROVED,RegisterJig.DT_M1CHECK);


            }
            catch (Exception ex)
            {
                ret = ex.Message.ToString();
            }
            return ret;
        }
        [WebMethod]
        public static String AjaxRejectRegister(String JigCode, String Status, String Remark)
        {
            Model.Register.RejectRegister RejectRegister = new Model.Register.RejectRegister();
            return RejectRegister.Reject(JigCode, Status, Remark);
        }
    }
}