using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Model.Register
{
    public class GetDesigner
    {
        private StringBuilder sb = new StringBuilder();
        DataTable dt = new DataTable();
        Model.BindData BindData = new BindData(); 
        public DataTable Designer(String dep)
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * From T_STJIG_MEMBER where dep = '" + dep + "' and STATUS='Approve' ORDER BY FIRST_NAME");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString())); 
            return dt;
        }
        public DataTable AllDesigner()
        {
            sb.Remove(0, sb.Length);
            sb.Append("Select * From T_STJIG_MEMBER where STATUS ='Approve'");
            dt = BindData.BindDataOracleCommand(String.Format(sb.ToString()));
            return dt;
        }
     
    }
}