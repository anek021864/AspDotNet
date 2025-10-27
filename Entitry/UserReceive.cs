using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Entitry
{
    public class UserReceive
    {
        public string STOCK_ID { get; set; }
        public string USERRECEIVE { get; set; }
        public string DATE_USERRECEIVE { get; set; }
        public string STATUS_STOCK { get; set; }
        public string WC_INSTOCK { get; set; }
        public string DEP_INSTOCK { get; set; }

        // for modify
        public string REV_LASTEST { get; set; }
        public string MODIFY_JIG { get; set; }
    }
}