using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Webbord
{
    public partial class Webbord : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

             

        }

        [WebMethod]
        public static String AjaxGetDataTopic(String TID)
        { 
            Model.Webbord.GetDate GetDate = new Model.Webbord.GetDate(); 
            var data = JsonConvert.SerializeObject(GetDate.TopicWebbord(TID), Formatting.Indented);
            return data;

        }

        [WebMethod]
        public static String AjaxGetDataReply(String TID)
        {
            Model.Webbord.GetDate GetDate = new Model.Webbord.GetDate();
            var data = JsonConvert.SerializeObject(GetDate.ReplyWebbord(TID), Formatting.Indented);
            return data;

        }

        [WebMethod]
        public static String AjaxGetDataReplyCountView(String TID)
        {
            Model.Webbord.GetDate GetDate = new Model.Webbord.GetDate();
            Model.Webbord.SetData SetData = new Model.Webbord.SetData();
            DataTable dt = new DataTable();
            String CountView = "0";
            dt = GetDate.CountTopicViewWebbord(TID);
            if (dt.Rows.Count > 0)
            {
                CountView = (Convert.ToInt32(dt.Rows[0]["VIEWCOUNT"]) + 1).ToString();
            }
            SetData.CountViewTopic(CountView, TID); 
            var data = JsonConvert.SerializeObject(GetDate.ReplyWebbord(TID), Formatting.Indented);
            return data;

        }

        [WebMethod]
        public static String AjaxSetDataReply(Model.Webbord.StructureReply StructureReply)
        {
            Model.Webbord.GetDate GetDate = new Model.Webbord.GetDate();
            DataTable dt = new DataTable();
            String ReplyNo = "00";
            dt = GetDate.ReplyWebbordLastID(StructureReply.TID);
            if (dt.Rows.Count > 0)
            {
                ReplyNo = (Convert.ToInt32(dt.Rows[0]["REPLYNO"]) + 1).ToString("D2");
            }
            StructureReply.REPLYNO = ReplyNo;
            Model.Webbord.SetData SetData = new Model.Webbord.SetData(); 
            return SetData.Reply(StructureReply).ToString();

        }

        [WebMethod]
        public static String AjaxSetDataTopic(Model.Webbord.StructureTopic StructureTopic)
        {
            Model.Webbord.GetDate GetDate = new Model.Webbord.GetDate();
            DataTable dt = new DataTable();
            String TID = "000";
            dt = GetDate.CountTopicWebbord(StructureTopic.TID);
            if (dt.Rows.Count > 0)
            {
                TID = (Convert.ToInt32(dt.Rows[0]["TID"]) + 1).ToString("D3");
            }
            StructureTopic.TID = TID;
            Model.Webbord.SetData SetData = new Model.Webbord.SetData();
            return SetData.Topic(StructureTopic).ToString();

        }
    }
}