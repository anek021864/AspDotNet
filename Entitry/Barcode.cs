using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Entitry
{
    public class Barcode
    {
        public string ORDER_ID { get; set; }
        public string CENTER_ID { get; set; }
        public string JIG_CODE { get; set; }
        public string JIG_NAME { get; set; }
        public string JIGRANK { get; set; }
        public string REV { get; set; }
        public string QTY { get; set; }
        public string STATUS { get; set; }
        public string REQUESTBY { get; set; }
        public string WC_INSTOCK { get; set; }
        public string DEP_INSTOCK { get; set; }
        public string MODEL_INSTOCK { get; set; }
        public string CELL_INSTOCK { get; set; }
        public string ORDERDATE { get; set; }
        public string SENDINGDATE { get; set; }
        public string BUDGET { get; set; }
    }
}