using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.PRIssue
{
    public partial class InputPRNumber : System.Web.UI.Page
    {
        DataTable dt = new DataTable();
        DataTable dtPr = new DataTable();
  

        protected void Page_Load(object sender, EventArgs e)
        {
             
        }

        protected void btnUploadPRNumber_Click(object sender, EventArgs e)
        {
            Model.IssuePR.SetPRNumber SetPRNumber = new Model.IssuePR.SetPRNumber();
            if (this.FileUpload1.HasFile && FileUpload1.PostedFile.FileName.Contains("UploadChamp2"))
            {
                this.FileUpload1.SaveAs(Server.MapPath("~/FilePR/" + FileUpload1.FileName));
                dt = Model.IssuePR.ExcelSelect.Excel(Server.MapPath("~/FilePR/" + FileUpload1.FileName));
                if (dt != null)
                {

                    bool checkDuplicate = false;
                    for (int i = 19; i < dt.Rows.Count; i++)
                    {
                        if (SetPRNumber.CheckDuplicatePRNumber(dt.Rows[i][7].ToString().ToString().Trim()).Rows.Count > 0)
                        {
                            MessageBox.Show(this.Page, "PR duplicate");
                            checkDuplicate = true;
                            break;
                        }
                    }


                    if (!checkDuplicate)
                    {
                        bool check = false;
                        for (int i = 19; i < dt.Rows.Count; i++)
                        {
                            string t1 = dt.Rows[i][0].ToString();
                            string t2 = dt.Rows[i][3].ToString();
                            string Phase = dt.Rows[i][74].ToString();
                            if (t1 != "")
                            {
                                if (Phase == "MT1")
                                {
                                    if (dt.Rows[i][7].ToString() != String.Empty)
                                    {
                                        SetPRNumber.PRNumber(dt.Rows[i][73].ToString(), dt.Rows[i][7].ToString(), "PR");
                                        check = true;
                                    }
                                }
                                else if (Phase == "MT2")
                                {
                                    if (dt.Rows[i][21].ToString() != String.Empty)
                                    {
                                        SetPRNumber.PRNumber(dt.Rows[i][73].ToString(), dt.Rows[i][21].ToString(), "PR");
                                        check = true;
                                    }
                                }
                                else if (Phase == "MP")
                                {
                                    if (dt.Rows[i][35].ToString() != String.Empty)
                                    {
                                        SetPRNumber.PRNumber(dt.Rows[i][73].ToString(), dt.Rows[i][35].ToString(), "PR");
                                        check = true;
                                    }
                                }
                            }
                            else
                            {

                                break;
                            }
                        }
                        MessageBox.Show(this.Page, "Upload success");
                    }

                }
                else
                {

                }
                FileInfo FileIn = new FileInfo(Server.MapPath("~/FilePR/" + FileUpload1.FileName));
                if (FileIn.Exists)
                {
                    FileIn.Delete();

                }
                else
                {
                    MessageBox.Show(this.Page, "Delete fail");
                }

            }
        }

        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            Response.Redirect("../../View/PRIssue/InputPRNumber.aspx");
        }

        protected void btnUploadPRNumberSpare_Click(object sender, EventArgs e)
        {
            Model.IssuePR.SetPRNumber SetPRNumber = new Model.IssuePR.SetPRNumber();
            if (this.FileUpload2.HasFile && FileUpload2.PostedFile.FileName.Contains("UploadChamp2"))
            {
                this.FileUpload2.SaveAs(Server.MapPath("~/FilePR/" + FileUpload2.FileName));
                dt = Model.IssuePR.ExcelSelect.Excel(Server.MapPath("~/FilePR/" + FileUpload2.FileName));
                if (dt != null)
                {
                    bool checkDuplicate = false;
                    for (int i = 19; i < dt.Rows.Count; i++)
                    {
                        if (SetPRNumber.CheckDuplicatePRNumberSparePart(dt.Rows[i][7].ToString().ToString().Trim()).Rows.Count > 0)
                        {
                            MessageBox.Show(this.Page, "PR duplicate");
                            checkDuplicate = true;
                            break;
                        }
                    }
                    if (!checkDuplicate)
                    {
                        bool check = false;
                        for (int i = 19; i < dt.Rows.Count; i++)
                        {
                            string t1 = dt.Rows[i][0].ToString();
                            string t2 = dt.Rows[i][3].ToString();
                            string Phase = dt.Rows[i][74].ToString();

                            if (t1 != "")
                            {
                                if (dt.Rows[i][7].ToString() != String.Empty)
                                {
                                    SetPRNumber.PRNumberSpare(dt.Rows[i][73].ToString(), dt.Rows[i][7].ToString(), "PR");
                                    check = true;
                                }
                                //if (Phase == "MT1")
                                //{
                                //    if (dt.Rows[i][7].ToString() != String.Empty)
                                //    {
                                //        SetPRNumber.PRNumberSpare(dt.Rows[i][73].ToString(), dt.Rows[i][7].ToString(), "PR");
                                //        check = true;
                                //    }
                                //}
                                //else if (Phase == "MT2")
                                //{
                                //    if (dt.Rows[i][21].ToString() != String.Empty)
                                //    {
                                //        SetPRNumber.PRNumberSpare(dt.Rows[i][73].ToString(), dt.Rows[i][21].ToString(), "PR");
                                //        check = true;
                                //    }
                                //}
                                //else if (Phase == "MP")
                                //{
                                //    if (dt.Rows[i][35].ToString() != String.Empty)
                                //    {
                                //        SetPRNumber.PRNumberSpare(dt.Rows[i][73].ToString(), dt.Rows[i][35].ToString(), "PR");
                                //        check = true;
                                //    }
                                //}
                            }
                            else
                            {

                                break;
                            }

                        }
                        MessageBox.Show(this.Page, "Upload success");
                    }
                }
                else
                {

                }
                FileInfo FileIn = new FileInfo(Server.MapPath("~/FilePR/" + FileUpload1.FileName));
                if (FileIn.Exists)
                {
                    FileIn.Delete();

                }
                else
                {
                    MessageBox.Show(this.Page, "Delete fail");
                }

            }
        }
        //protected void btnUploadTemp_Click(object sender, EventArgs e)
        //{
        //    this.FileUpload3.SaveAs(Server.MapPath("~/FilePR/" + FileUpload3.FileName));
        //    DataTable dtTemp = new DataTable();
        //    dtTemp = Model.IssuePR.ExcelSelect.Excel(Server.MapPath("~/FilePR/" + FileUpload3.FileName));
        //}
    }

    public static class MessageBox
    {
        public static void Show(this Page Page, String Message)
        {
            Page.ClientScript.RegisterStartupScript(
               Page.GetType(),
               "MessageBox",
               "<script language='javascript'>alert('" + Message + "');</script>"
            );
        }
    }
}