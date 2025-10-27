<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MasterOrderSparpart.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.MasterData.MasterOrderSparpart" %>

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
    <script type="text/javascript" charset="utf-8">
        var supType = "";
        var Search = [];
        var infoPage;
        var pageLength;
        function deleteOrder(ORDER_ID) {
            $("#OrderID").empty();
            $("#OrderID").html(ORDER_ID);
            $.ajax({
                type: "POST",
                url: "MasterOrder.aspx/AjaxGetDeleteOrder",
                data: '{Column: "' + "ORDER_ID" + '",Keyword: "' + ORDER_ID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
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
                    $("#countListOrder").empty();
                    $("#countListOrder").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");
                    bindDataNoRefresh();
                    $("#modalMsgLoading").modal('toggle');
                    $("#modalDelete").modal();
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }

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
        }
        function SetDelay() {
            $("#DDLCurrency").val("0");
            var num = parseFloat((document.getElementById("txtQty").value * document.getElementById("txtPrice").value).toString());
            document.getElementById("txtAmount").value = num.toFixed(2);
        }
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode != 46 && charCode > 31
              && (charCode < 48 || charCode > 57))
                return false;

            return true;
        }
        function setSupplier() {
            $("#DDLT").empty();
            $("#ddlSupplier").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "MasterOrder.aspx/AjaxGetSupplier",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLT").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $("#ddlSupplier").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#DDLT").append('<option value=' + value.SUP_ID + '>' + value.SUP_NAME_SUB + '</option>');
                        $("#ddlSupplier").append('<option value=' + value.SUP_ID + '>' + value.SUP_NAME_SUB + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setSupplier1(T) {
            $("#DDLT1").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "MasterOrder.aspx/AjaxGetSupplier1",
                data: '{T: "' + T + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLT1").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#DDLT1").append('<option value=' + value.SUP_ID + '>' + value.SUP_NAME_SUB + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setSupplier2(T, T1) {
            $("#DDLT2").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "MasterOrder.aspx/AjaxGetSupplier2",
                data: '{T: "' + T + '",T1: "' + T1 + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLT2").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#DDLT2").append('<option value=' + value.SUP_ID + '>' + value.SUP_NAME_SUB + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setSendingCheck() {

            var dep = sessionStorage.Depcode;
            var _data;
            $("#DDLJ3UP").empty();
            $.ajax({
                type: "POST",
                url: "MasterOrder.aspx/AjaxGetCheckRegister",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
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
            var EXCHANGE_RATE;
            $.ajax({
                type: "POST",
                url: "MasterOrder.aspx/AjaxGetCurrency",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLCurrency").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#DDLCurrency").append('<option value=' + value.CURRENCY + '>' + value.CURRENCY + '</option>');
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
                url: "MasterOrder.aspx/AjaxGetExchangeRate",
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

            $("#MasterOrder").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "MasterOrder.aspx/AjaxGetBudget",
                data: '{_Model: "' + Model + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlBudget").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlBudget").append('<option value=' + value.BG + '>' + value.BG + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setModel() {
            $("#DDLModel").empty();
            $("#ddlBudget").empty();
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "MasterOrder.aspx/AjaxGetModel",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLModel").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#DDLModel").append('<option value=' + value.MODEL + '>' + value.MODEL + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setRequest() {
            $("#ddlReq").empty();
            $("#ddlReq").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            $("#ddlReq").append('<option value=' + sessionStorage.WC + '>' + sessionStorage.WC + '</option>');

        }
        function setUse() {

            $("#ddlUse").empty();
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "MasterOrder.aspx/AjaxGetUse",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlUse").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlUse").append('<option value=' + value.USE_WC + '>' + value.USE_WC + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setPay() {

            $("#ddlPay").empty();
            $("#ddlPay").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            $("#ddlPay").append('<option value=' + "5600" + '>' + "5600" + '</option>');
            $("#ddlPay").append('<option value=' + "N560" + '>' + "N560" + '</option>');
            $("#ddlPay").append('<option value=' + "5100" + '>' + "5100" + '</option>');
        }


        function setClassifier() {

            $("#ddlClassifier").empty();
            $.ajax({
                type: "POST",
                url: "MasterOrder.aspx/AjaxGetClassifier",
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
                url: "MasterOrder.aspx/AjaxGetPhase",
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
            $.ajax({
                type: "POST",
                url: "MasterOrder.aspx/AjaxGetDataOrder",
                data: '{Column: "Order_ID",Keyword: "' + Order_ID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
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

                    $.each(_data, function (_data, value) {
                        var user = value;
                        if (user.IMAGE != null) {
                            image = "../../content/FilePicture/" + user.IMAGE + "";
                        }
                        else {
                            image = "../../content/FilePicture/no_image.png";
                        }
                        $("#Image1").attr("src", image)
                        $("#txtOrderID").empty();
                        $("#txtJigCode").empty();
                        $("#txtJigName").empty();
                        $("#txtRev").empty();
                        $("#txtOrderID").append(value.ORDER_ID);
                        $("#txtJigCode").append(value.JIG_CODE);
                        $("#centerID").html("");
                        $("#centerID").append(value.CENTER_ID);
                        $("#txtJigName").append(value.JIG_NAME);
                        $("#txtRev").append(value.REV);
                        $("#txtQty").empty;
                        $("#txtQty").val(value.QTY);
                        $("#txtPrice").empty;
                        $("#txtPrice").val(value.PRICE);
                        $("#txtAmount").empty;
                        $("#txtAmount").val(value.AMOUNT);

                        $("#txtDelDate").empty;
                        $("#txtDelDate").val(value.DELDATE);
                        $("#txtDebugDate").empty;
                        $("#txtDebugDate").val(value.DEBUGDATE);
                        $("#txtSendingDate").empty;
                        $("#txtSendingDate").val(value.SENDINGDATE);
                        $("#DDLT1").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                        $("#DDLT2").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');




                        setClassifier();
                        setPhase();
                        setModel();
                        $("#DDLModel").val(value.MODEL);
                        setBG($("#DDLModel").val());
                        $("#ddlBudget").val(value.BUDGET);
                        $("#DDLPHASE").val(value.PHASE);
                        $("#ddlType").val(value.TYPE);
                        $("#ddlClassifier").val(value.CLASSIFIER);
                        setCurrency("");
                        setSendingCheck();
                        setSupplier();
                        setSupplier1(" ");
                        setSupplier2(" ", " ");
                        setRequest();
                        setUse();
                        setPay();


                        if (value.S1 != null)
                            $("#DDLT").val(value.S1);
                        if (value.S2 != null)
                            $("#DDLT1").val(value.S2);
                        if (value.S3 != null)
                            $("#DDLT2").val(value.S3);
                        if (value.ACTUALSUP != null)
                            $("#ddlSupplier").val(value.ACTUALSUP);


                        $("#DDLCurrency").val(value.CURRENCY);
                        $("#ddlReq").val(value.REQ);
                        $("#ddlUse").val(value.USE);
                        $("#ddlPay").val(value.PAY);
                        $("#txtCheckBy").val(value.SENDINGCHECK);
                        $("#txtSubledger").val(value.SUBLEDGER);
                        $("#txtCountry").val(value.COUNTRY);
                        $("#txtFree").val(value.FREE);
                        $("#txtFixAsset").val(value.MODIFYFIX);
                        $("#txtRemark").val(value.REMARK);

                    });
                    $("#modalMsgLoading").modal('toggle');
                    $("#modalOrder").modal();
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(XMLHttpRequest);
                }
            });



        }
        function getDataRegisterJig() {
            var _data;
            $.ajax({
                type: "POST",
                url: "MasterOrder.aspx/AjaxGetDataRegisterSuccess",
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
                url: "MasterOrder.aspx/AjaxGetHistoryOrder",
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
        function ValidFrom() {

            if (document.getElementById("DDLModel").value == "0") {
                document.getElementById("DDLModel").focus();
                toastr.error("เลืก Model ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if (supType == "MOD_SPARE" || supType == "MOD_NEW") {
                if (document.getElementById("txtListPart").value == "") {

                    document.getElementById("txtListPart").focus();
                    toastr.error("Input part  ด้วยครับ", "ข้อความแจ้งเตือนจากระบบ", {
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
            } if (document.getElementById("txtDebugDate").value == "") {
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
            } if (document.getElementById("txtSendingDate").value == "") {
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
            alert("Please check Currency again");

            if (confirm("Are you sure save ?") == false) {
                return false;
            }
            else {

                return true;
            }
        }
        function detailOrder(OrderID) {
            $.ajax({
                type: "POST",
                url: "MasterOrder.aspx/AjaxGetDetailOrder",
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
        function bindData() {
            $.ajax({
                type: "POST",
                url: "MasterOrderSparpart.aspx/AjaxGetListOrderSpare",
                data: '{Column: "' + "0" + '",Keyword: "' + "" + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                 
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#countListOrder").empty();
                    $("#countListOrder").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");
                    var table = $('#tbMasterOrderSparePart').DataTable({
                        responsive: true,
                        destroy: true,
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
                        { "data": "ORDER_ID" },
                        { "data": "JIG_CODE" },
                        { "data": "JIG_NAME" },
                        { "data": "TYPE" },
                        
                        { "data": "ORDERBY" },
                        //{
                        //    "targets": 0,
                        //    "data": function (row, type, val, meta) {
                        //        return "<button type='button' class='btn btn-primary btn-xs'  onclick='setOrderSlip(" + '"' + row.ORDER_ID + '"' + ");'><i class='fa fa-trash'></i> Edit </button>";
                        //    }
                        //},
                        {
                            "targets": 0,
                            "data": function (row, type, val, meta) {
                                return "<button type='button' class='btn btn-danger btn-xs'  onclick='DeleteOrder(" + '"' + row.ORDER_ID + '"' + ");'><i class='fa fa-trash'></i> Delete </button>";
                            }
                        },
                        ],
                    });
                    $('#tbMasterOrderSparePart thead tr:eq(0) th').each(function (i) {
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
        function bindDataNoRefresh() {
            $.ajax({
                type: "POST",
                url: "MasterOrderSparpart.aspx/AjaxGetListOrderSpare",
                data: '{Column: "' + "0" + '",Keyword: "' + "" + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    $("#modalMsgLoading").modal('toggle');
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#countListOrder").empty();
                    $("#countListOrder").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");
                    var table = $('#tbMasterOrderSparePart').DataTable({
                        responsive: true,
                        destroy: true,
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
                        { "data": "ORDER_ID" },
                        { "data": "JIG_CODE" },
                        { "data": "JIG_NAME" },
                        { "data": "TYPE" },
                        { "data": "ORDERBY" },
                          //{
                          //    "targets": 0,
                          //    "data": function (row, type, val, meta) {
                          //        return "<button type='button' class='btn btn-primary btn-xs'  onclick='setOrderSlip(" + '"' + row.ORDER_ID + '"' + ");'><i class='fa fa-trash'></i> Edit </button>";
                          //    }
                          //},

                         {
                             "targets": 0,
                             "data": function (row, type, val, meta) {
                                 return "<button type='button' class='btn btn-danger btn-xs'  onclick='DeleteOrder(" + '"' + row.ORDER_ID + '"' + ");'><i class='fa fa-trash'></i> Delete </button>";
                             }
                         },
                        ],
                    });
                    var info = table.page.info();
                    $('#tbMasterOrderSparePart thead tr:eq(0) th').each(function (i) {
                        var title = $(this).text();
                        if (Search[i] == undefined) {
                            Search[i] = "";
                        }
                        $(this).html('<div><input type="text" placeholder="' + title + '" value = "' + Search[i] + '"  style="width:100%;font-size:13px" class="form-control input-sm" /></div>');

                        $('input', this).on('keyup change', function () {
                            if (table.column(i).search() !== this.value) {
                                table
                                    .column(i)
                                    .search(this.value)
                                    .draw();
                                Search[i] = this.value;
                            }
                        });

                        if (i > Search.length - 1) {
                            //$(this).html('<div><input type="text" id="' + title + '" placeholder="' + title + '" value="' + " " + '"  style="width:100%" class="form-control input-sm" /></div>');
                        }
                        else {
                            // $(this).html('<div><input type="text" id="' + title + '" placeholder="' + title + '" value="' + Search[i] + '"  style="width:100%" class="form-control input-sm" /></div>');

                            if (table.column(i).search() !== this.value) {
                                table
                                    .column(i)
                                    .search(Search[i])
                                    .draw();


                            }
                        }

                        table.page(info.page).draw('page');
                    });
                    $(':loading').loading('stop');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    $(':loading').loading('stop');
                }
            });

          
        }
        var CountNo = 0;
        function EditOrder(tempData) {
            $.ajax({
                type: "POST",
                url: "MasterOrderSparpart.aspx/AjaxEditOrder",
                data: "{SparePart: " + JSON.stringify(tempData) + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                beforeSend: function () {

                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    var _data = response.d;
                    _data = $.parseJSON(_data);

                    if (_data == true) {
                        swal.fire({
                            title: "System notification message",
                            text: "Successfully",
                            icon: "success",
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
                                $("#modalDetailOrder").modal("toggle");
                                bindDataNoRefresh();
                            }
                        });
                       
                    }
                    else {
                        $("#modalReject").modal();
                        toastr.error("ไม่สามารถแนบไฟล์ได้ กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        function DeleteOrder(OrderID) {
            if (confirm("Are you sure delete ?") == false) {
                return false;
            }
            else {
                $.ajax({
                    type: "POST",
                    url: "MasterOrderSparpart.aspx/DeleteOrder",
                    data: '{OrderID: "' + OrderID + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    sync: false,
                    beforeSend: function () {
                        $("#modalMsgLoading").modal({
                            backdrop: 'static',
                            keyboard: false
                        });
                        //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                    },
                    success: function (response) {
                        var _data = response.d;


                        if (_data == "true") {

                          
                            bindDataNoRefresh();
                            alert("Delete Order Success");
                        }
                        else {
                            toastr.error(_data, "ข้อความแจ้งเตือนจากระบบ", {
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
                //bindDataNoRefreh();
            }
        }
        function setOrderSlip(Order_ID) {
            var _data;
            $.ajax({
                type: "POST",
                url: "MasterOrderSparpart.aspx/AjaxGetDetailOrder",
                data: '{Order_ID: "' + Order_ID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    $("#modalMsgLoading").modal('toggle');
                    $("#modalDetailOrder").modal();
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $.each(_data, function (_data, value) {
                        var user = value;
                        if (user.IMAGE != null) {
                            image = "../../content/FilePicture/" + user.IMAGE + "";
                        }
                        else {
                            image = "../../content/FilePicture/no_image.png";
                        }
                        $("#Image1").attr("src", image)
                        $("#txtOrderID").empty();
                        $("#txtJigCode").empty();
                        $("#txtJigName").empty();
                        $("#txtRev").empty();
                        $("#txtOrderID").append(value.ORDER_ID);
                        $("#txtJigCode").val(value.JIGCODE);
                        //$("#centerID").html("");
                        //$("#centerID").append(value.CENTER_ID);
                        $("#txtJigName").val(value.JIGNAME);
                        // $("#txtRev").append(value.REV);
                        $("#txtQty").empty;
                        $("#txtQty").val(value.QTY);
                        $("#txtPrice").empty;
                        $("#txtPrice").val(value.PRICE);
                        $("#txtAmount").empty;
                        $("#txtAmount").val(value.AMOUNT);

                        $("#txtDelDate").empty;
                        $("#txtDelDate").val(value.DELDATE);
                        $("#txtDebugDate").empty;
                        $("#txtDebugDate").val(value.DEBUGDATE);
                        $("#txtSendingDate").empty;
                        $("#txtSendingDate").val(value.SENDINGDATE);
                        //     $("#DDLT1").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                        //   $("#DDLT2").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');

                        //    if (value.TYPE_SUB == "MOD_MODIFY") {
                        //    $("#Modify").prop("checked", true);
                        //    document.getElementById('txtListPart').style.display = "none";
                        //}
                        //else if ($(this).val() == "MOD_REPAIR_SUP") {
                        //    $("#Repair").prop("checked", true);

                        //    $("#txtListPart").val("");
                        //    document.getElementById('txtListPart').style.display = "block";
                        //    $("#txtSubledger").val("307800");
                        //    supType = $(this).val();
                        //}
                        //else if ($(this).val() == "MOD_REPAIR_CHT") {
                        //    $("#RepairCHT").prop("checked", true);
                        //    $("#txtListPart").val("");
                        //    document.getElementById('txtListPart').style.display = "block";
                        //    $("#txtSubledger").val("307800");
                        //    supType = $(this).val();
                        //}                   
                        //else if (value.TYPE_SUB == "MOD_NEW") {
                        //    $("#NewPartModify").prop("checked", true);
                        //    document.getElementById('txtListPart').style.display = "none";
                        //} else if (value.TYPE_SUB == "MOD_SPARE") {
                        //    $("#Spare").prop("checked", true);
                        //    document.getElementById('MOD_NEW_CHT').style.display = "block";
                        //} else if (value.TYPE_SUB == "MOD_NEW") {
                        //    $("#NewPartModify").prop("checked", true);
                        //    document.getElementById('txtListPart').style.display = "block";
                        //}



                        //if (value.TYPE_SUB == "MOD_MODIFY") {
                        //    $("#Modify").prop("checked", true);
                        //    document.getElementById('txtListPart').style.display = "none";
                        //    $("#txtListPart").val("");
                        //}
                        //else if (value.TYPE_SUB == "MOD_REPAIR_SUP") {
                        //    $("#Repair").prop("checked", true);
                        //    $("#txtSubledger").val("307800");
                        //    document.getElementById('txtListPart').style.display = "block";
                        //    $("#txtListPart").val(value.PARTLIST_MODIFY);
                        //}
                        //else if (value.TYPE_SUB == "MOD_REPAIR_CHT") {
                        //    $("#RepairCHT").prop("checked", true);
                        //    $("#txtSubledger").val("307800");
                        //    document.getElementById('txtListPart').style.display = "block";
                        //    $("#txtListPart").val(value.PARTLIST_MODIFY);
                        //}
                        //else if (value.TYPE_SUB == "MOD_NEW") {
                        //    $("#NewPartModify").prop("checked", true);
                        //    document.getElementById('txtListPart').style.display = "block";
                        //    $("#txtListPart").val(value.PARTLIST_MODIFY);
                        //} else if (value.TYPE_SUB == "MOD_NEW_CHT") {
                        //    $("#NewPartModifyCHT").prop("checked", true);
                        //    document.getElementById('txtListPart').style.display = "block";
                        //    $("#txtListPart").val(value.PARTLIST_MODIFY);
                        //}


                        $("#txtSubledger").val(value.SUBLEDGER);

                        setModel();
                        $("#DDLModel").val(value.MODEL);
                        setBG($("#DDLModel").val());
                        $("#ddlBudget").val(value.BUDGET);
                        $("#DDLPHASE").val(value.PHASE);
                        $("#ddlType").val(value.TYPE);
                        $("#ddlClassifier").val(value.CLASSIFIER);
                        setCurrency("");
                        $("#DDLCurrency").val(value.CURRENCY);

                        setSendingCheck();
                        $("#DDLJ3UP").val(value.SENDINGCHECK);
                        //  setSupplier();
                        $("#txtVenderName").val(value.ACTUALSUP);
                        setRequest();
                        setUse();
                        setPay();
                        $("#DDLCatOrder").val(value.SUB_QTY);
                        $("#spnComment").empty();
                        $("#spnComment").append("Comment : " + value.REV_ORDER);

                        $("#txtRemark").val(value.REMARK);

                        $("#ddlReq").val(value.REQ);
                        $("#ddlUse").val(value.USE);
                        $("#ddlPay").val(value.PAY);

                        $("#txtComment").val(value.CHT);
                        $("#DDLCatOrder").val(value.SUB_QTY);

                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                }
            });



        }


        $(document).ready(function () {
            if (sessionStorage.Brand != "Admin") {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }
            $(function () {
                $("#txtDelDate").datetimepicker({ format: 'YYYY-MM-DD' });
                $("#txtDebugDate").datetimepicker({ format: 'YYYY-MM-DD' });
                $("#txtSendingDate").datetimepicker({ format: 'YYYY-MM-DD' });
            });

            bindData();

            $("#DDLModel").change(function () {
                setBG($("#DDLModel").val());
            });
            $("#DDLCurrency").change(function () {
                $("#txtSubledger").val("307800");
                $("#ddlPay").val("N560");
                //if (parseFloat($("#txtPrice").val()) <= 19.99) {
                //    if (supType == "MOD_REPAIR") {

                //    }
                //    else {
                //        if ($("#DDLCurrency").val() == "THB") {
                //            $("#txtCountry").val("THAI");
                //            if (parseFloat($("#txtPrice").val()) >= 20) {
                //                $("#txtSubledger").val("001000");
                //                $("#ddlPay").val("5100");

                //            }
                //            else if (parseFloat($("#txtPrice").val()) >= 0.001 && parseFloat($("#txtPrice").val()) <= 1.999) {
                //                $("#txtSubledger").val("103000");
                //                $("#ddlPay").val("0");
                //            }
                //            else if (parseFloat($("#txtPrice").val()) >= 2 && parseFloat($("#txtPrice").val()) <= 19.999) {
                //                $("#txtSubledger").val("104010");
                //                $("#ddlPay").val("0");
                //            }

                //        }
                //        else if ($("#DDLCurrency").val() == "USD") {
                //            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                //            $("#txtCountry").val("USD");
                //            if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 20000) {
                //                $("#txtSubledger").val("001000");
                //                $("#ddlPay").val("5100");
                //            }
                //            else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 19999) {
                //                $("#txtSubledger").val("104010");
                //                $("#ddlPay").val("0");
                //            }
                //            else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 1999) {
                //                $("#txtSubledger").val("103000");
                //                $("#ddlPay").val("0");
                //            }

                //        }
                //        else if ($("#DDLCurrency").val() == "JPY") {
                //            $("#txtCountry").val("JPY");
                //            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                //            if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 20000) {
                //                $("#txtSubledger").val("001000");
                //                $("#ddlPay").val("5100");
                //            }
                //            else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 19999) {
                //                $("#txtSubledger").val("104010");
                //                $("#ddlPay").val("0");
                //            }
                //            else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 1999) {
                //                $("#txtSubledger").val("103000");
                //                $("#ddlPay").val("0");
                //            }
                //        }
                //    }
                //}
                //else {
                //    $("#DDLCurrency").val("0");
                //    alert("ราคาต้องไม่เกิน 20 KTHB ครับ !!!!!!!!!!!!!!!!!!!!!!");
                //    $("#txtPrice").val("");
                //}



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
                            UPBARCODE: (""),
                            PARTLIST_MODIFY: (""),
                            COMMENT: ($("#txtComment").val()),
                            TYPE_SUB: (supType),
                            SUB_QTY: $("#DDLCatOrder").val(),
                            CHT: $("#txtComment").val()
                        });

                        EditOrder(tempData);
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
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central">
        <i class="glyphicon glyphicon-send"></i>System : Admin Order Spare Part<i class="glyphicon glyphicon-send"></i>
    </div>

    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />
    <div class="table-responsive">
        <table id="tbMasterOrderSparePart" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px">

            <thead>
                <tr>
                    <th style="width: 3%">#</th>
                    <th style="width: 15%">OrderID<i class="fa fa-sort"></i></th>
                    <th style="width: 15%">JigCode</th>
                    <th style="width: 25%">JigName</th>
                    <th style="width: 5%">Type</th>
                    <th style="width: 5%">OrderBy</th>
                    <%--<th style="width: 5%"></th>--%>
                    <th style="width: 5%"></th>
                </tr>
                <tr id="tbl_header1">
                    <th style="width: 3%">#</th>
                    <th style="width: 20%">OrderID<i class="fa fa-sort"></i></th>
                    <th style="width: 15%">JigCode</th>
                    <th style="width: 20%">JigName</th>
                    <th style="width: 5%">Type</th>
                    <th style="width: 5%">OrderBy</th>
                    <%--<th style="width: 5%"></th>--%>
                    <th style="width: 5%"></th>
                </tr>

            </thead>


        </table>
    </div>

    <div id="modalDetailOrder" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <span id="spnComment"></span>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>
                <div class="modal-body">
                    <table style="width: 100%">
                        <tr style="vertical-align: top">
                            <td style="width: 30%;">
                                <div style="text-align: center; vertical-align: text-top">
                                    <div style="border: 2px solid #000000; height: 225px;">

                                        <img alt="" src="../../images/settings-list.png" id="Image1" width="250" height="220" data-zoom-image="" class="w3-border w3-round-medium" />

                                    </div>
                                    <br />

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%; border-top-style: dashed;">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Send To J4 : </b>

                                        <select id="DDLJ3UP">
                                            <option></option>
                                        </select>
                                    </div>

                                    <a href="#" id="lbtnOrder" class="btn btn-danger" style="font-weight: bold"><span class="glyphicon glyphicon-circle-arrow-right" style="font-size: 20px"></span><span style="font-family: 'Angsana New'; font-weight: bold; font-size: 30px">แก้ไข </span></a>
                                    <asp:LinkButton ID="lbtnCancel" runat="server" CssClass="btn btn-default" Font-Bold="true"><span class="glyphicon glyphicon-remove"style="font-size:20px"></span><span  style="font-family: 'Angsana New'; font-weight: bold; font-size:30px">ยกเลิก </span></asp:LinkButton>


                                </div>


                                <div style="border-width: 1px; border-color: #C0C0C0; margin-left: 20px;">
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%; border-top-style: dashed;">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Subledger : </b>

                                        <input id="txtSubledger" type="text" />
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Country : </b>

                                        <input id="txtCountry" type="text" />
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%;">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Free : </b>
                                        <br />
                                        <input id="txtFree" type="text" />

                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Modify Fixasset : </b>
                                        <input id="txtFixAsset" type="text" />

                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Category Order : </b>
                                        <br />
                                        <select id="DDLCatOrder">
                                            <option value="0">กรุณาเลือก</option>
                                            <option>C-Catolog</option>
                                            <option>Z-Order</option>
                                            <option>Misumi</option>
                                        </select>

                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Remark : </b>
                                        <textarea id="txtRemark" rows="6" style="width: 100%"> </textarea>

                                    </div>
                                </div>
                            </td>
                            <td>
                                <div style="margin-left: 40px; vertical-align: text-top">
                                    <div class="row">
                                        <h4 style="color: #d9534f">ข้อตกลงและเงื่อนไข</h4>
                                        <div class="input-group">
                                            <input type="checkbox" id="terms" />
                                            <label for="terms">ฉันยอมรับข้อกำหนดของระบบ และยืนยันข้อมูลการสั่งซื้อ(Order Jig/Tool)</label>
                                        </div>
                                    </div>
                                    <br />
                                    <div style="border-width: 1px; border-color: #C0C0C0; font-family: 'Angsana New'; font-size: 20px; border-bottom-style: dashed; width: 95%; border-top-style: dashed;">
                                        <b>OrderID/รหัสสั่งซื้อ :</b>

                                        <span id="txtOrderID"></span>

                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Tool Code : </b>
                                        <input id="txtJigCode" type="text" style="width: 400px" />

                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Tool Name : </b>
                                        <input id="txtJigName" type="text" style="width: 400px" />

                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Model : </b>

                                        <select id="DDLModel">
                                            <option></option>
                                        </select>
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%;">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Budget : </b>
                                        <select id="ddlBudget">
                                            <option></option>
                                        </select>

                                        <asp:TextBox ID="txtBg" runat="server" Visible="false"></asp:TextBox>
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Phase : </b>
                                        <select id="DDLPHASE">
                                            <option value="0">กรุณาเลือก</option>
                                            <option>MT1</option>
                                            <option>MT2</option>
                                            <option>MP</option>
                                        </select>

                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Type : </b>
                                        <select id="ddlType">
                                            <option>SPARE</option>
                                        </select>

                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">


                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Qty : </b>
                                        <input id="txtQty" onkeypress="return isNumberKey(event)" maxlength="4" type="text" style="width: 150px">&nbsp;
                                        <%--/   <input id="txtsubQty" onkeypress="return isNumberKey(event)" maxlength="4" value="1" type="text" style="width: 50px">Piece กรุณากรอกตัวเลขเท่านั้น--%>
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Classifier : </b>
                                        <select id="ddlClassifier">
                                            <option value="0">กรุณาเลือก</option>
                                            <option value="SET">SET</option>
                                            <option value="PCS">PCS</option>
                                            <option value="SHT">SHT</option>
                                            <option value="RL">RL</option>
                                        </select>
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Price : </b>
                                        <input id="txtPrice" onkeypress="return isNumberKey(event)" onkeyup="SetDelay(event);" type="text" style="width: 150px">
                                        &nbsp; ตัวเลขเท่านั้น
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Currency : </b>
                                        <select id="DDLCurrency">
                                        </select>


                                        <span class="glyphicon glyphicon-hand-left w3-animate-fading" style="color: #ff0000"></span><span style="color: #ff0000" class="w3-animate-fading">กรุณาเลือกสกุลเงิน สำหรับการสั่งซื้อ</span>
                                    </div>

                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Amount : </b>
                                        <input id="txtAmount" type="text" />
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Delivery Date : </b>

                                        <input id="txtDelDate" type="text" style="width: 150px" />
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Debug Date : </b>

                                        <input id="txtDebugDate" type="text" style="width: 150px" />
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Sending Date : </b>

                                        <input id="txtSendingDate" type="text" style="width: 150px" />
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Brand Name : </b>
                                        <input id="txtVenderName" type="text" style="width: 400px" />


                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Request : </b>

                                        <select id="ddlReq">
                                        </select>
                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Use : </b>
                                        <select id="ddlUse">
                                        </select>


                                    </div>
                                    <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px"><span style="color: #ff0000">*</span> Pay : </b>
                                        <select id="ddlPay">
                                        </select>

                                    </div>
                                </div>


                            </td>
                        </tr>
                        <tr>

                            <td colspan="2">
                                <br />
                                <textarea class="form-control" rows="5" id="txtComment" placeholder="Comment English Only for japan member"></textarea>
                            </td>
                        </tr>
                    </table>
                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>
</asp:Content>
