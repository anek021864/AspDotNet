using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Entitry
{
    public class RepairHistory
    {
        public string STOCK_ID { get; set; }
        public string ACTION { get; set; }
        public string CASE { get; set; }
        public string TROUBLE { get; set; }
        public string REPAIR_BY { get; set; } 
        public string DATE_REPAIR { get; set; }
        public string WORKTIME { get; set; }
        public string COOPERATED { get; set; }

        public string IMGFILE { get; set; }
        public string PDFFILE { get; set; }
        public string TYPEIMG { get; set; }
        public string TYPEPDF { get; set; }

        public string CATEGORY_ID { get; set; }
        public string SCHEDULE { get; set; }
    }
}