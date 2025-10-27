<%@ Page Title="หน้าแรก" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Index" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <link href="../jsgrid-1.5.3/jsgrid-1.5.3/css/jsgrid.css" rel="stylesheet" />
    <link href="../jsgrid-1.5.3/jsgrid-1.5.3/css/theme.css" rel="stylesheet" />
    <script src="../Scripts/jquery-3.3.1.min.js"></script>
    <script src="../Scripts/canvasjs.min.js"></script>
   
    <script type="text/javascript" charset="utf-8">
        var CountNo = 0;
        function clearOrder() {
            $("#detailOrderID").empty();
            $("#detailJigCode").empty();
            $("#detailJigName").empty();
            $("#detailRev").empty();
            $("#detailModel").empty();
            $("#detailBudget").empty();
            $("#detailPHASE").empty();
            $("#detailType").empty();
            $("#detailQty").empty();
            $("#detailClassifier").empty();
            $("#detailPrice").empty();
            $("#detailCurrency").empty();

            $("#detailAmount").empty();
            $("#detailDelDate").empty();
            $("#detailDebugDate").empty();
            $("#detailSendingDate").empty();
            $("#detailT").empty();
            $("#detailT1").empty();
            $("#detailT2").empty();
            $("#detailSupplier").empty();
            $("#detailReq").empty();
            $("#detailUse").empty();
            $("#detailPay").empty();
            $("#detailSubledger").empty();
            $("#detailCountry").empty();
            $("#detailFixAsset").empty();
            $("#detailRemark").empty();

            $("#lbRequest").empty();
            $("#lbDate").empty();
            $("#lbChecked").empty();
            $("#lbDateChecked").empty();
        }
        function detailOrder(OrderID) {
            $.ajax({
                type: "POST",
                url: "Index.aspx/AjaxGetDetailOrder",
                data: '{OrderID: "' + OrderID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    clearOrder();
                    $.each(_data, function (_data, value) {
                        var user = value;
                        if (user.IMAGE != null) {
                            image = "../../content/FilePicture/" + user.IMAGE + "";
                        }
                        else {
                            image = "../../content/FilePicture/no_image.png";
                        }
                        $("#imgDetail").attr("src", image)
                        $("#detailOrderID").append(value.ORDER_ID);
                        $("#detailJigCode").append(value.JIG_CODE);
                        $("#detailJigName").append(value.JIG_NAME);
                        $("#detailRev").append(value.REV);
                        $("#detailModel").append(value.MODEL);
                        $("#detailBudget").append(value.BUDGET);
                        $("#detailPHASE").append(value.PHASE);
                        $("#detailType").append(value.TYPE);
                        $("#detailQty").append(value.QTY);
                        $("#detailClassifier").append(value.CLASSIFIER);
                        $("#detailPrice").append(value.PRICE + " --- [<span  style='background-color: #ebf875'> Actual Price :" + value.ACTUC_PRICE / 1000 + " </span>]");
                        $("#detailCurrency").append(value.CURRENCY);
                        $("#detailAmount").append(value.AMOUNT);
                        $("#detailDelDate").append(value.DELDATE + "--- [<span  style='background-color: #ebf875'> PROMISED_DATE :" + value.PROMISED_DATE + " </span>]");
                        $("#detailDebugDate").append(value.DEBUGDATE);
                        $("#detailSendingDate").append(value.SENDINGDATE);
                        $("#detailT").append(value.SUP_NAME2);
                        $("#detailT1").append(value.SUP_NAME3);
                        $("#detailT2").append(value.SUP_NAME4);
                        $("#detailSupplier").append(value.SUP_NAME1 + " --- [<span  style='background-color: #ebf875'> Actual :" + value.ACTUC_SUPP_NAME + " </span>]");
                        $("#detailReq").append(value.REQ);
                        $("#detailUse").append(value.USE);
                        $("#detailPay").append(value.PAY);
                        $("#detailSubledger").append(value.SUBLEDGER);
                        $("#detailCountry").append(value.COUNTRY);
                        $("#detailFixAsset").append(value.MODIFYFIX);
                        $("#detailRemark").append(value.REMARK);

                        $("#lbRequest").append(value.FIRST_NAME);
                        $("#lbDate").append(value.DATEORDER);
                        $("#lbChecked").append(value.SENDINGCHECK1);
                        $("#lbDateChecked").append(value.CHECKORDERDATE);

                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });


            $("#modalDetailOrder").modal(
             {
                 backdrop: 'static',
                 keyboard: false
             });
            $("#modalDetailStatus").modal('toggle');
        }
        function getStatus(Status) {
            $.ajax({
                type: "POST",
                url: "Index.aspx/AjaxGetDataStatus",
                data: '{Status: "' + Status + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    $("#modalMsgLoading").modal('toggle');
                    var _data = response.d;
                    _data = $.parseJSON(_data);

                    $("#countWaitCheckOrder").empty();
                    $("#countWaitCheckOrder").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");
                    $("#spStatus").empty();

                    if (Status == "approved purchase request") {
                        $("#spStatus").append("Status : " + " รอ Purchase");
                    } else if (Status == "order cancellation") {
                        $("#spStatus").append("Status : " + " ถูก Cancel");
                    } else if (Status == "ordered") {
                        $("#spStatus").append("Status : " + " ออก PO แล้ว");
                    } else if (Status == "RFQ settled") {
                        $("#spStatus").append("Status : " + " รอ Purchase ปล่อย PO");
                    } else if (Status == "send back") {
                        $("#spStatus").append("Status : " + " ส่งกลับมาให้เปิดใหม่");
                    } else if (Status == "under receiving") {
                        $("#spStatus").append("Status : " + " รับของบางส่วน");
                    } else if (Status == "under RFQ") {
                        $("#spStatus").append("Status : " + " ขอราคา");
                    } else if (Status == "waiting approval of purchase request") {
                        $("#spStatus").append("Status : " + " รอ MGR,GM");
                    } else if (Status == "completed_receiving_acceptance") {
                        $("#spStatus").append("Status : " + " รับของเข้าเรียบร้อยแล้ว");
                    } else if (Status == "Wait") {
                        $("#spStatus").append("Status : " + " รอ J3 Up ตรวจเช็คการ Order");
                    } else if (Status == "Approve") {
                        $("#spStatus").append("Status : " + " รอผู้รับผิดชอบ นำเข้าระบบ Champ");
                    } else if (Status == "Rejected") {
                        $("#spStatus").append("Status : " + " รายการ Order ถูกตีกลับมาให้แก้ไข");
                    } else if (Status == "PR") {
                        $("#spStatus").append("Status : " + " อยู่ในขั้นตอนการ นำเข้าระบบ Champ");
                    }




                    $(function () {
                        var picture;
                        $("#jsGridShowStatus").jsGrid({
                            width: "100%",
                            inserting: false,
                            sorting: true,
                            paging: true,
                            data: _data,
                            pageIndex: 1,
                            pageSize: 15,
                            pageButtonCount: 5,
                            pagerContainer: null,
                            pagerFormat: "หน้าปัจุบัน: {pageIndex} &nbsp;&nbsp; {first} {prev} {pages} {next} {last} &nbsp;&nbsp; จำนวนหน้าทั้งหมด: {pageCount}",
                            pagePrevText: "ก่อนหน้า",
                            pageNextText: "ถัดไป",
                            pageFirstText: "หน้าแรก",
                            pageLastText: "หน้าสุดท้าย",
                            pageNavigatorNextText: "&#8230;",
                            pageNavigatorPrevText: "&#8230;",

                            fields: [
                            {
                                css: "h6", width: 40, align: "center", title: "No", itemTemplate: function (value) {
                                    return CountNo++;
                                }
                            },

                            { name: "JIG_NAME", type: "text", width: "27%", title: "JigName", css: "h6" },
                            { name: "REV", type: "text", width: "5%", title: "Rev.", css: "h6" },
                            { name: "QTY", type: "text", width: "5%", title: "QTy", css: "h6" },
                            { name: "PRNUMBER", type: "text", title: "PR", css: "h6" },
                            { name: "UPDRAWING", type: "text", title: "PO", css: "h6" },
                            {
                                css: "h6", type: "text", title: "OrderBy", itemTemplate: function (value, item) {
                                    return item.USERORDER;
                                }
                            },

                            { name: "STATUS", type: "text", title: "Status", width: "20%", css: "h6" },
                            {

                                width: "7%", css: "h6", itemTemplate: function (value, item) {
                                    var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                                    var $customButton = $(" <button type='button' id='btnAttachRegister' class='btn btn-default btn-sm ' data-toggle='modal' ><i class='fa fa-info'></i>&nbsp;เพิ่มเติม...</button>")
                                        .text(item.Name)
                                        .click(function (e) {
                                            detailOrder(item.ORDER_ID);
                                            e.stopPropagation();
                                        });

                                    return $result.add($customButton);
                                }
                            }
                            ]
                        });
                    });


                    $("#modalDetailStatus").modal();

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                    if (XMLHttpRequest.responseJSON == undefined) {
                        if (XMLHttpRequest.statusText == 'timeout') {
                            result = [false, 'มีการโหลดข้อมูลที่ใช้เวลานาน \r\n' + url + ' \r\n' + XMLHttpRequest.statusText + ' ( Status : ' + XMLHttpRequest.status + ' )'];
                        } else if (XMLHttpRequest.statusText == 'NetworkError') {
                            result = [false, 'NetworkError'];
                        } else {
                            result = [false, url + ' \r\n' + XMLHttpRequest.statusText + ' ( Status : ' + XMLHttpRequest.status + ' )'];
                        }
                    } else if (XMLHttpRequest.responseJSON.Message != undefined)
                        result = [false, url + ' \r\n' + XMLHttpRequest.responseJSON.Message];
                }

            });


        }
        function setZero(data) {
            if (data == null) {
                return 0;
            }
            else {
                return data;
            }
        }

        function getDataPdeMarking() {
            $.ajax({
                type: "POST",
                url: "Index.aspx/AjaxGetDataPDEMaking",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    var result = "";
                    $.each(_data, function (i, item) {



                        result += "<tr>";
                        result += "<td style='text-align:center;font-weight:bold;'>" + item.MENU + "</td> ";
                        result += "<td style='text-align:right'>" + setZero(item.TOTAL) + "</td><td style='text-align:right'>" + setZero(item.TOTAL1) + "</td>";
                        result += "<td style='text-align:right'>" + setZero(item.RANKA) + "</td><td style='text-align:right'>" + setZero(item.RANKA1) + "</td>";
                        result += "<td style='text-align:right'>" + setZero(item.RANKB1) + "</td><td style='text-align:right'>" + setZero(item.RANKB11) + "</td>";
                        result += "<td style='text-align:right'>" + setZero(item.RANKB2) + "</td><td style='text-align:right'>" + setZero(item.RANKB21) + "</td>";
                        result += "<td style='text-align:right'>" + setZero(item.RANKC) + "</td><td style='text-align:right'>" + setZero(item.RANKC1) + "</td>";
                        //result += "<td>" + _data[0]["STOCK_ID"] + "</td>";
                        //result += "<td>" + _data[0]["JIG_NAME"] + "</td>";
                        //result += "<td>" + _data[0]["JIG_CODE"] + "</td>";
                        //result += "<td>" + _data[0]["REV_INSTOCK"] + "</td>";
                        //result += "<td>" + "" + "</td>";
                        //result += "<td>" + " <button type='button' id='btnAttachRegister' class='btn btn-info btn-sm ' onclick='inputdateJudment(" + '"' + table.rows.length + '"' + "   )' data-toggle='modal' ><i class='fa fa-history'></i>&nbsp;Judment Plan</button>" + "</td>";

                        result += "</tr>";


                    });
                    $("#tbbeforeRegister").append(result);
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                    //alert(errorThrown);
                }

            });
        }

        function getDataUserMarking() {
            $.ajax({
                type: "POST",
                url: "Index.aspx/AjaxGetDataUserMaking",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    var result = "";
                    $.each(_data, function (i, item) {



                        result += "<tr>";
                        result += "<td style='text-align:center;font-weight:bold;'>" + item.MENU + "</td> ";
                        result += "<td style='text-align:right'>" + setZero(item.TOTAL) + "</td><td style='text-align:right'>" + setZero(item.TOTAL1) + "</td>";
                        result += "<td style='text-align:right'>" + setZero(item.RANKA) + "</td><td style='text-align:right'>" + setZero(item.RANKA1) + "</td>";
                        result += "<td style='text-align:right'>" + setZero(item.RANKB1) + "</td><td style='text-align:right'>" + setZero(item.RANKB11) + "</td>";
                        result += "<td style='text-align:right'>" + setZero(item.RANKB2) + "</td><td style='text-align:right'>" + setZero(item.RANKB21) + "</td>";
                        result += "<td style='text-align:right'>" + setZero(item.RANKC) + "</td><td style='text-align:right'>" + setZero(item.RANKC1) + "</td>";
                        //result += "<td>" + _data[0]["STOCK_ID"] + "</td>";
                        //result += "<td>" + _data[0]["JIG_NAME"] + "</td>";
                        //result += "<td>" + _data[0]["JIG_CODE"] + "</td>";
                        //result += "<td>" + _data[0]["REV_INSTOCK"] + "</td>";
                        //result += "<td>" + "" + "</td>";
                        //result += "<td>" + " <button type='button' id='btnAttachRegister' class='btn btn-info btn-sm ' onclick='inputdateJudment(" + '"' + table.rows.length + '"' + "   )' data-toggle='modal' ><i class='fa fa-history'></i>&nbsp;Judment Plan</button>" + "</td>";

                        result += "</tr>";


                    });
                    $("#tbbeforeRegisterUser").append(result);
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception

                }

            });
        }

        var monthNames = ["Jan", "Feb", "Mar", "Apr", "May", "Jun",
"Jul", "August", "Sep", "Oct", "Nov", "Dec"
        ];

        // Cost ECN-----------------------------------------------------

        function setExchaneRate(Currency) {


            var EXCHANGE_RATE;
            $.ajax({
                type: "POST",
                url: "Index.aspx/AjaxGetExchangeRate",
                data: '{Currency: "' + Currency + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $.each(_data, function (_data, value) {
                        EXCHANGE_RATE = value.EXCHANGE_RATE;
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
            return EXCHANGE_RATE;
        }
        function setDataCostECN() {
            var ctx = document.getElementById("myChartCostECN").getContext("2d");
            var data1 = [];
            var data2 = [];


            $.ajax({
                type: "POST",
                url: "Index.aspx/AjaxGetDataCostECN",
                data: '{Year: "' + $("#selYear").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    var _data = response.d;
                    _data = $.parseJSON(_data);

                    var amount = 0;
                    var cost1 = 0;
                    var cost2 = 0;
                    var cost3 = 0;


                    var data1 = [];
                    for (i = 0; i < _data.length; i++) {
                        data1.push(_data[i]["AMOUNT"]/1000);
                      
                    }

                    
                   


                    var data = {
                        labels: [
                            "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
                        ],
                        datasets: [{
                            label: "Cost",
                            backgroundColor: "#e63946",
                            data: data1
                        } ]
                    };
                    var myBarChart = new Chart(ctx, {
                        type: 'bar',
                        data: data,
                        options: {
                            barValueSpacing: 20,
                            scales: {
                                yAxes: [{
                                    ticks: {
                                        min: 0,
                                    }
                                }],

                            },
                            plugins: {
                                labels: {
                                    render: 'value'
                                }
                            },
                            title: {
                                display: true,
                                text: 'Design Miss Cost Order [KTHB]'
                            },
                        }
                        ,

                    });


                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                   // alert(errorThrown);
                }

            });






        }



        //Inhouse TDM---------------------------------------------------


        function setDataCostOrderAll() {
            var ctx = document.getElementById("myChartOtderTDM").getContext("2d");
            var data1 = [];
            var data2 = [];


            $.ajax({
                type: "POST",
                url: "Index.aspx/AjaxGetDataCostOrder",
                data: '{Year: "' + $("#selYear").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    var _data = response.d;
                    _data1 = $.parseJSON(_data.Item1);
                    for (i = 0; i < _data1.length; i++) {

                        var twoPlacedFloat = parseFloat(parseFloat(_data1[i]["AMOUNT"])).toFixed(2);

                        data1.push((twoPlacedFloat / 1000).toFixed(1));

                    }

                    _data2 = $.parseJSON(_data.Item2);
                    for (i = 0; i < _data2.length; i++) {


                        var twoPlacedFloat = parseFloat(parseFloat(_data2[i]["AMOUNT"])).toFixed(1);
                        data2.push(twoPlacedFloat/1000);

                    }

                    var data = {
                        labels: [
                            "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
                        ],
                        datasets: [{
                            label: "SUPPLIER",
                            backgroundColor: "#1d3557",
                            data: data1
                        }, {
                          
                            label: "TDM",
                            backgroundColor: "#e63946",
                            data: data2
                        }, ]
                    };
                    var myBarChart = new Chart(ctx, {
                        type: 'bar',
                        data: data,
                        options: {
                            barValueSpacing: 20,
                            scales: {
                                yAxes: [{
                                    ticks: {
                                        min: 0,
                                    }
                                }],

                            },
                            plugins: {
                                labels: {
                                    render: 'value'
                                }
                            },
                            title: {
                                display: true,
                                text: 'Visible  Cost Order Control[KTHB]'
                            },
                        }
                        ,

                    });


                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                   // alert(errorThrown);
                }

            });






        }

        function setDataTDM() {
            var ctx = document.getElementById("myChartTDM").getContext("2d");
            var data1 = [];
            var data2 = [];


            $.ajax({
                type: "POST",
                url: "Index.aspx/AjaxGetDataTDM",
                data: '{Year: "' + $("#selYear").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    var _data = response.d;
                    _data1 = $.parseJSON(_data.Item1);
                    for (i = 0; i < _data1.length; i++) {
                        data1.push(_data1[i]["COUNT_ACCEPT"]);
                       
                    }

                    _data2 = $.parseJSON(_data.Item2);
                    for (i = 0; i < _data2.length; i++) {
                        data2.push(_data2[i]["COUNT_ALL"]);

                    }

                    var data = {
                        labels: [
                            "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
                        ],
                        datasets: [{
                            label: "Total Req.",
                            backgroundColor: "#1d3557",
                            data: data2
                        }, {
                            label: "TDM Support",
                            backgroundColor: "#e63946",
                            data: data1
                        }, ]
                    };
                    var myBarChart = new Chart(ctx, {
                        type: 'bar',
                        data: data,
                        options: {
                            barValueSpacing: 20,
                            scales: {
                                yAxes: [{
                                    ticks: {
                                        min: 0,
                                    }
                                }],

                            },
                            plugins: {
                                labels: {
                                    render: 'value'
                                }
                            },
                            title: {
                                display: true,
                                text: 'Visible Order Control'
                            },
                        }
                        ,

                    });


                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                   // alert(errorThrown);
                }

            });






        }


        //ECN -----------------------------------------------------------
        
        function setDataCountCEN() {
            var ctx = document.getElementById("myChartECN").getContext("2d");
            var data1 = [];
            var data2 = [];
            var labelMonth = [];
            var listData = [];
            $.ajax({
                type: "POST",
                url: "Index.aspx/AjaxGetDataECN",
                data: '{Year: "' + $("#selYear").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    var _data = response.d;
                    _data = $.parseJSON(_data);
                    var label = [];
                    var accu = 0;
                    for (i = 0; i < _data.length; i++) {
                        var month;
                        if (_data[i]["DATE_JOB"] == null) {
                            month = _data[i]["DATE_JOB1"].split('-');
                        }
                        else {
                            month = _data[i]["DATE_JOB"].split('-');
                        }


                        var tempData = {};
                        $.extend(tempData, {
                            DATE_JOB: month[0], 
                            COUNT_ECN: _data[i]["COUNT_ECN"],

                        });
                        listData.push(tempData);



                      
                    }
                    listData = listData.sort(function (a, b)
                    { return a.DATE_JOB - b.DATE_JOB });
                    for (i = 0; i < listData.length; i++) {



                        var t = parseInt(listData[i]["DATE_JOB"]).toFixed(0);
                       
                        //data1.push(listData[i]["COUNT_ECN"]);
                       // data2.push(accu);
                        //label.push(monthNames[t-1]);


                        for (j = 0; j < 12; j++) {
                            if (j == t - 1) {
                                accu += parseInt(listData[i]["COUNT_ECN"]);
                                if (data1[j] == 0 || data1[j] == undefined) {
                                    data1[j] = listData[i]["COUNT_ECN"];
                                    data2[j] = accu;

                                }

                                //if (data2[j] == 0 || data2[j] == undefined) {
                                //    data2[j] = accu;
                                //}

                            }
                            else {

                                
                                if (data1[j] == 0 || data1[j] == undefined) {
                                    data1[j] = 0;
                                    data2[j] = accu;

                                }
                                //if (data2[j] == 0 || data2[j] == undefined) {
                                //   data2[j] = accu;
                                //}

                            }
                        }



                        
                    }
                    var data = {
                        //labels: label,
                        labels: ["Jan", "Feb", "Mar", "Apr", "May", "Jun",
"Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
                        ],
                        datasets: [

                            {
                                type: 'line',
                                label: 'Accu',
                                borderColor: '#1d3557',
                                backgroundColor: "#a8dadc",
                                borderWidth: 2,
                                fill: false,

                                data: data2
                            },
                            {
                                type: 'bar',
                                label: "ECN",
                                backgroundColor: "#e63946",
                                data: data1
                            },
                        
                        ]
                    };
                    var myBarChart = new Chart(ctx, {
                        type: 'bar',
                        data: data,
                        options: {
                            barValueSpacing: 20,
                            scales: {
                                yAxes: [{
                                    ticks: {
                                        min: 0,
                                    }
                                }],

                            },
                            
                            plugins: {
                                labels: {
                                    render: 'value'
                                }
                            },
                            title: {
                                display: true,
                                text: 'ECN'
                            },
                            
                        }
                    });


                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                   // alert(errorThrown);
                }

            });






        }

        function setDataCountCENCatgory() {
            var ctx = document.getElementById("myChartECNCatgory").getContext("2d");
            var data1 = [];
            var data2 = [];


            $.ajax({
                type: "POST",
                url: "Index.aspx/AjaxGetDataECNCatgory",
                data: '{Year: "' + $("#selYear").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    var _data = response.d;
                    _data = $.parseJSON(_data);
                    var accu = 0;
                    for (i = 0; i < _data.length; i++) {

                      
                        data1.push(_data[i]["RATE"]);
                        data2.push(_data[i]["ECN_CATGORY"]);
                    }

                    var data = {
                        labels: data2,
                        datasets: [
                            {
                                fillColor: "#79D1CF",
                                strokeColor: "#79D1CF",
                                strokeColor: "#79D1CF",
                                backgroundColor: [
                                    '#1d3557',
                                    '#e63946',
                                     '#a8dadc'], 

                                data: data1
                            },
                       

                        ]
                    };
                    var myBarChart = new Chart(ctx, {
                        

                        type: 'pie',
                        data: data,
                        options: {
                            
                            title: {
                                display: true,
                                text: 'Case of ECN Rate '
                            },
                            plugins: {
                                labels: {
                                    fontColor: ['#f1faee', '#1d3557', '#1d3557'],

                                }
                            }
                        },
                      
                    });

                 

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                    //alert(errorThrown);
                }

            });

           



        }

        //New Design-----------------------------------------------------
        function setDataControlDesign() {
            var ctx = document.getElementById("myChart").getContext("2d");
            var data1 = [];
            var data2 = [];
            var labelMonth = [];
            var listData = [];
            $.ajax({
                type: "POST",
                url: "Index.aspx/AjaxGetDataControlDesign",
                data: '{Year: "' + $("#selYear").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    var _data = response.d;
                    var label = [];
                    _data = $.parseJSON(_data);
                    for (i = 0; i < _data.length; i++) {

                        var month;
                        if (_data[i]["DATE_JOB"] == null) {
                            month = _data[i]["DATE_JOB1"].split('-');
                        }
                        else {
                            month = _data[i]["DATE_JOB"].split('-');
                        }

                        var tempData = {};
                        $.extend(tempData, {
                            DATE_JOB: month[0],
                            COUNT_NEW: _data[i]["COUNT_NEW"],
                            COUNT_ECN: _data[i]["COUNT_ECN"],
                         
                        });
                        listData.push(tempData); 
                      

                    }

                    listData = listData.sort(function (a, b)
                    { return a.MONTH - b.MONTH });
 
                    for (i = 0; i < listData.length; i++) {

                        var t = parseInt(listData[i]["DATE_JOB"]).toFixed(0);
                        var countNew = 0;
                        var countECN = 0;
                        if (listData[i]["COUNT_NEW"] != null)
                            countNew = _data[i]["COUNT_NEW"];

                        if (listData[i]["COUNT_ECN"] != null)
                            countECN = _data[i]["COUNT_ECN"];



                   

                        for (j = 0; j < 12; j++)
                        {
                            if (j == t - 1) {

                                if (data1[j] == 0 || data1[j] == undefined) {
                                    data1[j] = countNew;
                                   
                                }

                                if (data2[j] == 0 || data2[j] == undefined) { 
                                    data2[j] = countECN;
                                }
                                
                            }
                            else {
                                if (data1[j] == 0 || data1[j] == undefined) {
                                    data1[j] = 0;
                                    
                                }
                                if (data2[j] == 0 || data2[j] == undefined) {
                                    data2[j] = 0;
                                }
                                 
                            }
                        }
                       
                       
                        label.push(monthNames[t - 1]);
                    }


                    var data = {
                        labels: ["Jan", "Feb", "Mar", "Apr", "May", "Jun",
"Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
                        ],
                        datasets: [{
                            label: "NewDesign",
                            backgroundColor: "#1d3557",
                            data: data1
                        }, {
                            label: "ECN",
                            backgroundColor: "#e63946",
                            data: data2
                        }, ]
                    };
                    var myBarChart = new Chart(ctx, {
                        type: 'bar',
                        data: data,
                        options: {
                            barValueSpacing: 20,
                            scales: {
                                yAxes: [{
                                    ticks: {
                                        min: 0,
                                    }
                                }],

                            },
                            plugins: {
                                labels: {
                                    render: 'value',
                                }
                            }
                        }
                        ,
                         
                    });


                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                   // alert(errorThrown);
                }

            });






        }

        function setDataTypeDesign() {
           
            var data1 = [];
            var data2 = [];
            var data3 = [];
            var data4 = [];
          
            var listData = [];
            var labelMonth = [];
            var lps =0;
            var total = 0;
            var percen = 0;
            $.ajax({
                type: "POST",
                url: "Index.aspx/AjaxGetDataDesignType",
                data: '{Year: "' + $("#selYear").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    var _data = response.d;
                    _data = $.parseJSON(_data);
                    var label = [];
                    for (i = 0; i < _data.length; i++) {


                        var month;
                        if (_data[i]["DATE_JOB"] != null) {
                            month = _data[i]["DATE_JOB"].split('-');
                        }
                        else if (_data[i]["DATE_JOB1"] != null) {
                            month = _data[i]["DATE_JOB1"].split('-');
                        }
                        else {
                            month = _data[i]["DATE_JOB2"].split('-');
                        }

                        var t = parseInt(month[0]).toFixed(0);
                        var tempData = {};
                        $.extend(tempData, {
                            MONTH: month[0],
                            CHT: _data[i]["COUNT_CHT"],
                            CVN_JP: _data[i]["COUNT_OTHER"] ,
                            SUPP: _data[i]["COUNT_SUPP"],
                        });
                        listData.push(tempData);
                      
                       
                    }

                   

                    listData = listData.sort(function (a, b)
                    { return a.MONTH - b.MONTH });
                 


                    //label = label.sort();
                    for (i = 0; i < listData.length; i++) {
                        

                        var t = parseInt(listData[i]["MONTH"]).toFixed(0);
                        //data1.push(listData[i]["CHT"]);
                        //data2.push(listData[i]["CVN_JP"]);
                        //data3.push(listData[i]["SUPP"]);
                        //label.push(monthNames[t-1]);




                        for (j = 0; j < 12; j++) {
                            if (j == t - 1) {

                                if (data1[j] == 0 || data1[j] == undefined) {
                                    data1[j] = listData[i]["CHT"];

                                }

                                if (data2[j] == 0 || data2[j] == undefined) {
                                    data2[j] = listData[i]["CVN_JP"];
                                }

                                if (data3[j] == 0 || data3[j] == undefined) {
                                    data3[j] = listData[i]["SUPP"];
                                }

                            }
                            else {
                                if (data1[j] == 0 || data1[j] == undefined) {
                                    data1[j] = 0;

                                }
                                if (data2[j] == 0 || data2[j] == undefined) {
                                    data2[j] = 0;
                                }

                                if (data3[j] == 0 || data3[j] == undefined) {
                                    data3[j] =0;
                                }

                            }
                        }



                        lps = lps + parseInt(listData[i]["CHT"]) + parseInt(listData[i]["SUPP"]);
                        total = total + parseInt(listData[i]["CHT"]) + parseInt(listData[i]["CVN_JP"]) + parseInt(listData[i]["SUPP"]);

                    }

                    percen = lps * 100 / total;


                    var ctx = document.getElementById("myChartTypeDesign").getContext("2d");
                    var data = {
                       
                        //labels: label,
                        labels: ["Jan", "Feb", "Mar", "Apr", "May", "Jun",
"Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
                        ],
                        datasets: [
                            

                        {

                            type: 'bar',
                            label: "CHT Design",
                            backgroundColor: "#1d3557",
                            data: data1
                        },
                        {
                            type: 'bar',
                            label: "Supplier Design",
                            backgroundColor: "#e63946",
                            data: data3
                        },
                        {
                            type: 'bar',
                            label: "Japan/CVN Design",
                            backgroundColor: "#f77f00",
                            data: data2
                        }
                        
                        ]
                    };
                    var myBarChart = new Chart(ctx, {
                        type: 'bar',
                        data: data,

                        options: {
                            barValueSpacing: 20,
                            scales: {
                                yAxes: [{
                                    ticks: {
                                        min: 0,

                                    }
                                }],

                            },
                            title: {
                                display: true,
                                text: 'Design Catgory'
                            },
                            plugins: {
                                labels: {
                                    render: 'value',
                                  
                                }
                            }
                        }
                    });



                    var ctx1 = document.getElementById("myChartLPSDesign").getContext("2d");
                    var data = {
                        labels: ["CHT Design", "Japan/CVN Design"],
                        datasets: [
                          {
                              fill: true,
                              backgroundColor: [
                                  '#1d3557',
                                  '#e63946'],
                              data: [percen, 100-percen],
                              // Notice the borderColor 
                          //    borderColor: ['black', 'black'],
                             // borderWidth: [2, 2]
                          }
                        ]
                    };
                    var myBarChart1 = new Chart(ctx1, {
                        type: 'pie',
                        data: data,
                        options: {
                            title: {
                                display: true,
                                text: 'LPS Design Rate %'
                            },
                            plugins: {
                                labels: {
                                    
                                    fontColor: ['#f1faee', '#1d3557', ],
                                }
                            }
                        }
                    });


                   

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                    //alert(errorThrown);
                }

            });


        } 

        function setDataInhouseDesign() {
            var ctx = document.getElementById("myChartInhouseDesign").getContext("2d");
            var data1 = [];
            var data2 = [];
            var data3 = [];
            $.ajax({
                type: "POST",
                url: "Index.aspx/AjaxGetDataInhouse",
                data: '{Year: "' + $("#selYear").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    var _data = response.d;
                    _data = $.parseJSON(_data);
                    //for (i = 0; i < _data.length; i++) {
                    //    data1.push(_data[i]["NEW_MODEL"], _data[i]["MINOR_CHANGE"], _data[i]["CURRENT_MODEL"]);
                      
                    //}


                    var data = {
                        labels: ["NEW_MODEL", "MINOR_CHANGE", "CURRENT_MODEL"],
                        datasets: [
                          {
                              fill: true,
                              backgroundColor: [
                                  '#1d3557',
                                  '#f77f00',
                                   '#e63946'],
                              data: [_data[0]["NEW_MODEL"], _data[0]["MINOR_CHANGE"], _data[0]["CURRENT_MODEL"]],
                              // Notice the borderColor 
                              //    borderColor: ['black', 'black'],
                              // borderWidth: [2, 2]
                          }
                        ]
                    };

               
                    var myBarChart = new Chart(ctx, {
                        type: 'pie',
                        data: data, 
                        options: {
                             
                            title: {
                                display: true,
                                text: 'Inhouse Design Rate %'
                            },
                            plugins: {
                                labels: {
                                    fontColor: ['#f1faee', '#1d3557', '#1d3557'],

                                }
                            }
                        }
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                   // alert(errorThrown);
                }
            });

        }

       

    

        $(document).ready(function () {
            
            

            var d = new Date();
            var n = d.getFullYear();

            $("#selYear").val(n)
            $("#selYear").change(function () {
                setDataCostECN();
                setDataCostOrderAll();
                setDataTDM();

                setDataCountCENCatgory();
                setDataCountCEN();
                setDataControlDesign();
                setDataTypeDesign();
                setDataInhouseDesign();

                $("#modalMsgLoading").modal('toggle');
            });

            setDataCostECN();
            setDataCostOrderAll();
            setDataTDM();

            setDataCountCENCatgory();
            setDataCountCEN();
            setDataControlDesign();
            setDataTypeDesign();
            setDataInhouseDesign();
            $("#modalDetailOrder").on("hidden.bs.modal", function () {
                $("#modalDetailStatus").modal();
            });
            getDataPdeMarking();
            getDataUserMarking();
            //$("#jsGridShowStatus").jsGrid({
            //    //....................... Load Data ........................................
            //    onDataLoading: function (args)// before controller.loadData
            //    {

            //        $("#modalMsgLoading").modal({
            //            backdrop: 'static',
            //            keyboard: false
            //        });

            //    },
            //    onDataLoaded: function (args) // on done of controller.loadData
            //    {
            //        $("#modalMsgLoading").modal('toggle');

            //    },
            //    //......................................................................... 

            //    //..................... On Chang Page ......................................
            //    onRefreshing: function (args) {

            //        CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
            //    },
            //    //...........................................................................
            //});

            $.ajax({
                type: "POST",
                url: "Index.aspx/AjaxGetDataStatusOrder",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {


                    var _data = response.d;
                    _data = $.parseJSON(_data);
                    var dataPoints = [];
                    $.each(_data, function (key, value) {

                        dataPoints.push({ y: parseFloat(value["PERCENT"]), label: value["STATUS"] });
                    });
                    var chart = new CanvasJS.Chart("chartContainerSumStatusOrder", {
                        theme: "light2", // "light1", "light2", "dark1", "dark2"
                        exportEnabled: true,
                        animationEnabled: true,
                        title: {
                            text: "Status Order Jig/Tool "
                        },

                        data: [{
                            //click: function (e) {
                            //    alert(e.dataPoint.label );
                            //},
                            type: "pie",
                            startAngle: 25,
                            toolTipContent: "<b>{label}</b>: {y}%",
                            indexLabelFontSize: 10,
                            indexLabel: "{label} - {y}%",
                            dataPoints: dataPoints,
                            click: function (e) {

                                getStatus(e.dataPoint.label);
                            },


                        }]

                    });
                    chart.render();

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                    if (XMLHttpRequest.responseJSON == undefined) {
                        if (XMLHttpRequest.statusText == 'timeout') {
                            result = [false, 'มีการโหลดข้อมูลที่ใช้เวลานาน \r\n' + url + ' \r\n' + XMLHttpRequest.statusText + ' ( Status : ' + XMLHttpRequest.status + ' )'];
                        } else if (XMLHttpRequest.statusText == 'NetworkError') {
                            result = [false, 'NetworkError'];
                        } else {
                            result = [false, url + ' \r\n' + XMLHttpRequest.statusText + ' ( Status : ' + XMLHttpRequest.status + ' )'];
                        }
                    } else if (XMLHttpRequest.responseJSON.Message != undefined)
                        result = [false, url + ' \r\n' + XMLHttpRequest.responseJSON.Message];
                }

            });


            $.ajax({
                type: "POST",
                url: "Index.aspx/AjaxGetDataStatusStock",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {


                    var _data = response.d;
                    _data = $.parseJSON(_data);
                    var dataPoints = [];
                    $.each(_data, function (key, value) {

                        dataPoints.push({ y: parseFloat(value["PERCENT"]), label: value["STATUS_STOCK"] });
                    });
                    var chart = new CanvasJS.Chart("chartContainerSumStatus", {
                        theme: "light2", // "light1", "light2", "dark1", "dark2"
                        exportEnabled: true,
                        animationEnabled: true,
                        title: {
                            text: "Status Stock Jig/Tool "
                        },
                        data: [{
                            type: "pie",
                            startAngle: 25,
                            toolTipContent: "<b>{label}</b>: {y}%",

                            indexLabelFontSize: 10,
                            indexLabel: "{label} - {y}%",
                            dataPoints: dataPoints

                        }]
                    });
                    chart.render();

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                    if (XMLHttpRequest.responseJSON == undefined) {
                        if (XMLHttpRequest.statusText == 'timeout') {
                            result = [false, 'มีการโหลดข้อมูลที่ใช้เวลานาน \r\n' + url + ' \r\n' + XMLHttpRequest.statusText + ' ( Status : ' + XMLHttpRequest.status + ' )'];
                        } else if (XMLHttpRequest.statusText == 'NetworkError') {
                            result = [false, 'NetworkError'];
                        } else {
                            result = [false, url + ' \r\n' + XMLHttpRequest.statusText + ' ( Status : ' + XMLHttpRequest.status + ' )'];
                        }
                    } else if (XMLHttpRequest.responseJSON.Message != undefined)
                        result = [false, url + ' \r\n' + XMLHttpRequest.responseJSON.Message];
                }

            });


            $.ajax({
                type: "POST",
                url: "Index.aspx/AjaxGetDataTanaoroshi",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {


                    var _data = response.d;
                    _data = $.parseJSON(_data);
                    var dataPoints = [];
                    $.each(_data, function (key, value) {

                        dataPoints.push({ y: parseInt(value["TOTAL"]), label: value["DEPT_ABB_NAME"] });
                    });
                    var chart = new CanvasJS.Chart("chartContainer", {
                        animationEnabled: true,
                        exportEnabled: true,
                        theme: "light2", // "light1", "light2", "dark1", "dark2"
                        title: {
                            text: "จำนวน Jig/Tool ของแต่ละหน้างาน(SET)"
                        },
                        axisY: {
                            title: "Qty(Set)",

                        },
                        axisX: {

                            labelMaxWidth: 100,
                            labelWrap: true,   // change it to false
                            interval: 1,
                            labelAngle: 45,
                            labelFontSize: 10
                        },
                        data: [{
                            indexLabel: "{y}",
                            type: "column",

                            legendMarkerColor: "grey",
                            //   legendText: "MMbbl = one million barrels",

                            dataPoints: dataPoints

                        }]
                    });
                    chart.render();

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                    if (XMLHttpRequest.responseJSON == undefined) {
                        if (XMLHttpRequest.statusText == 'timeout') {
                            result = [false, 'มีการโหลดข้อมูลที่ใช้เวลานาน \r\n' + url + ' \r\n' + XMLHttpRequest.statusText + ' ( Status : ' + XMLHttpRequest.status + ' )'];
                        } else if (XMLHttpRequest.statusText == 'NetworkError') {
                            result = [false, 'NetworkError'];
                        } else {
                            result = [false, url + ' \r\n' + XMLHttpRequest.statusText + ' ( Status : ' + XMLHttpRequest.status + ' )'];
                        }
                    } else if (XMLHttpRequest.responseJSON.Message != undefined)
                        result = [false, url + ' \r\n' + XMLHttpRequest.responseJSON.Message];
                }

            });

            $.ajax({
                type: "POST",
                url: "Index.aspx/AjaxGetDataSumaryRegister",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {

                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {

                    $("#modalMsgLoading").modal('toggle');
                    var _data = response.d;
                    _data = $.parseJSON(_data);
                    var dataPoints = [];
                    $.each(_data, function (key, value) {

                        dataPoints.push({ y: parseInt(value["TOTAL"]), label: value["DEPT_ABB_NAME"] });
                    });
                    var chart = new CanvasJS.Chart("chartContainerSumRegister", {
                        animationEnabled: true,
                        exportEnabled: true,
                        theme: "light2", // "light1", "light2", "dark1", "dark2"
                        title: {
                            text: "Jig/Tool Marking(ITEM)"
                        },
                        axisY: {
                            title: "Qty(Item)"

                        },
                        axisX: {
                            labelMaxWidth: 70,
                            labelWrap: true,   // change it to false
                            interval: 1,
                            labelAngle: 45,
                            labelFontSize: 10
                        },
                        data: [{
                            type: "column",
                            legendMarkerColor: "grey",
                            indexLabel: "{y}",
                            //   legendText: "MMbbl = one million barrels",

                            dataPoints: dataPoints

                        }]
                    });
                    chart.render();

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                    if (XMLHttpRequest.responseJSON == undefined) {
                        if (XMLHttpRequest.statusText == 'timeout') {
                            result = [false, 'มีการโหลดข้อมูลที่ใช้เวลานาน \r\n' + url + ' \r\n' + XMLHttpRequest.statusText + ' ( Status : ' + XMLHttpRequest.status + ' )'];
                        } else if (XMLHttpRequest.statusText == 'NetworkError') {
                            result = [false, 'NetworkError'];
                        } else {
                            result = [false, url + ' \r\n' + XMLHttpRequest.statusText + ' ( Status : ' + XMLHttpRequest.status + ' )'];
                        }
                    } else if (XMLHttpRequest.responseJSON.Message != undefined)
                        result = [false, url + ' \r\n' + XMLHttpRequest.responseJSON.Message];
                }

            });



        });
        function toggleDataSeries(e) {
            if (typeof (e.dataSeries.visible) === "undefined" || e.dataSeries.visible) {
                e.dataSeries.visible = false;
            }
            else {
                e.dataSeries.visible = true;
            }
            chart.render();
        }



    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h1>JIG CONTROL ONLINE VERSION 2.20</h1>
    <div style="width: 100%; height: 5px; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(51,122,183,1) 44%, rgba(0,212,255,0) 100%);"></div>
    <br />
    
    <!-- /.col-lg-12 -->
    <div id="modalMsgLoading" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-content" style="text-align: center;">
                    <br />
                    <img alt="" src="../../images/loading/load.gif" width="250" height="250" />
                    <br />
                </div>
            </div>

        </div>
    </div>
    <ul class="nav nav-tabs" role="tablist">
        <li id="tabNew"  role="presentation"><a href="#order" aria-controls="home" id="menuModel" role="tab" data-toggle="tab">Visible Control Order </a></li>
        <li id="tabMod" class="active" role="presentation"><a href="#register" aria-controls="profile" role="tab" id="menuChecker" data-toggle="tab">Visible Control Register </a></li>

    </ul>
    <div class="tab-content">

        <div role="tabpanel" class="tab-pane" id="order">
            <br />

            <table style="width: 100%">
                <tr>
                    <td>
                        <div class="col-xs-6" style="border-width: 1px; border-style: dotted">
                            <div id="chartContainerSumStatus" style="height: 370px; width: 100%;"></div>
                        </div>
                        <div class="col-xs-6" style="border-width: 1px; border-style: dotted">
                            <div id="chartContainerSumStatusOrder" style="height: 370px; width: 100%;"></div>
                        </div>
                        <br />
                        <div class="col-xs-6" style="border-width: 1px; border-style: dotted">
                            <div id="chartContainerSumRegister" style="height: 370px; width: 100%;"></div>
                        </div>
                        <div class="col-xs-6" style="border-width: 1px; border-style: dotted">
                            <div id="chartContainer" style="height: 370px; width: 100%;"></div>

                        </div>

                    </td>
                </tr>
                <tr>
                    <td>

                        <div class="panel panel-primary">
                            <div class="panel-heading">
                                <h3 class="panel-title">Jig PDE Marking</h3>
                            </div>
                            <div class="panel-body">
                                <table class="table table-bordered table-condensed" style="font-size: 12px">
                                    <thead>
                                        <tr style="font-weight: bold; text-align: center; vertical-align: middle">
                                            <th rowspan="2" style="text-align: center">Div</th>
                                            <th colspan="2" style="text-align: center">Total</th>
                                            <%--  <th>JigName</th>
                <th>JigCode</th>
                <th>Rev</th>
                <th>JUDGMENT</th>
                <th></th>--%>
                                            <th colspan="2" style="text-align: center">Rank_A</th>
                                            <th colspan="2" style="text-align: center">Rank_B1</th>
                                            <th colspan="2" style="text-align: center">Rank_B2</th>
                                            <th colspan="2" style="text-align: center">Rank_C</th>
                                        </tr>

                                        <tr>
                                            <th style="text-align: center">Item</th>
                                            <th style="text-align: center">Set</th>

                                            <th style="text-align: center">Item</th>
                                            <th style="text-align: center">Set</th>
                                            <th style="text-align: center">Item</th>
                                            <th style="text-align: center">Set</th>
                                            <th style="text-align: center">Item</th>
                                            <th style="text-align: center">Set</th>
                                            <th style="text-align: center">Item</th>
                                            <th style="text-align: center">Set</th>
                                        </tr>


                                    </thead>
                                    <tbody id="tbbeforeRegister">
                                    </tbody>
                                </table>
                            </div>
                        </div>

                        <div class="panel panel-primary">
                            <div class="panel-heading">
                                <h3 class="panel-title">Jig User Marking</h3>
                            </div>
                            <div class="panel-body">
                                <table class="table table-bordered table-condensed" style="font-size: 12px">
                                    <thead>
                                        <tr style="font-weight: bold; text-align: center; vertical-align: middle">
                                            <th rowspan="2" style="text-align: center">Div</th>
                                            <th colspan="2" style="text-align: center">Total</th>
                                            <%--  <th>JigName</th>
                <th>JigCode</th>
                <th>Rev</th>
                <th>JUDGMENT</th>
                <th></th>--%>
                                            <th colspan="2" style="text-align: center">Rank_A</th>
                                            <th colspan="2" style="text-align: center">Rank_B1</th>
                                            <th colspan="2" style="text-align: center">Rank_B2</th>
                                            <th colspan="2" style="text-align: center">Rank_C</th>
                                        </tr>

                                        <tr>
                                            <th style="text-align: center">Item</th>
                                            <th style="text-align: center">Set</th>

                                            <th style="text-align: center">Item</th>
                                            <th style="text-align: center">Set</th>
                                            <th style="text-align: center">Item</th>
                                            <th style="text-align: center">Set</th>
                                            <th style="text-align: center">Item</th>
                                            <th style="text-align: center">Set</th>
                                            <th style="text-align: center">Item</th>
                                            <th style="text-align: center">Set</th>
                                        </tr>


                                    </thead>
                                    <tbody id="tbbeforeRegisterUser">
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </td>
                </tr>
            </table>





        </div>
        <div role="tabpanel" class="tab-pane active" id="register">

            <br />
            <div class="col-xl-12">
                <div class="col-xl-4">Year : </div>
                <div class="col-xl-4">
                    <select id="selYear" class="form-control" style="width: 30%">
                        <option>2019</option>
                        <option>2020</option>
                        <option>2021</option>
                        <option>2022</option>
                        <option>2023</option>
                        <option>2024</option>
                        <option>2025</option>
                        <option>2026</option>
                        <option>2027</option>
                        <option>2028</option>
                    </select>
                </div>
            </div>


            <div class="col-xs-12" style="border-width: 1px; border-style: dotted">
                <canvas id="myChart" style="" height="70"></canvas>
            </div>
            <div class="col-xs-12" style="border-width: 1px; border-style: dotted">
                <table style="width: 100%" class="table-bordered">
                    <tr>
                        <td>
                            <h5><i>New Design </i></h5>
                        </td>
                        <td>
                            <h5><i>ECN </i></h5>
                        </td>
                        <td>
                            <h5><i>Order </i></h5>
                        </td>


                    </tr>
                    <tr>
                        <td style="width: 33.33%">
                            <canvas id="myChartTypeDesign" style="width: 100%;" height="250"></canvas>
                        </td>
                        <td style="width: 33.33%">
                            <canvas id="myChartECN" style="width: 100%;" height="250"></canvas>
                        </td>
                        <td style="width: 33.33%">
                              <canvas id="myChartTDM" style="width: 100%;" height="250"></canvas>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <canvas id="myChartLPSDesign" style="width: 100%;" height="250"></canvas>
                        </td>
                        <td>
                            <canvas id="myChartECNCatgory" style="width: 100%;" height="250"></canvas>
                        </td>
                        <td> <canvas id="myChartOtderTDM" style="width: 100%;" height="250"></canvas></td>
                    </tr>
                    <tr>
                        <td>
                            <canvas id="myChartInhouseDesign" style="width: 100%;" height="250"></canvas>


                        </td>
                        <td> <canvas id="myChartCostECN" style="width: 100%;" height="250"></canvas></td>
                         <td></td>
                    </tr>
                </table>

            </div>


        </div>


    </div>


    <div id="modalDetailOrder" class="modal" style="overflow: auto" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>

                <div class="modal-body">
                    <table style="width: 100%">
                        <tr>
                            <td style="width: 30%;">
                                <table>
                                    <tr style="background-color: #F0F8FF; border: 2px solid #000080; font-weight: bold; text-align: center">
                                        <td style="border: 2px solid #000080; width: 150px">Prepared by 
                                        </td>
                                        <td style="border: 2px solid #000080; width: 150px">Checked by J3/J4
                                        </td>
                                    </tr>
                                    <tr style="background-color: #F0F8FF; border: 2px solid #000080; text-align: center; height: 50px; vertical-align: middle">
                                        <td>
                                            <span id="lbRequest"></span>

                                            <br />
                                            <span id="lbDate"></span>
                                        </td>
                                        <td style="border: 2px solid #000080; width: 150px">
                                            <span id="lbChecked"></span>
                                            <br />
                                            <span id="lbDateChecked"></span>

                                        </td>
                                    </tr>
                                </table>
                                <div style="text-align: center; vertical-align: text-top">
                                    <div style="border: 2px solid #000000; height: 225px">

                                        <img alt="" src="#" id="imgDetail" width="250" height="220" data-zoom-image="images/large/image1.jpg" class="w3-border w3-round-medium" />

                                    </div>





                                </div>


                                <div style="border-width: 1px; border-color: #C0C0C0; margin-left: 20px; vertical-align: text-bottom;">
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%; border-top-style: dashed;">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Subledger : </b>

                                        <span id="detailSubledger"></span>
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Country : </b>
                                        <span id="detailCountry"></span>
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%;">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Free : </b>
                                        <span id="detailFree"></span>

                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Modify Fixasset : </b>
                                        <span id="detailFixAsset"></span>
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Remark : </b>
                                        <span id="detailRemark"></span>
                                    </div>
                                </div>
                                <br />
                                <br />
                                <br />
                                <br />
                                <br />
                                <br />



                                <br />
                                <br />
                                <br />
                                <br />

                            </td>
                            <td>
                                <div style="margin-left: 40px">

                                    <br />
                                    <div style="border-width: 1px; border-color: #C0C0C0; font-family: 'Angsana New'; font-size: 20px; border-bottom-style: dashed; width: 95%; border-top-style: dashed;">
                                        <b>OrderID/รหัสสั่งซื้อ :</b>

                                        <span id="detailOrderID"></span>

                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; font-family: 'Angsana New'; font-size: 20px; border-bottom-style: dashed; width: 95%">
                                        <b>Jig Code :</b>

                                        <span id="detailJigCode"></span>
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; font-family: 'Angsana New'; font-size: 20px; border-bottom-style: dashed; width: 95%">
                                        <b>Jig Name :</b>
                                        <span id="detailJigName"></span>

                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; font-family: 'Angsana New'; font-size: 20px; border-bottom-style: dashed; width: 95%">
                                        <b>Rev. : </b>
                                        <span id="detailRev"></span>
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Model : </b>
                                        <span id="detailModel"></span>

                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%;">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Budget : </b>
                                        <span id="detailBudget"></span>
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Phase : </b>
                                        <span id="detailPHASE"></span>
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Type : </b>

                                        <span id="detailType"></span>
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Qty : </b>
                                        <span id="detailQty"></span>
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Classifier : </b>
                                        <span id="detailClassifier"></span>
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span>Estimate Price : </b>
                                        <span id="detailPrice"></span>

                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Currency : </b>

                                        <span id="detailCurrency"></span>

                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Amount : </b>
                                        <span id="detailAmount"></span>
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Delivery Date : </b>
                                        <span id="detailDelDate"></span>
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Debug Date : </b>
                                        <span id="detailDebugDate"></span>
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Sending Date : </b>
                                        <span id="detailSendingDate"></span>
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Supplier Target  1: </b>

                                        <span id="detailT"></span>
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Supplier Target  2: </b>
                                        <span id="detailT1"></span>
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Supplier Target  3: </b>
                                        <span id="detailT2"></span>
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Vendor Actual : </b>

                                        <span id="detailSupplier"></span>

                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Request : </b>
                                        <span id="detailReq"></span>
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Use : </b>

                                        <span id="detailUse"></span>

                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Pay : </b>

                                        <span id="detailPay"></span>
                                    </div>


                                </div>


                            </td>
                        </tr>
                    </table>

                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>


    <div id="modalDetailStatus" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" style="width: 80%">
            <div class="modal-content">
                <div class="modal-header">
                    <span id="spStatus" class="alert alert-success" style="width: 100%"></span>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>
                <div class="modal-body">
                    <div style="color: #8b0707" id="countWaitCheckOrder"></div>
                    <div id="jsGridShowStatus"></div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
