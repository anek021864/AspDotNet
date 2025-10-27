using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace JIGCTRLONLINE_PHASE2_NEW.View.Order
{
    public  class ConvertAmount
    {
        public Double ConAmount(String Currency,Double Amount)
        {
            Double RetAmount = 0;
            Model.Order.GetModel GetModel = new Model.Order.GetModel();
            if (GetModel.ExchangeRate(Currency).Rows.Count > 0)
            {
                double ExchangRate = Convert.ToDouble(GetModel.ExchangeRate(Currency).Rows[0]["EXCHANGE_RATE"].ToString());


                if (Currency == "USD")
                {
                    RetAmount = (Convert.ToDouble(Amount) * ExchangRate) / 1000;
                }
                else if (Currency == "JPY")
                {
                    RetAmount = (Convert.ToDouble(Amount) / ExchangRate) / 1000;
                }
                else if (Currency == String.Empty)
                {
                    RetAmount = 0;
                }
                else
                {
                    RetAmount = Amount;

                }
            }
            return RetAmount;
        }
    }
}