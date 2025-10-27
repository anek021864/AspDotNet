using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Entitry
{
    public class StopUse
    {
        public string STOCK_ID { get; set; }
        public string TIMES { get; set; }
        public string STOP_BY { get; set; }
        public string STOP_DATE { get; set; }
        public string USER_CHECK_STOP_BY { get; set; }
        public string USER_CHECK_STOP_DATE { get; set; }
        public string PDE_CHECK_STOP_BY { get; set; }
        public string PDE_CHECK_STOP_DATE { get; set; }
        public string PDE_APPROVE_STOP_BY { get; set; }
        public string PDE_APPROVE_STOP_DATE { get; set; }

        public string RESTART_BY { get; set; }
        public string RESTART_DATE { get; set; }
        public string USER_CHECK_RESTART_BY { get; set; }
        public string USER_CHECK_RESTART_DATE { get; set; }
        public string PDE_CHECK_RESTART_BY { get; set; }
        public string PDE_CHECK_RESTART_DATE { get; set; }
        public string PDE_APPROVE_REATRT_BY { get; set; }
        public string PDE_APPROVE_RESTART_DATE { get; set; }
        public string STATUS_STOPUSE { get; set; }
        public string REASON { get; set; }
        public string REJECT_REASON { get; set; }
    }
}