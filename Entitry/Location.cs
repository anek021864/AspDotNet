using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Entitry
{
    public class Location
    {
        public string STOCK_ID { get; set; }
        public string USERINLINE { get; set; }
        public string WC_INSTOCK { get; set; }
        public string DEP_INSTOCK { get; set; }
        public string MODEL_INSTOCK { get; set; }
        public string CELL_INSTOCK { get; set; }
        public string FIXASSET_OFFICIAL { get; set; }
    }

    public class LocationByExcel
    {
        public string STOCK_ID { get; set; }
        public string USERINLINE { get; set; }
        public string DATE_INVEN { get; set; }
        public string WC_INSTOCK { get; set; }
        public string DEP_INSTOCK { get; set; }
        public string MODEL_INSTOCK { get; set; }
        public string CELL_INSTOCK { get; set; }
        public string FIXASSET_OFFICIAL { get; set; }
    }

    public class FixedAssetKink
    {
        public string FIXASSET_OFFICIAL { get; set; }
        public string FIXASSET_TEMP { get; set; }
        public string STOCK_ID { get; set; }
    }
}