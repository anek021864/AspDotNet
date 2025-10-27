using OfficeOpenXml;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using JIGCTRLONLINE_PHASE2_NEW.Model.ControlBudget;

namespace JIGCTRLONLINE_PHASE2_NEW.View.ControlBudget
{
    /// <summary>
    /// Summary description for Handler2
    /// </summary>
    public class Handler2 : IHttpHandler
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

                    using (ExcelPackage package = new ExcelPackage(ms))
                    {
                        // Do something with the ExcelPackage object
                        // For example, get the value of cell A1 on the first worksheet
                        ExcelWorksheet worksheet = package.Workbook.Worksheets[0];


                        var i = 2;
                        while (true)
                        {
                            if (worksheet.Cells[i, 3].Text.ToString() == string.Empty)
                            {
                                break;
                            }
                            EntityBudget EntityBudget = new EntityBudget();
                            EntityBudget.YEAR_BUDGET = worksheet.Cells[i, 3].Text.ToString();
                            EntityBudget.Model = worksheet.Cells[i, 4].Text.ToString(); 
                            EntityBudget.BUDGET_CODE = worksheet.Cells[i, 5].Text.ToString();
                            EntityBudget.M01P = worksheet.Cells[i, 7].Text.ToString();
                            EntityBudget.M02P = worksheet.Cells[i, 10].Text.ToString();
                            EntityBudget.M03P = worksheet.Cells[i, 13].Text.ToString();
                            EntityBudget.M04P = worksheet.Cells[i, 16].Text.ToString();
                            EntityBudget.M05P = worksheet.Cells[i, 19].Text.ToString();
                            EntityBudget.M06P = worksheet.Cells[i, 22].Text.ToString();
                            EntityBudget.M07P = worksheet.Cells[i, 25].Text.ToString();
                            EntityBudget.M08P = worksheet.Cells[i, 28].Text.ToString();
                            EntityBudget.M09P = worksheet.Cells[i, 31].Text.ToString();
                            EntityBudget.M10P = worksheet.Cells[i, 34].Text.ToString();
                            EntityBudget.M11P = worksheet.Cells[i, 37].Text.ToString();
                            EntityBudget.M12P = worksheet.Cells[i, 40].Text.ToString();

                            Model.ControlBudget.Budget Budget = new Model.ControlBudget.Budget();
                            var data = Budget.PlaningBudgetExpend(EntityBudget);

                            i++;
                        }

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