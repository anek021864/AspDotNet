using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.Entitry
{
    public class Tranfer
    {
        //public string DEPT_CODE { get; set; }
        //public string REMARK { get; set; }
        //public string STOCK_ID { get; set; }
        //public string TRANFER_BY { get; set; }
        //public string TRANFER_DATE { get; set; }
        //public string WC_CODE { get; set; }
        //public string WC_OLD { get; set; }
        //public string DEPT_OLD { get; set; }
        //public string RECEIVE_TRANFER_DATE { get; set; }
        //public string RECEIVE_TRANFER_BY { get; set; }

        public string STOCK_ID { get; set; }
        public string TIMES { get; set; }
        public string FROM_REQUEST_BY { get; set; }
        public string FROM_REQUEST_DATE { get; set; }
        public string FROM_CHECK_BY { get; set; }
        public string FROM_CHECK_DATE { get; set; }
        public string FROM_APPROVE_BY { get; set; }
        public string FROM_APPROVE_DATE { get; set; }
        public string TO_CHECK_BY { get; set; }
        public string TO_CHECK_DATE { get; set; }
        public string TO_APPROVE_BY { get; set; }
        public string TO_APPROVE_DATE { get; set; }
        public string TO_RECEIVE_BY { get; set; }
        public string TO_RECEIVE_DATE { get; set; }
        public string STATUS_TRANSFER { get; set; }
        public string FROM_DEPT { get; set; }
        public string FROM_WC { get; set; }
        public string TO_DEPT { get; set; }
        public string TO_WC { get; set; }
        public string REASON { get; set; }
        public string REASON_CANCEL { get; set; }
    }
}