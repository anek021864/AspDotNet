using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View.MasterData
{
    public partial class MasterClassifier : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        [WebMethod]
        public static String AjaxGetDataClassifier()
        {
            Model.Master.Classifier.Classifier Classifier = new Model.Master.Classifier.Classifier();
            var data = JsonConvert.SerializeObject(Classifier.GetClassifier(), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxSetDataClassifier(String ClassifierID, String ClassifierName)
        {
            Model.Master.Classifier.Classifier Classifier = new Model.Master.Classifier.Classifier();
            var data = Classifier.SetClassifier(ClassifierID, ClassifierName);
            return data;
        }


        [WebMethod]
        public static String AjaxUpdateDataClassifier(String ClassifierID, String ClassifierName)
        {
            Model.Master.Classifier.Classifier Classifier = new Model.Master.Classifier.Classifier();
            var data = Classifier.UpdateClassifier(ClassifierID, ClassifierName);
            return data;
        }

        [WebMethod]
        public static String AjaxDeleteDataClassifier(String ClassifierID)
        {
            Model.Master.Classifier.Classifier Classifier = new Model.Master.Classifier.Classifier();
            var data = Classifier.DeleteClassifier(ClassifierID);
            return data;
        }
    }
}