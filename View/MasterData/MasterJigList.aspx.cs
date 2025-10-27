using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.MasterData
{
    public partial class MasterJigList : System.Web.UI.Page
    {
        Model.Master.JigList.JigList ObjJigList = new Model.Master.JigList.JigList();
        DataTable dt_jig = new DataTable();
        DataTable dt = new DataTable();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                setJiglist();
            }
        }

        protected void BtnUploadExcel_Click(object sender, EventArgs e)
        {

            if (RadTabelName.SelectedValue != string.Empty)
            {
                #region
                if (this.FileUpload1.HasFile)
                {
                    if (ObjJigList.DeleteJigList(RadTabelName.SelectedValue.ToString()))
                    {
                        string[] sub = null;
                        dt_jig.Columns.Add("Catgories");
                        dt_jig.Columns.Add("JigName");
                        dt_jig.Columns.Add("JigCode");
                        dt_jig.Columns.Add("D92");
                        dt_jig.Columns.Add("D93");
                        dt_jig.Columns.Add("D94");
                        dt_jig.Columns.Add("D95");
                        dt_jig.Columns.Add("D92Mt2");
                        dt_jig.Columns.Add("D93Mt2");
                        dt_jig.Columns.Add("D94Mt2");
                        dt_jig.Columns.Add("D95Mt2");
                        dt_jig.Columns.Add("Total");
                        dt_jig.Columns.Add("Rank");

                        this.FileUpload1.SaveAs(Server.MapPath("~/content/TempFile/" + FileUpload1.FileName));
                        dt = Model.Master.JigList.JigList.ExcelSelect(Server.MapPath("~/content/TempFile/" + FileUpload1.FileName));

                        // dt = CSImportJIiglist.ExcelSelect(FileUpload1.PostedFile.FileName);

                        for (int i = 0; i < dt.Rows.Count; i++)
                        {
                            
                            Entitry.Master.JigList EntityJigList = new Entitry.Master.JigList();
                            if (dt.Rows[i][5].ToString() != "" && dt.Rows[i][2].ToString() != "")
                            {

                                if (dt.Rows[i][5].ToString().Contains("XXXX")) { 
                                
                                }
                                else
                                {
                                    EntityJigList.CATGORY = dt.Rows[i][1].ToString();
                                    EntityJigList.SUBCATGORY = dt.Rows[i][2].ToString();
                                    EntityJigList.JIG_NAME = dt.Rows[i][4].ToString();
                                    EntityJigList.JIG_CODE = dt.Rows[i][5].ToString();
                                    EntityJigList.JIGRANK = dt.Rows[i][20].ToString();
                                    EntityJigList.REV = dt.Rows[i][23].ToString();
                                    ObjJigList.InsertJigList(EntityJigList, RadTabelName.SelectedValue);
                                }
                            }
                        }
                    }
                }

                FileInfo FileIn = new FileInfo(Server.MapPath("~/content/TempFile/" + FileUpload1.FileName));
                if (FileIn.Exists)
                {
                    FileIn.Delete();
                     
                    HttpContext.Current.Response.Write("<script>alert('Success');</script>");
                }
                else
                {
                    HttpContext.Current.Response.Write("<script>alert('Delete fail');</script>");
                    
                }

                #endregion
            }
            else
            {
                HttpContext.Current.Response.Write("<script>alert('Please select TableName !!!!!!!!!!!!!');</script>");    
                
            }
        }
        private void setJiglist()
        {
            DataTable dtJiglist = new DataTable(); 
            dtJiglist = ObjJigList.SelectTable_name(); 
            RadTabelName.DataSource = dtJiglist;
            RadTabelName.DataValueField = "table_name";
            RadTabelName.DataTextField = "table_name";
            RadTabelName.DataBind();
        }
    }
}