using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Register
{
    public class SetRegister
    {
        public string Register(Entitry.RegisterJig RegisterJig, String FileName)
        {
            OracleTransaction tran = null;
            Boolean CheckRegister = true;
            String ret = string.Empty;
            #region
            string strSQL = null;
            strSQL = @"INSERT INTO t_stjig_center (
jig_name,
jig_code,
rev,
catgory,
center_id,
designer,
drawing,
prepared,
checked,
status,
dateprepared,
SUBCATGORY,
JIGRANK,
MAINSUB,
JIGTYPE,
DEPCODE,
WCCODE,
JIG_COMBO,
TYPE_PRODUCT,
DESIGN_TIME,
DESIGN_COST,
TYPE_ATTACH,
PHASE_REQUEST,
REASON_REQUEST,
ECN_CATGORY,
REASON_ECN,
TYPE_REGISTER,
ECN_DESIGN_TIME,
ECN_DESIGN_COST,
MODEL,
COST3D,
COST2D,
LABEL_SIZE,
LABEL_ATTACH,
CPQ,
INVEN_CATG ,
DESIGN_REVIEW,
REQUEST_SPEC,
INS_FILE,
SPECSHEET_FILE)
values (:jig_name,:jig_code,:rev,:catgory,:center_id,:designer,:drawing,:prepared,:checked,:status,:dateprepared,:SUBCATGORY,:JIGRANK,:MAINSUB,:JIGTYPE,:DEPCODE,:WCCODE,:JIG_COMBO,
:TYPE_PRODUCT,
:DESIGN_TIME,
:DESIGN_COST,
:TYPE_ATTACH,
:PHASE_REQUEST,
:REASON_REQUEST,
:ECN_CATGORY,
:REASON_ECN,
:TYPE_REGISTER,
:ECN_DESIGN_TIME,
:ECN_DESIGN_COST,
:MODEL,
:COST3D,
:COST2D,
:LABEL_SIZE,
:LABEL_ATTACH,
:CPQ,
:INVEN_CATG,
:DESIGN_REVIEW,
:REQUEST_SPEC,
:INS_FILE,
:SPECSHEET_FILE)";


            #endregion

            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            // foreach (var Value in RegisterJig)
            //{
            String tet = RegisterJig.JIG_NAME;
            String CenterId = RegisterJig.JIG_CODE.ToString() + "-" + RegisterJig.REV.ToString();
            try
            {
                #region
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":jig_name", OracleDbType.Varchar2).Value = RegisterJig.JIG_NAME;
                    com.Parameters.Add(":jig_code", OracleDbType.Varchar2).Value = RegisterJig.JIG_CODE;
                    com.Parameters.Add(":rev", OracleDbType.Varchar2).Value = RegisterJig.REV;
                    com.Parameters.Add(":catgory", OracleDbType.Varchar2).Value = RegisterJig.CATGORY;
                    //com.Parameters.Add(":dateapprove", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":center_id", OracleDbType.Varchar2).Value = CenterId.Replace(' ', '-');
                    com.Parameters.Add(":designer", OracleDbType.Varchar2).Value = RegisterJig.DESIGNER;
                    com.Parameters.Add(":drawing", OracleDbType.Varchar2).Value = RegisterJig.DrawingFile;
                    com.Parameters.Add(":prepared", OracleDbType.Varchar2).Value = RegisterJig.PREPARED;
                    com.Parameters.Add(":checked", OracleDbType.Varchar2).Value = RegisterJig.CHECKED;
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
                    
                    com.ExecuteNonQuery();
                };
                #endregion



            }
            catch (Exception ex)
            {
                ret = ex.Message.ToString();
                CheckRegister = false;

            }

            //}




            if (CheckRegister)
            {
                tran.Commit();
                ret = "OK";

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return ret;

        }


        public string RegisterBypass(Entitry.RegisterJig RegisterJig, String FileName)
        {
            OracleTransaction tran = null;
            Boolean CheckRegister = true;
            String ret = string.Empty;
            #region
            string strSQL = null;
            strSQL = @"INSERT INTO t_stjig_center (
jig_name,
jig_code,
rev,
catgory,
center_id,
designer,
drawing,
prepared,
J4CHECK_BY,
status,
dateprepared,
SUBCATGORY,
JIGRANK,
MAINSUB,
JIGTYPE,
DEPCODE,
WCCODE,
JIG_COMBO,
TYPE_PRODUCT,
DESIGN_TIME,
DESIGN_COST,
TYPE_ATTACH,
PHASE_REQUEST,
REASON_REQUEST,
ECN_CATGORY,
REASON_ECN,
TYPE_REGISTER,
ECN_DESIGN_TIME,
ECN_DESIGN_COST,
MODEL,
COST3D,
COST2D,
LABEL_SIZE,
LABEL_ATTACH,
CPQ,
INVEN_CATG ,
DESIGN_REVIEW,
REQUEST_SPEC,
INS_FILE,
SPECSHEET_FILE)
values (:jig_name,:jig_code,:rev,:catgory,:center_id,:designer,:drawing,:prepared,:checked,:status,:dateprepared,:SUBCATGORY,:JIGRANK,:MAINSUB,:JIGTYPE,:DEPCODE,:WCCODE,:JIG_COMBO,
:TYPE_PRODUCT,
:DESIGN_TIME,
:DESIGN_COST,
:TYPE_ATTACH,
:PHASE_REQUEST,
:REASON_REQUEST,
:ECN_CATGORY,
:REASON_ECN,
:TYPE_REGISTER,
:ECN_DESIGN_TIME,
:ECN_DESIGN_COST,
:MODEL,
:COST3D,
:COST2D,
:LABEL_SIZE,
:LABEL_ATTACH,
:CPQ,
:INVEN_CATG,
:DESIGN_REVIEW,
:REQUEST_SPEC,
:INS_FILE,
:SPECSHEET_FILE)";


            #endregion

            var con = CONNECTION.ConnectionDBoracle();
            tran = con.BeginTransaction();
            // foreach (var Value in RegisterJig)
            //{
            String tet = RegisterJig.JIG_NAME;
            String CenterId = RegisterJig.JIG_CODE.ToString() + "-" + RegisterJig.REV.ToString();
            try
            {
                #region
                using (OracleCommand com = new OracleCommand(strSQL, con))
                {
                    com.Parameters.Add(":jig_name", OracleDbType.Varchar2).Value = RegisterJig.JIG_NAME;
                    com.Parameters.Add(":jig_code", OracleDbType.Varchar2).Value = RegisterJig.JIG_CODE;
                    com.Parameters.Add(":rev", OracleDbType.Varchar2).Value = RegisterJig.REV;
                    com.Parameters.Add(":catgory", OracleDbType.Varchar2).Value = RegisterJig.CATGORY;
                    //com.Parameters.Add(":dateapprove", OracleDbType.Varchar2).Value = DateTime.Now.ToString("yyyy-MM-dd");
                    com.Parameters.Add(":center_id", OracleDbType.Varchar2).Value = CenterId.Replace(' ', '-');
                    com.Parameters.Add(":designer", OracleDbType.Varchar2).Value = RegisterJig.DESIGNER;
                    com.Parameters.Add(":drawing", OracleDbType.Varchar2).Value = RegisterJig.DrawingFile;
                    com.Parameters.Add(":prepared", OracleDbType.Varchar2).Value = RegisterJig.PREPARED;
                    com.Parameters.Add(":J4CHECK_BY", OracleDbType.Varchar2).Value = RegisterJig.CHECKED;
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
                    com.ExecuteNonQuery();
                };
                #endregion



            }
            catch (Exception ex)
            {
                ret = ex.Message.ToString();
                CheckRegister = false;

            }

            //}




            if (CheckRegister)
            {
                tran.Commit();
                ret = "OK";

            }
            else
            {
                tran.Rollback();
            }
            con.Close();
            return ret;

        }

        public string CopyHistory(String JigCode)
        {
            OracleTransaction tran = null;
            String ret = string.Empty;
            string strSQL1 = null;
            strSQL1 = @"insert into  T_STJIG_CENTER_HISTORY select * from T_STJIG_CENTER where T_STJIG_CENTER.JIG_CODE = :jig_code ";
            try
            {
                var con = CONNECTION.ConnectionDBoracle();
                tran = con.BeginTransaction();
                using (OracleCommand com = new OracleCommand(strSQL1, con))
                {
                    com.Parameters.Add(":jig_code", OracleDbType.Varchar2, 255).Value = JigCode;
                    com.ExecuteNonQuery();

                };
                tran.Commit();
                return "OK";
            }
            catch (Exception ex)
            {
                tran.Rollback();
                return ex.Message.ToString();
            }
        }
    }
}