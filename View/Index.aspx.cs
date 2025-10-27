using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JIGCTRLONLINE_PHASE2_NEW.View
{
    public partial class Index : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        //Cost ECN---------------------------------------------------------------
        [WebMethod]
        public static String AjaxGetExchangeRate(String Currency)
        {
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            var data = JsonConvert.SerializeObject(GetModel.ExchangeRate(Currency), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataCostECN(String Year)
        {
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            DataTable dtRet = new DataTable();
            dtRet.Columns.Add("AMOUNT");
            dtRet.Columns.Add("DATE_PRO");


            dtRet.Rows.Add("0", "01");
            dtRet.Rows.Add("0", "02");
            dtRet.Rows.Add("0", "03");
            dtRet.Rows.Add("0", "04");
            dtRet.Rows.Add("0", "05");
            dtRet.Rows.Add("0", "06");
            dtRet.Rows.Add("0", "07");
            dtRet.Rows.Add("0", "08");
            dtRet.Rows.Add("0", "09");
            dtRet.Rows.Add("0", "10");
            dtRet.Rows.Add("0", "11");
            dtRet.Rows.Add("0", "12");


       
            
            Model.Register.VisibleControlDesign VisibleControlDesign = new Model.Register.VisibleControlDesign();
            //var data = JsonConvert.SerializeObject(VisibleControlDesign.ControlCostECN_THB(Year), Formatting.Indented);
            //var data1 = JsonConvert.SerializeObject(VisibleControlDesign.ControlCostECN_JPY(Year), Formatting.Indented);
            //var data2 = JsonConvert.SerializeObject(VisibleControlDesign.ControlCostECN_USD(Year), Formatting.Indented);

            DataTable dtTHB = VisibleControlDesign.ControlCostECN_THB(Year);
            foreach (DataRow row in dtTHB.Rows)
            {
                var arr = row["DATE_PRO"].ToString().Split('_');

                if (arr [0]== "01")
                    dtRet.Rows[0]["AMOUNT"] =  Convert.ToDouble( dtRet.Rows[0]["AMOUNT"])+Convert.ToDouble(row["AMOUNT"]);
                if (arr[0] == "02")
                    dtRet.Rows[1]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[1]["AMOUNT"]) + Convert.ToDouble(row["AMOUNT"]);
                if (arr[0] == "03")
                    dtRet.Rows[2]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[2]["AMOUNT"]) + Convert.ToDouble(row["AMOUNT"]);
                if (arr[0] == "04")
                    dtRet.Rows[3]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[3]["AMOUNT"]) + Convert.ToDouble(row["AMOUNT"]);
                if (arr[0] == "04")
                    dtRet.Rows[4]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[4]["AMOUNT"]) + Convert.ToDouble(row["AMOUNT"]);
                if (arr[0] == "06")
                    dtRet.Rows[5]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[5]["AMOUNT"]) + Convert.ToDouble(row["AMOUNT"]);
                if (arr[0] == "07")
                    dtRet.Rows[6]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[6]["AMOUNT"]) + Convert.ToDouble(row["AMOUNT"]);
                if (arr[0] == "08")
                    dtRet.Rows[7]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[7]["AMOUNT"]) + Convert.ToDouble(row["AMOUNT"]);
                if (arr[0] == "09")
                    dtRet.Rows[8]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[8]["AMOUNT"]) + Convert.ToDouble(row["AMOUNT"]);
                if (arr[0] == "10")
                    dtRet.Rows[9]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[9]["AMOUNT"]) + Convert.ToDouble(row["AMOUNT"]);
                if (arr[0] == "11")
                    dtRet.Rows[10]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[10]["AMOUNT"]) + Convert.ToDouble(row["AMOUNT"]);
                if (arr[0] == "12")
                    dtRet.Rows[11]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[11]["AMOUNT"]) + Convert.ToDouble(row["AMOUNT"]);
            }


            DataTable dtJPY = VisibleControlDesign.ControlCostECN_JPY(Year);
            DataTable dtExcJPY = GetModel.ExchangeRate("JPY");
            foreach (DataRow row in dtJPY.Rows)
            {
                var arr = row["DATE_PRO"].ToString().Split('_');



                if (arr[0] == "01")
                    dtRet.Rows[0]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[0]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "02")
                    dtRet.Rows[1]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[1]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "03")
                    dtRet.Rows[2]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[2]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "04")
                    dtRet.Rows[3]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[3]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "04")
                    dtRet.Rows[4]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[4]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "06")
                    dtRet.Rows[5]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[5]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "07")
                    dtRet.Rows[6]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[6]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "08")
                    dtRet.Rows[7]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[7]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "09")
                    dtRet.Rows[8]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[8]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "10")
                    dtRet.Rows[9]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[9]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "11")
                    dtRet.Rows[10]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[10]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "12")
                    dtRet.Rows[11]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[11]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));

            }

            DataTable dtUSD = VisibleControlDesign.ControlCostECN_USD(Year);
            DataTable dtExcUSD = GetModel.ExchangeRate("USD");
            foreach (DataRow row in dtUSD.Rows)
            {
                var arr = row["DATE_PRO"].ToString().Split('_');



                if (arr[0] == "01")
                    dtRet.Rows[0]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[0]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "02")
                    dtRet.Rows[1]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[1]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "03")
                    dtRet.Rows[2]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[2]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "04")
                    dtRet.Rows[3]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[3]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "04")
                    dtRet.Rows[4]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[4]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "06")
                    dtRet.Rows[5]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[5]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "07")
                    dtRet.Rows[6]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[6]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "08")
                    dtRet.Rows[7]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[7]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "09")
                    dtRet.Rows[8]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[8]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "10")
                    dtRet.Rows[9]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[9]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "11")
                    dtRet.Rows[10]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[10]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "12")
                    dtRet.Rows[11]["AMOUNT"] = Convert.ToDouble(dtRet.Rows[11]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));

            }


            return JsonConvert.SerializeObject(dtRet, Formatting.Indented);
        }


        [WebMethod]
        public static Tuple<String,String> AjaxGetDataCostOrder(String Year)
        {
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            

            #region Order Suppplier

            DataTable dtOrderSupp = new DataTable();
            dtOrderSupp.Columns.Add("AMOUNT");
            dtOrderSupp.Columns.Add("DATE_PRO");


            dtOrderSupp.Rows.Add("0", "01");
            dtOrderSupp.Rows.Add("0", "02");
            dtOrderSupp.Rows.Add("0", "03");
            dtOrderSupp.Rows.Add("0", "04");
            dtOrderSupp.Rows.Add("0", "05");
            dtOrderSupp.Rows.Add("0", "06");
            dtOrderSupp.Rows.Add("0", "07");
            dtOrderSupp.Rows.Add("0", "08");
            dtOrderSupp.Rows.Add("0", "09");
            dtOrderSupp.Rows.Add("0", "10");
            dtOrderSupp.Rows.Add("0", "11");
            dtOrderSupp.Rows.Add("0", "12");






            Model.Register.VisibleControlDesign VisibleControlDesign = new Model.Register.VisibleControlDesign();
            //var data = JsonConvert.SerializeObject(VisibleControlDesign.ControlCostECN_THB(Year), Formatting.Indented);
            //var data1 = JsonConvert.SerializeObject(VisibleControlDesign.ControlCostECN_JPY(Year), Formatting.Indented);
            //var data2 = JsonConvert.SerializeObject(VisibleControlDesign.ControlCostECN_USD(Year), Formatting.Indented);

            DataTable dtSuppTHB = VisibleControlDesign.ControlCostOrderSupp_THB(Year);
            foreach (DataRow row in dtSuppTHB.Rows)
            {
                var arr = row["DATE_PRO"].ToString().Split('_');

                if (arr[0] == "01")
                    dtOrderSupp.Rows[0]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[0]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "02")
                    dtOrderSupp.Rows[1]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[1]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "03")
                    dtOrderSupp.Rows[2]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[2]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "04")
                    dtOrderSupp.Rows[3]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[3]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "04")
                    dtOrderSupp.Rows[4]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[4]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "06")
                    dtOrderSupp.Rows[5]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[5]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "07")
                    dtOrderSupp.Rows[6]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[6]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "08")
                    dtOrderSupp.Rows[7]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[7]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "09")
                    dtOrderSupp.Rows[8]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[8]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "10")
                    dtOrderSupp.Rows[9]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[9]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "11")
                    dtOrderSupp.Rows[10]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[10]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "12")
                    dtOrderSupp.Rows[11]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[11]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
            }


            DataTable dtSuppJPY = VisibleControlDesign.ControlCostOrderSupp_JPY(Year);
            DataTable dtExcJPY = GetModel.ExchangeRate("JPY");
            foreach (DataRow row in dtSuppJPY.Rows)
            {
                var arr = row["DATE_PRO"].ToString().Split('_');



                if (arr[0] == "01")
                    dtOrderSupp.Rows[0]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[0]["AMOUNT"]) + (Convert.ToInt32(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "02")
                    dtOrderSupp.Rows[1]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[1]["AMOUNT"]) + (Convert.ToInt32(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "03")
                    dtOrderSupp.Rows[2]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[2]["AMOUNT"]) + (Convert.ToInt32(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "04")
                    dtOrderSupp.Rows[3]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[3]["AMOUNT"]) + (Convert.ToInt32(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "04")
                    dtOrderSupp.Rows[4]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[4]["AMOUNT"]) + (Convert.ToInt32(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "06")
                    dtOrderSupp.Rows[5]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[5]["AMOUNT"]) + (Convert.ToInt32(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "07")
                    dtOrderSupp.Rows[6]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[6]["AMOUNT"]) + (Convert.ToInt32(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "08")
                    dtOrderSupp.Rows[7]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[7]["AMOUNT"]) + (Convert.ToInt32(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "09")
                    dtOrderSupp.Rows[8]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[8]["AMOUNT"]) + (Convert.ToInt32(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "10")
                    dtOrderSupp.Rows[9]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[9]["AMOUNT"]) + (Convert.ToInt32(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "11")
                    dtOrderSupp.Rows[10]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[10]["AMOUNT"]) + (Convert.ToInt32(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "12")
                    dtOrderSupp.Rows[11]["AMOUNT"] = Convert.ToInt32(dtOrderSupp.Rows[11]["AMOUNT"]) + (Convert.ToInt32(row["AMOUNT"]) / Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));

            }

            DataTable dtSuppUSD = VisibleControlDesign.ControlCostOrderSupp_USD(Year);
            DataTable dtExcUSD = GetModel.ExchangeRate("USD");
            foreach (DataRow row in dtSuppUSD.Rows)
            {
                var arr = row["DATE_PRO"].ToString().Split('_');



                if (arr[0] == "01")
                    dtOrderSupp.Rows[0]["AMOUNT"] = Convert.ToDouble(dtOrderSupp.Rows[0]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "02")
                    dtOrderSupp.Rows[1]["AMOUNT"] = Convert.ToDouble(dtOrderSupp.Rows[1]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "03")
                    dtOrderSupp.Rows[2]["AMOUNT"] = Convert.ToDouble(dtOrderSupp.Rows[2]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "04")
                    dtOrderSupp.Rows[3]["AMOUNT"] = Convert.ToDouble(dtOrderSupp.Rows[3]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "04")
                    dtOrderSupp.Rows[4]["AMOUNT"] = Convert.ToDouble(dtOrderSupp.Rows[4]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "06")
                    dtOrderSupp.Rows[5]["AMOUNT"] = Convert.ToDouble(dtOrderSupp.Rows[5]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "07")
                    dtOrderSupp.Rows[6]["AMOUNT"] = Convert.ToDouble(dtOrderSupp.Rows[6]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "08")
                    dtOrderSupp.Rows[7]["AMOUNT"] = Convert.ToDouble(dtOrderSupp.Rows[7]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "09")
                    dtOrderSupp.Rows[8]["AMOUNT"] = Convert.ToDouble(dtOrderSupp.Rows[8]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "10")
                    dtOrderSupp.Rows[9]["AMOUNT"] = Convert.ToDouble(dtOrderSupp.Rows[9]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "11")
                    dtOrderSupp.Rows[10]["AMOUNT"] = Convert.ToDouble(dtOrderSupp.Rows[10]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcUSD.Rows[0]["EXCHANGE_RATE"]));
                if (arr[0] == "12")
                    dtOrderSupp.Rows[11]["AMOUNT"] = Convert.ToDouble(dtOrderSupp.Rows[11]["AMOUNT"]) + (Convert.ToDouble(row["AMOUNT"]) * Convert.ToDouble(dtExcJPY.Rows[0]["EXCHANGE_RATE"]));

            }
            #endregion

            DataTable dtOrderTDM = new DataTable();
            dtOrderTDM.Columns.Add("AMOUNT");
            dtOrderTDM.Columns.Add("DATE_PRO");


            dtOrderTDM.Rows.Add("0", "01");
            dtOrderTDM.Rows.Add("0", "02");
            dtOrderTDM.Rows.Add("0", "03");
            dtOrderTDM.Rows.Add("0", "04");
            dtOrderTDM.Rows.Add("0", "05");
            dtOrderTDM.Rows.Add("0", "06");
            dtOrderTDM.Rows.Add("0", "07");
            dtOrderTDM.Rows.Add("0", "08");
            dtOrderTDM.Rows.Add("0", "09");
            dtOrderTDM.Rows.Add("0", "10");
            dtOrderTDM.Rows.Add("0", "11");
            dtOrderTDM.Rows.Add("0", "12");


           
            //var data = JsonConvert.SerializeObject(VisibleControlDesign.ControlCostECN_THB(Year), Formatting.Indented);
            //var data1 = JsonConvert.SerializeObject(VisibleControlDesign.ControlCostECN_JPY(Year), Formatting.Indented);
            //var data2 = JsonConvert.SerializeObject(VisibleControlDesign.ControlCostECN_USD(Year), Formatting.Indented);

            DataTable dtTDMTHB = VisibleControlDesign.ControlCostOrderTDM_THB(Year);
            foreach (DataRow row in dtTDMTHB.Rows)
            {
                var arr = row["DATE_PRO"].ToString().Split('_');

                if (arr[0] == "01")
                    dtOrderTDM.Rows[0]["AMOUNT"] = Convert.ToInt32(dtOrderTDM.Rows[0]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "02")
                    dtOrderTDM.Rows[1]["AMOUNT"] = Convert.ToInt32(dtOrderTDM.Rows[1]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "03")
                    dtOrderTDM.Rows[2]["AMOUNT"] = Convert.ToInt32(dtOrderTDM.Rows[2]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "04")
                    dtOrderTDM.Rows[3]["AMOUNT"] = Convert.ToInt32(dtOrderTDM.Rows[3]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "04")
                    dtOrderTDM.Rows[4]["AMOUNT"] = Convert.ToInt32(dtOrderTDM.Rows[4]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "06")
                    dtOrderTDM.Rows[5]["AMOUNT"] = Convert.ToInt32(dtOrderTDM.Rows[5]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "07")
                    dtOrderTDM.Rows[6]["AMOUNT"] = Convert.ToInt32(dtOrderTDM.Rows[6]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "08")
                    dtOrderTDM.Rows[7]["AMOUNT"] = Convert.ToInt32(dtOrderTDM.Rows[7]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "09")
                    dtOrderTDM.Rows[8]["AMOUNT"] = Convert.ToInt32(dtOrderTDM.Rows[8]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "10")
                    dtOrderTDM.Rows[9]["AMOUNT"] = Convert.ToInt32(dtOrderTDM.Rows[9]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "11")
                    dtOrderTDM.Rows[10]["AMOUNT"] = Convert.ToInt32(dtOrderTDM.Rows[10]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
                if (arr[0] == "12")
                    dtOrderTDM.Rows[11]["AMOUNT"] = Convert.ToInt32(dtOrderTDM.Rows[11]["AMOUNT"]) + Convert.ToInt32(row["AMOUNT"]);
            }


           


            return Tuple.Create(JsonConvert.SerializeObject(dtOrderSupp, Formatting.Indented),JsonConvert.SerializeObject(dtOrderTDM, Formatting.Indented) );
        }


        //TDM---------------------------------------------------------------

        [WebMethod]
        public static Tuple<String,String> AjaxGetDataTDM(String Year)
        {

            Model.Register.VisibleControlDesign VisibleControlDesign = new Model.Register.VisibleControlDesign();
            var data = JsonConvert.SerializeObject(VisibleControlDesign.CountTDMAccept(Year), Formatting.Indented);
            var data1 = JsonConvert.SerializeObject(VisibleControlDesign.CountAllOrder(Year), Formatting.Indented);
            return Tuple.Create(data,data1);
        }

        [WebMethod]
        public static Tuple<String, String> AjaxGetDataOrderTDM(String Year)
        {

            Model.Register.VisibleControlDesign VisibleControlDesign = new Model.Register.VisibleControlDesign();
            var data = JsonConvert.SerializeObject(VisibleControlDesign.CountMakingTDM(Year), Formatting.Indented);
            var data1 = JsonConvert.SerializeObject(VisibleControlDesign.CountMakingSupplier(Year), Formatting.Indented);
            return Tuple.Create(data, data1);
        }

        //-------------------------------------------------------------------

        //ECN---------------------------------------------------------------
        [WebMethod]
        public static String AjaxGetDataECN(String Year)
        {

            Model.Register.VisibleControlDesign VisibleControlDesign = new Model.Register.VisibleControlDesign();
            var data = JsonConvert.SerializeObject(VisibleControlDesign.CountECN(Year), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataECNCatgory(String Year)
        {

            Model.Register.VisibleControlDesign VisibleControlDesign = new Model.Register.VisibleControlDesign();
            var data = JsonConvert.SerializeObject(VisibleControlDesign.CountECNCatgory(Year), Formatting.Indented);
            return data;
        }

        //------------------------------------------------------------------


        // New Design--------------------------------------------------------
        [WebMethod]
        public static String AjaxGetDataInhouse(String Year)
        {

            Model.Register.VisibleControlDesign VisibleControlDesign = new Model.Register.VisibleControlDesign();
            var data = JsonConvert.SerializeObject(VisibleControlDesign.CountInhouseDesign(Year), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataLPS(String Year)
        {

            Model.Register.VisibleControlDesign VisibleControlDesign = new Model.Register.VisibleControlDesign();
            var data = JsonConvert.SerializeObject(VisibleControlDesign.CountDesignType(Year), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataDesignType(String Year)
        {

            Model.Register.VisibleControlDesign VisibleControlDesign = new Model.Register.VisibleControlDesign();
            var data = JsonConvert.SerializeObject(VisibleControlDesign.CountDesignType(Year), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataControlDesign(String Year)
        {

            Model.Register.VisibleControlDesign VisibleControlDesign = new Model.Register.VisibleControlDesign();
            var data = JsonConvert.SerializeObject(VisibleControlDesign.ControlDesign(Year), Formatting.Indented);
            return data;
        }
        //--------------------------------------------------------------------

        [WebMethod]
        public static String AjaxGetDetailOrder(String OrderID)
        {

            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.DetailOrder(OrderID), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataPDEMaking()
        {
            Model.Report.GetControlAction GetControlAction = new Model.Report.GetControlAction();
            var data = JsonConvert.SerializeObject(GetControlAction.getDataPdeMarking(), Formatting.Indented);
            return data;

        }

        [WebMethod]
        public static String AjaxGetDataUserMaking()
        {
            Model.Report.GetControlAction GetControlAction = new Model.Report.GetControlAction();
            var data = JsonConvert.SerializeObject(GetControlAction.getDataUserMarking(), Formatting.Indented);
            return data;

        }
        [WebMethod]
        public static String AjaxGetDataStatus(String Status)
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetDataStatus(Status), Formatting.Indented);
            return data;

        }

        [WebMethod]
        public static String AjaxGetDataStatusOrder()
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetDataSumaryStatusOrder(), Formatting.Indented);
            return data;

        }

        [WebMethod]
        public static String AjaxGetDataStatusStock()
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetDataSumaryStatusStock(), Formatting.Indented);
            return data;

        }
        [WebMethod]
        public static String AjaxGetDataTanaoroshi( )
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetDataTanaoroshi(), Formatting.Indented);
            return data;
            
        }

        [WebMethod]
        public static String AjaxGetDataSumaryRegister()
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetDataSumaryRegister(), Formatting.Indented);
            return data;

        }

        [WebMethod]
        public static String AjaxGetDataReturnRegister(String Prepare)
        {
            Model.Register.GetReturnRegister GetReturnRegister = new Model.Register.GetReturnRegister();
            var data = JsonConvert.SerializeObject(GetReturnRegister.ReturnAll(Prepare, ""), Formatting.Indented);
            return data;
        }

        [WebMethod]
        public static String AjaxGetDataReturnOrder(String JigCode, String RequestBy)
        {
            Model.Order.GetReturnOrder GetReturnOrder = new Model.Order.GetReturnOrder();
            var data = JsonConvert.SerializeObject(GetReturnOrder.OrderReturn(JigCode, RequestBy), Formatting.Indented);
            return data;
        }


        [WebMethod]
        public static String AjaxGetDataWaitCheckOrder(String Empno)
        {
            Model.Order.NewOrder NewOrder = new Model.Order.NewOrder();
            var data = JsonConvert.SerializeObject(NewOrder.CheckOrder(Empno,String.Empty), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDatPrapareRegister(String Dep, String WC)
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetPrepareRegister(Dep, WC), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDatWaitCheckRegister(String CheckBy)
        {
            Model.Index.GetIndex GetIndex = new  Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetWaitCheckRegister(CheckBy), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDatWaitApproveRegister(String Dep,String WC)
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetWaitApproveRegister(Dep,WC), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDatWaitAttachDrawingRegister(String Dep, String WC)
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetWaitAttachDrawingRegister(Dep, WC), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDatWaitAttachPictureRegister(String Dep, String WC)
        {
            Model.Index.GetIndex GetIndex = new Model.Index.GetIndex();
            var data = JsonConvert.SerializeObject(GetIndex.GetWaitAttachPicuteRegister(Dep, WC,string.Empty), Formatting.Indented);
            return data;
        }
        [WebMethod]
        public static String AjaxGetDataWaitIssuePR(String RowsNum, String CateOrder)
        {

            Model.IssuePR.GetWaitPR GetWaitPR = new Model.IssuePR.GetWaitPR();
            var data = JsonConvert.SerializeObject(GetWaitPR.WaitIssuePRNew(RowsNum, CateOrder), Formatting.Indented);
            return data;
        }
    }
}