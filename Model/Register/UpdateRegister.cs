using JIGCTRLONLINE_PHASE2_NEW.View.Order;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Register
{
    public class UpdateRegister
    {


        public string updateInventoryCatgory(List<Model.Register.Register> _listRegister)
        {
            string ret;
            OracleTransaction tran = null;
            StringBuilder sb = new StringBuilder();
            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            try
            {
                sb.Remove(0, sb.Length);
                sb.Append(" UPDATE T_STJIG_CENTER SET INVEN_CATG=:INVEN_CATG WHERE JIG_CODE =: JIG_CODE"); 
                foreach (var data in _listRegister)
                {
                    using (OracleCommand com = new OracleCommand(string.Format(sb.ToString()), con))
                    {
                        com.Parameters.Add(":INVEN_CATG", OracleDbType.Varchar2).Value = data.INVEN_CATG;
                        com.Parameters.Add(":JIG_CODE", OracleDbType.Varchar2).Value = data.JIG_CODE;
                        com.ExecuteNonQuery();
                    };
                }
                ret = "completed";
            }
            catch (Exception ex)
            {
                tran.Rollback();
                ret = ex.Message.ToString();
            }
            finally {
                tran.Commit();
                con.Close();
            }


            return ret;
        }

        public String RegisterJ3(Entitry.RegisterJig RegisterJig,String EstFileName)
        { 
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"UPDATE t_stjig_center SET 
                                                jig_name = :jig_name, 
                                                rev=:rev,
                                                jigrank =:jigrank,
                                                prepared=:prepared,
                                                Modifier=:modifier,
                                                modifydate=:modifydate,
                                                dateprepared=:dateprepared,
                                                drawing=:drawing,
                                                status=:status,
                                                CHECKED =:CHECKED,
                                                DATECHECK=:DATECHECK,
                                                DATEAPPROVE=:DATEAPPROVE,
                                                APPROVE = :APPROVE, 
                                                DESIGNER =:DESIGNER ,
                                                TYPE_REGISTER =:TYPE_REGISTER,
                                                TYPE_ATTACH =:TYPE_ATTACH,
                                                MODEL =:MODEL, 
                                                JIG_COMBO=:JIG_COMBO,
                                                DESIGN_TIME=:DESIGN_TIME,
                                                COST3D =: COST3D,
                                                COST2D =: COST2D,
                                                DESIGN_COST =:DESIGN_COST,
                                                CPQ =:CPQ,
                                                DESIGN_REVIEW =:DESIGN_REVIEW,
                                                REQUEST_SPEC =:REQUEST_SPEC,
                                                INS_FILE =:INS_FILE,
                                                SPECSHEET_FILE=:SPECSHEET_FILE,
                                                INVEN_CATG =:INVEN_CATG,
                                                TYPE_PRODUCT =:TYPE_PRODUCT,
                                                LABEL_SIZE =: LABEL_SIZE,
                                                LABEL_ATTACH =: LABEL_ATTACH,
                                                JIGTYPE =:JIGTYPE
                                            
                         WHERE jig_code= '" + RegisterJig.JIG_CODE+"'";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":jig_name", OracleDbType.Varchar2).Value = RegisterJig.JIG_NAME;
                    com.Parameters.Add(":rev", OracleDbType.Varchar2).Value = RegisterJig.REV;
                    com.Parameters.Add(":jigrank", OracleDbType.Varchar2).Value = RegisterJig.JIGRANK;
                    com.Parameters.Add(":prepared", OracleDbType.Varchar2).Value = RegisterJig.PREPARED;
                    com.Parameters.Add(":Modifier", OracleDbType.Varchar2).Value = RegisterJig.MODIFIER;
                    com.Parameters.Add(":modifydate", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":dateprepared", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":drawing", OracleDbType.Varchar2).Value = RegisterJig.DrawingFile;
                    com.Parameters.Add(":status", OracleDbType.Varchar2).Value = RegisterJig.STATUS;
                    com.Parameters.Add(":CHECKED", OracleDbType.Varchar2).Value = RegisterJig.CHECKED;
                    com.Parameters.Add(":DATECHECK", OracleDbType.Varchar2).Value = "";
                    com.Parameters.Add(":DATEAPPROVE", OracleDbType.Varchar2).Value = "";
                    com.Parameters.Add(":APPROVE", OracleDbType.Varchar2).Value = "";
                    com.Parameters.Add(":DESIGNER", OracleDbType.Varchar2).Value = RegisterJig.DESIGNER;


                   // com.Parameters.Add(":ECN_CATGORY", OracleDbType.Varchar2).Value = RegisterJig.ECN_CATGORY;
                   // com.Parameters.Add(":REASON_ECN", OracleDbType.Varchar2).Value = RegisterJig.REASON_ECN;
                    com.Parameters.Add(":TYPE_REGISTER", OracleDbType.Varchar2).Value = RegisterJig.TYPE_REGISTER;
                    com.Parameters.Add(":TYPE_ATTACH", OracleDbType.Varchar2).Value = RegisterJig.TYPE_ATTACH;
                    //com.Parameters.Add(":ECN_DESIGN_TIME", OracleDbType.Varchar2).Value = RegisterJig.ECN_DESIGN_TIME;
                    //com.Parameters.Add(":ECN_DESIGN_COST", OracleDbType.Varchar2).Value = RegisterJig.ECN_DESIGN_COST;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = RegisterJig.MODEL;
                    com.Parameters.Add(":JIG_COMBO", OracleDbType.Varchar2).Value = RegisterJig.JIG_COMBO;
                    com.Parameters.Add(":DESIGN_TIME", OracleDbType.Varchar2).Value = RegisterJig.DESIGN_TIME;
                    com.Parameters.Add(":COST3D", OracleDbType.Varchar2).Value = RegisterJig.COST3D;
                    com.Parameters.Add(":COST2D", OracleDbType.Varchar2).Value = RegisterJig.COST2D;
                    com.Parameters.Add(":DESIGN_COST", OracleDbType.Varchar2).Value = RegisterJig.DESIGN_COST;
                    
                    com.Parameters.Add(":CPQ", OracleDbType.Varchar2).Value = RegisterJig.EstimateCostFile;
                    com.Parameters.Add(":DESIGN_REVIEW", OracleDbType.Varchar2).Value = RegisterJig.DesignReviewFile;
                    com.Parameters.Add(":REQUEST_SPEC", OracleDbType.Varchar2).Value = RegisterJig.RequestSpecSheetFile;
                    com.Parameters.Add(":INS_FILE", OracleDbType.Varchar2).Value = RegisterJig.InspectionStandardFile;
                    com.Parameters.Add(":SPECSHEET_FILE", OracleDbType.Varchar2).Value = RegisterJig.SpecSheetFile;
                    com.Parameters.Add(":INVEN_CATG", OracleDbType.Varchar2).Value = RegisterJig.INVEN_CATG;
                    com.Parameters.Add(":TYPE_PRODUCT", OracleDbType.Varchar2).Value = RegisterJig.TYPE_PRODUCT;
                    com.Parameters.Add(":LABEL_SIZE", OracleDbType.Varchar2).Value = RegisterJig.LABEL_SIZE;
                    com.Parameters.Add(":LABEL_ATTACH", OracleDbType.Varchar2).Value = RegisterJig.LABEL_ATTACH;
                    com.Parameters.Add(":JIGTYPE", OracleDbType.Varchar2).Value = RegisterJig.JIGTYPE;
                    
                    com.ExecuteNonQuery();
                };

               

                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message; }
            finally { con.Close(); }

            

            
        }
        public String RegisterJ4(Entitry.RegisterJig RegisterJig, String EstFileName)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            //strSQL = @"UPDATE t_stjig_center SET 
            //                                    jig_name = :jig_name, 
            //                                    rev=:rev,
            //                                    jigrank =:jigrank,
            //                                    prepared=:prepared,
            //                                    Modifier=:modifier,
            //                                    modifydate=:modifydate,
            //                                    dateprepared=:dateprepared,
            //                                    drawing=:drawing,
            //                                    status=:status,
            //                                    CHECKED =:CHECKED,
            //                                    J4CHECK_BY =:J4CHECK_BY,
            //                                    DATE_J4CHECK =: DATE_J4CHECK,
            //                                    DATECHECK=:DATECHECK,
            //                                    DATEAPPROVE=:DATEAPPROVE,
            //                                    APPROVE = :APPROVE, 
            //                                    DESIGNER =:DESIGNER ,
            //                                    ECN_CATGORY =:ECN_CATGORY,
            //                                    REASON_ECN =:REASON_ECN,
            //                                    TYPE_REGISTER =:TYPE_REGISTER,
            //                                    TYPE_ATTACH =:TYPE_ATTACH,
            //                                    ECN_DESIGN_COST =:ECN_DESIGN_COST,
            //                                    MODEL =:MODEL, 
            //                                    CPQ =:CPQ,
            //                                    DESIGN_REVIEW =:DESIGN_REVIEW,
            //                                    REQUEST_SPEC =:REQUEST_SPEC,
            //                                    INS_FILE =:INS_FILE,
            //                                    SPECSHEET_FILE=:SPECSHEET_FILE
            //             WHERE jig_code= '" + RegisterJig.JIG_CODE + "'";


            strSQL = @"UPDATE t_stjig_center SET 
                                                jig_name = :jig_name, 
                                                rev=:rev,
                                                jigrank =:jigrank,
                                                prepared=:prepared,
                                                Modifier=:modifier,
                                                modifydate=:modifydate,
                                                dateprepared=:dateprepared,
                                                drawing=:drawing,
                                                status=:status,
                                                CHECKED =:CHECKED,
                                                J4CHECK_BY =:J4CHECK_BY,
                                                DATE_J4CHECK =: DATE_J4CHECK,
                                                DATECHECK=:DATECHECK,
                                                DATEAPPROVE=:DATEAPPROVE,
                                                APPROVE = :APPROVE, 
                                                DESIGNER =:DESIGNER ,
                                                TYPE_REGISTER =:TYPE_REGISTER,
                                                TYPE_ATTACH =:TYPE_ATTACH,
                                                MODEL =:MODEL, 
                                                JIG_COMBO=:JIG_COMBO,
                                                DESIGN_TIME=:DESIGN_TIME,
                                                COST3D =: COST3D,
                                                COST2D =: COST2D,
                                                DESIGN_COST =:DESIGN_COST,
                                                CPQ =:CPQ,
                                                DESIGN_REVIEW =:DESIGN_REVIEW,
                                                REQUEST_SPEC =:REQUEST_SPEC,
                                                INS_FILE =:INS_FILE,
                                                SPECSHEET_FILE=:SPECSHEET_FILE,
                                                INVEN_CATG =:INVEN_CATG,
                                                TYPE_PRODUCT =:TYPE_PRODUCT,
                                                LABEL_SIZE =: LABEL_SIZE,
                                                LABEL_ATTACH =: LABEL_ATTACH,
                                                JIGTYPE =:JIGTYPE
                         WHERE jig_code= '" + RegisterJig.JIG_CODE + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    //com.Parameters.Add(":jig_name", OracleDbType.Varchar2).Value = RegisterJig.JIG_NAME;
                    //com.Parameters.Add(":rev", OracleDbType.Varchar2).Value = RegisterJig.REV;
                    //com.Parameters.Add(":jigrank", OracleDbType.Varchar2).Value = RegisterJig.JIGRANK;
                    //com.Parameters.Add(":prepared", OracleDbType.Varchar2).Value = RegisterJig.PREPARED;
                    //com.Parameters.Add(":Modifier", OracleDbType.Varchar2).Value = RegisterJig.MODIFIER;
                    //com.Parameters.Add(":modifydate", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    //com.Parameters.Add(":dateprepared", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    //com.Parameters.Add(":drawing", OracleDbType.Varchar2).Value = RegisterJig.DrawingFile;
                    //com.Parameters.Add(":status", OracleDbType.Varchar2).Value = RegisterJig.STATUS;
                    //com.Parameters.Add(":CHECKED", OracleDbType.Varchar2).Value = "";
                    //com.Parameters.Add(":J4CHECK_BY", OracleDbType.Varchar2).Value = RegisterJig.CHECKED;
                    //com.Parameters.Add(":DATE_J4CHECK", OracleDbType.Varchar2).Value = string.Empty;
                    //com.Parameters.Add(":DATECHECK", OracleDbType.Varchar2).Value = "";
                    //com.Parameters.Add(":DATEAPPROVE", OracleDbType.Varchar2).Value = "";
                    //com.Parameters.Add(":APPROVE", OracleDbType.Varchar2).Value = "";
                    //com.Parameters.Add(":DESIGNER", OracleDbType.Varchar2).Value = RegisterJig.DESIGNER;



                    //com.Parameters.Add(":ECN_CATGORY", OracleDbType.Varchar2).Value = RegisterJig.ECN_CATGORY;
                    //com.Parameters.Add(":REASON_ECN", OracleDbType.Varchar2).Value = RegisterJig.REASON_ECN;
                    //com.Parameters.Add(":TYPE_REGISTER", OracleDbType.Varchar2).Value = RegisterJig.TYPE_REGISTER;
                    //com.Parameters.Add(":TYPE_ATTACH", OracleDbType.Varchar2).Value = RegisterJig.TYPE_ATTACH;
                    ////com.Parameters.Add(":ECN_DESIGN_TIME", OracleDbType.Varchar2).Value = RegisterJig.ECN_DESIGN_TIME;
                    //com.Parameters.Add(":ECN_DESIGN_COST", OracleDbType.Varchar2).Value = RegisterJig.ECN_DESIGN_COST;
                    //com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = RegisterJig.MODEL;
                    ////com.Parameters.Add(":COST3D", OracleDbType.Varchar2).Value = RegisterJig.COST3D;
                    ////com.Parameters.Add(":COST2D", OracleDbType.Varchar2).Value = RegisterJig.COST2D;
                    //com.Parameters.Add(":CPQ", OracleDbType.Varchar2).Value = RegisterJig.EstimateCostFile;
                    //com.Parameters.Add(":DESIGN_REVIEW", OracleDbType.Varchar2).Value = RegisterJig.DesignReviewFile;
                    //com.Parameters.Add(":REQUEST_SPEC", OracleDbType.Varchar2).Value = RegisterJig.RequestSpecSheetFile;
                    //com.Parameters.Add(":INS_FILE", OracleDbType.Varchar2).Value = RegisterJig.InspectionStandardFile;
                    //com.Parameters.Add(":SPECSHEET_FILE", OracleDbType.Varchar2).Value = RegisterJig.SpecSheetFile;

                    com.Parameters.Add(":jig_name", OracleDbType.Varchar2).Value = RegisterJig.JIG_NAME;
                    com.Parameters.Add(":rev", OracleDbType.Varchar2).Value = RegisterJig.REV;
                    com.Parameters.Add(":jigrank", OracleDbType.Varchar2).Value = RegisterJig.JIGRANK;
                    com.Parameters.Add(":prepared", OracleDbType.Varchar2).Value = RegisterJig.PREPARED;
                    com.Parameters.Add(":Modifier", OracleDbType.Varchar2).Value = RegisterJig.MODIFIER;
                    com.Parameters.Add(":modifydate", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":dateprepared", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":drawing", OracleDbType.Varchar2).Value = RegisterJig.DrawingFile;
                    com.Parameters.Add(":status", OracleDbType.Varchar2).Value = RegisterJig.STATUS;
                    com.Parameters.Add(":CHECKED", OracleDbType.Varchar2).Value = "";
                    com.Parameters.Add(":J4CHECK_BY", OracleDbType.Varchar2).Value = RegisterJig.CHECKED;
                    com.Parameters.Add(":DATE_J4CHECK", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":DATECHECK", OracleDbType.Varchar2).Value = "";
                    com.Parameters.Add(":DATEAPPROVE", OracleDbType.Varchar2).Value = "";
                    com.Parameters.Add(":APPROVE", OracleDbType.Varchar2).Value = "";
                    com.Parameters.Add(":DESIGNER", OracleDbType.Varchar2).Value = RegisterJig.DESIGNER;


                    // com.Parameters.Add(":ECN_CATGORY", OracleDbType.Varchar2).Value = RegisterJig.ECN_CATGORY;
                    //com.Parameters.Add(":REASON_ECN", OracleDbType.Varchar2).Value = RegisterJig.REASON_ECN;
                    com.Parameters.Add(":TYPE_REGISTER", OracleDbType.Varchar2).Value = RegisterJig.TYPE_REGISTER;
                    com.Parameters.Add(":TYPE_ATTACH", OracleDbType.Varchar2).Value = RegisterJig.TYPE_ATTACH;
                    //com.Parameters.Add(":ECN_DESIGN_TIME", OracleDbType.Varchar2).Value = RegisterJig.ECN_DESIGN_TIME;
                    //com.Parameters.Add(":ECN_DESIGN_COST", OracleDbType.Varchar2).Value = RegisterJig.ECN_DESIGN_COST;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = RegisterJig.MODEL;
                    com.Parameters.Add(":JIG_COMBO", OracleDbType.Varchar2).Value = RegisterJig.JIG_COMBO;
                    com.Parameters.Add(":DESIGN_TIME", OracleDbType.Varchar2).Value = RegisterJig.DESIGN_TIME;
                    com.Parameters.Add(":COST3D", OracleDbType.Varchar2).Value = RegisterJig.COST3D;
                    com.Parameters.Add(":COST2D", OracleDbType.Varchar2).Value = RegisterJig.COST2D;
                    com.Parameters.Add(":DESIGN_COST", OracleDbType.Varchar2).Value = RegisterJig.DESIGN_COST;

                    com.Parameters.Add(":CPQ", OracleDbType.Varchar2).Value = RegisterJig.EstimateCostFile;
                    com.Parameters.Add(":DESIGN_REVIEW", OracleDbType.Varchar2).Value = RegisterJig.DesignReviewFile;
                    com.Parameters.Add(":REQUEST_SPEC", OracleDbType.Varchar2).Value = RegisterJig.RequestSpecSheetFile;
                    com.Parameters.Add(":INS_FILE", OracleDbType.Varchar2).Value = RegisterJig.InspectionStandardFile;
                    com.Parameters.Add(":SPECSHEET_FILE", OracleDbType.Varchar2).Value = RegisterJig.SpecSheetFile;
                    com.Parameters.Add(":INVEN_CATG", OracleDbType.Varchar2).Value = RegisterJig.INVEN_CATG;
                    com.Parameters.Add(":TYPE_PRODUCT", OracleDbType.Varchar2).Value = RegisterJig.TYPE_PRODUCT;
                    com.Parameters.Add(":LABEL_SIZE", OracleDbType.Varchar2).Value = RegisterJig.LABEL_SIZE;
                    com.Parameters.Add(":LABEL_ATTACH", OracleDbType.Varchar2).Value = RegisterJig.LABEL_ATTACH;
                    com.Parameters.Add(":JIGTYPE", OracleDbType.Varchar2).Value = RegisterJig.JIGTYPE;
                    com.ExecuteNonQuery();
                };



                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message; }
            finally { con.Close(); }




        }


        public String RegisterJ3ECN(Entitry.RegisterJig RegisterJig, String EstFileName)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"UPDATE t_stjig_center SET 
                                                jig_name = :jig_name, 
                                                rev=:rev,
                                                jigrank =:jigrank,
                                                prepared=:prepared,
                                                Modifier=:modifier,
                                                modifydate=:modifydate,
                                                dateprepared=:dateprepared,
                                                drawing=:drawing,
                                                status=:status,
                                                CHECKED =:CHECKED,
                                                DATECHECK=:DATECHECK,
                                                DATEAPPROVE=:DATEAPPROVE,
                                                APPROVE = :APPROVE, 
                                                DESIGNER =:DESIGNER ,
                                                TYPE_REGISTER =:TYPE_REGISTER,
                                                TYPE_ATTACH =:TYPE_ATTACH,
                                                MODEL =:MODEL, 
                                                CPQ =:CPQ,
                                                DESIGN_REVIEW =:DESIGN_REVIEW,
                                                REQUEST_SPEC =:REQUEST_SPEC,
                                                INS_FILE =:INS_FILE,
                                                SPECSHEET_FILE=:SPECSHEET_FILE,
                                                ECN_CATGORY =:ECN_CATGORY,
                                                ECN_DESIGN_COST =:ECN_DESIGN_COST
                         WHERE jig_code= '" + RegisterJig.JIG_CODE + "'";
            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":jig_name", OracleDbType.Varchar2).Value = RegisterJig.JIG_NAME;
                    com.Parameters.Add(":rev", OracleDbType.Varchar2).Value = RegisterJig.REV;
                    com.Parameters.Add(":jigrank", OracleDbType.Varchar2).Value = RegisterJig.JIGRANK;
                    com.Parameters.Add(":prepared", OracleDbType.Varchar2).Value = RegisterJig.PREPARED;
                    com.Parameters.Add(":Modifier", OracleDbType.Varchar2).Value = RegisterJig.MODIFIER;
                    com.Parameters.Add(":modifydate", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":dateprepared", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":drawing", OracleDbType.Varchar2).Value = RegisterJig.DrawingFile;
                    com.Parameters.Add(":status", OracleDbType.Varchar2).Value = RegisterJig.STATUS;
                    com.Parameters.Add(":CHECKED", OracleDbType.Varchar2).Value = RegisterJig.CHECKED;
                    com.Parameters.Add(":DATECHECK", OracleDbType.Varchar2).Value = "";
                    com.Parameters.Add(":DATEAPPROVE", OracleDbType.Varchar2).Value = "";
                    com.Parameters.Add(":APPROVE", OracleDbType.Varchar2).Value = "";
                    com.Parameters.Add(":DESIGNER", OracleDbType.Varchar2).Value = RegisterJig.DESIGNER;
                    com.Parameters.Add(":TYPE_REGISTER", OracleDbType.Varchar2).Value = RegisterJig.TYPE_REGISTER;
                    com.Parameters.Add(":TYPE_ATTACH", OracleDbType.Varchar2).Value = RegisterJig.TYPE_ATTACH;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = RegisterJig.MODEL;
                    com.Parameters.Add(":CPQ", OracleDbType.Varchar2).Value = RegisterJig.EstimateCostFile;
                    com.Parameters.Add(":DESIGN_REVIEW", OracleDbType.Varchar2).Value = RegisterJig.DesignReviewFile;
                    com.Parameters.Add(":REQUEST_SPEC", OracleDbType.Varchar2).Value = RegisterJig.RequestSpecSheetFile;
                    com.Parameters.Add(":INS_FILE", OracleDbType.Varchar2).Value = RegisterJig.InspectionStandardFile;
                    com.Parameters.Add(":SPECSHEET_FILE", OracleDbType.Varchar2).Value = RegisterJig.SpecSheetFile;
                    com.Parameters.Add(":ECN_CATGORY", OracleDbType.Varchar2).Value = RegisterJig.ECN_CATGORY;
                    com.Parameters.Add(":ECN_DESIGN_COST", OracleDbType.Varchar2).Value = RegisterJig.ECN_DESIGN_COST;

                    com.ExecuteNonQuery();
                };



                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message; }
            finally { con.Close(); }




        }
        public String RegisterJ4ECN(Entitry.RegisterJig RegisterJig, String EstFileName)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            //strSQL = @"UPDATE t_stjig_center SET 
            //                                    jig_name = :jig_name, 
            //                                    rev=:rev,
            //                                    jigrank =:jigrank,
            //                                    prepared=:prepared,
            //                                    Modifier=:modifier,
            //                                    modifydate=:modifydate,
            //                                    dateprepared=:dateprepared,
            //                                    drawing=:drawing,
            //                                    status=:status,
            //                                    CHECKED =:CHECKED,
            //                                    J4CHECK_BY =:J4CHECK_BY,
            //                                    DATE_J4CHECK =: DATE_J4CHECK,
            //                                    DATECHECK=:DATECHECK,
            //                                    DATEAPPROVE=:DATEAPPROVE,
            //                                    APPROVE = :APPROVE, 
            //                                    DESIGNER =:DESIGNER ,
            //                                    ECN_CATGORY =:ECN_CATGORY,
            //                                    REASON_ECN =:REASON_ECN,
            //                                    TYPE_REGISTER =:TYPE_REGISTER,
            //                                    TYPE_ATTACH =:TYPE_ATTACH,
            //                                    ECN_DESIGN_COST =:ECN_DESIGN_COST,
            //                                    MODEL =:MODEL, 
            //                                    CPQ =:CPQ,
            //                                    DESIGN_REVIEW =:DESIGN_REVIEW,
            //                                    REQUEST_SPEC =:REQUEST_SPEC,
            //                                    INS_FILE =:INS_FILE,
            //                                    SPECSHEET_FILE=:SPECSHEET_FILE
            //             WHERE jig_code= '" + RegisterJig.JIG_CODE + "'";


            strSQL = @"UPDATE t_stjig_center SET 
                                                jig_name = :jig_name, 
                                                rev=:rev,
                                                jigrank =:jigrank,
                                                prepared=:prepared,
                                                Modifier=:modifier,
                                                modifydate=:modifydate,
                                                dateprepared=:dateprepared,
                                                drawing=:drawing,
                                                status=:status,
                                                CHECKED =:CHECKED,
                                                J4CHECK_BY =:J4CHECK_BY,
                                                DATE_J4CHECK =: DATE_J4CHECK,
                                                DATECHECK=:DATECHECK,
                                                DATEAPPROVE=:DATEAPPROVE,
                                                APPROVE = :APPROVE, 
                                                DESIGNER =:DESIGNER ,
                                                TYPE_REGISTER =:TYPE_REGISTER,
                                                TYPE_ATTACH =:TYPE_ATTACH,
                                                MODEL =:MODEL, 
                                                CPQ =:CPQ,
                                                DESIGN_REVIEW =:DESIGN_REVIEW,
                                                REQUEST_SPEC =:REQUEST_SPEC,
                                                INS_FILE =:INS_FILE,
                                                SPECSHEET_FILE=:SPECSHEET_FILE,
                                                ECN_CATGORY =:ECN_CATGORY,
                                                ECN_DESIGN_COST =:ECN_DESIGN_COST
                         WHERE jig_code= '" + RegisterJig.JIG_CODE + "'";

            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    

                    com.Parameters.Add(":jig_name", OracleDbType.Varchar2).Value = RegisterJig.JIG_NAME;
                    com.Parameters.Add(":rev", OracleDbType.Varchar2).Value = RegisterJig.REV;
                    com.Parameters.Add(":jigrank", OracleDbType.Varchar2).Value = RegisterJig.JIGRANK;
                    com.Parameters.Add(":prepared", OracleDbType.Varchar2).Value = RegisterJig.PREPARED;
                    com.Parameters.Add(":Modifier", OracleDbType.Varchar2).Value = RegisterJig.MODIFIER;
                    com.Parameters.Add(":modifydate", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":dateprepared", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":drawing", OracleDbType.Varchar2).Value = RegisterJig.DrawingFile;
                    com.Parameters.Add(":status", OracleDbType.Varchar2).Value = RegisterJig.STATUS;
                    com.Parameters.Add(":CHECKED", OracleDbType.Varchar2).Value = "";
                    com.Parameters.Add(":J4CHECK_BY", OracleDbType.Varchar2).Value = RegisterJig.CHECKED;
                    com.Parameters.Add(":DATE_J4CHECK", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":DATECHECK", OracleDbType.Varchar2).Value = "";
                    com.Parameters.Add(":DATEAPPROVE", OracleDbType.Varchar2).Value = "";
                    com.Parameters.Add(":APPROVE", OracleDbType.Varchar2).Value = "";
                    com.Parameters.Add(":DESIGNER", OracleDbType.Varchar2).Value = RegisterJig.DESIGNER;
                    com.Parameters.Add(":TYPE_REGISTER", OracleDbType.Varchar2).Value = RegisterJig.TYPE_REGISTER;
                    com.Parameters.Add(":TYPE_ATTACH", OracleDbType.Varchar2).Value = RegisterJig.TYPE_ATTACH;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = RegisterJig.MODEL;
                    com.Parameters.Add(":CPQ", OracleDbType.Varchar2).Value = RegisterJig.EstimateCostFile;
                    com.Parameters.Add(":DESIGN_REVIEW", OracleDbType.Varchar2).Value = RegisterJig.DesignReviewFile;
                    com.Parameters.Add(":REQUEST_SPEC", OracleDbType.Varchar2).Value = RegisterJig.RequestSpecSheetFile;
                    com.Parameters.Add(":INS_FILE", OracleDbType.Varchar2).Value = RegisterJig.InspectionStandardFile;
                    com.Parameters.Add(":SPECSHEET_FILE", OracleDbType.Varchar2).Value = RegisterJig.SpecSheetFile;
                    com.Parameters.Add(":ECN_CATGORY", OracleDbType.Varchar2).Value = RegisterJig.ECN_CATGORY;
                    com.Parameters.Add(":ECN_DESIGN_COST", OracleDbType.Varchar2).Value = RegisterJig.ECN_DESIGN_COST;
                    com.ExecuteNonQuery();
                };



                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message; }
            finally { con.Close(); }




        }

        public String Reject(Entitry.RegisterJig RegisterJig,String FileName)
        {
            OracleTransaction tran = null;
            string strSQL = null;
            strSQL = @"UPDATE t_stjig_center SET 
                                                jig_name =: jig_name,
                                                rev =: rev,
                                                catgory =: catgory,
                                                designer =: designer,
                                                drawing =: drawing,
                                                prepared =: prepared,
                                                checked =: checked,
                                                APPROVE =: APPROVE,
                                                DATECHECK =:DATECHECK,
                                                DATEAPPROVE =: DATEAPPROVE,
                                                status =: status,
                                                dateprepared =: dateprepared,
                                                SUBCATGORY =: SUBCATGORY,
                                                JIGRANK =: JIGRANK,
                                                MAINSUB =: MAINSUB,
                                                JIGTYPE =: JIGTYPE,
                                                DEPCODE =: DEPCODE,
                                                WCCODE =: WCCODE,
                                                JIG_COMBO =: JIG_COMBO,
                                                TYPE_PRODUCT =: TYPE_PRODUCT,
                                                DESIGN_TIME =: DESIGN_TIME,
                                                DESIGN_COST =: DESIGN_COST,
                                                TYPE_ATTACH =: TYPE_ATTACH,
                                                PHASE_REQUEST =: PHASE_REQUEST,
                                                REASON_REQUEST =: REASON_REQUEST,
                                                ECN_CATGORY =: ECN_CATGORY,
                                                REASON_ECN =: REASON_ECN,
                                                TYPE_REGISTER =: TYPE_REGISTER,
                                                ECN_DESIGN_TIME =: ECN_DESIGN_TIME,
                                                ECN_DESIGN_COST =: ECN_DESIGN_COST,
                                                MODEL =: MODEL,
                                                COST3D =: COST3D,
                                                COST2D =: COST2D,
                                                LABEL_SIZE =: LABEL_SIZE,
                                                LABEL_ATTACH =: LABEL_ATTACH,
                                                CPQ =: CPQ,
                                                INVEN_CATG =: INVEN_CATG,
                                                DESIGN_REVIEW =: DESIGN_REVIEW,
                                                REQUEST_SPEC =: REQUEST_SPEC,
                                                INS_FILE =: INS_FILE,
                                                SPECSHEET_FILE =:SPECSHEET_FILE
                                            WHERE jig_code= '" + RegisterJig.JIG_CODE + "'";

           
            var con = CONNECTION.ConnectionDBoracle();
            try
            {

                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":jig_name", OracleDbType.Varchar2).Value = RegisterJig.JIG_NAME;
                    com.Parameters.Add(":rev", OracleDbType.Varchar2).Value = RegisterJig.REV;
                    com.Parameters.Add(":catgory", OracleDbType.Varchar2).Value = RegisterJig.CATGORY;
                    com.Parameters.Add(":designer", OracleDbType.Varchar2).Value = RegisterJig.DESIGNER;
                    com.Parameters.Add(":drawing", OracleDbType.Varchar2).Value = RegisterJig.DrawingFile;
                    com.Parameters.Add(":prepared", OracleDbType.Varchar2).Value = RegisterJig.PREPARED;
                    com.Parameters.Add(":checked", OracleDbType.Varchar2).Value = RegisterJig.CHECKED;
                    com.Parameters.Add(":APPROVE", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":DATECHECK", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":DATEAPPROVE", OracleDbType.Varchar2).Value = string.Empty;
                    com.Parameters.Add(":status", OracleDbType.Varchar2).Value = RegisterJig.STATUS;
                    com.Parameters.Add(":dateprepared", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":SUBCATGORY", OracleDbType.Varchar2).Value = RegisterJig.SUBCATGORY;
                    com.Parameters.Add(":JIGRANK", OracleDbType.Varchar2).Value = RegisterJig.JIGRANK;
                    com.Parameters.Add(":MAINSUB", OracleDbType.Varchar2).Value = RegisterJig.MAINSUB;
                    com.Parameters.Add(":JIGTYPE", OracleDbType.Varchar2).Value = RegisterJig.JIGTYPE;
                    com.Parameters.Add(":DEPCODE", OracleDbType.Varchar2).Value = RegisterJig.DEPCODE;
                    com.Parameters.Add(":WCCODE", OracleDbType.Varchar2).Value = RegisterJig.WCCODE;
                    com.Parameters.Add(":JIG_COMBO", OracleDbType.Varchar2).Value = RegisterJig.JIG_COMBO;
                    com.Parameters.Add(":TYPE_PRODUCT", OracleDbType.Varchar2).Value = RegisterJig.TYPE_PRODUCT;
                    com.Parameters.Add(":DESIGN_TIME", OracleDbType.Varchar2).Value = RegisterJig.DESIGN_TIME;
                    com.Parameters.Add(":DESIGN_COST", OracleDbType.Varchar2).Value = RegisterJig.DESIGN_COST;
                    com.Parameters.Add(":TYPE_ATTACH", OracleDbType.Varchar2).Value = RegisterJig.TYPE_ATTACH;
                    com.Parameters.Add(":PHASE_REQUEST", OracleDbType.Varchar2).Value = RegisterJig.PHASE_REQUEST;
                    com.Parameters.Add(":REASON_REQUEST", OracleDbType.Varchar2).Value = RegisterJig.REASON_REQUEST;
                    com.Parameters.Add(":ECN_CATGORY", OracleDbType.Varchar2).Value = RegisterJig.ECN_CATGORY;
                    com.Parameters.Add(":REASON_ECN", OracleDbType.Varchar2).Value = RegisterJig.REASON_ECN;
                    com.Parameters.Add(":TYPE_REGISTER", OracleDbType.Varchar2).Value = RegisterJig.TYPE_REGISTER;
                    com.Parameters.Add(":ECN_DESIGN_TIME", OracleDbType.Varchar2).Value = RegisterJig.ECN_DESIGN_TIME;
                    com.Parameters.Add(":ECN_DESIGN_COST", OracleDbType.Varchar2).Value = RegisterJig.ECN_DESIGN_COST;
                    com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = RegisterJig.MODEL;
                    com.Parameters.Add(":COST3D", OracleDbType.Varchar2).Value = RegisterJig.COST3D;
                    com.Parameters.Add(":COST2D", OracleDbType.Varchar2).Value = RegisterJig.COST2D;
                    com.Parameters.Add(":LABEL_SIZE", OracleDbType.Varchar2).Value = RegisterJig.LABEL_SIZE;
                    com.Parameters.Add(":LABEL_ATTACH", OracleDbType.Varchar2).Value = RegisterJig.LABEL_ATTACH;
                    com.Parameters.Add(":CPQ", OracleDbType.Varchar2).Value = RegisterJig.EstimateCostFile;
                    com.Parameters.Add(":INVEN_CATG", OracleDbType.Varchar2).Value = RegisterJig.INVEN_CATG;
                    com.Parameters.Add(":DESIGN_REVIEW", OracleDbType.Varchar2).Value = RegisterJig.DesignReviewFile;
                    com.Parameters.Add(":REQUEST_SPEC", OracleDbType.Varchar2).Value = RegisterJig.RequestSpecSheetFile;
                    com.Parameters.Add(":INS_FILE", OracleDbType.Varchar2).Value = RegisterJig.InspectionStandardFile;
                    com.Parameters.Add(":SPECSHEET_FILE", OracleDbType.Varchar2).Value = RegisterJig.SpecSheetFile;
                    //com.Parameters.Add(":jig_name", OracleDbType.Varchar2).Value = RegisterJig.JIG_NAME;
                    //com.Parameters.Add(":rev", OracleDbType.Varchar2).Value = RegisterJig.REV;
                    //com.Parameters.Add(":jigrank", OracleDbType.Varchar2).Value = RegisterJig.JIGRANK;
                    //com.Parameters.Add(":prepared", OracleDbType.Varchar2).Value = RegisterJig.PREPARED;
                    //com.Parameters.Add(":Modifier", OracleDbType.Varchar2).Value = RegisterJig.MODIFIER;
                    //com.Parameters.Add(":modifydate", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    //com.Parameters.Add(":dateprepared", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    //com.Parameters.Add(":drawing", OracleDbType.Varchar2).Value = RegisterJig.DrawingFile;
                    //com.Parameters.Add(":status", OracleDbType.Varchar2).Value = "Prepared";
                    //com.Parameters.Add(":CHECKED", OracleDbType.Varchar2).Value = RegisterJig.CHECKED;
                    //com.Parameters.Add(":DATECHECK", OracleDbType.Varchar2).Value = "";
                    //com.Parameters.Add(":DATEAPPROVE", OracleDbType.Varchar2).Value = "";
                    //com.Parameters.Add(":APPROVE", OracleDbType.Varchar2).Value = "";
                    //com.Parameters.Add(":DESIGNER", OracleDbType.Varchar2).Value = RegisterJig.DESIGNER;


                    //com.Parameters.Add(":ECN_CATGORY", OracleDbType.Varchar2).Value = RegisterJig.ECN_CATGORY;
                    //com.Parameters.Add(":REASON_ECN", OracleDbType.Varchar2).Value = RegisterJig.REASON_ECN;
                    //com.Parameters.Add(":TYPE_REGISTER", OracleDbType.Varchar2).Value = RegisterJig.TYPE_REGISTER;
                    ////com.Parameters.Add(":ECN_DESIGN_TIME", OracleDbType.Varchar2).Value = RegisterJig.ECN_DESIGN_TIME;
                    //com.Parameters.Add(":ECN_DESIGN_COST", OracleDbType.Varchar2).Value = RegisterJig.ECN_DESIGN_COST;
                    //com.Parameters.Add(":MODEL", OracleDbType.Varchar2).Value = RegisterJig.MODEL;
                    ////com.Parameters.Add(":COST3D", OracleDbType.Varchar2).Value = RegisterJig.COST3D;
                    ////com.Parameters.Add(":COST2D", OracleDbType.Varchar2).Value = RegisterJig.COST2D;
                    //com.Parameters.Add(":CPQ", OracleDbType.Varchar2).Value = RegisterJig.EstimateCostFile;
                    //com.Parameters.Add(":DESIGN_REVIEW", OracleDbType.Varchar2).Value = RegisterJig.DesignReviewFile;
                    //com.Parameters.Add(":REQUEST_SPEC", OracleDbType.Varchar2).Value = RegisterJig.RequestSpecSheetFile;
                    //com.Parameters.Add(":INS_FILE", OracleDbType.Varchar2).Value = RegisterJig.InspectionStandardFile;
                    com.ExecuteNonQuery();
                };



                tran.Commit();
                return "true";
            }
            catch (Exception ex) { return ex.Message; }
            finally { con.Close(); }




        }
    }
    
}
        
        
    
