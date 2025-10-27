<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ModifyCompareOrder.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Order.ModifyCompareOrder" %>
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
        //#region function 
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
                url: "NewOrder.aspx/AjaxGetSupplier",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLT").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                  //  $("#ddlSupplier").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#DDLT").append('<option value=' + value.SUP_ID + '>' + value.SUP_NAME_SUB + '</option>');
                      //  $("#ddlSupplier").append('<option value=' + value.SUP_ID + '>' + value.SUP_NAME_SUB + '</option>');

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
                        $("#txtOrderID").append(sessionStorage.Empno + "-" + moment().format('YYYYMMDDhhmmss'));
                        $("#txtJigCode").append(value.JIG_CODE);
                        $("#centerID").html("");
                        $("#centerID").append(value.CENTER_ID);
                        $("#txtJigName").append(value.JIG_NAME);
                        $("#txtRev").append(value.REV);
                        $("#DDLT1").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                        $("#DDLT2").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                        $("#txtECN").empty();
                        $("#txtECN").append(value.ECN_CATGORY);
                        setModel();
                        setModelName();
                        setCurrency();
                        setSendingCheck();
                        setSupplier();
                        setClassifier();
                        setPhase();
                        setRequest();
                        setUse();
                        setPay();

                        listData = [];
                        $("#lbIDSelect").empty();
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

            $("#modalOrder").modal(
                {
                    backdrop: 'static',
                    keyboard: false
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
        //#endregion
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
            if (supType == "") {
                document.getElementById("CompareModifySupplier").focus();
                toastr.error("กรุณาเลือก ประเภทการ Modify ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {  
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

            if (document.getElementById("txtListPart").value == "") {
                document.getElementById("txtListPart").focus();
                toastr.error("กรุณาป้อน Part No. ด้วยครับ", "ข้อความแจ้งเตือนจากระบบ", {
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
            if (listData.length == 0) {
                toastr.error("Can't order modify because not select id for modify or in process modify.", "ข้อความแจ้งเตือนจากระบบ", {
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

        function DeleteOrder(OrderID) {

            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/DeleteOrder",
                data: '{OrderID: "' + OrderID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    if (_data == "true") {
                        toastr.success("ลบคำสั่งซื้อ เรียบร้อยแล้วครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

                        CPDReject(sessionStorage.Empno);
                    }
                    else {
                        toastr.error("ไม่สามารถลบรายการสั่งซื้อได้ กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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


        function Order(tempData) {

           
                $.ajax({
                    type: "POST",
                    url: "ModifyOrder.aspx/AjaxSetOrder",
                    // data: "{NewOrder: " + JSON.stringify(tempData) + "}",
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
                        if (_data == "true") {
                            $("#modalOrder").modal("toggle");
                            alert("Order successfully ");
                            window.location = "../../View/Order/ModifyCompareOrder.aspx";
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

        function CPDReject(OrderBy) {
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetDataCPDReject",
                data: '{OrderBy: "' + OrderBy + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#btnPCDReject").attr('value', _data.length);
                    $(function () {
                        $("#jsGridCPDReject").jsGrid({
                            width: "100%",

                            inserting: false,
                            sorting: true,
                            paging: true,
                            data: _data,
                            paging: true,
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

                            onRefreshing: function (args) {

                                CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
                            },

                            fields: [
                                 {
                                     css: "h6", width: 5, align: "center", title: "No", itemTemplate: function (value) {
                                         return CountNo++;
                                     }
                                 },
                                 { name: "JIG_NAME", type: "text", width: "30%", title: "JigName", css: "h6" },
                                 { name: "JIG_CODE", type: "text", width: "20%", title: "JigCode", css: "h6" },
                                 { name: "REV", type: "text", width: "5%", title: "Rev.", css: "h6" },
                                 { name: "QTY", type: "text", width: "5%", title: "QTy", css: "h6" },
                                 { name: "STATUS", type: "text", title: "Status", css: "h6" },
                                 {

                                     width: "7%", css: "h6", itemTemplate: function (value, item) {
                                         var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                                         var $customButton = $(" <button type='button' id='btnAttachRegister' class='btn btn-danger btn-sm ' data-toggle='modal' ><i class='fa fa-archive'></i>&nbsp;ลบ</button>")
                                             .text(item.Name)
                                             .click(function (e) {

                                                 if (confirm('Are you sure ?')) {
                                                     DeleteOrder(item.ORDER_ID);
                                                     e.stopPropagation();
                                                 } else {
                                                     // Do nothing!
                                                 }

                                             });

                                         return $result.add($customButton);
                                     }
                                 }
                            ]
                        });
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        var table;
        function test(index, id) {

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

                        table.rows().nodes().each(function (a, b) {
                            if ($(a).children().eq(1).text() == id) {
                                table.rows(a).remove();
                            }
                        });
                        //table.rows().invalidate();
                        table.draw();
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });





            }

        }
        $(document).ready(function () {

            $("#txtSubledger").prop('disabled', true);
            $('input:radio').change(function () {
                supType = $(this).val();
            });
            calandar();
            $('body').on('click', '#btnSearch_old', function () {
                $.ajax({
                    type: "POST",
                    url: "NewOrder.aspx/AjaxGetDataCPDRejectByCode",
                    data: '{JigCode: "' + $("#txtSearch").val() + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    async: false,
                    success: function (response) {
                        _data = response.d;
                        _data = $.parseJSON(_data);
                        if (_data.length == 0) {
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
                                $(function () {
                                    $("#jsGridHistory").jsGrid({
                                        width: "100%",

                                        inserting: false,
                                        sorting: true,
                                        paging: true,
                                        data: _History,
                                        paging: true,
                                        pageSize: 5,
                                        pageButtonCount: 5,
                                        pagerContainer: null,
                                        pagerFormat: "หน้าปัจุบัน: {pageIndex} &nbsp;&nbsp; {first} {prev} {pages} {next} {last} &nbsp;&nbsp; จำนวนหน้าทั้งหมด: {pageCount}",
                                        pagePrevText: "ก่อนหน้า",
                                        pageNextText: "ถัดไป",
                                        pageFirstText: "หน้าแรก",
                                        pageLastText: "หน้าสุดท้าย",
                                        pageNavigatorNextText: "&#8230;",
                                        pageNavigatorPrevText: "&#8230;",

                                        onRefreshing: function (args) {

                                            CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
                                        },

                                        fields: [
                                             {
                                                 width: 40, align: "center", title: "No", itemTemplate: function (value) {
                                                     return CountNo++;
                                                 }
                                             },


                                            { name: "ORDER_ID", type: "text", validate: "required", width: "20%", title: "OrderID" },
                                           { name: "REV", type: "text", width: "5%", title: "Rev." },
                                           { name: "QTY", type: "text", width: "5%", title: "QTy" },
                                            { name: "PRNUMBER", type: "text", title: "PR" },
                                             { name: "UPDRAWING", type: "text", title: "PO" },

                                        {
                                            type: "text", title: "OrderBy", itemTemplate: function (value, item) {

                                                return item.FIRST_NAME + "(" + item.DATEORDER + ")";
                                            }
                                        },

                                               { name: "STATUS", type: "text", title: "Status", width: "20%" },
                                              {

                                                  itemTemplate: function (value, item) {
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
                            toastr.error("กรุณาคุณ " + _data[0]["USERORDER"] + " ลบรายการ CPD Reject   ออกจากระบบก่อน !!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                                            toastr.error("กรุณา Update Revision ให้เรียบร้อยด้วยครับ", "ข้อความแจ้งเตือนจากระบบ", {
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
            $('body').on('click', '#lbtnOrder', function () {
                if (!ValidFrom()) {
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
                            S1: ($("#DDLT").val()),
                            S2: ($("#DDLT1").val()),
                            S3: ($("#DDLT2").val()),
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
                        $("#terms").removeClass();
                        $("#terms").addClass("huge animated bounce");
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

            $('body').on('click', '#btnChoose', function () {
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
                        var table = $('#tbChoose').DataTable({
                            destroy: true,
                            deferRender: true,
                            dom: "<'row'<'col-sm-6'l><'col-sm-6'f>>" + "<'row'<'col-sm-12'tr>>" + "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                            "lengthMenu": [[-1, 10, 25, 50], ["All", 10, 25, 50]],
                            //dom:
                            //    "<'row'<'col-sm-4'<'toolbar'>><'col-sm-2'><'col-sm-2'><'col-sm-4'f>>" +
                            //    "<'row'<'col-sm-12'tr>>" +
                            //    "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                            //// "dom": '<"toolbar">rtip',
                            'columnDefs': [
                                {
                                    'targets': 0,
                                    'checkboxes': {
                                        'selectRow': true,
                                        'selectCallback': function (nodes, selected) {
                                            table = $('#tbChoose').DataTable();
                                            var rows_selected = table.column(0).checkboxes.selected();

                                            if (selected == true) {
                                                $.each(rows_selected, function (index, rowId) {
                                                    $("#" + rowId).val("");
                                                    $("#" + rowId).prop('disabled', true);
                                                });
                                            }
                                            else {
                                                $('input[name="text"]').prop('disabled', false);
                                                $.each(rows_selected, function (index, rowId) {
                                                    $("#" + rowId).val("");
                                                    $("#" + rowId).prop('disabled', true);
                                                });
                                            }
                                        },
                                        'selectAllCallback': function (nodes, selected, indeterminate) {

                                        }
                                    }
                                }
                            ],
                            order: [[1, 'asc']],
                            'select': {
                                'style': 'multi'
                            },
                            "pageLength": -1,
                            data: _data,
                            columns: [
                                //{
                                //    "data": "id",
                                //    render: function (data, type, row, meta) {
                                //        return meta.row + meta.settings._iDisplayStart + 1;
                                //    }
                                //},
                                { "data": "STOCK_ID" },
                                { "data": "STOCK_ID" },
                                { "data": "JIG_NAME" },
                                { "data": "JIG_CODE" },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return '<input class="form-control" name = "text"  type="text" id="' + row.STOCK_ID + '"/>';
                                    }
                                },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='test(" + '"' + meta.row + '"' + "," + '"' + row.STOCK_ID + '"' + ");'><i class='fa fa-check'></i> Not Modify</button>";
                                    }
                                },


                            ]
                        });
                        $('#modalOrder').modal('toggle');
                        $('#modalChooseID').modal({ show: true })
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });
            });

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
                $("#modalChooseID").modal('toggle');
                $('#modalOrder').modal();
            });         
        });

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Modify Compare Order <i class="glyphicon glyphicon-send"></i>
     </div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">

                <div class="input-group custom-search-form">
                    <input type="text" class="form-control" id="txtSearch" placeholder="Search......" style="width: 300px">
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
    <div id="modalAccess" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-content" style="text-align: center">
                    <br />
                    <img alt="" src="../../images/Accress/block.png" />
                    <br />
                    <p style="font-weight: bold; color: #8b0707">
                        ท่านไม่ได้รับอนุญาติให้เข้าใช้งาน !!!!! ...
                            <button type="button" id="btngotoLogin" class="btn btn-danger" data-toggle="modal"><i class="fa fa-registered"></i>&nbsp;กลับสู่หน้า Login</button>
                    </p>

                </div>
            </div>

        </div>
    </div>
    <div id="jsGrid"></div>
    <div class="col-lg-12">
        <h3 style="color: #a80f0f" class="page-header">รายการสั่งซื้อก่อนหน้า...........................</h3>
    </div>
    <div id="modalOrder" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>
                <div class="modal-body">

                    <div class="row">
                        <div class="col-md-4">
                            <div style="border: 2px solid #000000; height: 225px;">

                                <img alt="" src="#" id="Image1" width="250" height="220" data-zoom-image="../images/spare_parts.jpg" class="w3-border w3-round-medium" />

                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px">Sending Check: </b>

                                <select id="DDLJ3UP">
                                    <option></option>
                                </select>
                            </div>
                            <div style="font-size: 30px; vertical-align: text-bottom;">
                                <a href="#" id="lbtnOrder" class="btn btn-primary" style="font-weight: bold"><span class="glyphicon glyphicon-circle-arrow-right"></span><span style="font-weight: bold;">สั่งซื้อ/Order </span></a>
                                <asp:LinkButton ID="lbtnCancel" runat="server" CssClass="btn btn-default" Font-Bold="true"><span class="glyphicon glyphicon-remove" ></span><span  style="  font-weight: bold; ">ยกเลิก </span></asp:LinkButton>
                            </div>
                            <br />
                            <div class="DivOrder">
                                <div style="font-size: 14px">Modify Part : </div>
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
                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px">Country : </b>

                                <input id="txtCountry" type="text" />
                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px">Free : </b>
                                <br />
                                <input id="txtFree" type="text" />

                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px">Modify Fixasset : </b>
                                <input id="txtFixAsset" type="text" />

                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px">Remark : </b>
                                <textarea id="txtRemark" rows="6" style="width: 100%"> </textarea>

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
                        </div>
                        <div class="col-md-8">
                            <div class="row">
                                <h4 style="color: #d9534f">ข้อตกลงและเงื่อนไข</h4>
                                <div class="input-group">
                                    <input type="checkbox" id="terms" />
                                    <label for="terms">ฉันยอมรับข้อกำหนดของระบบ และยืนยันข้อมูลการสั่งซื้อ(Order Jig/Tool)</label>
                                </div>
                            </div>
                            <div class="alert alert-success" role="alert" id="success_message">Order Modify Compare  <i class="fa fa-bell"></i><b>กรุณากรอกข้อมูลให้ครบถ้วนก่อนนะครับ</b></div>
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
                                    <option>MODIFYCOMPARE</option>
                                </select>
                                <input type="radio" name="gender" value="MOD_COMPARE_SUP" id="CompareModifySupplier">
                                Modify Compare Supplier
                                         <input type="radio" name="gender" value="MOD_COMPARE_CHT" id="CompareModifyCHT">
                                Modify Compare CHT
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Choose ID for modify : </b>
                                <button type="button" id="btnChoose" class="btn btn-warning btn-sm">Choose..</button>
                                <br />
                                <span style="font-size: 10px; height: 200px" id="lbIDSelect"></span>

                            </div>
                            <div class="DivOrder">


                                <b><span style="color: #ff0000">*</span> Qty : </b>
                                <input id="txtQty" onkeypress="return isNumberKey(event)" maxlength="4" type="text" style="width: 150px">&nbsp;<span style="color: #ff0000"> ป้อนจำนวนที่ต้องการ Modify(Set)</span>
                                <%--/   <input id="txtsubQty" onkeypress="return isNumberKey(event)" maxlength="4" value="1" type="text" style="width: 50px">Piece กรุณากรอกตัวเลขเท่านั้น--%>
                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px"><span style="color: #ff0000">*</span> Classifier : </b>
                                <select id="ddlClassifier">
                                    <option value="0">กรุณาเลือก</option>
                                    <option value="SET">SET</option>
                                    <option value="PCS">PCS</option>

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
                            <div class="DivOrder" style="display:none">
                                <b style="font-size: 14px">Supplier Target  1: </b>
                                <select id="DDLT" style="width: 50%">
                                </select>
                            </div>
                            <div class="DivOrder" style="display:none">
                                <b style="font-size: 14px">Supplier Target  2: </b>

                                <select id="DDLT1" style="width: 50%">
                                </select>
                            </div>
                            <div class="DivOrder" style="display:none">
                                <b style="font-size: 14px">Supplier Target  3: </b>

                                <select id="DDLT2" style="width: 50%">
                                </select>
                            </div>
                            <div class="DivOrder" style="display:none">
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


                </div>
                <div class="modal-footer">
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
                                <div class="DivOrder">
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

                                        <span id="detailT" style="width: 80%"></span>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Supplier Target  2: </b>
                                        <span id="detailT1" style="width: 80%"></span>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Supplier Target  3: </b>
                                        <span id="detailT2" style="width: 80%"></span>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Vendor Actual : </b>

                                        <span id="detailSupplier" style="width: 80%"></span>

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
                                <br />

                            </td>
                        </tr>
                    </table>
                </div>
            </div>
            <div class="modal-footer">
            </div>
        </div>
    </div>
    <div id="modalChooseID" class="modal" data-backdrop="static">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>

                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-12">
                            <table id="tbChoose" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
                                <thead>
                                    <tr>
                                        <th style="width: 5%">#</th>
                                        <th>ID</th>
                                        <th>JigName</th>
                                        <th>JigCode</th>
                                        <th style="width:20%"></th>
                                        <th  style="width:10%"></th>

                                    </tr>
                                    <tr id="tbl_header1">
                                        <th>#</th>
                                        <th>ID</th>
                                        <th>JigName</th>
                                        <th>JigCode</th>
                                        <th></th>
                                        <th></th>

                                    </tr>
                                </thead>
                            </table>
                        </div>

                    </div>

                </div>
                <div class="modal-footer">
                    <button id="btnSelectID" type="button" class="btn btn-primary">Save </button>
                </div>
            </div>
        </div>
    </div>
    <div id="jsGridHistory"></div>

    <div id="modalCPDReject" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" style="width: 80%">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>
                <div class="modal-body">
                    <div id="jsGridCPDReject"></div>
                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>
</asp:Content>
