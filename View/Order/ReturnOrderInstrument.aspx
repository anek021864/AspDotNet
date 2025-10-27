<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ReturnOrderInstrument.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Order.ReturnOrderInstrument" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />
    <link href="../../vendor/bootstrap/css/bootstrap-datetimepicker.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/jsgrid.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/theme.css" rel="stylesheet" />
    <script src="../../Scripts/jquery-3.3.1.min.js"></script>
    <link href="../../css/sweetalert.css" rel="stylesheet" />
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/external/qunit/qunit-1.10.0.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.min.js"></script>
    <script src="../../Scripts/toastr.min.js"></script>
    <script src="../../Scripts/toastr.js"></script>
    <script src="../../Scripts/numeral.min.js"></script>
    <script src="../../Scripts/moment-with-locales.min.js"></script>
    <script src="../../vendor/bootstrap/js/bootstrap-datetimepicker.min.js"></script>
    <script src="../../Scripts/sweetalert.js"></script>
    <link href="../../css/sweetalert.css" rel="stylesheet" />

    <script>
        function calandar() {
            $(function () {
                $("#txtDelDate").datetimepicker({

                    format: 'YYYY-MM-DD',

                });
                $("#txtDebugDate").datetimepicker({ format: 'YYYY-MM-DD' });
                $("#txtSendingDate").datetimepicker({ format: 'YYYY-MM-DD' });
            });
        }
        function clearOrder() {
            $("#centerID").html("");
            $("#detailOrderID").empty();
            $("#detailJigCode").empty();
            $("#detailJigName").empty();
            $("#detailRev").empty();
            $("#centerID").empty();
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
            $("#txtListPart").empty();
        }
        function SetDelay() {
            $("#DDLCurrency").val("0");
            var num = parseFloat((document.getElementById("txtQty").value * document.getElementById("txtPrice").value).toString());
            document.getElementById("txtAmount").value = num.toFixed(2);
        }
        function SetDelay2() {
            $("#DDLCurrency2").val("0");
            var num = parseFloat((document.getElementById("txtQty2").value * document.getElementById("txtPrice2").value).toString());
            document.getElementById("txtAmount2").value = num.toFixed(2);
        }
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode != 46 && charCode > 31
                && (charCode < 48 || charCode > 57))
                return false;

            return true;
        }
        function isNumberKeyQty(evt) {
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode > 31
                && (charCode < 48 || charCode > 57)) {
                toastr.error("บอกว่าให้ใส่ ตัวเลข หู้ๆๆๆ!!!", "Message from system", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }

            return true;
        }
        function KeyJigCode(evt) {
            $("#txtJigCode2").val($("#txtJigCode").val());
        }
        function KeyJigName(evt) {
            // $("#txtJigName2").val($("#txtJigName").val());
        }
        function KeyQty(evt) {
            //var qty = $("#txtQty").val();


            //if (!/^\d+$/.test(qty)) {
            //    // ค่าที่ป้อนมีอักขระที่ไม่ใช่ตัวเลข
            //    toastr.error("บอกว่าให้ใส่ ตัวเลข หู้ๆๆๆ!!!", "Message from system", {
            //        "closeButton": false,
            //        "debug": false,
            //        "newestOnTop": false,
            //        "progressBar": true,
            //        "positionClass": "toast-top-left",
            //        "preventDuplicates": false,
            //        "onclick": null,
            //        "showDuration": "300",
            //        "hideDuration": "1000",
            //        "timeOut": "3000",
            //        "extendedTimeOut": "1000",
            //        "showEasing": "swing",
            //        "hideEasing": "linear",
            //        "showMethod": "fadeIn",
            //        "hideMethod": "fadeOut"

            //    });
            //    return false;
            //}


            $("#txtQty2").val($("#txtQty").val());
        }
        function KeyBrand(evt) {
            $("#txtVenderName2").val($("#txtVenderName").val());
        }
        function setSendingCheck() {
            var dep = sessionStorage.Depcode;
            var _data;
            $("#DDLJ3UP").empty();
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetCheckRegister",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLJ3UP").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#DDLJ3UP").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setCurrency() {
            $("#DDLCurrency").empty();
            $("#DDLCurrency2").empty();
            var EXCHANGE_RATE;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetCurrency",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLCurrency").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $("#DDLCurrency2").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#DDLCurrency").append('<option value=' + value.CURRENCY + '>' + value.CURRENCY_NAME + '</option>');
                        $("#DDLCurrency2").append('<option value=' + value.CURRENCY + '>' + value.CURRENCY_NAME + '</option>');
                        EXCHANGE_RATE = value.EXCHANGE_RATE;
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
            return EXCHANGE_RATE;
        }
        function setExchaneRate(Currency) {


            var EXCHANGE_RATE;
            $.ajax({
                type: "POST",
                url: "ReturnOrder.aspx/AjaxGetExchangeRate",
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
        function setBG(Model) {

            $("#ddlBudget").empty();
            $("#ddlBudget2").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetBudget",
                data: '{_Model: "' + Model + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlBudget").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $("#ddlBudget2").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlBudget").append('<option value=' + value.BG + '>' + value.BG + '</option>');
                        $("#ddlBudget2").append('<option value=' + value.BG + '>' + value.BG + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setModel() {
            $("#DDLModel").empty();
            $("#DDLModel2").empty();
            $("#ddlBudget").empty();
            $("#ddlBudget2").empty();
            $("#ddlBudget").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            $("#ddlBudget2").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetModel",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLModel").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $("#DDLModel2").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#DDLModel").append('<option value=' + value.MODEL + '>' + value.MODEL + '</option>');
                        $("#DDLModel2").append('<option value=' + value.MODEL + '>' + value.MODEL + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setModelName() {

            $("#DDLModelName").empty();
            $("#DDLModelName2").empty();
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetModelNew",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLModelName").append('<option value=' + "0" + '>' + "Please select" + '</option>');
                    $("#DDLModelName2").append('<option value=' + "0" + '>' + "Please select" + '</option>');
                    $.each(_data, function (_data, value) {

                        $("#DDLModelName").append('<option value=' + value.MODEL_ID + '>' + value.MODEL_NAME + '</option>');
                        $("#DDLModelName2").append('<option value=' + value.MODEL_ID + '>' + value.MODEL_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setRequest() {
            $("#ddlReq").empty();
            $("#ddlReq2").empty();
            //$("#ddlReq").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            //$("#ddlReq").append('<option value=' + sessionStorage.WC + '>' + sessionStorage.WC + '</option>');

            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetRequest",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlReq").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $("#ddlReq2").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlReq").append('<option value=' + value.REQUEST_WC + '>' + value.REQUEST_WC + '</option>');
                        $("#ddlReq2").append('<option value=' + value.REQUEST_WC + '>' + value.REQUEST_WC + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

        }
        function setUse() {

            $("#ddlUse").empty();
            $("#ddlUse2").empty();
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetUse",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlUse").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $("#ddlUse2").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlUse").append('<option value=' + value.USE_WC + '>' + value.USE_WC + '</option>');
                        $("#ddlUse2").append('<option value=' + value.USE_WC + '>' + value.USE_WC + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setPay() {

            $("#ddlPay").empty();
            $("#ddlPay2").empty();
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetPay",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlPay").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $("#ddlPay2").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlPay").append('<option value=' + value.PAY_ID + '>' + value.PAY_ID + '</option>');
                        $("#ddlPay2").append('<option value=' + value.PAY_ID + '>' + value.PAY_ID + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });



            //$("#ddlPay").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            //$("#ddlPay").append('<option value=' + "5600" + '>' + "5600" + '</option>');
            //$("#ddlPay").append('<option value=' + "N560" + '>' + "N560" + '</option>');
            //$("#ddlPay").append('<option value=' + "5100" + '>' + "5100" + '</option>');
        }
        function setClassifier() {

            $("#ddlClassifier").empty();
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetClassifier",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlClassifier").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlClassifier").append('<option value=' + value.CLASSIFIER_NAME + '>' + value.CLASSIFIER_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });



            //$("#ddlPay").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            //$("#ddlPay").append('<option value=' + "5600" + '>' + "5600" + '</option>');
            //$("#ddlPay").append('<option value=' + "N560" + '>' + "N560" + '</option>');
            //$("#ddlPay").append('<option value=' + "5100" + '>' + "5100" + '</option>');
        }
        function setPhase() {

            $("#DDLPHASE").empty();
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetPhase",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLPHASE").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#DDLPHASE").append('<option value=' + value.PHASE_NAME + '>' + value.PHASE_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });



            //$("#ddlPay").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            //$("#ddlPay").append('<option value=' + "5600" + '>' + "5600" + '</option>');
            //$("#ddlPay").append('<option value=' + "N560" + '>' + "N560" + '</option>');
            //$("#ddlPay").append('<option value=' + "5100" + '>' + "5100" + '</option>');
        }
        function setOrderSlip(Order_ID) {
            var _data;
            $("#txtOrderID").append(sessionStorage.Empno + "-" + moment().format('YYYYMMDDhhmmss'));
            setClassifier();
            setPhase();




        }
        function getDataRegisterJig() {
            var _data;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetDataRegisterSuccess",
                data: '{Keyword: "' + $("#txtSearch").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,

                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#countAttachPicture").empty();
                    $("#countAttachPicture").append("จำนวนทั้งหมด: " + _data.length + " รายการ");
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

            return _data;
        }
        function getDataHistoryOrder() {
            var _data;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetHistoryOrder",
                data: '{Keyword: "' + $("#txtSearch").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,

                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    //$("#countAttachPicture").empty();
                    //$("#countAttachPicture").append("จำนวนทั้งหมด: " + _data.length + " รายการ");
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

            return _data;
        }

        function detailOrder(OrderID) {
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetDetailOrder",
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
                        $("#detailPrice").append(value.PRICE + " --- [<span  style='background-color: #ebf875'> Actual Price :" + value.ACTUC_PRICE + " </span>]");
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
            $("#modalDetailOrder").modal();
        }
        function EditOrder(tempData) {
            $.ajax({
                type: "POST",
                url: "ReturnOrderInstrument.aspx/AjaxEditOrder",
                data: "{InstrumentTool: " + JSON.stringify(tempData) + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                //async: false,
                beforeSend: function () {
                },
                success: function (response) {
                    var _data = response.d;
                    if (_data == "OK") {
                        alert("Edit Order successfully ");
                        window.location = "../../View/Order/ReturnOrderInstrument.aspx";
                    }
                    else {
                        toastr.error("ไม่สามารถแนบไฟล์ได้ กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!" + _data, "ข้อความแจ้งเตือนจากระบบ", {
                            "closeButton": false,
                            "debug": false,
                            "newestOnTop": false,
                            "progressBar": true,
                            "positionClass": "toast-top-left",
                            "preventDuplicates": false,
                            "onclick": null,
                            "showDuration": "300",
                            "hideDuration": "1000",
                            "timeOut": "3000",
                            "extendedTimeOut": "1000",
                            "showEasing": "swing",
                            "hideEasing": "linear",
                            "showMethod": "fadeIn",
                            "hideMethod": "fadeOut"
                        });
                    }
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                    alert(errorThrown);
                }
            });
        }
        function checkBG() {
            if ($("#txtSubledger").val() == "001000") {
                $("#DivBGName").show();
                $("#DivBGName2").show();
            }
            else {
                $("#DivBGName").hide();
                $("#DivBGName2").hide();
            }
        }
        function setOrderSlip() {
            $("#txtOrderID").append(sessionStorage.Empno + "-" + moment().format('YYYYMMDDhhmmss'));
            $("#txtOrderID2").append(sessionStorage.Empno + "-" + moment().format('YYYYMMDDhhmmss') + "_1");
        }
        function ValidFrom() {
            if (document.getElementById("txtJigCode").value == "") {
                document.getElementById("txtJigCode").focus();
                toastr.error("Input JigCode ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("txtJigName").value == "") {
                document.getElementById("txtJigName").focus();
                toastr.error("Input JigName ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }

            if (document.getElementById("DDLModelName").value == "0") {
                document.getElementById("DDLModelName").focus();
                toastr.error("Please Select Model !!!", "Message from system", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }

            if ($("#txtSubledger").val() == "001000") {
                if (document.getElementById("DDLModel").value == "0") {
                    document.getElementById("DDLModel").focus();
                    toastr.error("Please select budget name!!!", "ข้อความแจ้งเตือนจากระบบ", {
                        "closeButton": false,
                        "debug": false,
                        "newestOnTop": false,
                        "progressBar": true,
                        "positionClass": "toast-top-left",
                        "preventDuplicates": false,
                        "onclick": null,
                        "showDuration": "300",
                        "hideDuration": "1000",
                        "timeOut": "3000",
                        "extendedTimeOut": "1000",
                        "showEasing": "swing",
                        "hideEasing": "linear",
                        "showMethod": "fadeIn",
                        "hideMethod": "fadeOut"

                    });
                    return false;
                }
                if (document.getElementById("ddlBudget").value == "0") {
                    document.getElementById("ddlBudget").focus();
                    toastr.error("Select BG ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                        "closeButton": false,
                        "debug": false,
                        "newestOnTop": false,
                        "progressBar": true,
                        "positionClass": "toast-top-left",
                        "preventDuplicates": false,
                        "onclick": null,
                        "showDuration": "300",
                        "hideDuration": "1000",
                        "timeOut": "3000",
                        "extendedTimeOut": "1000",
                        "showEasing": "swing",
                        "hideEasing": "linear",
                        "showMethod": "fadeIn",
                        "hideMethod": "fadeOut"

                    });
                    return false;
                }
            }

            if (document.getElementById("ddlBudget").value == "Other") {
                if (document.getElementById("txtBg").value == "") {
                    document.getElementById("txtBg").focus();
                    toastr.error("ป้อน BG ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                        "closeButton": false,
                        "debug": false,
                        "newestOnTop": false,
                        "progressBar": true,
                        "positionClass": "toast-top-left",
                        "preventDuplicates": false,
                        "onclick": null,
                        "showDuration": "300",
                        "hideDuration": "1000",
                        "timeOut": "3000",
                        "extendedTimeOut": "1000",
                        "showEasing": "swing",
                        "hideEasing": "linear",
                        "showMethod": "fadeIn",
                        "hideMethod": "fadeOut"

                    });
                    return false;
                }
            }
            if (document.getElementById("DDLPHASE").value == "0") {
                document.getElementById("DDLPHASE").focus();
                toastr.error("ป้อน BG ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("ddlType").value == "0") {
                document.getElementById("ddlType").focus();
                toastr.error("Select Type ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            
            if (document.getElementById("txtQty").value == "") {
                document.getElementById("txtQty").focus();
                toastr.error("Input Qty ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("ddlClassifier").value == "0") {
                document.getElementById("ddlClassifier").focus();
                toastr.error("Select Classifier ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("txtPrice").value == "") {
                document.getElementById("txtPrice").focus();
                toastr.error("Input price ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("DDLCurrency").value == "0") {
                document.getElementById("DDLCurrency").focus();
                toastr.error("Select Currency ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if ($("#DDLCurrency").val() != "THB") {
                if (document.getElementById("DDLOrderBy").value == "0") {
                    document.getElementById("DDLOrderBy").focus();
                    toastr.error("Select Transport ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                        "closeButton": false,
                        "debug": false,
                        "newestOnTop": false,
                        "progressBar": true,
                        "positionClass": "toast-top-left",
                        "preventDuplicates": false,
                        "onclick": null,
                        "showDuration": "300",
                        "hideDuration": "1000",
                        "timeOut": "3000",
                        "extendedTimeOut": "1000",
                        "showEasing": "swing",
                        "hideEasing": "linear",
                        "showMethod": "fadeIn",
                        "hideMethod": "fadeOut"

                    });
                    return false;
                }
            }
            if (document.getElementById("txtSubledger").value == "") {
                document.getElementById("txtSubledger").focus();
                toastr.error("Input Subledger ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("txtAmount").value == "") {
                document.getElementById("txtAmount").focus();
                toastr.error("Input amount ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }

            if (document.getElementById("txtDelDate").value == "") {
                document.getElementById("txtDelDate").focus();
                toastr.error("Input delDate ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("txtDebugDate").value == "") {
                document.getElementById("txtDebugDate").focus();
                toastr.error("Input debugDate ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("txtSendingDate").value == "") {
                document.getElementById("txtSendingDate").focus();
                toastr.error("Input SendingDate ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("txtVenderName").value == "") {
                document.getElementById("txtVenderName").focus();
                toastr.error("Input Vender Name ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }

            if (document.getElementById("DDLCatOrder").value == "0") {
                document.getElementById("DDLCatOrder").focus();
                toastr.error("กรุณาป้อน Category Order ด้วยครับ", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }

            if (document.getElementById("ddlReq").value == "0") {
                document.getElementById("ddlReq").focus();
                toastr.error("Select Req ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("ddlUse").value == "0") {
                document.getElementById("ddlUse").focus();
                toastr.error("Select Use ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("ddlPay").value == "0") {
                document.getElementById("ddlPay").focus();
                toastr.error("Select Pay ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }

            if (document.getElementById("ddlUseFor").value == "0") {
                document.getElementById("ddlUseFor").focus();
                toastr.error("Select Use for ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("ddlType").value == "REP") {


                if (document.getElementById("txtRemark").value == "") {
                    document.getElementById("txtRemark").focus();
                    toastr.error("Input Remark ด้วยครับ  Ex. REFFER PR NO. 1580200... Job must same supplier because continue procress", "ข้อความแจ้งเตือนจากระบบ", {
                        "closeButton": false,
                        "debug": false,
                        "newestOnTop": false,
                        "progressBar": true,
                        "positionClass": "toast-top-left",
                        "preventDuplicates": false,
                        "onclick": null,
                        "showDuration": "300",
                        "hideDuration": "1000",
                        "timeOut": "3000",
                        "extendedTimeOut": "1000",
                        "showEasing": "swing",
                        "hideEasing": "linear",
                        "showMethod": "fadeIn",
                        "hideMethod": "fadeOut"

                    });

                    return false;
                }

            }
            if (document.getElementById("DDLJ3UP").value == "0") {
                document.getElementById("DDLJ3UP").focus();
                toastr.error("Select Sending to J3UP ด้วยครับ", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }

            if (document.getElementById("txtComment").value == "") {
                document.getElementById("txtComment").focus();
                toastr.error("กรุณาป้อน Comment ด้วยครับ", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (tempPDF == "0") {
                toastr.error("Please attach file RNE", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }


            if (document.getElementById("txtJigCode2").value == "") {
                document.getElementById("txtJigCode2").focus();
                toastr.error("Input JigCode ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("txtJigName2").value == "") {
                document.getElementById("txtJigName2").focus();
                toastr.error("Input JigName ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }

            if (document.getElementById("DDLModelName2").value == "0") {
                document.getElementById("DDLModelName2").focus();
                toastr.error("Please Select Model !!!", "Message from system", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }

            if ($("#txtSubledger2").val() == "001000") {
                if (document.getElementById("DDLModel2").value == "0") {
                    document.getElementById("DDLModel2").focus();
                    toastr.error("Please select budget name!!!", "ข้อความแจ้งเตือนจากระบบ", {
                        "closeButton": false,
                        "debug": false,
                        "newestOnTop": false,
                        "progressBar": true,
                        "positionClass": "toast-top-left",
                        "preventDuplicates": false,
                        "onclick": null,
                        "showDuration": "300",
                        "hideDuration": "1000",
                        "timeOut": "3000",
                        "extendedTimeOut": "1000",
                        "showEasing": "swing",
                        "hideEasing": "linear",
                        "showMethod": "fadeIn",
                        "hideMethod": "fadeOut"

                    });
                    return false;
                }
                if (document.getElementById("ddlBudget2").value == "0") {
                    document.getElementById("ddlBudget2").focus();
                    toastr.error("Select BG ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                        "closeButton": false,
                        "debug": false,
                        "newestOnTop": false,
                        "progressBar": true,
                        "positionClass": "toast-top-left",
                        "preventDuplicates": false,
                        "onclick": null,
                        "showDuration": "300",
                        "hideDuration": "1000",
                        "timeOut": "3000",
                        "extendedTimeOut": "1000",
                        "showEasing": "swing",
                        "hideEasing": "linear",
                        "showMethod": "fadeIn",
                        "hideMethod": "fadeOut"

                    });
                    return false;
                }
            }

            if (document.getElementById("ddlBudget2").value == "Other") {
                if (document.getElementById("txtBg2").value == "") {
                    document.getElementById("txtBg2").focus();
                    toastr.error("ป้อน BG ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                        "closeButton": false,
                        "debug": false,
                        "newestOnTop": false,
                        "progressBar": true,
                        "positionClass": "toast-top-left",
                        "preventDuplicates": false,
                        "onclick": null,
                        "showDuration": "300",
                        "hideDuration": "1000",
                        "timeOut": "3000",
                        "extendedTimeOut": "1000",
                        "showEasing": "swing",
                        "hideEasing": "linear",
                        "showMethod": "fadeIn",
                        "hideMethod": "fadeOut"

                    });
                    return false;
                }
            }
            if (document.getElementById("DDLPHASE2").value == "0") {
                document.getElementById("DDLPHASE2").focus();
                toastr.error("ป้อน BG ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("ddlType2").value == "0") {
                document.getElementById("ddlType2").focus();
                toastr.error("Select Type ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            //if (supType == "MOD_SPARE" || supType == "MOD_NEW") {
            //    if (document.getElementById("txtListPart2").value == "") {

            //        document.getElementById("txtListPart2").focus();
            //        toastr.error("Input part  ด้วยครับ", "ข้อความแจ้งเตือนจากระบบ", {
            //            "closeButton": false,
            //            "debug": false,
            //            "newestOnTop": false,
            //            "progressBar": true,
            //            "positionClass": "toast-top-left",
            //            "preventDuplicates": false,
            //            "onclick": null,
            //            "showDuration": "300",
            //            "hideDuration": "1000",
            //            "timeOut": "3000",
            //            "extendedTimeOut": "1000",
            //            "showEasing": "swing",
            //            "hideEasing": "linear",
            //            "showMethod": "fadeIn",
            //            "hideMethod": "fadeOut"

            //        });
            //        return false;
            //    }
            //}
            if (document.getElementById("txtQty2").value == "") {
                document.getElementById("txtQty2").focus();
                toastr.error("Input Qty ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("ddlClassifier2").value == "0") {
                document.getElementById("ddlClassifier2").focus();
                toastr.error("Select Classifier ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("txtPrice2").value == "") {
                document.getElementById("txtPrice2").focus();
                toastr.error("Input price ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("DDLCurrency2").value == "0") {
                document.getElementById("DDLCurrency2").focus();
                toastr.error("Select Currency ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if ($("#DDLCurrency2").val() != "THB") {
                if (document.getElementById("DDLOrderBy").value == "0") {
                    document.getElementById("DDLOrderBy").focus();
                    toastr.error("Select Transport ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                        "closeButton": false,
                        "debug": false,
                        "newestOnTop": false,
                        "progressBar": true,
                        "positionClass": "toast-top-left",
                        "preventDuplicates": false,
                        "onclick": null,
                        "showDuration": "300",
                        "hideDuration": "1000",
                        "timeOut": "3000",
                        "extendedTimeOut": "1000",
                        "showEasing": "swing",
                        "hideEasing": "linear",
                        "showMethod": "fadeIn",
                        "hideMethod": "fadeOut"

                    });
                    return false;
                }
            }
            if (document.getElementById("txtSubledger2").value == "") {
                document.getElementById("txtSubledger2").focus();
                toastr.error("Input Subledger ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("txtAmount2").value == "") {
                document.getElementById("txtAmount2").focus();
                toastr.error("Input amount ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }

            if (document.getElementById("txtDelDate2").value == "") {
                document.getElementById("txtDelDate2").focus();
                toastr.error("Input delDate ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("txtDebugDate2").value == "") {
                document.getElementById("txtDebugDate2").focus();
                toastr.error("Input debugDate ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("txtSendingDate2").value == "") {
                document.getElementById("txtSendingDate2").focus();
                toastr.error("Input SendingDate ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }

            if (document.getElementById("ddlReq2").value == "0") {
                document.getElementById("ddlReq2").focus();
                toastr.error("Select Req ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("ddlUse2").value == "0") {
                document.getElementById("ddlUse2").focus();
                toastr.error("Select Use ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("ddlPay2").value == "0") {
                document.getElementById("ddlPay2").focus();
                toastr.error("Select Pay ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }

            if (document.getElementById("ddlUseFor2").value == "0") {
                document.getElementById("ddlUseFor2").focus();
                toastr.error("Select Use for ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }
            if (document.getElementById("ddlType2").value == "REP") {


                if (document.getElementById("txtRemark2").value == "") {
                    document.getElementById("txtRemark2").focus();
                    toastr.error("Input Remark ด้วยครับ  Ex. REFFER PR NO. 1580200... Job must same supplier because continue procress", "ข้อความแจ้งเตือนจากระบบ", {
                        "closeButton": false,
                        "debug": false,
                        "newestOnTop": false,
                        "progressBar": true,
                        "positionClass": "toast-top-left",
                        "preventDuplicates": false,
                        "onclick": null,
                        "showDuration": "300",
                        "hideDuration": "1000",
                        "timeOut": "3000",
                        "extendedTimeOut": "1000",
                        "showEasing": "swing",
                        "hideEasing": "linear",
                        "showMethod": "fadeIn",
                        "hideMethod": "fadeOut"

                    });

                    return false;
                }

            }

            if (document.getElementById("DDLCatOrder2").value == "0") {
                document.getElementById("DDLCatOrder2").focus();
                toastr.error("กรุณาป้อน Category Order ด้วยครับ", "ข้อความแจ้งเตือนจากระบบ", {
                    "closeButton": false,
                    "debug": false,
                    "newestOnTop": false,
                    "progressBar": true,
                    "positionClass": "toast-top-left",
                    "preventDuplicates": false,
                    "onclick": null,
                    "showDuration": "300",
                    "hideDuration": "1000",
                    "timeOut": "3000",
                    "extendedTimeOut": "1000",
                    "showEasing": "swing",
                    "hideEasing": "linear",
                    "showMethod": "fadeIn",
                    "hideMethod": "fadeOut"

                });
                return false;
            }






            alert("Please check Currency again");

            if (confirm("Are you sure save ?") == false) {
                return false;
            }
            else {

                return true;
            }
        }
        function ValidFrom2() {

        }

        function detailOrderInstrument(OrderID) {
            setModel();
            setModelName();
            setCurrency();
            setSendingCheck();
            setRequest();
            setUse();
            setPay();
            calandar();
            $.ajax({
                type: "POST",
                url: "ReturnOrderInstrument.aspx/AjaxGetDetailOrderInstrument",
                data: '{OrderID: "' + OrderID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
               // async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $("#lbOrderID1").text(_data[0].ORDER_ID);
                    $("#lbOrderID2").text(_data[1].ORDER_ID);
                    $("#txtJigCode").val(_data[0].JIGCODE);
                    $("#txtJigCode2").val(_data[1].JIGCODE);
                    $("#txtJigName").val(_data[0].JIGNAME);
                    $("#txtJigName2").val(_data[1].JIGNAME);
                    $("#DDLModelName").val(_data[0].MODEL_ID);
                    $("#DDLModelName2").val(_data[1].MODEL_ID);
                    $("#DDLPHASE").val(_data[0].PHASE);
                    $("#DDLPHASE2").val(_data[1].PHASE);
                    $("#txtQty").val(_data[0].QTY);
                    $("#txtQty2").val(_data[1].QTY);
                    $("#ddlClassifier").val(_data[0].CLASSIFIER);
                    $("#ddlClassifier2").val(_data[1].CLASSIFIER);
                    $("#txtPrice").val(_data[0].PRICE);
                    $("#txtPrice2").val(_data[1].PRICE);
                    $("#DDLCurrency").val(_data[0].CURRENCY);
                    $("#DDLCurrency2").val(_data[1].CURRENCY);
                    $("#txtAmount").val(_data[0].AMOUNT);
                    $("#txtAmount2").val(_data[1].AMOUNT);
                    $("#DDLModel").val(_data[0].MODEL);
                    $("#DDLModel2").val(_data[1].MODEL);
                    setBG($("#DDLModel").val());
                    $("#ddlBudget").val(_data[0].BUDGET);
                    $("#ddlBudget2").val(_data[1].BUDGET);
                    $("#txtDelDate").val(_data[0].DELDATE);
                    $("#txtDelDate2").val(_data[1].DELDATE);
                    $("#txtDebugDate").val(_data[0].DEBUGDATE);
                    $("#txtDebugDate2").val(_data[1].DEBUGDATE);
                    $("#txtSendingDate").val(_data[0].SENDINGDATE);
                    $("#txtSendingDate2").val(_data[1].SENDINGDATE);
                    $("#txtVenderName").val(_data[0].ACTUALSUP);
                    $("#txtVenderName2").val(_data[1].ACTUALSUP);
                    $("#DDLOrderBy").val(_data[0].TRANSPORT);
                    $("#txtSubledger").val(_data[0].SUBLEDGER);
                    $("#txtSubledger2").val(_data[1].SUBLEDGER);
                    $("#DDLCatOrder").val(_data[0].SUB_QTY);
                    $("#DDLCatOrder2").val(_data[1].SUB_QTY);
                    $("#ddlReq").val(_data[0].REQ);
                    $("#ddlReq2").val(_data[1].REQ);
                    $("#ddlUse").val(_data[0].USE);
                    $("#ddlUse2").val(_data[1].USE);
                    $("#ddlPay").val(_data[0].PAY);
                    $("#ddlPay2").val(_data[1].PAY);
                    $("#ddlUseFor").val(_data[0].TYPE_SUB);
                    $("#ddlUseFor2").val(_data[1].TYPE_SUB);

                    $("#txtRemark").val(_data[0].REMARK);
                    $("#txtComment").val(_data[0].CHT);
                    $("#lbComment").text("Comment --> " + _data[0].REV_ORDER);
                    $("#DDLJ3UP").val(_data[0].SENDINGCHECK);
                    $("#modalDetailOrderInstrument").modal()

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });


        }
        function bindDataReturnOrderInstrument() {
            $.ajax({
                type: "POST",
                url: "ReturnOrderInstrument.aspx/AjaxGetDataReturnOrderInstrument",
                data: '{Empno: "' + sessionStorage.Empno + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                //sync: false,
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Wait a moment while your download generates...',
                        start: true
                    });
                },

                success: function (response) {

                    _data = response.d;
                    _data = $.parseJSON(_data);

                    var table = $('#tbOrderInstument').DataTable({
                        responsive: true,
                        destroy: true,
                        "orderable": false,
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'List_SoftwareControl',

                        }],
                        data: _data,
                        "columnDefs": [{
                            "targets": 'no-sort',
                            "order": []
                        }],
                        columns: [
                            {
                                "data": "id",
                                render: function (data, type, row, meta) {
                                    return meta.row + meta.settings._iDisplayStart + 1;
                                }
                            },
                            /*   { "data": "JIG_NAME" },*/
                            { "data": "JIGCODE" },
                            { "data": "QTY" },
                            { "data": "MODEL_ID" },
                            { "data": "TYPE" },
                            { "data": "DATEORDER" },
                            { "data": "ORDERBY" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' class='btn btn-primary btn-xs'  onclick='detailOrderInstrument(" + '"' + row.ORDER_ID + '"' + ");'><i class='fa fa-check'></i> Edit</button>";
                                }
                            },
                        ],
                    });
                    $('#tbOrderInstument thead tr:eq(0) th').each(function (i) {
                        var title = $(this).text();
                        $(this).html('<div><input type="text" placeholder="' + title + '" style="width:100%" class="form-control input-sm" /></div>');

                        $('input', this).on('keyup change', function () {
                            if (table.column(i).search() !== this.value) {
                                table
                                    .column(i)
                                    .search(this.value)
                                    .draw();
                            }
                        });
                    });
                    $(':loading').loading('stop');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    $(':loading').loading('stop');
                }
            });
        }
        $(document).ready(function () {
            bindDataReturnOrderInstrument();


            $('body').on('click', '#btnEditSubledger', function () {
                $("#modalEditSubledger").modal();
                $("#modalDetailOrder").modal('toggle');
            });

            $('body').on('click', '#btnCheckJ4', function () {

                $.ajax({
                    type: "POST",
                    url: "SparePartOrder.aspx/AjaxCheckLogin",
                    data: '{Empno: "' + $("#txtUser").val() + '",Password: "' + $("#txtPass").val() + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                   // sync: false,
                    beforeSend: function () {
                        $('body ').loading({
                            theme: 'dark',
                            message: 'Please wait',
                            start: true
                        });
                        //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                    },
                    success: function (response) {
                       
                        var login = response.d;

                        if (login == "OK") {

                            $("#modalEditSubledger").modal('toggle');
                            $("#modalDetailOrder").modal();

                            //$("#txtSubledger").prop('disabled', false);

                        }
                        else {
                            toastr.error("คุณไม่ได้รับอนุญาติให้เข้าใช้งาน!!!", "ข้อความแจ้งเตือนจากระบบ", {
                                "closeButton": false,
                                "debug": false,
                                "newestOnTop": false,
                                "progressBar": true,
                                "positionClass": "toast-top-left",
                                "preventDuplicates": false,
                                "onclick": null,
                                "showDuration": "300",
                                "hideDuration": "1000",
                                "timeOut": "3000",
                                "extendedTimeOut": "1000",
                                "showEasing": "swing",
                                "hideEasing": "linear",
                                "showMethod": "fadeIn",
                                "hideMethod": "fadeOut"
                            });
                            $("#modalDetailOrder").modal();
                        }

                        $(':loading').loading('stop');
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                        alert(errorThrown + "----" + textStatus + "-----" + XMLHttpRequest);
                    }

                });
            });


            $('body').on('click', '#lbtnOrder', function () {
                if (!ValidFrom()) {
                    return false;
                }
                else {
                    if ($('#terms').is(':checked')) {
                        var tempData = {};
                        $.extend(tempData, {
                            ORDER_ID: ($("#txtOrderID").html()),
                            JIGCODE: ($("#txtJigCode").val()),
                            JIGNAME: ($("#txtJigName").val()),
                            TYPE: ($("#ddlType").val()),
                            QTY: ($("#txtQty").val()),
                            CLASSIFIER: ($("#ddlClassifier").val()),
                            PRICE: ($("#txtPrice").val()),
                            SUBLEDGER: ($("#txtSubledger").val()),
                            AMOUNT: ($("#txtAmount").val()),
                            DELDATE: ($("#txtDelDate").val()),
                            SUPPLIER: ($("#txtVenderName").val()),
                            REQ: ($("#ddlReq").val()),
                            USE: ($("#ddlUse").val()),
                            PAY: ($("#ddlPay").val()),
                            COUNTRY: ($("#txtCountry").val()),
                            STATUS: "Wait",
                            REQUESTBY: sessionStorage.Empno,
                            MODEL: ($("#DDLModel").val()),
                            PHASE: ($("#DDLPHASE").val()),
                            DEBUGDATE: ($("#txtDebugDate").val()),
                            SENDINGDATE: ($("#txtSendingDate").val()),
                            S1: ("0"),
                            S2: ("0"),
                            S3: ("0"),
                            ACTUALSUP: ($("#txtVenderName").val()),
                            FREE: ($("#txtFree").val()),
                            REMARK: ($("#txtRemark").val()),
                            SENDINGCHECK: ($("#DDLJ3UP").val()),
                            DATEORDER: ($("#txtCatSub").val()),
                            MODIFYFIX: ($("#txtFixAsset").val()),
                            CURRENCY: ($("#DDLCurrency").val()),
                            BUDGET: ($("#ddlBudget").val()),
                            REV_ORDER: ($("#txtRev").html()),
                            UPBARCODE: tempPDF,
                            PARTLIST_MODIFY: (""),
                            COMMENT: ($("#txtComment").val()),
                            TYPE_SUB: (""),
                            SUB_QTY: $("#DDLCatOrder").val(),
                            TRANSPORT: ($("#DDLOrderBy").val()),
                            MODEL_ID: $("#DDLModelName").val(),
                            USE_FOR: $("#ddlUseFor").val()
                        });


                        var tempData2 = {};
                        $.extend(tempData2, {
                            ORDER_ID: ($("#txtOrderID2").html()),
                            JIGCODE: ($("#txtJigCode2").val()),
                            JIGNAME: ($("#txtJigName2").val()),
                            TYPE: ($("#ddlType2").val()),
                            QTY: ($("#txtQty2").val()),
                            CLASSIFIER: ($("#ddlClassifier2").val()),
                            PRICE: ($("#txtPrice2").val()),
                            SUBLEDGER: ($("#txtSubledger2").val()),
                            AMOUNT: ($("#txtAmount2").val()),
                            DELDATE: ($("#txtDelDate2").val()),
                            SUPPLIER: ($("#txtVenderName2").val()),
                            REQ: ($("#ddlReq2").val()),
                            USE: ($("#ddlUse2").val()),
                            PAY: ($("#ddlPay2").val()),
                            COUNTRY: ($("#txtCountry").val()),
                            STATUS: "Wait",
                            REQUESTBY: sessionStorage.Empno,
                            MODEL: ($("#DDLModel2").val()),
                            PHASE: ($("#DDLPHASE2").val()),
                            DEBUGDATE: ($("#txtDebugDate2").val()),
                            SENDINGDATE: ($("#txtSendingDate2").val()),
                            S1: ("0"),
                            S2: ("0"),
                            S3: ("0"),
                            ACTUALSUP: ($("#txtVenderName2").val()),
                            FREE: ($("#txtFree").val()),
                            REMARK: ($("#txtRemark").val()),
                            SENDINGCHECK: ($("#DDLJ3UP").val()),
                            DATEORDER: ($("#txtCatSub2").val()),
                            MODIFYFIX: ($("#txtFixAsset").val()),
                            CURRENCY: ($("#DDLCurrency2").val()),
                            BUDGET: ($("#ddlBudget2").val()),
                            REV_ORDER: ($("#txtRev2").html()),
                            UPBARCODE: (""),
                            PARTLIST_MODIFY: (""),
                            COMMENT: ($("#txtComment").val()),
                            TYPE_SUB: (""),
                            SUB_QTY: $("#DDLCatOrder2").val(),
                            TRANSPORT: ($("#DDLOrderBy").val()),
                            MODEL_ID: $("#DDLModelName2").val(),
                            USE_FOR: $("#ddlUseFor2").val()
                        });



                        var listOrder = [];

                        listOrder.push(tempData);
                        listOrder.push(tempData2);


                        var amount = parseFloat($("#txtAmount").val()) + parseFloat($("#txtAmount2").val());
                        var tempData3 = {};
                        $.extend(tempData3, {
                            ORDER_ID: ($("#txtOrderID").html()),
                            JIGCODE: ($("#txtJigCode").val()),
                            JIGNAME: ($("#txtJigName").val()),
                            TYPE: ($("#ddlType").val()),
                            QTY: ($("#txtQty").val()),
                            CLASSIFIER: ($("#ddlClassifier").val()),
                            PRICE: ($("#txtPrice").val()),
                            SUBLEDGER: ($("#txtSubledger").val()),
                            AMOUNT: (amount.toString()),
                            DELDATE: ($("#txtDelDate").val()),
                            SUPPLIER: ($("#txtVenderName").val()),
                            REQ: ($("#ddlReq").val()),
                            USE: ($("#ddlUse").val()),
                            PAY: ($("#ddlPay").val()),
                            COUNTRY: ($("#txtCountry").val()),
                            STATUS: "Wait",
                            REQUESTBY: sessionStorage.Empno,
                            MODEL: ($("#DDLModel").val()),
                            PHASE: ($("#DDLPHASE").val()),
                            DEBUGDATE: ($("#txtDebugDate").val()),
                            SENDINGDATE: ($("#txtSendingDate").val()),
                            S1: ("0"),
                            S2: ("0"),
                            S3: ("0"),
                            ACTUALSUP: ($("#txtVenderName").val()),
                            FREE: ($("#txtFree").val()),
                            REMARK: ($("#txtRemark").val()),
                            SENDINGCHECK: ($("#DDLJ3UP").val()),
                            DATEORDER: ($("#txtCatSub").val()),
                            MODIFYFIX: ($("#txtFixAsset").val()),
                            CURRENCY: ($("#DDLCurrency").val()),
                            BUDGET: ($("#ddlBudget").val()),
                            REV_ORDER: ($("#txtRev").html()),
                            UPBARCODE: (""),
                            PARTLIST_MODIFY: (""),
                            COMMENT: ($("#txtComment").val()),
                            TYPE_SUB: (""),
                            SUB_QTY: $("#DDLCatOrder").val(),
                            TRANSPORT: ($("#DDLOrderBy").val()),
                            MODEL_ID: $("#DDLModelName").val(),
                            USE_FOR: $("#ddlUseFor").val()
                        });


                        $.ajax({
                            type: "POST",
                            url: "SparePartOrder.aspx/AjaxCheckBudget",
                            data: "{SparePart: " + JSON.stringify(tempData3) + "}",
                            contentType: "application/json; charset=utf-8",
                            dataType: "json",
                            //async: false,
                            beforeSend: function () {
                                $('#modalDetailOrderInstrument').loading({
                                    theme: 'dark',
                                    message: 'Please wait ....',
                                    start: true
                                });
                            },
                            success: function (response) {
                                var _data = response.d;
                                //_data = $.parseJSON(_data);
                                $(':loading').loading('stop');
                                if (_data == "OK") {
                                    EditOrder(listOrder);

                                }
                                else if (_data == "NG") {

                                    swal.fire({
                                        title: "System notification message",
                                        text: "Budget ในการสั้งซื้อหมดแล้ว กรุณาแจ้งผู้ที่เกี่ยวข้องครับ!!!!!!!!!!!!",
                                        icon: "warning",
                                        dangerMode: true,
                                        confirmButtonClass: "btn-success",
                                        confirmButtonText: "OK",
                                        customClass: {
                                            popup: 'my-custom-popup-class',
                                            title: 'my-custom-title-class',
                                            htmlContainer: 'my-custom-content-class'
                                        }
                                    }).then((result) => {
                                        if (result.isConfirmed) {

                                        }
                                    });
                                    
                                }
                                else {
                                    swal.fire({
                                        title: "System notification message",
                                        text: "ยังไม่ได้ตั้ง Budget ในการสั้งซื้อ กรุณาแจ้งผู้ที่เกี่ยวข้องครับ!!!!!!!!!!!!",
                                        icon: "warning",
                                        dangerMode: true,
                                        confirmButtonClass: "btn-success",
                                        confirmButtonText: "OK",
                                        customClass: {
                                            popup: 'my-custom-popup-class',
                                            title: 'my-custom-title-class',
                                            htmlContainer: 'my-custom-content-class'
                                        }
                                    }).then((result) => {
                                        if (result.isConfirmed) {

                                        }
                                    });

                                }
                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                                alert(errorThrown);
                            }
                        });
                    }
                    else {


                        $('#terms').focus();
                        $('#terms').wrap("<span></span>").parent().css({ border: "3px red solid" });
                        toastr.error("กรุณากดยอมรับเงือนไข ก่อนสั่งซื้อ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                            "closeButton": false,
                            "debug": false,
                            "newestOnTop": false,
                            "progressBar": true,
                            "positionClass": "toast-top-left",
                            "preventDuplicates": false,
                            "onclick": null,
                            "showDuration": "300",
                            "hideDuration": "1000",
                            "timeOut": "3000",
                            "extendedTimeOut": "1000",
                            "showEasing": "swing",
                            "hideEasing": "linear",
                            "showMethod": "fadeIn",
                            "hideMethod": "fadeOut"

                        });

                    }
                }
            });
            $("#DDLModel").change(function () {
                setBG($("#DDLModel").val());
                $("#DDLModel2").val($("#DDLModel").val());



            });
            $("#DDLCurrency").change(function () {
                $("#txtSubledger").val("307800");
                $("#ddlPay").val(sessionStorage.WC);
                $("#DDLOrderBy").attr("disabled", false);
                if ($("#DDLCurrency").val() == "THB") {
                    $("#DDLOrderBy").attr("disabled", true);
                }

                if ($("#DDLCurrency").val() == "THB") {
                    $("#txtCountry").val("THAI");
                    if (parseFloat($("#txtPrice").val()) >= 20) {
                        $("#txtSubledger").val("001000");
                        $("#ddlPay").val("5100");

                    }
                    else if (parseFloat($("#txtPrice").val()) >= 0.001 && parseFloat($("#txtPrice").val()) <= 1.999) {
                        $("#txtSubledger").val("103000");
                        $("#ddlPay").val("0");
                    }
                    else if (parseFloat($("#txtPrice").val()) >= 2 && parseFloat($("#txtPrice").val()) <= 19.999) {
                        $("#txtSubledger").val("104010");
                        $("#ddlPay").val("0");
                    }

                }
                else if ($("#DDLCurrency").val() == "USD") {
                    var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                    $("#txtCountry").val("USD");
                    if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 20000) {
                        $("#txtSubledger").val("001000");
                        $("#ddlPay").val("5100");
                    }
                    else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 19999) {
                        $("#txtSubledger").val("104010");
                        $("#ddlPay").val("0");
                    }
                    else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 1999) {
                        $("#txtSubledger").val("103000");
                        $("#ddlPay").val("0");
                    }

                }
                else if ($("#DDLCurrency").val() == "JPY") {
                    $("#txtCountry").val("JPY");
                    var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                    if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 20000) {
                        $("#txtSubledger").val("001000");
                        $("#ddlPay").val("5100");
                    }
                    else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 19999) {
                        $("#txtSubledger").val("104010");
                        $("#ddlPay").val("0");
                    }
                    else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 1999) {
                        $("#txtSubledger").val("103000");
                        $("#ddlPay").val("0");
                    }
                }

                checkBG();
            });
            $("#DDLCurrency2").change(function () {

                $("#ddlPay2").val(sessionStorage.WC);
                //$("#DDLOrderBy2").attr("disabled", false);
                if ($("#txtSubledger").val() == "001000") {
                    $("#txtSubledger2").val($("#txtSubledger").val());
                    $("#ddlPay2").val($("#ddlPay").val());
                    // checkBG();
                }
                else {
                    if ($("#DDLCurrency2").val() == "THB") {
                        $("#txtCountry2").val("THAI");
                        if (parseFloat($("#txtPrice2").val()) >= 20) {
                            $("#txtSubledger2").val("001000");
                            $("#ddlPay2").val("5100");

                        }
                        else if (parseFloat($("#txtPrice2").val()) >= 0.001 && parseFloat($("#txtPrice2").val()) <= 1.999) {
                            $("#txtSubledger2").val("103000");
                            $("#ddlPay2").val("0");
                        }
                        else if (parseFloat($("#txtPrice2").val()) >= 2 && parseFloat($("#txtPrice2").val()) <= 19.999) {
                            $("#txtSubledger2").val("104010");
                            $("#ddlPay2").val("0");
                        }

                    }
                    else if ($("#DDLCurrency2").val() == "USD") {
                        var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency2").val());
                        $("#txtCountry2").val("USD");
                        if (parseFloat($("#txtPrice2").val()) * parseFloat(EXCHANGE_RATE) >= 20000) {
                            $("#txtSubledger2").val("001000");
                            $("#ddlPay2").val("5100");
                        }
                        else if (parseFloat($("#txtPrice2").val()) * parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice2").val()) * parseFloat(EXCHANGE_RATE) <= 19999) {
                            $("#txtSubledger2").val("104010");
                            $("#ddlPay2").val("0");
                        }
                        else if (parseFloat($("#txtPrice2").val()) * parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice2").val()) * parseFloat(EXCHANGE_RATE) <= 1999) {
                            $("#txtSubledger2").val("103000");
                            $("#ddlPay2").val("0");
                        }

                    }
                    else if ($("#DDLCurrency2").val() == "JPY") {
                        $("#txtCountry2").val("JPY");
                        var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency2").val());
                        if (parseFloat($("#txtPrice2").val()) / parseFloat(EXCHANGE_RATE) >= 20000) {
                            $("#txtSubledger2").val("001000");
                            $("#ddlPay2").val("5100");
                        }
                        else if (parseFloat($("#txtPrice2").val()) / parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice2").val()) / parseFloat(EXCHANGE_RATE) <= 19999) {
                            $("#txtSubledger2").val("104010");
                            $("#ddlPay2").val("0");
                        }
                        else if (parseFloat($("#txtPrice2").val()) / parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice2").val()) / parseFloat(EXCHANGE_RATE) <= 1999) {
                            $("#txtSubledger2").val("103000");
                            $("#ddlPay2").val("0");
                        }
                    }
                    checkBG();
                }

            });
            $("#txtQty").on("input", function () {
                var value = $(this).val();
                if (isNaN(value) !== -1) {
                    $(this).val(value.replace(/[^0-9]/g, '')); // เอาตัวอักษรที่ไม่ใช้ตัวเลขออก
                }
            });
            $("#DDLModelName").change(function () {
                $("#DDLModelName2").val($("#DDLModelName").val());
            });

            $("#ddlClassifier").change(function () {
                $("#ddlClassifier2").val($("#ddlClassifier").val());
            });
            $("#DDLPHASE").change(function () {
                $("#DDLPHASE2").val($("#DDLPHASE").val());
            });
            $("#ddlBudget").change(function () {
                $("#ddlBudget2").val($("#ddlBudget").val());
            });



            $("#txtDelDate").on("dp.hide", function (e) {
                $("#txtDelDate2").val($("#txtDelDate").val());
            });
            $("#txtDebugDate").on("dp.hide", function (e) {
                $("#txtDebugDate2").val($("#txtDebugDate").val());
            });
            $("#txtSendingDate").on("dp.hide", function (e) {
                $("#txtSendingDate2").val($("#txtSendingDate").val());
            });

            $("#DDLCatOrder").change(function () {
                $("#DDLCatOrder2").val($("#DDLCatOrder").val());
            });
            $("#ddlReq").change(function () {
                $("#ddlReq2").val($("#ddlReq").val());
            });
            $("#ddlUse").change(function () {
                $("#ddlUse2").val($("#ddlUse").val());
            });
            $("#ddlPay").change(function () {
                $("#ddlPay2").val($("#ddlPay").val());
            });
            $("#ddlUseFor").change(function () {
                $("#ddlUseFor2").val($("#ddlUseFor").val());
            });

        });

        // Drawing Base64 
        var tempPDF = "0";
        var PDFProcess = {
            reduceResolutionPercent: 100,
            reduceResolution: function (val) { return ((val * this.reduceResolutionPercent) / 100); },
            checkFileExtension: function (element) {
                try {
                    var temp = element.value.split('.');
                    if (temp.length > 0)
                        if (element.accept.toUpperCase().indexOf(temp[temp.length - 1].toUpperCase()) !== -1)
                            return true;
                        else
                            return false;

                    else return false;
                } catch (ex) { return false; }
            },
            encodeImageFileAsURL: function (element) {
                if (this.checkFileExtension(element)) {
                    var Defer = $.Deferred();
                    var reader = new FileReader(); // load file
                    reader.onloadend = function () {
                        var img = new Image;
                        img.onload = function () {
                            Defer.resolve(this);
                        };
                        // img.src = reader.result;
                        tempPDF = reader.result;
                        $(':loading').loading('stop');

                    }
                    reader.onerror = function () { Defer.resolve(null); };
                    reader.readAsDataURL(element.files[0]);
                    return Defer.promise();
                } else {
                    alert('เลือกได้เฉพาะ .PDF');
                    $(':loading').loading('stop');

                }

            },
            imageToDataUri: function (img, width, height) {
                var canvas = document.createElement('canvas'), ctx = canvas.getContext('2d');
                canvas.width = width;
                canvas.height = height;
                ctx.drawImage(img, 0, 0, width, height);
                return canvas.toDataURL();
            }
        }
        function PDFLoad(myFileImage, imgObjId) {

            $('#modalDetailOrderInstrument').loading({
                theme: 'dark',
                message: 'Please wait ....',
                start: true
            });
            $.when(PDFProcess.encodeImageFileAsURL(myFileImage)).then(
                function (Data) {
                    var newDataUri = PDFProcess.imageToDataUri(Data, PDFProcess.reduceResolution(Data.width), PDFProcess.reduceResolution(Data.height));
                    //Display('imgQuiz', newDataUri);
                    //  tempPic = newDataUri;
                });
        }
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central">
        <i class="glyphicon glyphicon-send"></i>Order instrument tool return list <i class="glyphicon glyphicon-send"></i>
    </div>
    <br />
     <div id="modalMsgLoading" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
     <div class="modal-dialog">
         <div class="modal-content">
             <div class="modal-content" style="text-align: center">
                 <br />
                 <img alt="" src="../../images/loading/Preloader_1.gif" width="50" height="50" />
                 <br />
                 <p style="font-weight: bold; color: #8b0707">กรุณารอ...</p>
             </div>
         </div>

     </div>
 </div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />
    <div class="table-responsive">
        <table id="tbOrderInstument" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 13px; font-weight: 400">
            <thead>
                <tr>
                    <th style="width: 3%"></th>
                    <th>Jig Code</th>
                    <th>Qty</th>
                    <th>Model</th>
                    <th>Type</th>
                    <th>Order Date</th>
                    <th>Order By</th>
                    <th></th>
                </tr>
                <tr>
                    <th></th>
                    <th>Jig Code </th>
                    <th>Qty</th>
                    <th>Model</th>
                    <th>Type</th>
                    <th>Order Date</th>
                    <th>Order By  </th>
                    <th></th>
                </tr>
            </thead>


        </table>
    </div>


    <div id="modalDetailOrderInstrument" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" style="width: 99%">
            <div class="modal-content">
                <div class="modal-header">
                    <label id="lbComment"></label>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                    <%--<span class="alert-info" style="font-weight: bold"><i class="fa fa-download"></i>Check Drawing Click-->:<a href="#" id="spanLinkDownLoad" onclick="LoadDrawing();">QC5-000-0000.pdf</a></span>--%>
                </div>

                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-6 col-sm-12">
                            <div class="row">
                                <div class="col-md-4">
                                    <div style="border: 2px solid #000000; height: 225px;">
                                        <img alt="" src="../../images/Instrument.png" id="Image1" style="width: 100%" height="220" data-zoom-image="" class="w3-border w3-round-medium" />

                                    </div>
                                    <br />
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Sending Check: </b>

                                        <select id="DDLJ3UP">
                                            <option></option>
                                        </select>
                                    </div>

                                    <div style="font-size: 30px; vertical-align: text-bottom;">
                                        <a href="#" id="lbtnOrder" class="btn btn-primary" style="font-weight: bold"><span class="glyphicon glyphicon-circle-arrow-right"></span><span style="font-weight: bold;">สั่งซื้อ/Order </span></a>
                                        <asp:LinkButton ID="LinkButton1" runat="server" CssClass="btn btn-default" Font-Bold="true"><span class="glyphicon glyphicon-remove" ></span><span  style="  font-weight: bold; ">ยกเลิก </span></asp:LinkButton>
                                    </div>
                                    <br />
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Transport By : </b>
                                        <select id="DDLOrderBy" style="width: 130px">
                                            <option value="0">--- กรุณาเลือก ---</option>
                                            <option value="AIR">AIR</option>
                                            <option value="OCEAN">OCEAN</option>
                                            <option value="TRUCK">TRUCK</option>
                                        </select>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Subledger : </b>
                                        <input id="txtSubledger" style="width: 100px" type="text" onkeyup="checkBG();" />
                                        <%--<a id="btnEditSubledger" class="btn btn-default btn-sm" href="#"><i class="fa fa-edit"></i>Edit</a>--%>
                                    </div>
                                    <%--   <div class="DivOrder">
                       <b style="font-size: 14px">Country : </b>

                       <input id="txtCountry" type="text" />
                   </div>--%>
                                    <div class="DivOrder" style="display: none">
                                        <b style="font-size: 14px">Free : </b>
                                        <br />
                                        <input id="txtFree" type="text" />

                                    </div>
                                    <div class="DivOrder" style="display: none">
                                        <b style="font-size: 14px">Modify Fixasset : </b>
                                        <input id="txtFixAsset" type="text" />

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Category Order : </b>

                                        <select id="DDLCatOrder" style="width: 120px">
                                            <option value="0">กรุณาเลือก</option>
                                            <option>C-Catalog</option>
                                            <option>Z-Order</option>
                                            <option>Misumi</option>
                                            <option>Jig</option>
                                            <option>SUS Catalog</option>


                                        </select>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Request : </b>

                                        <select id="ddlReq">
                                        </select>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Use : </b>
                                        <select id="ddlUse">
                                        </select>


                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Pay : </b>
                                        <select id="ddlPay">
                                        </select>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Use for : </b>
                                        <select id="ddlUseFor">
                                            <option value="0">Please select </option>
                                            <option>Jig_Tool</option>
                                            <option>FA_Machine</option>
                                            <option>AGV</option>
                                            <option>Ink_Head</option>
                                            <option>Media</option>
                                        </select>

                                    </div>
                                    <br />
                                </div>
                                <div class="col-md-8">

                                    <div class="row">
                                        <h4 style="color: #d9534f">ข้อตกลงและเงื่อนไข</h4>
                                        <div class="input-group">
                                            <input type="checkbox" id="terms" />
                                            <label for="terms">ฉันยอมรับข้อกำหนดของระบบ และยืนยันข้อมูลการสั่งซื้อ(Order Jig/Tool)</label>
                                        </div>
                                    </div>
                                    <div class="alert alert-success" role="alert" id="success_message">
                                        Order instrument tool
                                        <i class="fa fa-bell"></i><b>กรุณากรอกข้อมูลให้ครบถ้วนก่อนนะครับ</b>
                                    </div>
                                    <div class="DivOrder">
                                        <b>OrderID/รหัสสั่งซื้อ :</b>

                                        <label id="lbOrderID1"></label>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Tool Code : </b>
                                        <input id="txtJigCode" type="text" style="width: 70%" onkeyup="KeyJigCode(event);" />

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Tool Name : </b>
                                        <input id="txtJigName" type="text" style="width: 70%" onkeyup="KeyJigName(event);" />

                                    </div>
                                    <div class="DivOrder">

                                        <b style="font-size: 14px; float: left"><span style="color: #ff0000">*</span> Model :  </b>

                                        <select id="DDLModelName">
                                            <option></option>
                                        </select>
                                    </div>


                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Phase : </b>
                                        <select id="DDLPHASE">
                                            <option value="0">กรุณาเลือก</option>
                                            <option>MT1</option>
                                            <option>MT2</option>
                                            <option>MP</option>
                                        </select>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Type : </b>
                                        <select id="ddlType">
                                            <option>Instrument</option>
                                        </select>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Qty : </b>
                                        <input id="txtQty" min="0" step="1" onkeyup="KeyQty(event)" maxlength="4" type="number" style="width: 150px">&nbsp;
                                       <%--/   <input id="txtsubQty" onkeypress="return isNumberKey(event)" maxlength="4" value="1" type="text" style="width: 50px">Piece กรุณากรอกตัวเลขเท่านั้น--%>
                                    </div>

                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Classifier : </b>
                                        <select id="ddlClassifier">
                                            <option value="0">กรุณาเลือก</option>
                                            <option value="SET">SET</option>
                                            <option value="PCS">PCS</option>
                                            <option value="SHT">SHT</option>
                                            <option value="RL">RL</option>
                                            <option value="PK">PK</option>
                                        </select>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Price : </b>
                                        <input id="txtPrice" onkeypress="return isNumberKey(event)" onkeyup="SetDelay(event);" type="text" style="width: 150px">
                                        &nbsp; ตัวเลขเท่านั้น
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Currency : </b>
                                        <select id="DDLCurrency">
                                        </select>


                                        <span class="glyphicon glyphicon-hand-left w3-animate-fading" style="color: #ff0000"></span><span style="color: #ff0000" class="w3-animate-fading">กรุณาเลือกสกุลเงิน สำหรับการสั่งซื้อ</span>
                                    </div>

                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Amount : </b>
                                        <input id="txtAmount" type="text" readonly="readonly" />
                                    </div>
                                    <div id="DivBGName">
                                        <div class="DivOrder">
                                            <b style="font-size: 14px"><span style="color: #ff0000">*</span> Budget Name : </b>

                                            <select id="DDLModel">
                                                <option></option>
                                            </select>
                                        </div>
                                        <div class="DivOrder">
                                            <b style="font-size: 14px"><span style="color: #ff0000">*</span> Budget : </b>
                                            <select id="ddlBudget">
                                                <option></option>
                                            </select>

                                            <asp:TextBox ID="TextBox1" runat="server" Visible="false"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Delivery Date : </b>

                                        <input id="txtDelDate" type="text" style="width: 150px" />
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Debug Date : </b>

                                        <input id="txtDebugDate" type="text" style="width: 150px" />
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Sending Date : </b>

                                        <input id="txtSendingDate" type="text" style="width: 150px" />
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Brand Name:</b>
                                        <input id="txtVenderName" onkeyup="KeyBrand(event)" type="text" style="width: 70%" />


                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">RNE Attach :</b>
                                        <input type="file" id="fileRNE" accept=".pdf" onchange="PDFLoad(this,'img');" />


                                    </div>

                                </div>
                                <div class="col-md-12">
                                    <b style="font-size: 14px">Note to Buyer: </b>
                                    <textarea id="txtRemark" rows="6" class="form-control" placeholder="Comment English Only for attach champ"> </textarea>
                                </div>
                                <div class="col-md-12">
                                    <b style="font-size: 14px">Note to Supervisor: </b>
                                    <textarea class="form-control" rows="5" id="txtComment" placeholder="Comment English Only for japan member"></textarea>
                                </div>
                            </div>


                        </div>
                        <div class="col-md-6 col-sm-12">
                            <div class="row">
                                <div class="col-md-4">
                                    <div style="border: 2px solid #000000; height: 225px;">

                                        <img alt="" src="../../images/Certificate.jpg" id="Image12" style="width: 100%" height="220" data-zoom-image="" class="w3-border w3-round-medium" />

                                    </div>
                                    <div style="height: 112px"></div>
                                    <%--   <div class="DivOrder">
                       <b style="font-size: 14px">Sending Check: </b>

                       <select id="DDLJ3UP2">
                           <option></option>
                       </select>
                   </div>

                   <div style="font-size: 30px; vertical-align: text-bottom;">
                       <a href="#" id="lbtnOrder2" class="btn btn-primary" style="font-weight: bold"><span class="glyphicon glyphicon-circle-arrow-right"></span><span style="font-weight: bold;">สั่งซื้อ/Order </span></a>
                       <asp:LinkButton ID="LinkButton2" runat="server" CssClass="btn btn-default" Font-Bold="true"><span class="glyphicon glyphicon-remove" ></span><span  style="  font-weight: bold; ">ยกเลิก </span></asp:LinkButton>
                   </div>--%>
                                    <div style="height: 50px">
                                    </div>
                                    <%-- <div class="DivOrder" >
                       <b style="font-size: 14px">Transport By : </b>
                       <select id="DDLOrderBy2" style="width: 130px">
                           <option value="0">--- กรุณาเลือก ---</option>
                           <option value="AIR">AIR</option>
                           <option value="OCEAN">OCEAN</option>
                           <option value="TRUCK">TRUCK</option>
                       </select>
                   </div>--%>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Subledger : </b>
                                        <input id="txtSubledger2" style="width: 100px" type="text" onkeyup="checkBG();" />
                                        <%--<a id="btnEditSubledger2" class="btn btn-default btn-sm" href="#"><i class="fa fa-edit"></i>Edit</a>--%>
                                    </div>
                                    <%--  <div class="DivOrder">
                       <b style="font-size: 14px">Country : </b>

                       <input id="txtCountry2" type="text" />
                   </div>--%>
                                    <div class="DivOrder" style="display: none">
                                        <b style="font-size: 14px">Free : </b>
                                        <br />
                                        <input id="txtFree2" type="text" />

                                    </div>
                                    <div class="DivOrder" style="display: none">
                                        <b style="font-size: 14px">Modify Fixasset : </b>
                                        <input id="txtFixAsset2" type="text" />

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Category Order : </b>

                                        <select id="DDLCatOrder2" style="width: 120px">
                                            <option value="0">กรุณาเลือก</option>
                                            <option>C-Catalog</option>
                                            <option>Z-Order</option>
                                            <option>Misumi</option>
                                            <option>Jig</option>
                                            <option>SUS Catalog</option>


                                        </select>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Request : </b>

                                        <select id="ddlReq2">
                                        </select>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Use : </b>
                                        <select id="ddlUse2">
                                        </select>


                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Pay : </b>
                                        <select id="ddlPay2">
                                        </select>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Use for : </b>
                                        <select id="ddlUseFor2">
                                            <option value="0">Please select </option>
                                            <option>Jig_Tool</option>
                                            <option>FA_Machine</option>
                                            <option>AGV</option>
                                            <option>Ink_Head</option>
                                            <option>Media</option>
                                        </select>

                                    </div>
                                    <br />
                                </div>
                                <div class="col-md-8">

                                    <%--   <div class="row">
                       <h4 style="color: #d9534f">ข้อตกลงและเงื่อนไข</h4>
                       <div class="input-group"> 
                           <input type="checkbox" id="terms2" />
                           <label for="terms">ฉันยอมรับข้อกำหนดของระบบ และยืนยันข้อมูลการสั่งซื้อ(Order Jig/Tool)</label>
                       </div>
                   </div>--%>
                                    <div style="height: 71px"></div>
                                    <div class="alert alert-success" role="alert" id="success_message2">Order Certificate <i class="fa fa-bell"></i><b>กรุณากรอกข้อมูลให้ครบถ้วนก่อนนะครับ</b></div>
                                    <div class="DivOrder">
                                        <b>OrderID/รหัสสั่งซื้อ :</b>

                                         <label id="lbOrderID2"></label>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Tool Code : </b>
                                        <input id="txtJigCode2" type="text" style="width: 70%" />

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Tool Name : </b>
                                        <input id="txtJigName2" type="text" style="width: 70%" />

                                    </div>
                                    <div class="DivOrder">

                                        <b style="font-size: 14px; float: left"><span style="color: #ff0000">*</span> Model :  </b>

                                        <select id="DDLModelName2">
                                            <option></option>
                                        </select>
                                    </div>


                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Phase : </b>
                                        <select id="DDLPHASE2">
                                            <option value="0">กรุณาเลือก</option>
                                            <option>MT1</option>
                                            <option>MT2</option>
                                            <option>MP</option>
                                        </select>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Type : </b>
                                        <select id="ddlType2">
                                            <option>Instrument</option>
                                        </select>



                                    </div>
                                    <div class="DivOrder">


                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Qty : </b>
                                        <input id="txtQty2" onkeypress="return isNumberKeyQty(event)" maxlength="4" type="text" style="width: 150px">&nbsp;
                                <%--/   <input id="txtsubQty" onkeypress="return isNumberKey(event)" maxlength="4" value="1" type="text" style="width: 50px">Piece กรุณากรอกตัวเลขเท่านั้น--%>
                                    </div>

                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Classifier : </b>
                                        <select id="ddlClassifier2">
                                            <option value="0">กรุณาเลือก</option>
                                            <option value="SET">SET</option>
                                            <option value="PCS">PCS</option>
                                            <option value="SHT">SHT</option>
                                            <option value="RL">RL</option>
                                            <option value="PK">PK</option>
                                        </select>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Price : </b>
                                        <input id="txtPrice2" onkeypress="return isNumberKey(event)" onkeyup="SetDelay2(event);" type="text" style="width: 150px">
                                        &nbsp; ตัวเลขเท่านั้น
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Currency : </b>
                                        <select id="DDLCurrency2">
                                        </select>


                                        <span class="glyphicon glyphicon-hand-left w3-animate-fading" style="color: #ff0000"></span><span style="color: #ff0000" class="w3-animate-fading">กรุณาเลือกสกุลเงิน สำหรับการสั่งซื้อ</span>
                                    </div>

                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Amount : </b>
                                        <input id="txtAmount2" type="text" readonly="readonly" />
                                    </div>
                                    <div id="DivBGName2">
                                        <div class="DivOrder">
                                            <b style="font-size: 14px"><span style="color: #ff0000">*</span> Budget Name : </b>

                                            <select id="DDLModel2">
                                                <option></option>
                                            </select>
                                        </div>
                                        <div class="DivOrder">
                                            <b style="font-size: 14px"><span style="color: #ff0000">*</span> Budget : </b>
                                            <select id="ddlBudget2">
                                                <option></option>
                                            </select>

                                            <asp:TextBox ID="TextBox2" runat="server" Visible="false"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Delivery Date : </b>

                                        <input id="txtDelDate2" type="text" style="width: 150px" />
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Debug Date : </b>

                                        <input id="txtDebugDate2" type="text" style="width: 150px" />
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Sending Date : </b>

                                        <input id="txtSendingDate2" type="text" style="width: 150px" />
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Brand Name:</b>
                                        <input id="txtVenderName2" type="text" style="width: 70%" />


                                    </div>

                                </div>

                            </div>


                        </div>
                    </div>




                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>

</asp:Content>
