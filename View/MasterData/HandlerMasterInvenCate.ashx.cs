using OfficeOpenXml;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.View.MasterData
{
    /// <summary>
    /// Summary description for HandlerMasterInvenCate
    /// </summary>
    public class HandlerMasterInvenCate : IHttpHandler
    {
        public void ProcessRequest(HttpContext context)
        {
            try
            {
                HttpPostedFile file = context.Request.Files[0];
                using (MemoryStream ms = new MemoryStream())
                {
                    file.InputStream.CopyTo(ms);
                    // If you are a commercial business and have
                    // purchased commercial licenses use the static property
                    // LicenseContext of the ExcelPackage class:
                    ExcelPackage.LicenseContext = LicenseContext.Commercial;
                    // If you use EPPlus in a noncommercial context
                    // according to the Polyform Noncommercial license:
                    ExcelPackage.LicenseContext = LicenseContext.NonCommercial;
                    List<Model.Register.Register> _listRegister = new List<Model.Register.Register>();

                    using (ExcelPackage package = new ExcelPackage(ms))
                    {
                        // Do something with the ExcelPackage object
                        // For example, get the value of cell A1 on the first worksheet
                        ExcelWorksheet worksheet = package.Workbook.Worksheets[0];


                        var i = 12;
                        while (true)
                        {
                            if (worksheet.Cells[i, 3].Text.ToString() == string.Empty)
                            {
                                break;
                            }
                            _listRegister.Add(new Model.Register.Register());
                            _listRegister[i - 12].JIG_CODE = worksheet.Cells[i, 3].Text.ToString();
                            _listRegister[i - 12].INVEN_CATG = worksheet.Cells[i, 2].Text.ToString();

                            i++;
                        }


                        Model.Register.UpdateRegister UpdateRegister = new Model.Register.UpdateRegister();
                        UpdateRegister.updateInventoryCatgory(_listRegister);


                        //object value = worksheet.Cells["A1"].Value;
                    }
                }



                context.Response.Write("completed");

            }
            catch (Exception ex)
            {
                context.Response.Write("Error: " + ex.Message);
            }
        }

        public bool IsReusable
        {
            get
            {
                return false;
            }
        }
    }
}