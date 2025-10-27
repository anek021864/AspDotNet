using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Entitry.Master
{
    public class SendingFormat
    {
        public string MODEL { get; set; }
        public string POSITION1 { get; set; }
        public string POSITION2 { get; set; }
        public string POSITION3 { get; set; }


        
    }

    public class SendingRunNumber
    {
        public string MODEL { get; set; }
        public string POSITION1 { get; set; }
        public string POSITION2 { get; set; }
        public string POSITION3 { get; set; }


        public string RUN_NUMBER { get; set; }
        public string SENDING_NUMBER { get; set; }
        public string PR_NUMBER { get; set; }
        public string ORDER_ID { get; set; }
    }

    public class TDMRunNumber
    {
        public string TDM_NO { get; set; }
        public string MODEL { get; set; }
        public string STATUS { get; set; }
        public string ORDER_ID { get; set; }
        public string RUN_NUMBER { get; set; }
        
    }

    public class T_STJIG_NUMBER_CONTROL
    { 
        public string POSITION1 { get; set; }
        public string POSITION2 { get; set; }
        public string POSITION3 { get; set; }
        public string RUN_NUMBER { get; set; }
        public string CONTROL_NUMBER { get; set; }
        public string JIG_CODE { get; set; }
        public string MODEL { get; set; }
    }
}