<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ModifyOrder.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Order.ModifyOrder" %>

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
        var listData = [];
        function downloadDrawing(Path) {
            if (Path != "null") {
                window.open(Path);
            }
            else {
                toastr.error("ยังไม่มี Drawing ครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        var supType = "";
        function calandar() {
            $(function () {
                $("#txtDelDate").datetimepicker({ format: 'YYYY-MM-DD' });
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
            $("#txtFixAsset").val("");
        }
        function SetDelay() {
            $("#DDLCurrency").val("0");
            var num = (parseFloat($("#txtPrice").val()) + parseFloat($("#txtDesignCost").val())) * parseInt($("#txtQty").val());
            $("#txtAmount").val(0);
            $('input[type=radio][name=gender]').each(function () { $(this).prop('checked', false); });
            $("#txtFixAsset").val("");
            $("#txtSubledger").val("");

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
                url: "NewOrder.aspx/AjaxGetSupplier",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlSupplier").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {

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
                url: "NewOrder.aspx/AjaxGetSupplier1",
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
                url: "NewOrder.aspx/AjaxGetSupplier2",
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
                    $.each(_data, function (_data, value) {
                        $("#DDLCurrency").append('<option value=' + value.CURRENCY + '>' + value.CURRENCY_NAME + '</option>');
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
                    $.each(_data, function (_data, value) {
                        $("#ddlBudget").append('<option value=' + value.BG + '>' + value.BG + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setModelName() {

            $("#DDLModelName").empty();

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
                    $.each(_data, function (_data, value) {

                        $("#DDLModelName").append('<option value=' + value.MODEL_ID + '>' + value.MODEL_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setModel() {
            $("#DDLModel").empty();
            $("#ddlBudget").empty();
            $("#ddlBudget").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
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
                    $.each(_data, function (_data, value) {
                        $("#ddlReq").append('<option value=' + value.REQUEST_WC + '>' + value.REQUEST_WC + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

        }
        function setUse() {

            $("#ddlUse").empty();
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
                    $.each(_data, function (_data, value) {
                        $("#ddlPay").append('<option value=' + value.PAY_ID + '>' + value.PAY_ID + '</option>');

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


        function notHistory() {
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

                    if (_data.length > 0) {
                        if (_data[0]["IMAGE"] != null) {
                            image = "../../content/FilePicture/" + _data[0]["IMAGE"] + "";
                        }
                        else {
                            image = "../../content/FilePicture/no_image.png";
                        }
                        $("#Image1").attr("src", image)
                        $("#txtOrderID").empty();
                        $("#txtJigCode").empty();
                        $("#txtJigName").empty();
                        $("#txtRemark").empty();
                        $("#txtJigName").empty();
                        $("#txtRev").empty();
                        $("#txtOrderID").append(sessionStorage.Empno + "-" + moment().format('YYYYMMDDhhmmss'));
                        $("#txtJigCode").append(_data[0]["JIG_CODE"]);
                        $("#centerID").html("");
                        $("#centerID").append(_data[0]["CENTER_ID"]);
                        $("#txtJigName").append(_data[0]["JIG_NAME"]);
                        $("#txtRev").append(_data[0]["REV"]);
                        //  $("#txtRemark").append("Refer PR : " + _data[0]["PRNUMBER"]);
                        //  $("#txtPrice").val(_data[0]["ACTUC_PRICE"] / 1000);
                        $("#txtECN").empty();
                        $("#txtECN").append(_data[0]["ECN_CATGORY"]);
                        setModel();
                        setModelName();
                        setCurrency();
                        setSendingCheck();
                        setSupplier();
                        $("#ddlSupplier").val(_data[0]["ACTUC_SUPP_CODE"]);
                        setClassifier();
                        setPhase();
                        setRequest();
                        setUse();
                        setPay();

                        $("#modalOrder").modal(
                            {
                                backdrop: 'static',
                                keyboard: false
                            });
                    }
                    else {

                    }
                    //  $.each(_data, function (_data, value) {


                    // });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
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

        function setOrderSlip(JigCode) {

            $("#txtFixAsset").val("");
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

                    if (_data.length > 0) {
                        if (_data[0]["IMAGE"] != null) {
                            image = "../../content/FilePicture/" + _data[0]["IMAGE"] + "";
                        }
                        else {
                            image = "../../content/FilePicture/no_image.png";
                        }
                        $("#Image1").attr("src", image)
                        $("#txtOrderID").empty();
                        $("#txtJigCode").empty();
                        $("#txtJigName").empty();
                        $("#txtRemark").empty();
                        $("#txtJigName").empty();
                        $("#txtRev").empty();
                        $("#txtOrderID").append(sessionStorage.Empno + "-" + moment().format('YYYYMMDDhhmmss'));
                        $("#txtJigCode").append(_data[0]["JIG_CODE"]);
                        $("#centerID").html("");
                        $("#centerID").append(_data[0]["CENTER_ID"]);
                        $("#txtJigName").append(_data[0]["JIG_NAME"]);
                        $("#txtRev").append(_data[0]["REV"]);
                        $("#txtRemark").append("Refer PR : " + _data[0]["PRNUMBER"]);
                        $("#txtPrice").val((_data[0]["ACTUC_PRICE"] / 1000).toFixed(2));

                        $("#txtECN").empty();
                        $("#txtECN").append(_data[0]["ECN_CATGORY"]);
                        $("#txtFixAsset").val("");
                        setModel();
                        setModelName();
                        setCurrency();
                        setSendingCheck();
                        setSupplier();
                        $("#ddlSupplier").val(_data[0]["ACTUC_SUPP_CODE"]);
                        setClassifier();
                        setPhase();
                        setRequest();
                        setUse();
                        setPay();

                        listData = [];
                        $("#lbIDSelect").empty();
                        $("#modalOrder").modal(
                            {
                                backdrop: 'static',
                                keyboard: false
                            });
                    }
                    else {

                        listData = [];
                        $("#lbIDSelect").empty();
                        //toastr.error("ไม่พบข้อมูลการสั่งซื้อก่อนหน้า กรุณาตรวจสอบการ Order !!!", "ข้อความแจ้งเตือนจากระบบ", {
                        //    "closeButton": false,
                        //    "debug": false,
                        //    "newestOnTop": false,
                        //    "progressBar": true,
                        //    "positionClass": "toast-top-left",
                        //    "preventDuplicates": false,
                        //    "onclick": null,
                        //    "showDuration": "300",
                        //    "hideDuration": "1000",
                        //    "timeOut": "3000",
                        //    "extendedTimeOut": "1000",
                        //    "showEasing": "swing",
                        //    "hideEasing": "linear",
                        //    "showMethod": "fadeIn",
                        //    "hideMethod": "fadeOut"

                        //});
                        notHistory();
                    }
                    //  $.each(_data, function (_data, value) {


                    // });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });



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
        function ValidFrom() {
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
            if (document.getElementById("DDLModel").value == "0") {
                document.getElementById("DDLModel").focus();
                toastr.error("Please select budget name !!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if (supType != "MOD_MODIFY") {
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
            //if (document.getElementById("ddlSupplier").value == "") {
            //    document.getElementById("ddlSupplier").focus();
            //    toastr.error("Input Supplier ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            if (listData.length == 0) {
                toastr.error("Can't  order modify because not select id for modify or in process modify.", "ข้อความแจ้งเตือนจากระบบ", {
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

            if (document.getElementById("ddlReasonOutside").value == "0") {
                document.getElementById("ddlReasonOutside").focus();
                toastr.error("กรุณาเลือก Reason outside order", "ข้อความแจ้งเตือนจากระบบ", {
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
            if (document.getElementById("DDLInspection").value == "0") {
                document.getElementById("DDLInspection").focus();
                toastr.error("กรุณาเลือก Inspection ", "ข้อความแจ้งเตือนจากระบบ", {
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
        var CountNo = 0;
        function setExchaneRate(Currency) {


            var EXCHANGE_RATE;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetExchangeRate",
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


        function Order(tempData) {
            $.ajax({
                type: "POST",
                url: "ModifyOrder.aspx/AjaxSetOrder",
                //data: "{NewOrder: " + JSON.stringify(tempData) + "}",
                data: "{NewOrder: " + JSON.stringify(tempData) + ",Modify: " + JSON.stringify(listData) + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                beforeSend: function () {
                    $("#modalReject").modal('toggle');
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    var _data = response.d;
                    //  _data = $.parseJSON(_data);

                    if (_data == "true") {

                        $("#modalOrder").modal("toggle");
                        swal.fire({
                            title: "System notification message",
                            text: "Order successfully",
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
                                window.location = "../../View/Order/ModifyOrder.aspx";
                            }
                        });

                    }
                    else {
                        $("#modalReject").modal();
                        toastr.error(_data + " หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        var table;
        var isNotModifyClicked = false;
        function test(index, id) {
            isNotModifyClicked = true; // ตั้งค่า flag เป็น true
            table = $('#tbChoose').DataTable();
            var remark = $("#" + id).val();
            if (remark == "") {
                alert("Please input remark !!!!");
                return false;
            }
            else {

                remark += " by " + sessionStorage.Welcome;
                $.ajax({
                    type: "POST",
                    url: "ModifyOrder.aspx/AjaxSetNotModify",
                    data: '{StockID: "' + id + '",Remark: "' + remark + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    async: false,
                    success: function (response) {
                        _data = response.d;

                        // ระงับการทำงานของ selectCallback ชั่วคราว
                        table.off('select.dt.dtCheckboxes');

                        table.rows().nodes().each(function (node, index) {
                            const rowData = table.row(node).data();
                            if (rowData && rowData.STOCK_ID === id) {
                                // ไม่ต้องใช้ .deselect() อีกต่อไป
                                table.row(node).remove();
                            }
                        });

                        // วาดตารางใหม่
                        table.draw();

                        // เปิดใช้งาน selectCallback กลับมา
                        table.on('select.dt.dtCheckboxes', function (e, dt, type, indexes) {
                            // โค้ด selectCallback เดิมของคุณ

                            // ดึงข้อมูลแถวจาก indexes
                            var nodes = dt.rows(indexes).nodes();
                            var selected = $(nodes[0]).find('input[type="checkbox"]').prop('checked');

                            // ...โค้ดทั้งหมดใน selectCallback เดิมของคุณ
                        });

                        isNotModifyClicked = false; // ตั้งค่า flag กลับเป็น false




                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });





            }

        }
        var tableFinish;
        function finishProcess(index, id) {

            var tableFinish = $('#tbFinishProcess').DataTable();
            var remark = $("#" + id).val();
            if (remark == "") {
                alert("Please input remark !!!!");
                return false;
            }
            else {

                remark += " by " + sessionStorage.Welcome;
                $.ajax({
                    type: "POST",
                    url: "ModifyOrder.aspx/AjaxSetFinishProcessModify",
                    data: '{StockID: "' + id + '",Remark: "' + "Finish Process By " + sessionStorage.Welcome + "-->" + remark + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    async: false,
                    success: function (response) {
                        _data = response.d;

                        tableFinish.rows().nodes().each(function (a, b) {
                            if ($(a).children().eq(1).text() == id) {
                                tableFinish.rows(a).remove();
                            }
                        });
                        //table.rows().invalidate();
                        tableFinish.draw();
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });





            }

        }
        async function setActualPrice(type, statusRegister, fixed) {

            try {

                actualPrice = await getCurrency($("#DDLCurrency").val(), parseFloat($("#txtPrice").val()));
                // setSubledger(type, actualPrice, statusRegister, fixed);

            } catch (err) {
                console.log(err)
            }
        }
        let actualPrice = 0;
        async function getCurrency(currency, _actualPrice) {
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";

            try {
                const response = await fetch(URLAPI + 'PR/GetCurrency/' + currency);
                if (!response.ok) {
                    throw new Error(`HTTP error! status: ${response.status}`);
                }

                const dataJson = await response.json();
                const exchange = parseFloat(dataJson.exchangeRate);

                if (dataJson.currency === "THB") {
                    actualPrice = parseFloat(_actualPrice) * exchange * 1000;
                }
                else if (dataJson.currency === "USD") {
                    actualPrice = parseFloat(_actualPrice) * exchange;

                } else if (dataJson.currency === "JPY") {
                    actualPrice = parseFloat(_actualPrice) / exchange;
                }

                return actualPrice;

            } catch (error) {
                console.error("ไม่สามารถเชื่อมต่อ API ได้ : " + error);
                return null;
            }
        }
        function setSubledger(orderType, unitPrice, statusRegister, fixed) {
            if (orderType == "repair") {
                $("#txtSubledger").val("307800");
            }
            else if (orderType == "modify") {
                if (fixed == "yes") {
                    //ลงทะเบียนแล้ว
                    if (statusRegister == "yes") {
                        if (unitPrice >= 20000) {
                            $("#txtSubledger").val("001000");
                            $("#ddlPay").val("5100");
                        }
                        else {
                            $("#txtSubledger").val("307800");
                            $("#ddlPay").val("5100");
                        }
                    }
                    else {
                        if (unitPrice >= 20000) {
                            $("#txtSubledger").val("001000");
                            $("#ddlPay").val("5100");
                        }
                        else {
                            $("#txtSubledger").val("001000");
                            $("#ddlPay").val("0");
                        }
                    }
                }
                else {
                    if (unitPrice >= 20000) {
                        $("#txtSubledger").val("001000");
                        $("#ddlPay").val("5100");
                    }
                    else {
                        $("#txtSubledger").val("307800");
                        $("#ddlPay").val("0");
                    }
                }
            }
            else {
                if (unitPrice >= 20000) {
                    $("#txtSubledger").val("001000");
                    $("#ddlPay").val("5100");
                }
                else if (unitPrice >= 2000 && unitPrice <= 19999) {
                    $("#txtSubledger").val("104010");
                    $("#ddlPay").val("0");
                }
                else {
                    $("#txtSubledger").val("103000");
                    $("#ddlPay").val("0");
                }
            }
            var total = (parseFloat($("#txtQty").val()) * parseFloat($("#txtPrice").val())) + parseFloat($("#txtDesignCost").val());
            $("#txtAmount").val(total);

        }
        $(document).ready(function () {
            $("#txtSubledger").prop('disabled', true);
            $("#txtFixAsset").prop('disabled', true);
            var wc = '<%=ConfigurationManager.ConnectionStrings["CHT"].ToString() %>'
            if (sessionStorage.Depcode != wc) {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }

            supType = $('form input[type=radio]:checked').val();


            $('input:radio').change(function () {
                if ($(this).val() == "MOD_MODIFY") {
                    $("#txtListPart").val("");
                    document.getElementById('txtListPart').style.display = "none";
                    supType = $(this).val();
                    //  $("#txtSubledger").val("");
                }
                else if ($(this).val() == "MOD_REPAIR_SUP") {
                    $("#txtListPart").val("");
                    document.getElementById('txtListPart').style.display = "block";
                    $("#txtSubledger").val("307800");
                    supType = $(this).val();
                }
                else if ($(this).val() == "MOD_REPAIR_CHT") {
                    $("#txtListPart").val("");
                    document.getElementById('txtListPart').style.display = "block";
                    $("#txtSubledger").val("307800");
                    supType = $(this).val();
                }
                else if ($(this).val() == "MOD_NEW") {

                    $("#txtListPart").val("");
                    document.getElementById('txtListPart').style.display = "block";
                    supType = $(this).val();
                    //  $("#txtSubledger").val("");
                }
                else if ($(this).val() == "MOD_NEW_CHT") {

                    $("#txtListPart").val("");
                    document.getElementById('txtListPart').style.display = "block";
                    supType = $(this).val();
                    // $("#txtSubledger").val("");
                }

            });

            calandar();
            $('body').on('click', '#lbtnOrder', function () {

                if (!ValidFrom()) {
                    return false;
                }
                else {

                    if (supType == undefined) {

                        toastr.error("กรุณาเลือก Type Sub ด้วยครับ", "ข้อความแจ้งเตือนจากระบบ", {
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
                    else {
                        if ($('#terms').is(':checked')) {
                            var ECN = "0";

                            if ($("#txtECN").html() == "PDE_DESIGN_MISS") {
                                ECN = "1";
                            }

                            var tempData = {};
                            $.extend(tempData, {
                                ORDER_ID: ($("#txtOrderID").html()),
                                CENTER_ID: ($("#centerID").html()),
                                TYPE: ($("#ddlType").val()),
                                QTY: ($("#txtQty").val()),
                                CLASSIFIER: ($("#ddlClassifier").val()),
                                PRICE: ($("#txtPrice").val()),
                                SUBLEDGER: ($("#txtSubledger").val()),
                                AMOUNT: ($("#txtAmount").val()),
                                DELDATE: ($("#txtDelDate").val()),
                                SUPPLIER: ($("#ddlWC").val()),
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
                                ACTUALSUP: ($("#ddlSupplier").val()),
                                FREE: ($("#txtFree").val()),
                                REMARK: ($("#txtRemark").val()),
                                SENDINGCHECK: ($("#DDLJ3UP").val()),
                                DATEORDER: ($("#txtCatSub").val()),
                                MODIFYFIX: ($("#txtFixAsset").val()),
                                CURRENCY: ($("#DDLCurrency").val()),
                                BUDGET: ($("#ddlBudget").val()),
                                REV_ORDER: ($("#txtRev").html()),
                                UPBARCODE: (""),
                                PARTLIST_MODIFY: ($("#txtListPart").val()),
                                COMMENT: ($("#txtComment").val()),
                                TYPE_SUB: (supType),
                                TRANSPORT: ($("#DDLOrderBy").val()),
                                ECN_ORDER: (ECN),
                                MODEL_ID: $("#DDLModelName").val(),
                                REASON_ORDER_OUTSIDE: $("#ddlReasonOutside").val(),
                                INSPECTION: $("#DDLInspection").val()
                                
                            });

                            $.ajax({
                                type: "POST",
                                url: "ModifyOrder.aspx/AjaxCheckBudget",
                                data: "{NewOrder: " + JSON.stringify(tempData) + "}",
                                contentType: "application/json; charset=utf-8",
                                dataType: "json",
                                async: false,
                                beforeSend: function () {
                                    $("#modalReject").modal('toggle');
                                    $("#modalMsgLoading").modal({
                                        backdrop: 'static',
                                        keyboard: false
                                    });
                                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                                },
                                success: function (response) {
                                    var _data = response.d;
                                    //_data = $.parseJSON(_data);
                                    $("#modalMsgLoading").modal('toggle');
                                    if (_data == "OK") {
                                        Order(tempData);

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




                                        //Order(tempData);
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

                }

            });
            $('body').on('click', '#btnSearch', function () {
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
                        if (_data.length > 0) {
                            if (_data[0]["TYPE_REGISTER"] != "NewDesign") {
                                $.ajax({
                                    type: "POST",
                                    url: "ModifyOrder.aspx/AjaxGetDataRevision",
                                    data: '{JigCode: "' + $("#txtSearch").val() + '"}',
                                    contentType: "application/json; charset=utf-8",
                                    dataType: "json",
                                    async: false,
                                    success: function (response) {
                                        _data = response.d;
                                        _data = $.parseJSON(_data);

                                        if (_data.length > 0) {
                                            var _data = getDataRegisterJig();
                                            $("#jsGrid").empty();
                                            $("#jsGridHistory").empty();
                                            if (_data.length > 0) {
                                                var _History = getDataHistoryOrder();
                                                $(function () {

                                                    var picture;
                                                    $("#jsGrid").jsGrid({
                                                        width: "100%",
                                                        inserting: false,
                                                        sorting: true,
                                                        paging: true,
                                                        pageSize: 10,

                                                        pageButtonCount: 5,
                                                        pagerContainer: null,
                                                        pagerFormat: "หน้าปัจุบัน: {pageIndex} &nbsp;&nbsp; {first} {prev} {pages} {next} {last} &nbsp;&nbsp; จำนวนหน้าทั้งหมด: {pageCount}",
                                                        pagePrevText: "ก่อนหน้า",
                                                        pageNextText: "ถัดไป",
                                                        pageFirstText: "หน้าแรก",
                                                        pageLastText: "หน้าสุดท้าย",
                                                        pageNavigatorNextText: "&#8230;",
                                                        pageNavigatorPrevText: "&#8230;",
                                                        autoload: true,
                                                        controller: {
                                                            loadData: function () {
                                                                return _data;
                                                            }
                                                        },
                                                        //rowRenderer: function (item) {

                                                        //        var user = item;
                                                        //        var $div1 = $("<div style='text-align: center;width:100%''>").addClass("row");
                                                        //        var $div2 = $("<div style='text-align: center'>").append($("<img  width='291' height='180'>").attr("src", "../../content/FilePicture/no_image.png")).append($("<ul class='list-group'  style='font-size:10px;font-weight:bold'>")
                                                        //            .append("<li class='list-group-item list-group-item-light text-dark'><i class='fa fa-keyboard' style='color:#007bff;font-weight:bold;width:100%'></i>&nbsp;:&nbsp;" + user.JIG_CODE + "</li>")
                                                        //            .append("<li class='list-group-item list-group-item-light text-dark'><i class='fa fa-keyboard' style='color:#007bff;font-weight:bold;width:100%'></i>&nbsp;:&nbsp;" + user.JIG_NAME + "</li>")
                                                        //            .append("</ul>"));


                                                        //    return $("<tr>").append($("<td>").append($div1).append($div2));
                                                        //},


                                                        fields: [
                                                            {
                                                                width: 40, align: "center", title: "No", width: "3%", itemTemplate: function (value) {
                                                                    return CountNo++;
                                                                }
                                                            },
                                                            {
                                                                title: "Image", width: "25%", itemTemplate: function (value, item) {
                                                                    var image;
                                                                    var user = item;
                                                                    if (user.IMAGE != null) {
                                                                        image = "../../content/FilePicture/" + user.IMAGE + "";
                                                                    }
                                                                    else {
                                                                        image = "../../content/FilePicture/no_image.png";
                                                                    }



                                                                    return $("<img  class='card-img-top border border-success' src='" + image + " ' alt='Card image cap'  width='100%' height='180' stlye='position:relative'>").click(function (e) {
                                                                        $("#imgBig").attr("src", image);
                                                                        $("#modalPicture").modal();
                                                                        e.stopPropagation();
                                                                    });
                                                                }




                                                            },
                                                            {
                                                                title: "Detail", width: "auto", itemTemplate: function (value, item) {
                                                                    var drawing;
                                                                    var user = item;
                                                                    if (user.DRAWING != null) {
                                                                        drawing = "../../content/FileDrawing/" + user.DRAWING + "";
                                                                    }
                                                                    else {
                                                                        drawing = null;
                                                                    }
                                                                    var result;

                                                                    var $div1 = $("<div style='width:100%''>");
                                                                    var $div2 = $("<div>")
                                                                        .append("<div><span style='font-weight:bold'>Code&nbsp;:</span>&nbsp;" + user.JIG_CODE + "</div>")
                                                                        .append("<div><span style='font-weight:bold'>Name&nbsp;:</span>&nbsp;" + user.JIG_NAME + "</div>")
                                                                        .append("<div><span style='font-weight:bold'>Rank&nbsp;:</span>&nbsp;" + user.JIGRANK + "</div>")
                                                                        .append("<div><span style='font-weight:bold'>Revision&nbsp;:</span>&nbsp;" + user.REV + "</div>")
                                                                        .append("<div><span style='font-weight:bold'>Designer&nbsp;:</span>&nbsp;" + user.DESIGNER + "</div>")
                                                                        .append("<div><span style='font-weight:bold'>Status&nbsp;:</span>&nbsp;" + user.STATUS + "</div>")
                                                                        .append("<div><span style='font-weight:bold'>WC&nbsp;:</span>&nbsp;" + user.WCCODE + "/&nbsp;&nbsp;" + user.DEPT_ABB_NAME + "</div>")
                                                                        .append("<div><a href='#' onclick = 'downloadDrawing(" + '"' + drawing + '"' + ")' style='font-weight:bold'>Drawing&nbsp;:&nbsp;<i class='fa fa-file'></i> " + user.DRAWING + "</a></div>")



                                                                    return $("<tr>").append($("<td>").append($div1).append($div2));
                                                                }




                                                            },

                                                            {
                                                                title: "", width: "auto", itemTemplate: function (value, item) {
                                                                    var focus = 4;
                                                                    var user = item;
                                                                    var $div1 = $("<div style='width:100%'>3333");
                                                                    var $div2 = $("<div style='width:100%'>-->");




                                                                    return $("<tr>").append($("<td>").append("<div class='btn btn-default btn-lg'><a href='#' onclick = 'setOrderSlip(" + '"' + item.JIG_CODE + '"' + ")' style='font-weight:bold'><i class='fa fa-shopping-cart'></i>   สั่งซื้อ/Order</a>")
                                                                    );

                                                                }




                                                            },
                                                        ]
                                                    });
                                                });
                                            }
                                            else {
                                                toastr.error("ไม่พบข้อมูล กรุณาตรวจสอบสถานะของ Jig !!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                                        else {
                                            toastr.error("กรุณาทำ ECN ก่อนครับ", "ข้อความแจ้งเตือนจากระบบ", {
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
                                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                                    }
                                });
                            }
                            else {
                                alert("กรุณาทำ ECN !!!!");
                            }
                        }
                        else {
                            alert("ไม่พบข้อมูลการลงทะเบียน");
                        }
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });






            });



            $("#DDLModel").change(function () {
                setBG($("#DDLModel").val());
            });
            $("#DDLT").change(function () {
                setSupplier1($("#DDLT").val());
            });
            $("#DDLT1").change(function () {
                setSupplier2($("#DDLT").val(), $("#DDLT1").val());
            });
            $("#DDLCurrency").change(function () {

                if (supType == "MOD_REPAIR_SUP" || supType == "MOD_REPAIR_CHT") {
                    $("#txtSubledger").val("307800");
                    $("#ddlPay").val("N560");
                }
                else {
                    $("#DDLOrderBy").attr("disabled", false);
                    if ($("#DDLCurrency").val() == "THB") {
                        $("#DDLOrderBy").attr("disabled", true);
                        $("#txtCountry").val("THAI");
                        if (parseFloat($("#txtPrice").val()) >= 20) {
                            $("#txtSubledger").val("001000");
                            $("#ddlPay").val("5100");

                        }
                        //else if (parseFloat($("#txtPrice").val()) >= 0.001 && parseFloat($("#txtPrice").val()) <= 1.999) {
                        //    $("#txtSubledger").val("103000");
                        //    $("#ddlPay").val("0");
                        //}
                        else if (parseFloat($("#txtPrice").val()) >= 0.001 && parseFloat($("#txtPrice").val()) <= 19.999) {
                            $("#txtSubledger").val("307800");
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
                        //else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 19999) {
                        //    $("#txtSubledger").val("104010");
                        //    $("#ddlPay").val("0");
                        //}
                        else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 19999) {
                            $("#txtSubledger").val("307800");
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
                        //else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 19999) {
                        //    $("#txtSubledger").val("104010");
                        //    $("#ddlPay").val("0");
                        //}
                        else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 19999) {
                            $("#txtSubledger").val("307800");
                            $("#ddlPay").val("0");
                        }
                    }
                }
            });

            $('body').on('click', '#btnChoose__', function () {

                //ต้องมีหลาย สกุลเงินด้วย
                if ($("#txtPrice").val() == "") {
                    $("#txtPrice").focus();
                    alert("Please input price.");
                    return false;
                }
                if ($("#DDLCurrency").val() == "0") {
                    alert("Please select currency.");
                    $("#DDLCurrency").focus();
                    return false;
                }
                selectedDept = [];
                $.ajax({
                    type: "POST",
                    url: "InhouseOrder.aspx/AjaxGetID",
                    data: '{column: "' + "JIG_CODE" + '",jigcode: "' + $("#txtJigCode").html() + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    async: false,
                    success: function (response) {
                        _data = response.d;
                        _data = $.parseJSON(_data);
                        for (i = 0; i < _data.length; i++) {
                            var tempData = {};

                            $.extend(tempData, {
                                STOCK_ID: (_data[i]["STOCK_ID"]),
                                ORDER_ID: ($("#txtOrderID").html()),

                            });
                            data1.push(tempData);
                        }

                        table = $('#tbChoose').DataTable({
                            responsive: true,
                            orderable: false,
                            destroy: true,
                            autoWidth: false,
                            deferRender: true,
                            pageLength: -1,
                            dom:
                                "<'row'<'col-sm-4'<'toolbar'>><'col-sm-2'><'col-sm-2'><'col-sm-4'f>>" +
                                "<'row'<'col-sm-12'tr>>" +
                                "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                            // "dom": '<"toolbar">rtip',
                            data: _data,
                            'columnDefs': [
                                {
                                    'targets': 0,
                                    'checkboxes': {
                                        'selectRow': true,
                                        'selectAll': false,
                                        select: { // <--- ตรวจสอบให้แน่ใจว่ามีส่วนนี้
                                            class: 'os', // หรือ 'multi', 'single', 'api'
                                            selector: 'td:first-child' // หาก Checkbox อยู่ใน td แรก หรือ selector อื่นๆ ที่ถูกต้อง
                                        },
                                        'selectCallback': function (nodes, selected) {


                                            console.log("start")
                                            table = $('#tbChoose').DataTable();

                                            var rows_selected = table.column(0).checkboxes.selected();
                                            const isCheckboxClick = $(nodes[0]).find('input[type="checkbox"]').is(':focus');


                                            if (isNotModifyClicked) {
                                                console.log("Not Modify button was clicked, selectCallback is skipped.");
                                                return;
                                            }
                                            var price = parseFloat($("#txtPrice").val()) || 0; // แปลงค่าเป็นตัวเลขหากไม่ใช่ตัวเลขจะเป็น 0
                                            if ($("#hdnStatusRegister").val() == "yes") {
                                                if (price < 20) {
                                                    return;
                                                }
                                            }
                                            if ($("#hdnStatusRegister").val() == "not") {
                                                return;
                                            }

                                            const currentRowData = table.row($(nodes[0]).closest('tr')).data(); // ดึงข้อมูลแถวจาก DataTables instance
                                            var currentDept = currentRowData.DEP_INSTOCK;
                                            if (currentRowData.DEP_INSTOCK == "" || currentRowData.DEP_INSTOCK == null) {
                                                currentDept = currentRowData.USE
                                            }
                                            const currentStockId = currentRowData.STOCK_ID === null ? "" : currentRowData.STOCK_ID;
                                            const currentFixed = currentRowData.FIXASSET_OFFICIAL === null ? "" : currentRowData.FIXASSET_OFFICIAL;;
                                            const currentTemp = currentRowData.FIXASSET_TEMP === null ? "" : currentRowData.FIXASSET_TEMP;;
                                            const currentPR = currentRowData.PRNUMBER === null ? "" : currentRowData.PRNUMBER;;
                                            const currentActualPrice = currentRowData.ACTUC_PRICE === null ? 0 : currentRowData.ACTUC_PRICE;;
                                            const currentStatus = currentRowData.STATUS_STOCK === null ? "" : currentRowData.STATUS_STOCK;

                                            if (selected == true) {
                                                if (selectedDept.length === 0) {
                                                    if (currentFixed.length > 4 != "") {
                                                        setActualPrice("modify", "yes", "yes").then(() => {
                                                            if (actualPrice >= 20000) {
                                                                selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentFixed, type: "Fixed" });
                                                            }
                                                            else {
                                                                selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "Fixed" });
                                                            }
                                                        });
                                                    }
                                                    else if (currentTemp.length > 4 != "") {
                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp" });
                                                        setActualPrice("modify", "no", "yes");
                                                    }
                                                    else if (currentPR.length > 4 != "") {

                                                        if (currentStatus != "InLine") {
                                                            selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR" });
                                                        }
                                                        else {
                                                            selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR" });
                                                        }


                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR" });
                                                        var statusFix = "";
                                                        if (currentActualPrice >= 20000) {
                                                            statusFix = "yes";
                                                        }
                                                        else {
                                                            if (currentStatus != "InLine") {
                                                                statusFix = "yes";
                                                            }
                                                            else {
                                                                statusFix = "no";
                                                            }

                                                        }
                                                        setActualPrice("modify", "no", statusFix);
                                                    }
                                                }
                                                else {
                                                    var firstSelectedDept = selectedDept[0].dept;
                                                    var firstImprove = selectedDept[0].improve;
                                                    var firstType = selectedDept[0].type;
                                                    if (currentDept !== firstSelectedDept) {
                                                        alert("Please select the same department.!");
                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                        return false;
                                                    }
                                                    else {
                                                        if (firstType == "Fixed") {
                                                            if (currentFixed.length > 4) {
                                                                setActualPrice("modify", "yes", "yes").then(() => {
                                                                    if (actualPrice >= 20000) {
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentFixed, type: "Fixed" });

                                                                    }
                                                                    else {
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "Fixed" });
                                                                    }
                                                                });
                                                            }
                                                            else {
                                                                setActualPrice("modify", "yes", "yes").then(() => {
                                                                    if (actualPrice >= 20000) {
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Fixed" });

                                                                    }
                                                                    else {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                });
                                                            }
                                                        }
                                                        else if (firstType == "Temp") {
                                                            if (currentFixed.length > 4) {
                                                                setActualPrice("modify", "yes", "yes").then(() => {
                                                                    if (actualPrice < 20000) {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    else {
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentFixed, type: "Fixed" });

                                                                    }
                                                                });

                                                            }
                                                            else {
                                                                if (currentTemp.length > 4 != "") {
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp" });
                                                                    setActualPrice("modify", "no", "yes");
                                                                }
                                                                else {
                                                                    setActualPrice("modify", "yes", "yes").then(() => {
                                                                        if (actualPrice >= 20000) {
                                                                            selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentFixed, type: "Fixed" });

                                                                        }
                                                                        else {
                                                                            alert("Can't be modify in the same order.");
                                                                            $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                            table.row($(nodes[0]).closest('tr')).deselect();

                                                                            return false;
                                                                        }
                                                                    });
                                                                }
                                                            }

                                                        }
                                                        else if (firstType == "PR") {
                                                            if (currentPR.length > 4 != "") {
                                                                selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR" });
                                                                var statusFix = "";
                                                                if (currentActualPrice >= 20000) {
                                                                    statusFix = "yes";
                                                                }
                                                                else {
                                                                    statusFix = "no";
                                                                }
                                                                setActualPrice("modify", "no", statusFix);
                                                            }
                                                            else {
                                                                alert("Can't be modify in the same order.");
                                                                $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                table.row($(nodes[0]).closest('tr')).deselect();

                                                                return false;
                                                            }
                                                        }
                                                    }
                                                }

                                            }
                                            else {
                                                selectedDept = selectedDept.filter(item => {
                                                    return !(item.stockId === currentStockId.toString());
                                                });
                                            }
                                        },


                                    }
                                }
                            ],
                            columns: [

                                {
                                    // "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return row.STOCK_ID;
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.STOCK_ID;
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.JIG_NAME;
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.JIG_CODE;
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        if (row.DEP_INSTOCK == "" || row.DEP_INSTOCK == null) {
                                            return row.USE;
                                        }
                                        else {
                                            return row.WC_INSTOCK;
                                        }
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.FIXASSET_OFFICIAL;
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.FIXASSET_TEMP;
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.PRNUMBER;
                                    }
                                },

                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.ACTUC_PRICE;
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.STATUS_STOCK;
                                    }
                                },

                                {

                                    "data": function (row, type, val, meta) {
                                        return '<input class="form-control" name = "text"  type="text" id="' + row.STOCK_ID + '"/>';
                                    }
                                },
                                {

                                    "data": function (row, type, val, meta) {
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='test(" + '"' + meta.row + '"' + "," + '"' + row.STOCK_ID + '"' + ");'><i class='fa fa-check'></i> Not Modify</button>";
                                    }
                                },

                            ]
                        });


                        //$('#tbChoose').on('click', 'input[type="checkbox"]', function () {
                        //    alert("dd");
                        //}); 
                        $('#modalOrder').modal('toggle');
                        $('#modalChooseID').modal({ show: true })
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });
            });

            $('body').on('click', '#btnChoose--', async function () {

                //ต้องมีหลาย สกุลเงินด้วย
                if ($("#txtPrice").val() == "") {
                    $("#txtPrice").focus();
                    alert("Please input price.");
                    return false;
                }
                if ($("#DDLCurrency").val() == "0") {
                    alert("Please select currency.");
                    $("#DDLCurrency").focus();
                    return false;
                }


                //bindDataFirstJig($("#txtJigCode").html());

                selectedDept = [];
                $.ajax({
                    type: "POST",
                    url: "InhouseOrder.aspx/AjaxGetID",
                    data: '{column: "' + "JIG_CODE" + '",jigcode: "' + $("#txtJigCode").html() + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    async: false,
                    success: function (response) {
                        _data = response.d;
                        _data = $.parseJSON(_data);
                        for (i = 0; i < _data.length; i++) {
                            var tempData = {};

                            $.extend(tempData, {
                                STOCK_ID: (_data[i]["STOCK_ID"]),
                                ORDER_ID: ($("#txtOrderID").html()),

                            });
                            data1.push(tempData);
                        }

                        table = $('#tbChoose').DataTable({
                            responsive: true,
                            orderable: false,
                            destroy: true,
                            autoWidth: false,
                            deferRender: true,
                            pageLength: -1,
                            dom:
                                "<'row'<'col-sm-4'<'toolbar'>><'col-sm-2'><'col-sm-2'><'col-sm-4'f>>" +
                                "<'row'<'col-sm-12'tr>>" +
                                "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                            // "dom": '<"toolbar">rtip',
                            data: _data,
                            'columnDefs': [
                                {
                                    'targets': 0,
                                    'checkboxes': {
                                        'selectRow': true,
                                        'selectAll': false,
                                        select: { // <--- ตรวจสอบให้แน่ใจว่ามีส่วนนี้
                                            class: 'os', // หรือ 'multi', 'single', 'api'
                                            selector: 'td:first-child' // หาก Checkbox อยู่ใน td แรก หรือ selector อื่นๆ ที่ถูกต้อง
                                        },
                                        'selectCallback': function (nodes, selected) {







                                            console.log("start")
                                            table = $('#tbChoose').DataTable();

                                            var rows_selected = table.column(0).checkboxes.selected();
                                            const isCheckboxClick = $(nodes[0]).find('input[type="checkbox"]').is(':focus');


                                            if (isNotModifyClicked) {
                                                console.log("Not Modify button was clicked, selectCallback is skipped.");
                                                return;
                                            }

                                            const currentRowData = table.row($(nodes[0]).closest('tr')).data(); // ดึงข้อมูลแถวจาก DataTables instance
                                            var currentDept = currentRowData.DEP_INSTOCK;
                                            if (currentRowData.DEP_INSTOCK == "" || currentRowData.DEP_INSTOCK == null) {
                                                currentDept = currentRowData.USE
                                            }


                                            const currentStockId = currentRowData.STOCK_ID === null ? "" : currentRowData.STOCK_ID;
                                            const currentFixed = currentRowData.FIXASSET_OFFICIAL === null ? "" : currentRowData.FIXASSET_OFFICIAL;;
                                            const currentTemp = currentRowData.FIXASSET_TEMP === null ? "" : currentRowData.FIXASSET_TEMP;;
                                            const currentPR = currentRowData.PRNUMBER === null ? "" : currentRowData.PRNUMBER;;
                                            var price = parseFloat($("#txtPrice").val()) || 0; // แปลงค่าเป็นตัวเลขหากไม่ใช่ตัวเลขจะเป็น 0


                                           //await setActualPrice("","","");
                                            if (selected == true) {
                                                if (actualPrice >= 20) {
                                                    //Equipment
                                                    if (currentFixed.length > 4 != "") {
                                                        //Current is improve Fixed
                                                    }
                                                    else if (currentTemp.length > 4 != "") {
                                                        //New is improve Temp
                                                    }
                                                    else if (currentPR.length > 4 != "") {
                                                        //New is improve PR
                                                    }
                                                }
                                                else {
                                                    if (currentFixed.length > 4 != "") {
                                                        //Current is not impprove
                                                    }
                                                    else if (currentTemp.length > 4 != "") {
                                                        //New is improve Temp
                                                    }
                                                }
                                            }
                                            else {
                                                selectedDept = selectedDept.filter(item => {

                                                    return !(item.stockId === currentStockId.toString());
                                                });
                                            }



                                           
                                           
                                            if (selected == true) {
                                                if (selectedDept.length === 0) {
                                                    if (currentFixed.length > 4 != "") {
                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentFixed, type: "Fixed" });
                                                    }
                                                    else if (currentTemp.length > 4 != "") {
                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp" });
                                                    }
                                                    else if (currentPR.length > 4 != "") {
                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR" });
                                                    }

                                                }
                                                else {
                                                    var firstSelectedDept = selectedDept[0].dept;
                                                    var firstImprove = selectedDept[0].improve;
                                                    var firstType = selectedDept[0].type;


                                                    if (currentDept !== firstSelectedDept) {
                                                        alert("Please select the same department.!");
                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                        return false;
                                                    }
                                                    else {

                                                        if (firstType == "Fixed") {
                                                            if (currentFixed.length > 4) {
                                                                selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentFixed, type: "Fixed" });
                                                            }
                                                            else {
                                                                alert("Can't be modify in the same order.");
                                                                $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                table.row($(nodes[0]).closest('tr')).deselect();

                                                                return false;
                                                            }
                                                        }
                                                        else if (firstType == "Temp") {
                                                            if (currentTemp.length > 4 != "") {
                                                                selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp" });
                                                            }
                                                            else {
                                                                alert("Can't be modify in the same order.");
                                                                $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                table.row($(nodes[0]).closest('tr')).deselect();

                                                                return false;
                                                            }
                                                        }
                                                        else if (firstType == "PR") {
                                                            if (currentPR.length > 4 != "") {
                                                                selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR" });
                                                            }
                                                            else {
                                                                alert("Can't be modify in the same order.");
                                                                $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                table.row($(nodes[0]).closest('tr')).deselect();

                                                                return false;
                                                            }
                                                        }
                                                    }
                                                }

                                            }
                                            else {
                                               
                                            }




                                        },


                                    }
                                }
                            ],


                            columns: [

                                {
                                    // "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return row.STOCK_ID;
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.STOCK_ID;
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.JIG_NAME;
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.JIG_CODE;
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        if (row.DEP_INSTOCK == "" || row.DEP_INSTOCK == null) {
                                            return row.USE;
                                        }
                                        else {
                                            return row.WC_INSTOCK;
                                        }
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.FIXASSET_OFFICIAL;
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.FIXASSET_TEMP;
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.PRNUMBER;
                                    }
                                },

                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.ACTUC_PRICE;
                                    }
                                },


                                {

                                    "data": function (row, type, val, meta) {
                                        return '<input class="form-control" name = "text"  type="text" id="' + row.STOCK_ID + '"/>';
                                    }
                                },
                                {

                                    "data": function (row, type, val, meta) {
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='test(" + '"' + meta.row + '"' + "," + '"' + row.STOCK_ID + '"' + ");'><i class='fa fa-check'></i> Not Modify</button>";
                                    }
                                },

                            ]
                        });


                        //$('#tbChoose').on('click', 'input[type="checkbox"]', function () {
                        //    alert("dd");
                        //}); 
                        $('#modalOrder').modal('toggle');
                        $('#modalChooseID').modal({ show: true })
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });
            });


            $('body').on('click', '#btnChoose', async function () {
                //            👆 ใส่คีย์เวิร์ด "async" ตรงนี้

                try {
                    //ต้องมีหลาย สกุลเงินด้วย
                    if ($("#txtPrice").val() == "") {
                        $("#txtPrice").focus();
                        alert("Please input price.");
                        return false;
                    }
                    if ($("#DDLCurrency").val() == "0") {
                        alert("Please select currency.");
                        $("#DDLCurrency").focus();
                        return false;
                    }


                    //bindDataFirstJig($("#txtJigCode").html());

                    selectedDept = [];
                    $.ajax({
                        type: "POST",
                        url: "InhouseOrder.aspx/AjaxGetID",
                        data: '{column: "' + "JIG_CODE" + '",jigcode: "' + $("#txtJigCode").html() + '"}',
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        async: false,
                        success: function (response) {
                            _data = response.d;
                            _data = $.parseJSON(_data);
                            for (i = 0; i < _data.length; i++) {
                                var tempData = {};

                                $.extend(tempData, {
                                    STOCK_ID: (_data[i]["STOCK_ID"]),
                                    ORDER_ID: ($("#txtOrderID").html()),

                                });
                                data1.push(tempData);
                            }

                            table = $('#tbChoose').DataTable({
                                responsive: true,
                                orderable: false,
                                destroy: true,
                                autoWidth: false,
                                deferRender: true,
                                pageLength: -1,
                                dom:
                                    "<'row'<'col-sm-4'<'toolbar'>><'col-sm-2'><'col-sm-2'><'col-sm-4'f>>" +
                                    "<'row'<'col-sm-12'tr>>" +
                                    "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                                // "dom": '<"toolbar">rtip',
                                data: _data,
                                'columnDefs': [
                                    {
                                        'targets': 0,
                                        'checkboxes': {
                                            'selectRow': true,
                                            'selectAll': false,
                                            select: { // <--- ตรวจสอบให้แน่ใจว่ามีส่วนนี้
                                                class: 'os', // หรือ 'multi', 'single', 'api'
                                                selector: 'td:first-child' // หาก Checkbox อยู่ใน td แรก หรือ selector อื่นๆ ที่ถูกต้อง
                                            },
                                            'selectCallback':async function (nodes, selected) {
                                                console.log("start")
                                                table = $('#tbChoose').DataTable();

                                                var rows_selected = table.column(0).checkboxes.selected();
                                                const isCheckboxClick = $(nodes[0]).find('input[type="checkbox"]').is(':focus');


                                                if (isNotModifyClicked) {
                                                    console.log("Not Modify button was clicked, selectCallback is skipped.");
                                                    return;
                                                }

                                                const currentRowData = table.row($(nodes[0]).closest('tr')).data(); // ดึงข้อมูลแถวจาก DataTables instance
                                                var currentDept = currentRowData.WC_INSTOCK;
                                                if (currentRowData.WC_INSTOCK == "" || currentRowData.WC_INSTOCK == null) {
                                                    currentDept = currentRowData.USE
                                                }


                                                const currentStockId = currentRowData.STOCK_ID === null ? "" : currentRowData.STOCK_ID;
                                                const currentFixed = currentRowData.FIXASSET_OFFICIAL === null ? "" : currentRowData.FIXASSET_OFFICIAL;;
                                                const currentTemp = currentRowData.FIXASSET_TEMP === null ? "" : currentRowData.FIXASSET_TEMP;;
                                                const currentPR = currentRowData.PRNUMBER === null ? "" : currentRowData.PRNUMBER;
                                                const currentPrice = currentRowData.ACTUC_PRICE === null ? "" : currentRowData.ACTUC_PRICE;
                                                const currentCurrency = currentRowData.CURRENCY_ACTUAL === null ? "" : currentRowData.CURRENCY_ACTUAL;
                                                const currentStatus = currentRowData.STATUS_STOCK === null ? "" : currentRowData.STATUS_STOCK;
                                                var budget = "";


                                                if (currentFixed.length < 4 && currentTemp.length < 4) {
                                                    budget = "Expense"
                                                }
                                                else {
                                                    budget = "Equipment";
                                                }

                                                await setActualPrice('','',true);
                                                if (selected == true) {
                                                    if (selectedDept.length === 0) {
                                                        if (actualPrice >= 20000) {
                                                            //Equipment
                                                            if (budget == "Equipment") {
                                                                if (currentFixed.length > 4 != "") {
                                                                    //Current is improve Fixed
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentFixed, type: "Fixed",subledger : "001000" ,modifySheet : "y"});
                                                                }
                                                                else if (currentTemp.length > 4 != "") {
                                                                    //New is improve Temp
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n" });
                                                                }
                                                                else if (currentPR.length > 4 != "") {
                                                                    //New is improve PR
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                            else {//Expense
                                                                if (currentStatus == "InLine") {
                                                                    //Current not improve
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n" });
                                                                }
                                                                else {
                                                                    //New is improve PR
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                        }
                                                        else {
                                                            if (budget == "Equipment") {
                                                                if (currentFixed.length > 4 != "") {
                                                                    //Current is not impprove
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "Fixed", subledger: "307800", modifySheet: "y" });
                                                                }
                                                                else if (currentTemp.length > 4 != "") {
                                                                    //New is improve Temp
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n" });
                                                                }
                                                                else if (currentPR.length > 4 != "") {
                                                                    //New is improve PR
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                            else {//Expense
                                                                if (currentStatus == "InLine") {
                                                                    //Current not improve
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n" });
                                                                }
                                                                else {
                                                                    //New is improve PR
                                                                    if (actualPrice > 0 && actualPrice < 2000) {
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "103000", modifySheet: "n" });
                                                                    }
                                                                    else {
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "104010", modifySheet: "n" });
                                                                    }
                                                                   
                                                                }
                                                            }
                                                        }
                                                    }
                                                    else {// second list
                                                        var firstSelectedDept = selectedDept[0].dept;
                                                        var firstImprove = selectedDept[0].improve;
                                                        var firstType = selectedDept[0].type;
                                                        var firstSubledger = selectedDept[0].subledger;
                                                        if (currentDept !== firstSelectedDept) {
                                                            alert("Please select the same department.!");
                                                            $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                            table.row($(nodes[0]).closest('tr')).deselect();
                                                            return false;
                                                        }
                                                        if (actualPrice >= 20000) {
                                                            //Equipment
                                                            if (budget == "Equipment") {
                                                                if (firstSubledger != "001000") {
                                                                    alert("Can't be modify in the same order.");
                                                                    $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                    table.row($(nodes[0]).closest('tr')).deselect();
                                                                    return false;
                                                                }

                                                                if (currentFixed.length > 4 != "") {
                                                                    //Current is improve Fixed
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentFixed, type: "Fixed", subledger: "001000", modifySheet: "y" });
                                                                }
                                                                else if (currentTemp.length > 4 != "") {
                                                                    //New is improve Temp
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n" });
                                                                }
                                                                else if (currentPR.length > 4 != "") {
                                                                    //New is improve PR
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                            else {//Expense
                                                                if (currentStatus == "InLine") {
                                                                    //Current not improve
                                                                    if (firstSubledger != "307800") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n" });
                                                                }
                                                                else {
                                                                    //New is improve PR
                                                                    if (firstSubledger != "001000") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                        }
                                                        else {
                                                            if (budget == "Equipment") {
                                                                if (currentFixed.length > 4 != "") {
                                                                    //Current is not impprove
                                                                    if (firstSubledger != "307800") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "Fixed", subledger: "307800", modifySheet: "y" });
                                                                }
                                                                else if (currentTemp.length > 4 != "") {
                                                                    //New is improve Temp
                                                                    if (firstSubledger != "001000") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n" });
                                                                }
                                                                else if (currentPR.length > 4 != "") {
                                                                    //New is improve PR
                                                                    if (firstSubledger != "001000") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                            else {//Expense
                                                                if (currentStatus == "InLine") {
                                                                    //Current not improve
                                                                    if (firstSubledger != "307800") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n" });
                                                                }
                                                                else {
                                                                    //New is improve PR
                                                                    if (actualPrice > 0 && actualPrice < 2000) {
                                                                        if (firstSubledger != "103000") {
                                                                            alert("Can't be modify in the same order.");
                                                                            $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                            table.row($(nodes[0]).closest('tr')).deselect();
                                                                            return false;
                                                                        }
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "103000", modifySheet: "n" });
                                                                    }
                                                                    else {

                                                                        if (firstSubledger != "104010") {
                                                                            alert("Can't be modify in the same order.");
                                                                            $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                            table.row($(nodes[0]).closest('tr')).deselect();
                                                                            return false;
                                                                        }
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "104010", modifySheet: "n" });
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                                else {
                                                    selectedDept = selectedDept.filter(item => {
                                                        return !(item.stockId === currentStockId.toString());
                                                    });
                                                }





                                            },


                                        }
                                    }
                                ],


                                columns: [

                                    {
                                        // "targets": 0,
                                        "data": function (row, type, val, meta) {
                                            return row.STOCK_ID;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.STOCK_ID;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.JIG_NAME;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.JIG_CODE;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            if (row.WC_INSTOCK == "" || row.WC_INSTOCK == null) {
                                                return row.USE;
                                            }
                                            else {
                                                return row.WC_INSTOCK;
                                            }
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.FIXASSET_OFFICIAL;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.FIXASSET_TEMP;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.PRNUMBER;
                                        }
                                    },

                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
 

                                            return row.ACTUC_PRICE;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {


                                            return row.CURRENCY_ACTUAL;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {


                                            return row.STATUS_STOCK;
                                        }
                                    },
                                    
                                    {

                                        "data": function (row, type, val, meta) {
                                            return '<input class="form-control" name = "text"  type="text" id="' + row.STOCK_ID + '"/>';
                                        }
                                    },
                                    {

                                        "data": function (row, type, val, meta) {
                                            return "<button type='button' class='btn btn-primary btn-xs'  onclick='test(" + '"' + meta.row + '"' + "," + '"' + row.STOCK_ID + '"' + ");'><i class='fa fa-check'></i> Not Modify</button>";
                                        }
                                    },

                                ]
                            });


                            //$('#tbChoose').on('click', 'input[type="checkbox"]', function () {
                            //    alert("dd");
                            //}); 
                            $('#modalOrder').modal('toggle');
                            $('#modalChooseID').modal({ show: true })
                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {

                        }
                    });
                    // โค้ดที่ต้องทำงานต่อ

                } catch (error) {
                    console.error("เกิดข้อผิดพลาดในการทำงานของปุ่มเลือก:", error);
                }
            });
            var data1 = [];
            var table;
            $('body').on('click', '#btnSelectID', function () {

                var check = true;
                var ic = 0
                $('input[type="checkbox"]').each(function () {

                    if (ic > 1) {
                        if (!this.checked) {

                            check = false;
                        }
                    }
                    ic++;
                });


                if (!check) {
                    alert("Please select all id if not modify all then input remark !!!");
                    return false;
                }

                // var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
                table = $('#tbChoose').DataTable();

                var rows_selected = table.column(0).checkboxes.selected();
                listData = [];
                // Iterate over all selected checkboxes
                $.each(rows_selected, function (index, rowId) {
                    var tempData = {};

                    $.extend(tempData, {
                        STOCK_ID: (rowId),
                        ORDER_ID: ($("#txtOrderID").html()),

                    });
                    listData.push(tempData)
                });

                var improvFixed = "";
                let listImprove = [];
                $.each(selectedDept, function (data, value) {
                    if (value.improve != null)
                    listImprove.push(value.improve);
                });


                const uniqueArray = listImprove.filter((value, index, self) => {
                    // .indexOf(value) จะค้นหา index แรกที่พบค่านั้น
                    // ถ้า index ปัจจุบัน (index) เท่ากับ index แรกที่พบ 
                    // แสดงว่าเป็นรายการที่ไม่ซ้ำ (เก็บไว้)
                    return self.indexOf(value) === index;
                });



                if (uniqueArray.length > 0) {
                    $("#txtFixAsset").val(uniqueArray.join(','));
                }

                if (listData.length > 0) {
                    $("#txtQty").val(listData.length);
                }
                else {
                    alert("Please select id for modify.");
                }


                $("#lbIDSelect").empty();
                for (i = 0; i < listData.length; i++) {
                    $("#lbIDSelect").append(listData[i]["STOCK_ID"] + "</br>");
                }

                $("#txtSubledger").val(selectedDept[0].subledger)
                $("#modalChooseID").modal('toggle');

                var price = parseFloat($("#txtPrice").val());
                var qty = parseFloat($("#txtQty").val());
                var amount = price * qty;

                $("#txtAmount").val(amount);
                $('#modalOrder').modal();

            });

            $('body').on('click', '#tabNormal', function () {
                try {
                    //ต้องมีหลาย สกุลเงินด้วย
                    if ($("#txtPrice").val() == "") {
                        $("#txtPrice").focus();
                        alert("Please input price.");
                        return false;
                    }
                    if ($("#DDLCurrency").val() == "0") {
                        alert("Please select currency.");
                        $("#DDLCurrency").focus();
                        return false;
                    }
                    selectedDept = [];
                    $.ajax({
                        type: "POST",
                        url: "InhouseOrder.aspx/AjaxGetID",
                        data: '{column: "' + "JIG_CODE" + '",jigcode: "' + $("#txtJigCode").html() + '"}',
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        async: false,
                        success: function (response) {
                            _data = response.d;
                            _data = $.parseJSON(_data);
                            for (i = 0; i < _data.length; i++) {
                                var tempData = {};

                                $.extend(tempData, {
                                    STOCK_ID: (_data[i]["STOCK_ID"]),
                                    ORDER_ID: ($("#txtOrderID").html()),

                                });
                                data1.push(tempData);
                            }
                            table = $('#tbChoose').DataTable({
                                responsive: true,
                                orderable: false,
                                destroy: true,
                                autoWidth: false,
                                deferRender: true,
                                pageLength: -1,
                                dom:
                                    "<'row'<'col-sm-4'<'toolbar'>><'col-sm-2'><'col-sm-2'><'col-sm-4'f>>" +
                                    "<'row'<'col-sm-12'tr>>" +
                                    "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                                // "dom": '<"toolbar">rtip',
                                data: _data,
                                'columnDefs': [
                                    {
                                        'targets': 0,
                                        'checkboxes': {
                                            'selectRow': true,
                                            'selectAll': false,
                                            select: { // <--- ตรวจสอบให้แน่ใจว่ามีส่วนนี้
                                                class: 'os', // หรือ 'multi', 'single', 'api'
                                                selector: 'td:first-child' // หาก Checkbox อยู่ใน td แรก หรือ selector อื่นๆ ที่ถูกต้อง
                                            },
                                            'selectCallback': async function (nodes, selected) {
                                                console.log("start")
                                                table = $('#tbChoose').DataTable();

                                                var rows_selected = table.column(0).checkboxes.selected();
                                                const isCheckboxClick = $(nodes[0]).find('input[type="checkbox"]').is(':focus');


                                                if (isNotModifyClicked) {
                                                    console.log("Not Modify button was clicked, selectCallback is skipped.");
                                                    return;
                                                }

                                                const currentRowData = table.row($(nodes[0]).closest('tr')).data(); // ดึงข้อมูลแถวจาก DataTables instance
                                                var currentDept = currentRowData.WC_INSTOCK;
                                                if (currentRowData.WC_INSTOCK == "" || currentRowData.WC_INSTOCK == null) {
                                                    currentDept = currentRowData.USE
                                                }


                                                const currentStockId = currentRowData.STOCK_ID === null ? "" : currentRowData.STOCK_ID;
                                                const currentFixed = currentRowData.FIXASSET_OFFICIAL === null ? "" : currentRowData.FIXASSET_OFFICIAL;;
                                                const currentTemp = currentRowData.FIXASSET_TEMP === null ? "" : currentRowData.FIXASSET_TEMP;;
                                                const currentPR = currentRowData.PRNUMBER === null ? "" : currentRowData.PRNUMBER;
                                                const currentPrice = currentRowData.ACTUC_PRICE === null ? "" : currentRowData.ACTUC_PRICE;
                                                const currentCurrency = currentRowData.CURRENCY_ACTUAL === null ? "" : currentRowData.CURRENCY_ACTUAL;
                                                const currentStatus = currentRowData.STATUS_STOCK === null ? "" : currentRowData.STATUS_STOCK;
                                                var budget = "";


                                                if (currentFixed.length < 4 && currentTemp.length < 4) {
                                                    budget = "Expense"
                                                }
                                                else {
                                                    budget = "Equipment";
                                                }

                                                await setActualPrice('', '', true);
                                                if (selected == true) {
                                                    if (selectedDept.length === 0) {
                                                        if (actualPrice >= 20000) {
                                                            //Equipment
                                                            if (budget == "Equipment") {
                                                                if (currentFixed.length > 4 != "") {
                                                                    //Current is improve Fixed
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentFixed, type: "Fixed", subledger: "001000", modifySheet: "y" });
                                                                }
                                                                else if (currentTemp.length > 4 != "") {
                                                                    //New is improve Temp
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n" });
                                                                }
                                                                else if (currentPR.length > 4 != "") {
                                                                    //New is improve PR
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                            else {//Expense
                                                                if (currentStatus == "InLine") {
                                                                    //Current not improve
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n" });
                                                                }
                                                                else {
                                                                    //New is improve PR
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                        }
                                                        else {
                                                            if (budget == "Equipment") {
                                                                if (currentFixed.length > 4 != "") {
                                                                    //Current is not impprove
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "Fixed", subledger: "307800", modifySheet: "y" });
                                                                }
                                                                else if (currentTemp.length > 4 != "") {
                                                                    //New is improve Temp
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n" });
                                                                }
                                                                else if (currentPR.length > 4 != "") {
                                                                    //New is improve PR
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                            else {//Expense
                                                                if (currentStatus == "InLine") {
                                                                    //Current not improve
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n" });
                                                                }
                                                                else {
                                                                    //New is improve PR
                                                                    if (actualPrice > 0 && actualPrice < 2000) {
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "103000", modifySheet: "n" });
                                                                    }
                                                                    else {
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "104010", modifySheet: "n" });
                                                                    }

                                                                }
                                                            }
                                                        }
                                                    }
                                                    else {// second list
                                                        var firstSelectedDept = selectedDept[0].dept;
                                                        var firstImprove = selectedDept[0].improve;
                                                        var firstType = selectedDept[0].type;
                                                        var firstSubledger = selectedDept[0].subledger;
                                                        if (currentDept !== firstSelectedDept) {
                                                            alert("Please select the same department.!");
                                                            $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                            table.row($(nodes[0]).closest('tr')).deselect();
                                                            return false;
                                                        }
                                                        if (actualPrice >= 20000) {
                                                            //Equipment
                                                            if (budget == "Equipment") {
                                                                if (firstSubledger != "001000") {
                                                                    alert("Can't be modify in the same order.");
                                                                    $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                    table.row($(nodes[0]).closest('tr')).deselect();
                                                                    return false;
                                                                }

                                                                if (currentFixed.length > 4 != "") {
                                                                    //Current is improve Fixed
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentFixed, type: "Fixed", subledger: "001000", modifySheet: "y" });
                                                                }
                                                                else if (currentTemp.length > 4 != "") {
                                                                    //New is improve Temp
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n" });
                                                                }
                                                                else if (currentPR.length > 4 != "") {
                                                                    //New is improve PR
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                            else {//Expense
                                                                if (currentStatus == "InLine") {
                                                                    //Current not improve
                                                                    if (firstSubledger != "307800") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n" });
                                                                }
                                                                else {
                                                                    //New is improve PR
                                                                    if (firstSubledger != "001000") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                        }
                                                        else {
                                                            if (budget == "Equipment") {
                                                                if (currentFixed.length > 4 != "") {
                                                                    //Current is not impprove
                                                                    if (firstSubledger != "307800") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "Fixed", subledger: "307800", modifySheet: "y" });
                                                                }
                                                                else if (currentTemp.length > 4 != "") {
                                                                    //New is improve Temp
                                                                    if (firstSubledger != "001000") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n" });
                                                                }
                                                                else if (currentPR.length > 4 != "") {
                                                                    //New is improve PR
                                                                    if (firstSubledger != "001000") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                            else {//Expense
                                                                if (currentStatus == "InLine") {
                                                                    //Current not improve
                                                                    if (firstSubledger != "307800") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n" });
                                                                }
                                                                else {
                                                                    //New is improve PR
                                                                    if (actualPrice > 0 && actualPrice < 2000) {
                                                                        if (firstSubledger != "103000") {
                                                                            alert("Can't be modify in the same order.");
                                                                            $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                            table.row($(nodes[0]).closest('tr')).deselect();
                                                                            return false;
                                                                        }
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "103000", modifySheet: "n" });
                                                                    }
                                                                    else {

                                                                        if (firstSubledger != "104010") {
                                                                            alert("Can't be modify in the same order.");
                                                                            $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                            table.row($(nodes[0]).closest('tr')).deselect();
                                                                            return false;
                                                                        }
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "104010", modifySheet: "n" });
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                                else {
                                                    selectedDept = selectedDept.filter(item => {
                                                        return !(item.stockId === currentStockId.toString());
                                                    });
                                                }

                                            },


                                        }
                                    }
                                ],


                                columns: [

                                    {
                                        // "targets": 0,
                                        "data": function (row, type, val, meta) {
                                            return row.STOCK_ID;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.STOCK_ID;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.JIG_NAME;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.JIG_CODE;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            if (row.WC_INSTOCK == "" || row.WC_INSTOCK == null) {
                                                return row.USE;
                                            }
                                            else {
                                                return row.WC_INSTOCK;
                                            }
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.FIXASSET_OFFICIAL;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.FIXASSET_TEMP;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.PRNUMBER;
                                        }
                                    },

                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {


                                            return row.ACTUC_PRICE;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {


                                            return row.CURRENCY_ACTUAL;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {


                                            return row.STATUS_STOCK;
                                        }
                                    },

                                    {

                                        "data": function (row, type, val, meta) {
                                            return '<input class="form-control" name = "text"  type="text" id="' + row.STOCK_ID + '"/>';
                                        }
                                    },
                                    {

                                        "data": function (row, type, val, meta) {
                                            return "<button type='button' class='btn btn-primary btn-xs'  onclick='test(" + '"' + meta.row + '"' + "," + '"' + row.STOCK_ID + '"' + ");'><i class='fa fa-check'></i> Not Modify</button>";
                                        }
                                    },

                                ]
                            });


                            //$('#tbChoose').on('click', 'input[type="checkbox"]', function () {
                            //    alert("dd");
                            //}); 
                           // $('#modalOrder').modal('toggle');
                           // $('#modalChooseID').modal({ show: true })
                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {

                        }
                    });
                    // โค้ดที่ต้องทำงานต่อ

                } catch (error) {
                    console.error("เกิดข้อผิดพลาดในการทำงานของปุ่มเลือก:", error);
                }
            });

            $('body').on('click', '#tabFinishProcess', function () {
                // countData();
                $.ajax({
                    type: "POST",
                    url: "ModifyOrder.aspx/AjaxGetIDFinishProcess",
                    data: '{column: "' + "JIG_CODE" + '",jigcode: "' + $("#txtJigCode").html() + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    async: false,
                    success: function (response) {
                        _data = response.d;
                        _data = $.parseJSON(_data);
                        for (i = 0; i < _data.length; i++) {
                            var tempData = {};

                            $.extend(tempData, {
                                STOCK_ID: (_data[i]["STOCK_ID"]),
                                ORDER_ID: ($("#txtOrderID").html()),

                            });
                            data1.push(tempData);
                        }

                        table = $('#tbFinishProcess').DataTable({
                            responsive: true,
                            orderable: false,
                            destroy: true,
                            autoWidth: false,
                            deferRender: true,
                            pageLength: -1,
                            dom:
                                "<'row'<'col-sm-4'<'toolbar'>><'col-sm-2'><'col-sm-2'><'col-sm-4'f>>" +
                                "<'row'<'col-sm-12'tr>>" +
                                "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                            // "dom": '<"toolbar">rtip',
                            //'columnDefs': [
                            //    {
                            //        'targets': 0,
                            //        'checkboxes': {

                            //            'selectRow': true,
                            //            'selectCallback': function (nodes, selected) {
                            //                table = $('#tbChoose').DataTable();
                            //                var rows_selected = table.column(0).checkboxes.selected();

                            //                if (selected == true) {
                            //                    $.each(rows_selected, function (index, rowId) {
                            //                        $("#" + rowId).val("");
                            //                        $("#" + rowId).prop('disabled', true);
                            //                    });
                            //                }
                            //                else {
                            //                    $('input[name="text"]').prop('disabled', false);
                            //                    $.each(rows_selected, function (index, rowId) {
                            //                        $("#" + rowId).val("");
                            //                        $("#" + rowId).prop('disabled', true);
                            //                    });
                            //                }
                            //            },
                            //            'selectAllCallback': function (nodes, selected, indeterminate) {

                            //            }

                            //        }
                            //    }
                            //],
                            //order: [[1, 'asc']],
                            //'select': {
                            //    'style': 'multi'
                            //},
                            "pageLength": 10,
                            data: _data,

                            columns: [
                                //{
                                //    "data": "id",
                                //    render: function (data, type, row, meta) {
                                //        return meta.row + meta.settings._iDisplayStart + 1;
                                //    }
                                //},

                                {
                                    "data": "id",
                                    render: function (data, type, row, meta) {
                                        return meta.row + meta.settings._iDisplayStart + 1;
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.STOCK_ID;
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.JIG_NAME;
                                    }
                                }, {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.JIG_CODE;
                                    }
                                }, {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        if (row.DEP_INSTOCK == "" || row.DEP_INSTOCK == null) {
                                            return row.USE;
                                        }
                                        else {
                                            return row.WC_INSTOCK;
                                        }
                                    }
                                }, {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.FIXASSET_OFFICIAL;
                                    }
                                }, {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.FIXASSET_TEMP;
                                    }
                                }, {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.PRNUMBER;
                                    }
                                },


                                //{ "data": "STOCK_ID" },
                                //{ "data": "" },
                                //{ "data": "" },
                                //{ "data": "" },
                                //{ "data": "" },
                                //{ "data": "" },
                                //{ "data": "" },
                                //{ "data": "" },

                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return '<input class="form-control" name = "text"  type="text" id="' + row.STOCK_ID + '"/>';
                                    }
                                },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='finishProcess(" + '"' + meta.row + '"' + "," + '"' + row.STOCK_ID + '"' + ");'><i class='fa fa-check'></i> Finish Process</button>";
                                    }
                                },

                            ]

                        });


                        //$('#tbChoose').on('click', 'input[type="checkbox"]', function () {
                        //    alert("dd");
                        //}); 
                        //$('#modalOrder').modal('toggle');
                        //$('#modalChooseID').modal({ show: true })
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });

            });

            $('body').on('click', '#btnEditSubledger', function () {
                $("#modalEditSubledger").modal();
                $('#modalOrder').modal('toggle');
                //return false;
            });

            $('body').on('click', '#btnCheckJ4', function () {

                $.ajax({
                    type: "POST",
                    url: "SparePartOrder.aspx/AjaxCheckLogin",
                    data: '{Empno: "' + $("#txtUser").val() + '",Password: "' + $("#txtPass").val() + '"}',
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
                        var login = response.d;

                        if (login == "OK") {

                            $("#modalEditSubledger").modal('toggle');
                            $("#modalOrder").modal();

                            $("#txtSubledger").prop('disabled', false);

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
                            $("#txtSubledger").prop('disabled', true);
                            // $("#modalOrder").modal();
                        }
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                        alert(errorThrown + "----" + textStatus + "-----" + XMLHttpRequest);
                    }

                });
            });


        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Modify Order <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">

                <div class="input-group custom-search-form">
                    <input type="text" class="form-control" id="txtSearch" placeholder="QC5-XXXX-XXX" style="width: 300px">
                    <span class="input-group-btn">
                        <button class="btn btn-default" type="button" id="btnSearch">
                            <i class="fa fa-search"></i>Click
                        </button>
                    </span>
                </div>
            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>
    <div id="jsGrid"></div>
    <div id="modalOrder" class="modal">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <input type="hidden" id="hdnStatusRegister" />
                    <input type="hidden" id="hdnStstusFixed" />
                    <input type="hidden" id="hdnStatusModify" />
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>
                <div class="modal-body">

                    <div class="row">
                        <div class="col-md-4">
                            <div style="border: 2px solid #000000; height: 225px;">

                                <img alt="" src="#" id="Image1" style="width: 100%" height="220" data-zoom-image="images/large/image1.jpg" class="w3-border w3-round-medium" />

                            </div>
                            <br />
                            <div class="DivOrder">
                                <b style="font-size: 14px">Sending Check: </b>

                                <select id="DDLJ3UP">
                                    <option></option>
                                </select>
                            </div>
                            <div style="font-size: 30px; vertical-align: text-bottom;">
                                <a href="#" id="lbtnOrder" class="btn btn-danger" style="font-weight: bold"><span class="glyphicon glyphicon-circle-arrow-right"></span><span style="font-weight: bold;">สั่งซื้อ/Order </span></a>
                                <asp:LinkButton ID="lbtnCancel" runat="server" CssClass="btn btn-default" Font-Bold="true"><span class="glyphicon glyphicon-remove"></span><span style="font-weight: bold;">ยกเลิก </span></asp:LinkButton>
                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px">Modify Part : </b>
                                <textarea id="txtListPart" rows="6" style="width: 100%"></textarea>

                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px">Transport By : </b>
                                <select id="DDLOrderBy" style="width: 200px">
                                    <option value="0">--- กรุณาเลือก ---</option>
                                    <option value="AIR">AIR</option>
                                    <option value="OCEAN">OCEAN</option>
                                    <option value="TRUCK">TRUCK</option>
                                </select>

                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px">Subledger : </b>

                                <input id="txtSubledger" type="text" />
                                <button type="button" id="btnEditSubledger" class="btn btn-default btn-sm"><i class="fa fa-edit"></i>Edit</button>
                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px">Improve to Fixed/Temp/PR Asset : </b>
                                <textarea id="txtFixAsset" type="text" style="width: 100%"></textarea>
                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px">Note to buyer : </b>
                                <textarea id="txtRemark" rows="6" style="width: 100%"></textarea>

                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px"><span style="color: #ff0000">*</span> Reason outside order : </b>
                                <select id="ddlReasonOutside">
                                    <option value="0">กรุณาเลือก</option>
                                    <option value="CAPACITY_OVER">CAPACITY OVER</option>
                                    <option value="SUPPLIER_DESIGN">SUPPLIER DESIGN</option>
                                    <option value="OVERSEA">OVERSEA</option>
                                    <option value="KNOW_HOW">KNOW HOW</option>
                                    <option value="STANDARD_TOOL">STANDARD TOOL</option>
                                    <option value="NOT_HAVE_3D">NOT HAVE 3D</option>
                                    <option value="MACHINE_AND_TOOLING_NOT_SUPPORT">MACHINE AND TOOLING NOT SUPPORT</option>
                                    <option value="SHORT_LEAD_TIME_MAKING">SHORT LEAD TIME MAKING</option>
                                </select>
                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px">Inspection: </b>
                                <select id="DDLInspection" style="width: 150px">
                                    <option value="0">Please select</option>
                                    <option value="Y">YES</option>
                                    <option value="N">NO</option>

                                </select>
                            </div>


                        </div>
                        <div class="col-md-8">

                            <h4 style="color: #d9534f">ข้อตกลงและเงื่อนไข</h4>
                            <div class="input-group">
                                <input type="checkbox" id="terms" />
                                <label for="terms">ฉันยอมรับข้อกำหนดของระบบ และยืนยันข้อมูลการสั่งซื้อ(Order) Jig/Tool</label>
                            </div>
                            <div class="alert alert-danger" role="alert" id="success_message">Order Modify <i class="fa fa-bell-o"></i><b>กรุณากรอกข้อมูลให้ครบถ้วนก่อนนะครับ</b></div>
                            <div class="DivOrder">
                                <b>OrderID/รหัสสั่งซื้อ :</b>

                                <span id="txtOrderID"></span>

                            </div>
                            <div class="DivOrder">
                                <b>Jig Code :</b>
                                <span id="txtJigCode"></span>----------><span id="centerID"></span>

                            </div>
                            <div class="DivOrder">
                                <b>ECN:</b>
                                <span id="txtECN"></span>

                            </div>
                            <div class="DivOrder">
                                <b>Jig Name :</b>
                                <span id="txtJigName"></span>

                            </div>
                            <div class="DivOrder">
                                <b>Rev. : </b>
                                <span id="txtRev"></span>
                            </div>
                            <div class="DivOrder">

                                <b style="font-size: 14px; float: left"><span style="color: #ff0000">*</span> Model :  </b>

                                <select id="DDLModelName">
                                    <option></option>
                                </select>
                            </div>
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

                                <asp:TextBox ID="txtBg" runat="server" Visible="false"></asp:TextBox>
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
                                    <option>MODIFY</option>
                                </select><br />
                                <input type="radio" name="gender" value="MOD_MODIFY" id="Modify">
                                Modify 
                                &nbsp;&nbsp;&nbsp;   
                                <input type="radio" name="gender" value="MOD_NEW" id="NewPartModify">
                                New part modify Supplier
                                  &nbsp;&nbsp;&nbsp;
                                         <input type="radio" name="gender" value="MOD_NEW_CHT" id="NewPartModifyCHT">
                                New part modify CHT

                            </div>

                            <div class="DivOrder">
                                <b style="font-size: 14px"><span style="color: #ff0000">*</span> Classifier : </b>
                                <select id="ddlClassifier">
                                    <option value="0">กรุณาเลือก</option>
                                    <option value="SET">SET</option>
                                    <option value="PCS">PCS</option>
                                    <option value="SHT">SHT</option>
                                </select>
                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px"><span style="color: #ff0000">*</span> Price : </b>

                                <input id="txtPrice" type="text" onkeyup="SetDelay(event);" onkeypress="return isNumberKey(event)" />

                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px"><span style="color: #ff0000">*</span> Currency : </b>
                                <select id="DDLCurrency">
                                </select>


                                <span class="glyphicon glyphicon-hand-left w3-animate-fading" style="color: #ff0000"></span><span style="color: #ff0000" class="w3-animate-fading">กรุณาเลือกสกุลเงิน สำหรับการสั่งซื้อ</span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Choose ID for modify : </b>
                                <button type="button" id="btnChoose" class="btn btn-primary btn-sm"><i class="fa fa-search"></i>Select</button>
                                <br />
                                <span style="font-size: 10px; height: 200px" id="lbIDSelect"></span>

                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px"><span style="color: #ff0000">*</span> Qty : </b>
                                <input id="txtQty" onkeypress="return isNumberKey(event)" onkeyup="SetDelay(event);" maxlength="4" type="text" />&nbsp; <span style="color: #ff0000">ป้อนจำนวนที่ต้องการ Modify(Set)</span>
                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px"><span style="color: #ff0000">*</span> Amount : </b>
                                <input id="txtAmount" type="text" readonly="readonly" />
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
                            <div class="DivOrder" style="display: none">
                                <b style="font-size: 14px">Vendor Actual : </b>
                                <select id="ddlSupplier" style="width: 60%">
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
                        </div>
                        <div class="col-md-12">
                            <textarea class="form-control" rows="5" id="txtComment" placeholder="Comment English Only for japan member"></textarea>
                        </div>
                    </div>

                    <!-- Success message -->
                    <table style="width: 100%">
                        <tr>
                            <td style="width: 30%;">
                                <div style="text-align: center; vertical-align: text-top">
                                </div>

                                <div class="DivOrder">
                                </div>
                            </td>
                            <td>

                                <div style="margin-left: 40px">
                                </div>
                            </td>
                        </tr>
                        <tr>

                            <td colspan="2">
                                <br />

                            </td>
                        </tr>
                    </table>
                    <div class="modal-footer">
                    </div>
                </div>
            </div>
        </div>

    </div>
    <div id="modalDetailOrder" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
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

                                        <img alt="" src="#" id="imgDetail" style="width: 100%" height="220" data-zoom-image="images/large/image1.jpg" class="w3-border w3-round-medium" />

                                    </div>
                                </div>


                                <div class="DivOrder">
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Subledger : </b>

                                        <span id="detailSubledger"></span>
                                    </div>

                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Country : </b>
                                        <span id="detailCountry"></span>
                                    </div>

                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Free : </b>
                                        <span id="detailFree"></span>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Modify Fixasset : </b>
                                        <span id="detailFixAsset"></span>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Remark : </b>
                                        <span id="detailRemark"></span>
                                    </div>
                                </div>
                                <br />


                            </td>
                            <td>
                                <div style="margin-left: 40px">

                                    <br />
                                    <div class="DivOrder">
                                        <b>OrderID/รหัสสั่งซื้อ :</b>

                                        <span id="detailOrderID"></span>

                                    </div>
                                    <div class="DivOrder">
                                        <b>Jig Code :</b>

                                        <span id="detailJigCode"></span>
                                    </div>
                                    <div class="DivOrder">
                                        <b>Jig Name :</b>
                                        <span id="detailJigName"></span>

                                    </div>
                                    <div class="DivOrder">
                                        <b>Rev. : </b>
                                        <span id="detailRev"></span>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Model : </b>
                                        <span id="detailModel"></span>

                                    </div>

                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Budget : </b>
                                        <span id="detailBudget"></span>
                                    </div>

                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Phase : </b>
                                        <span id="detailPHASE"></span>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Type : </b>

                                        <span id="detailType"></span>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Qty : </b>
                                        <span id="detailQty"></span>
                                    </div>

                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Classifier : </b>
                                        <span id="detailClassifier"></span>
                                    </div>

                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span>Estimate Price : </b>
                                        <span id="detailPrice"></span>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Currency : </b>

                                        <span id="detailCurrency"></span>

                                    </div>

                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Amount : </b>
                                        <span id="detailAmount"></span>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Delivery Date : </b>
                                        <span id="detailDelDate"></span>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Debug Date : </b>
                                        <span id="detailDebugDate"></span>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Sending Date : </b>
                                        <span id="detailSendingDate"></span>
                                    </div>

                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Supplier Target  1: </b>

                                        <span id="detailT"></span>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Supplier Target  2: </b>
                                        <span id="detailT1"></span>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Supplier Target  3: </b>
                                        <span id="detailT2"></span>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Vendor Actual : </b>

                                        <span id="detailSupplier"></span>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Request : </b>
                                        <span id="detailReq"></span>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Use : </b>

                                        <span id="detailUse"></span>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Pay : </b>

                                        <span id="detailPay"></span>
                                    </div>


                                </div>


                            </td>
                        </tr>
                        <tr>

                            <td colspan="2">
                                <br />
                                <textarea class="form-control" rows="5" id="txtReadComment" placeholder="Comment English Only for japan member"></textarea>
                            </td>
                        </tr>
                    </table>

                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>
    <div id="modalChooseID" class="modal" data-backdrop="static">
        <div class="modal-dialog modal-lg" style="width: 85%">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>

                <div class="modal-body">
                    <div class="row">
                        <ul class="nav nav-tabs" role="tablist">
                            <li id="tabNormal" role="presentation" class="active"><a href="#normal" aria-controls="home" id="menuNormal" role="tab" data-toggle="tab">Modify</a></li>
                            <li id="tabFinishProcess" role="presentation"><a href="#finishProcess" aria-controls="profile" role="tab" id="menuFinishProcess" data-toggle="tab">Finish Process </a></li>
                        </ul>
                        <div class="tab-content">
                            <div role="tabpanel" class="tab-pane active" style="margin: 10px 10px 10px 10px" id="normal">
                                <div class="row" style="display: none">
                                    <br />
                                    <div class="col-md-12 mt-30">
                                        <label style="font-size: 14px">Detail of main Jig/Tool </label>
                                        :
                                        <label id="lbStatus"></label>
                                    </div>


                                    <div class="col-md-12">


                                        <table id="tbMainJig" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
                                            <thead>
                                                <tr>
                                                    <th style="width: 10%">ID</th>
                                                    <th style="width: 15%">JigName</th>
                                                    <th style="width: 10%">JigCode</th>
                                                    <th>Use</th>
                                                    <th>Fixed</th>
                                                    <th>Temp</th>
                                                    <th>PR</th>
                                                    <th>Actual Price</th>
                                                    <th>Currency</th>
                                                </tr>
                                            </thead>
                                        </table>
                                    </div>
                                </div>
                                <br />
                                <table id="tbChoose" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
                                    <thead>
                                        <tr>
                                            <th colspan="5"></th>
                                            <th colspan="2">Fixed asset</th>
                                            <th colspan="3">PR Number</th>
                                            <th colspan="3"></th>
                                        </tr>
                                        <tr>
                                            <th style="width: 3%">#</th>
                                            <th style="width: 10%">ID</th>
                                            <th style="width: 15%">JigName</th>
                                            <th style="width: 10%">JigCode</th>
                                            <th>Use</th>
                                            <th>Fixed</th>
                                            <th>Temp</th>
                                            <th>PR</th>
                                            <th style="width: 5%">Actual Price</th>
                                            <th style="width: 5%">Actual Currency</th>
                                            <th style="width: 5%">Status</th>
                                            <th style="width: 15%"></th>
                                            <th style="width: 7%"></th>
                                        </tr>
                                        <%--  <tr id="tbl_header1">
           <th>#</th>
           <th>ID</th>
           <th>JigName</th>
           <th>JigCode</th>
           <th>Dept</th>
           <th>Fixed</th>
           <th>Temp</th>
            <th>PR</th>
           <th></th>
           <th></th>

       </tr>--%>
                                    </thead>
                                </table>
                            </div>
                            <div role="tabpanel" class="tab-pane" id="finishProcess">
                                <table id="tbFinishProcess" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
                                    <thead>
                                        <tr>
                                            <th colspan="5"></th>
                                            <th colspan="2">Fixed asset</th>
                                            <th colspan="1">PR Number</th>
                                            <th colspan="2"></th>
                                        </tr>
                                        <tr>
                                            <th style="width: 3%">#</th>
                                            <th style="width: 10%">ID</th>
                                            <th style="width: 15%">JigName</th>
                                            <th style="width: 10%">JigCode</th>
                                            <th>Use</th>
                                            <th>Fixed</th>
                                            <th>Temp</th>
                                            <th>PR</th>
                                            <th style="width: 20%"></th>
                                            <th style="width: 10%"></th>
                                        </tr>
                                        <%--  <tr id="tbl_header1">
           <th>#</th>
           <th>ID</th>
           <th>JigName</th>
           <th>JigCode</th>
           <th>Dept</th>
           <th>Fixed</th>
           <th>Temp</th>
            <th>PR</th>
           <th></th>
           <th></th>

       </tr>--%>
                                    </thead>
                                </table>
                            </div>
                        </div>

                        <div class="col-md-12">
                        </div>

                    </div>

                </div>
                <div class="modal-footer">
                    <button id="btnSelectID" type="button" class="btn btn-primary">Save </button>
                </div>
            </div>
        </div>
    </div>


    <div id="modalEditSubledger" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-content">
                    <br />
                    <div style="width: 80%">
                        <div class="form-group">

                            <input class="form-control" id="txtUser" placeholder="User">
                        </div>
                        <div class="form-group">

                            <input type="password" class="form-control" id="txtPass" placeholder="Password">
                        </div>

                        <a href="#" type="submit" id="btnCheckJ4" class="btn btn-default">Confirm</a>
                    </div>
                </div>
            </div>

        </div>
    </div>
</asp:Content>
