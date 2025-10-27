<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ReturnOrder.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Order.ReturnOrder" %>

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
            //$("#DDLCurrency").val("0");



            var num = (parseFloat($("#txtPrice").val()) + parseFloat($("#txtDesignCost").val())) * parseInt($("#txtQty").val());
            $("#txtAmount").val(num.toFixed(2));



            if ($("#txtTypeAttach").val() == "1") {

                if ($("#DDLCurrency").val() == "THB") {

                    var MarkingCost = parseFloat($("#txtPrice").val());
                    var DesignCost = parseFloat($("#hiddenDesignCost").val());
                    $("#txtDesignCost").val(DesignCost);
                    var CostOrder = MarkingCost + DesignCost;

                    $("#DDLOrderBy").attr("disabled", true);
                    $("#txtCountry").val("THAI");

                    if ((CostOrder) >= 20) {
                        $("#txtSubledger").val("001000");
                        $("#ddlPay").val("5100");
                    }
                    else if ((CostOrder) >= 0.001 && (CostOrder) <= 1.999) {
                        $("#txtSubledger").val("103000");
                        $("#ddlPay").val("0");
                    }
                    else if ((CostOrder) >= 2 && (CostOrder) <= 19.999) {
                        $("#txtSubledger").val("104010");
                        $("#ddlPay").val("0");
                    }

                }
                else if ($("#DDLCurrency").val() == "USD") {
                    var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                    var DesignCost = parseFloat($("#hiddenDesignCost").val());
                    var designCostUSD = (DesignCost * 1000) / parseFloat(EXCHANGE_RATE);

                    $("#txtDesignCost").val(designCostUSD.toFixed(2));


                    $("#txtCountry").val("USD");
                    if (((parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE))) + (DesignCost * 1000) >= 20000) {
                        $("#txtSubledger").val("001000");
                        $("#ddlPay").val("5100");
                    }
                    else if ((parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE)) + (DesignCost * 1000) >= 2000 && (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE)) + (DesignCost * 1000) <= 19999) {
                        $("#txtSubledger").val("104010");
                        $("#ddlPay").val("0");
                    }
                    else if ((parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE)) + (DesignCost * 1000) >= 1 && (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE)) + (DesignCost * 1000) <= 1999) {
                        $("#txtSubledger").val("103000");
                        $("#ddlPay").val("0");
                    }

                }
                else if ($("#DDLCurrency").val() == "JPY") {

                    $("#txtCountry").val("JPY");
                    var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                    var DesignCost = parseFloat($("#hiddenDesignCost").val());
                    var designCostYPY = (DesignCost * 1000) * parseFloat(EXCHANGE_RATE);
                    $("#txtDesignCost").val(designCostYPY.toFixed(2));
                    if ((parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE)) + (DesignCost * 1000) >= 20000) {
                        $("#txtSubledger").val("001000");
                        $("#ddlPay").val("5100");
                    }
                    else if ((parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE)) + (DesignCost * 1000) >= 2000 && (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE)) + (DesignCost * 1000) <= 19999) {
                        $("#txtSubledger").val("104010");
                        $("#ddlPay").val("0");
                    }
                    else if ((parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE)) + (DesignCost * 1000) >= 1 && (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE)) + (DesignCost * 1000) <= 1999) {
                        $("#txtSubledger").val("103000");
                        $("#ddlPay").val("0");
                    }
                }

                if ($("#DDLCurrency").val() == "THB") {

                    if ((CostOrder) >= 20) {
                        $("#txtSubledgerNewDesign").val("001000");

                    }
                    else if ((CostOrder) >= 0.001 && (CostOrder) <= 1.999) {
                        $("#txtSubledgerNewDesign").val("103000");

                    }
                    else if ((CostOrder) >= 2 && (CostOrder) <= 19.999) {
                        $("#txtSubledgerNewDesign").val("104010");

                    }

                }
                else if ($("#DDLCurrency").val() == "USD") {

                    var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                    $("#txtCountry").val("USD");
                    if ((parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE)) >= 20000) {
                        $("#txtSubledgerNewDesign").val("001000");

                    }
                    else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 19999) {
                        $("#txtSubledgerNewDesign").val("104010");

                    }
                    else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 1999) {
                        $("#txtSubledgerNewDesign").val("103000");

                    }

                }
                else if ($("#DDLCurrency").val() == "JPY") {

                    $("#txtCountry").val("JPY");
                    var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                    if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 20000) {
                        $("#txtSubledgerNewDesign").val("001000");

                    }
                    else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 19999) {
                        $("#txtSubledgerNewDesign").val("104010");

                    }
                    else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 1999) {
                        $("#txtSubledgerNewDesign").val("103000");

                    }
                }


            }
            else {

                var MarkingCost = parseFloat($("#txtPrice").val());
                var DesignCost = parseFloat($("#hiddenDesignCost").val());
                $("#txtDesignCost").val(DesignCost);
                var CostOrder = MarkingCost + DesignCost;

                if ($("#DDLCurrency").val() == "THB") {
                    $("#DDLOrderBy").attr("disabled", true);
                    $("#txtCountry").val("THAI");

                    if ((CostOrder) >= 20) {
                        $("#txtSubledger").val("001000");
                        $("#ddlPay").val("5100");
                    }
                    else if ((CostOrder) >= 0.001 && (CostOrder) <= 1.999) {
                        $("#txtSubledger").val("103000");
                        $("#ddlPay").val("0");
                    }
                    else if ((CostOrder) >= 2 && (CostOrder) <= 19.999) {
                        $("#txtSubledger").val("104010");
                        $("#ddlPay").val("0");
                    }

                }
                else if ($("#DDLCurrency").val() == "USD") {

                    var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                    $("#txtCountry").val("USD");
                    if ((parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE)) >= 20000) {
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
            }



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
        function setOrderSlip(Order_ID) {
            var _data;
            $.ajax({
                type: "POST",
                url: "ReturnOrder.aspx/AjaxGetDetailOrder",
                data: '{Order_ID: "' + Order_ID + '"}',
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
                    $("#modalOrder").modal();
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

                        $("#txtTypeAttach").val(value.TYPE_ATTACH);

                        var DesignCost = 0;
                        var DesignCostRate = 0;
                        if (value.TYPE_REGISTER == "NewDesign") {
                            if (value.TYPE_ATTACH == "1") {
                                $.ajax({
                                    type: "POST",
                                    url: "NewOrder.aspx/AjaxGetDesignRate",
                                    contentType: "application/json; charset=utf-8",
                                    dataType: "json",
                                    async: false,
                                    success: function (response) {
                                        _data = response.d;
                                        _data = $.parseJSON(_data);

                                        DesignCostRate = _data[0]["DESIGN_COST_RATE"];

                                    },
                                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                                        alert(errorThrown);
                                    }
                                });

                                if (value.COST3D != null) {
                                    DesignCost = (parseFloat(value.COST3D) + parseFloat(value.COST2D)) * parseFloat(DesignCostRate);
                                }
                                else {
                                    DesignCost = (
                                        parseFloat(value.DESIGN_TIME)
                                        + parseFloat(value.DT_J3CHECK)
                                        + parseFloat(value.DT_J4CHECK)
                                        + parseFloat(value.DT_M1CHECK)) * parseFloat(DesignCostRate);
                                }
                                $("#txtDesignCost").val(DesignCost);
                                $("#hiddenDesignCost").val(DesignCost);
                            }
                            else {
                                $("#txtDesignCost").val("0");
                                $("#hiddenDesignCost").val("0");
                            }
                        }
                        else {
                            $("#txtDesignCost").val("0");
                            $("#hiddenDesignCost").val("0");
                        }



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


                        setModel();
                        setModelName();
                        $("#DDLModel").val(value.MODEL);
                        setBG($("#DDLModel").val());
                        $("#ddlBudget").val(value.BUDGET);
                        $("#DDLPHASE").val(value.PHASE);
                        $("#ddlType").val(value.TYPE);
                        $("#ddlClassifier").val(value.CLASSIFIER);
                        setCurrency("");
                        setSendingCheck();
                        setSupplier();
                        setClassifier();
                        setPhase();
                        setRequest();
                        setUse();
                        setPay();

                        $("#spnComment").empty();
                        $("#spnComment").append("Comment : " + value.REV_ORDER);

                        $("#txtRemark").val(value.REMARK);
                        $("#txtComment").val(value.CHT);

                        $("#DDLOrderBy").val(value.TRANSPORT);
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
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
            if ($("input[name='instrument']:checked").val() == undefined) {

                toastr.error("Please select Measuring Instrument", "ข้อความแจ้งเตือนจากระบบ", {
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

        var listData = [];
        function EditOrder(tempData) {
            $.ajax({
                type: "POST",
                url: "ReturnOrder.aspx/AjaxEditOrder",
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
                        $("#modalReject").modal('toggle');
                        $("#modalOrder").modal("toggle");

                        swal.fire({
                            title: "System notification message",
                            text: "Order edited successfully",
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
                                window.location = "../../View/Order/ReturnOrder.aspx";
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
        function DeleteOrder(OrderID) {
            if (confirm("Are you sure delete ?") == false) {
                return false;
            }
            else {
                $.ajax({
                    type: "POST",
                    url: "ReturnOrder.aspx/DeleteOrder",
                    data: '{OrderID: "' + OrderID + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    async: false,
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

                            alert("Delete Order Success");
                            bindDataNoRefresh();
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
            }
        }


        function bindData() {
            $.ajax({
                type: "POST",
                url: "ReturnOrder.aspx/AjaxGetDataReturnOrder",
                data: '{JigCode: "' + "" + '",RequestBy: "' + sessionStorage.Empno + '"}',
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
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    countWaitcheck = _data.length;
                    $("#countListOrder").empty();
                    $("#countListOrder").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");
                    $(function () {
                        $("#jsGrid").jsGrid({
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

                                        var $customButton = $(" <button type='button' id='btnAttachRegister' class='btn btn-primary btn-sm ' data-toggle='modal' ><i class='fa fa-edit'></i>&nbsp;แก้ไข</button>")
                                            .text(item.Name)
                                            .click(function (e) {
                                                setOrderSlip(item.ORDER_ID);
                                                e.stopPropagation();
                                            });

                                        return $result.add($customButton);
                                    }
                                },
                                {

                                    width: "7%", css: "h6", itemTemplate: function (value, item) {
                                        var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                                        var $customButton = $(" <button type='button' id='btnAttachRegister' class='btn btn-danger btn-sm ' data-toggle='modal' ><i class='fa fa-trash'></i>&nbsp;ลบ</button>")
                                            .text(item.Name)
                                            .click(function (e) {
                                                DeleteOrder(item.ORDER_ID);
                                                e.stopPropagation();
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


        function bindDataNoRefresh() {
            $.ajax({
                type: "POST",
                url: "ReturnOrder.aspx/AjaxGetDataReturnOrder",
                data: '{JigCode: "' + "" + '",RequestBy: "' + sessionStorage.Empno + '"}',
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
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    countWaitcheck = _data.length;
                    $("#countListOrder").empty();
                    $("#countListOrder").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");
                    $(function () {
                        $("#jsGrid").jsGrid({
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

                                        var $customButton = $(" <button type='button' id='btnAttachRegister' class='btn btn-danger btn-sm ' data-toggle='modal' ><i class='fa fa-edit'></i>&nbsp;แก้ไข</button>")
                                            .text(item.Name)
                                            .click(function (e) {
                                                setOrderSlip(item.ORDER_ID);
                                                e.stopPropagation();
                                            });

                                        return $result.add($customButton);
                                    }
                                },
                                {

                                    width: "7%", css: "h6", itemTemplate: function (value, item) {
                                        var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                                        var $customButton = $(" <button type='button' id='btnAttachRegister' class='btn btn-danger btn-sm ' data-toggle='modal' ><i class='fa fa-trash'></i>&nbsp;ลบ</button>")
                                            .text(item.Name)
                                            .click(function (e) {
                                                setOrderSlip(item.ORDER_ID);
                                                e.stopPropagation();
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
        var CountNo = 0;
        $(document).ready(function () {

            $("#txtSubledger").disabled = true;
            $("#txtSubledger").prop('disabled', true);
            $("#txtQty").prop('disabled', true);
            $("#txtQty").val("1");

            bindData();
            var wc = '<%=ConfigurationManager.ConnectionStrings["CHT"].ToString() %>'
            if (sessionStorage.Depcode != wc) {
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
            var countWaitcheck;

            $('body').on('click', '#btnEditQty', function () {
                var empNo = prompt("Please enter Emp. No:", "");
                var password = prompt("Please enter Password:", "");


                $.ajax({
                    type: "POST",
                    url: "SparePartOrder.aspx/AjaxCheckLogin",
                    data: '{Empno: "' + empNo + '",Password: "' + password + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    sync: false,
                    beforeSend: function () {
                        //$("#modalMsgLoading").modal({
                        //    backdrop: 'static',
                        //    keyboard: false
                        //});
                        //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                    },
                    success: function (response) {

                        var login = response.d;

                        if (login == "OK") {

                            $("#txtQty").prop('disabled', false);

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

                        }
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                        alert(errorThrown + "----" + textStatus + "-----" + XMLHttpRequest);
                    }

                });





                return false;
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
                            REV_ORDER: ($("#txtCatSub").val()),
                            UPBARCODE: ($("#txtCatSub").val()),
                            COMMENT: ($("#txtComment").val()),
                            TRANSPORT: ($("#DDLOrderBy").val()),
                            DESIGN_COST: ($("#txtDesignCost").val()),
                            SUBLEDGER_NEW_DESIGN: ($("#txtSubledgerNewDesign").val()),
                            MODEL_ID: $("#DDLModelName").val(),
                            REASON_ORDER_OUTSIDE: $("#ddlReasonOutside").val(),
                            INSPECTION: $("#DDLInspection").val(),
                            INCLUDE_CERT: $("input[name='instrument']:checked").val()
                        });
                        $.ajax({
                            type: "POST",
                            url: "NewOrder.aspx/AjaxCheckBudgetNewDesign",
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
                                    EditOrder(tempData);
                                    // window.location = "../../View/Order/ReturnOrder.aspx";
                                }
                                else if (_data == "NG") {
                                    swal.fire({
                                        title: "System notification message",
                                        text: "Budget ในการสั่งซื้อหมดแล้ว กรุณาแจ้งผู้ที่เกี่ยวข้องครับ!!!!!!!!!!!!",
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
                                        text: "ยังไม่ได้ตั้ง Budget ในการสั่งซื้อ กรุณาแจ้งผู้ที่เกี่ยวข้องครับ!!!!!!!!!!!!",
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
                $("#txtPrice").val("")
                $("#txtAmount").val("")
                $('input[type="radio"][name="instrument"]').prop('checked', false);
                currentText = $("#txtRemark").val();
                currentText = currentText.replace("** Include order Certificate of Calibration", "");
                $("#txtRemark").val(currentText);
                $("#DDLOrderBy").attr("disabled", false);
                if ($("#txtTypeAttach").val() == "1") {

                    if ($("#DDLCurrency").val() == "THB") {

                        var MarkingCost = parseFloat($("#txtPrice").val());
                        var DesignCost = parseFloat($("#hiddenDesignCost").val());
                        $("#txtDesignCost").val(DesignCost);
                        var CostOrder = MarkingCost + DesignCost;

                        $("#DDLOrderBy").attr("disabled", true);
                        $("#txtCountry").val("THAI");

                        if ((CostOrder) >= 20) {
                            $("#txtSubledger").val("001000");
                            $("#ddlPay").val("5100");
                        }
                        else if ((CostOrder) >= 0.001 && (CostOrder) <= 1.999) {
                            $("#txtSubledger").val("103000");
                            $("#ddlPay").val("0");
                        }
                        else if ((CostOrder) >= 2 && (CostOrder) <= 19.999) {
                            $("#txtSubledger").val("104010");
                            $("#ddlPay").val("0");
                        }

                    }
                    else if ($("#DDLCurrency").val() == "USD") {
                        var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                        var DesignCost = parseFloat($("#hiddenDesignCost").val());
                        var designCostUSD = (DesignCost * 1000) / parseFloat(EXCHANGE_RATE);

                        $("#txtDesignCost").val(designCostUSD.toFixed(2));
                        $("#txtCountry").val("USD");
                        if ((parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE)) >= 20000) {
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
                        var DesignCost = parseFloat($("#hiddenDesignCost").val());
                        var designCostYPY = (DesignCost * 1000) * parseFloat(EXCHANGE_RATE);
                        $("#txtDesignCost").val(designCostYPY.toFixed(2));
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

                    if ($("#DDLCurrency").val() == "THB") {

                        if ((CostOrder) >= 20) {
                            $("#txtSubledgerNewDesign").val("001000");

                        }
                        else if ((CostOrder) >= 0.001 && (CostOrder) <= 1.999) {
                            $("#txtSubledgerNewDesign").val("103000");

                        }
                        else if ((CostOrder) >= 2 && (CostOrder) <= 19.999) {
                            $("#txtSubledgerNewDesign").val("104010");

                        }

                    }
                    else if ($("#DDLCurrency").val() == "USD") {

                        var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                        $("#txtCountry").val("USD");
                        if ((parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE)) >= 20000) {
                            $("#txtSubledgerNewDesign").val("001000");

                        }
                        else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 19999) {
                            $("#txtSubledgerNewDesign").val("104010");

                        }
                        else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 1999) {
                            $("#txtSubledgerNewDesign").val("103000");

                        }

                    }
                    else if ($("#DDLCurrency").val() == "JPY") {

                        $("#txtCountry").val("JPY");
                        var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                        if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 20000) {
                            $("#txtSubledgerNewDesign").val("001000");

                        }
                        else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 19999) {
                            $("#txtSubledgerNewDesign").val("104010");

                        }
                        else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 1999) {
                            $("#txtSubledgerNewDesign").val("103000");

                        }
                    }


                }
                else {
                    if ($("#DDLCurrency").val() == "THB") {
                        $("#DDLOrderBy").attr("disabled", true);
                        $("#txtCountry").val("THAI");

                        if ((CostOrder) >= 20) {
                            $("#txtSubledger").val("001000");
                            $("#ddlPay").val("5100");
                        }
                        else if ((CostOrder) >= 0.001 && (CostOrder) <= 1.999) {
                            $("#txtSubledger").val("103000");
                            $("#ddlPay").val("0");
                        }
                        else if ((CostOrder) >= 2 && (CostOrder) <= 19.999) {
                            $("#txtSubledger").val("104010");
                            $("#ddlPay").val("0");
                        }

                    }
                    else if ($("#DDLCurrency").val() == "USD") {

                        var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                        $("#txtCountry").val("USD");
                        if ((parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE)) >= 20000) {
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
                }
            });
            $('input[type=radio][name=instrument]').change(function () {
                if ($("#DDLCurrency").val() == "0") {
                    $("#DDLCurrency").focus();
                    alert("Please select current");
                    $('input[type="radio"][name="instrument"]').prop('checked', false);
                    return false;
                }
                var currentText = $("#txtRemark").val();
                var newText = "** Include order Certificate of Calibration";

                if ($("#DDLCurrency").val() == "THB") {


                    if ($("input[name='instrument']:checked").val() == "Y") {
                        var newContent = newText + currentText;
                        $("#txtRemark").val(newContent);
                    }
                    else {
                        currentText = $("#txtRemark").val();
                        currentText = currentText.replace("** Include order Certificate of Calibration", "");
                        $("#txtRemark").val(currentText);
                    }
                }
                else {
                    currentText = $("#txtRemark").val();
                    currentText = currentText.replace("** Include order Certificate of Calibration", "");
                    $("#txtRemark").val(currentText);
                }
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div id="modalMsgLoading" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-content" style="text-align: center">
                    <br />
                    <img alt="" src="../../images/loading/load.gif" width="250" height="250" />
                    <br />


                </div>
            </div>

        </div>
    </div>


    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : New Order Reject <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>

    <div style="color: #8b0707" id="countListOrder"></div>
    <div id="jsGrid"></div>



    <div id="modalOrder" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <span id="spnComment"></span>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-4">
                            <div style="border: 2px solid #000000; height: 225px;">

                                <img alt="" src="#" id="Image1" style="width:100%" height="220" data-zoom-image="images/large/image1.jpg" class="w3-border w3-round-medium" />

                            </div>



                            <div class="DivOrder">
                                <b style="font-size: 14px;">Send To J3UP : </b>

                                <select id="DDLJ3UP">
                                    <option></option>
                                </select>
                            </div>
                            <div style="font-size: 30px; vertical-align: text-bottom;">
                                <a href="#" id="lbtnOrder" class="btn btn-primary" style="font-weight: bold"><span class="fa fa-check-circle"></span><span style="font-weight: bold;">สั่งซื้อ/Order </span></a>
                                <asp:LinkButton ID="lbtnCancel" runat="server" CssClass="btn btn-default" Font-Bold="true"><span class="fa fa-stop-circle" ></span><span  style="  font-weight: bold;  ">ยกเลิก </span></asp:LinkButton>
                            </div>
                            <div  class="DivOrder">
                                <b style="font-size: 14px">Transport By : </b>
                                <select id="DDLOrderBy" style="width: 200px">
                                    <option value="0">--- กรุณาเลือก ---</option>
                                    <option value="AIR">AIR</option>
                                    <option value="OCEAN">OCEAN</option>
                                     <option value="TRUCK">TRUCK</option>
                                </select>
                            </div>
                            <div  class="DivOrder">
                                <b style="font-size: 14px;">Subledger : </b>

                                <input id="txtSubledger" type="text" />
                                <input id="txtSubledgerNewDesign" type="text" style="width: 150px; display: none" />
                                <input id="txtTypeAttach" type="text" style="width: 150px; display: none" />
                            </div>

                            <div  class="DivOrder">
                                <b style="font-size: 14px;">Country : </b>

                                <input id="txtCountry" type="text" />
                            </div>


                            <div  class="DivOrder">
                                <b style="font-size: 14px;">Modify Fixasset : </b>
                                <input id="txtFixAsset" type="text" />

                            </div>

                            <div  class="DivOrder">
                                <b style="font-size: 14px;">Note to buyer  : </b>
                                <textarea id="txtRemark" rows="6" style="width: 100%"> </textarea>

                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px;"><span style="color: #ff0000">*</span> Request : </b>

                                <select id="ddlReq">
                                </select>
                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px;"><span style="color: #ff0000">*</span> Use : </b>
                                <select id="ddlUse">
                                </select>


                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px;"><span style="color: #ff0000">*</span> Pay : </b>
                                <select id="ddlPay">
                                </select>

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
                             <div class="row">
                                        <h4 style="color: #d9534f">ข้อตกลงและเงื่อนไข</h4>
                                        <div class="input-group">
                                            <input type="checkbox" id="terms" />
                                            <label for="terms">ฉันยอมรับข้อกำหนดของระบบ และยืนยันข้อมูลการสั่งซื้อ(Order) Jig/Tool</label>
                                        </div>
                                    </div>
                                    <div class="alert alert-success" role="alert" id="success_message">Edit Order New <i class="fa fa-bell"></i><b>กรุณากรอกข้อมูลให้ครบถ้วนก่อนนะครับ</b></div>
                                    <div class="DivOrder">
                                        <b>OrderID/รหัสสั่งซื้อ :</b>

                                        <span id="txtOrderID"></span>

                                    </div>
                                    <div  class="DivOrder">
                                        <b>Jig Code :</b>
                                        <span id="txtJigCode"></span>----------><span id="centerID"></span>

                                    </div>
                                    <div  class="DivOrder">
                                        <b>Jig Name :</b>
                                        <span id="txtJigName"></span>

                                    </div>
                                    <div  class="DivOrder">
                                        <b>Rev. : </b>
                                        <span id="txtRev"></span>
                                    </div>
                                    <div class="DivOrder">

                                        <b style="font-size: 14px; float: left"><span style="color: #ff0000">*</span> Model :  </b>

                                        <select id="DDLModelName">
                                            <option></option>
                                        </select>
                                    </div>
                                    <div  class="DivOrder">
                                        <b style="font-size: 14px;"><span style="color: #ff0000">*</span> Budget Name : </b>

                                        <select id="DDLModel">
                                            <option></option>
                                        </select>
                                    </div>

                                    <div class="DivOrder">
                                        <b style="font-size: 14px;"><span style="color: #ff0000">*</span> Budget : </b>
                                        <select id="ddlBudget">
                                            <option></option>
                                        </select>

                                        <asp:TextBox ID="txtBg" runat="server" Visible="false"></asp:TextBox>
                                    </div>

                                    <div  class="DivOrder">
                                        <b style="font-size: 14px;"><span style="color: #ff0000">*</span> Phase : </b>
                                        <select id="DDLPHASE">
                                            <option value="0">กรุณาเลือก</option>
                                            <option>MT1</option>
                                            <option>MT2</option>
                                            <option>MP</option>
                                        </select>

                                    </div>
                                    <div  class="DivOrder">
                                        <b style="font-size: 14px;"><span style="color: #ff0000">*</span> Type : </b>
                                        <select id="ddlType">
                                            <option value="0">กรุณาเลือก</option>
                                            <option>NEW</option>
                                        </select>

                                    </div>
                                    <div  class="DivOrder">
                                        <b style="font-size: 14px;"><span style="color: #ff0000">*</span> Qty : </b>
                                        <input id="txtQty" onkeypress="return isNumberKey(event)" maxlength="4" type="text" />
                                        <button id="btnEditQty" type="submit" class="btn btn-default btn-sm">Edit Qty</button>
                                    </div>

                                    <div  class="DivOrder">
                                        <b style="font-size: 14px;"><span style="color: #ff0000">*</span> Classifier : </b>
                                        <select id="ddlClassifier">
                                            <option value="0">กรุณาเลือก</option>
                                            <option value="SET">SET</option>
                                            <option value="PCS">PCS</option>
                                            <option value="SHT">SHT</option>
                                        </select>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> DesignCost : </b>
                                        <input id="txtDesignCost" readonly type="text" style="width: 150px">
                                          <input type="hidden" id="hiddenDesignCost" />
                                    </div>
                                    <div  class="DivOrder">
                                        <b style="font-size: 14px;"><span style="color: #ff0000">*</span> Price : </b>

                                        <input id="txtPrice" type="text" onkeyup="SetDelay(event);" onkeypress="return isNumberKey(event)" />
                                        &nbsp; กรูณากรอกตัวเลขเท่านั้น
                                    </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px;"><span style="color: #ff0000">*</span> Currency : </b>
                                <select id="DDLCurrency">
                                </select>


                                <span class="glyphicon glyphicon-hand-left w3-animate-fading" style="color: #ff0000"></span><span style="color: #ff0000" class="w3-animate-fading">กรุณาเลือกสกุลเงิน สำหรับการสั่งซื้อ</span>
                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px"><span style="color: #ff0000">*</span> Measuring Instrument : </b>
                                <input type="radio" name="instrument" value="Y">
                                Include &nbsp;&nbsp;
      <input type="radio" name="instrument" value="N">
                                Exclude
                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px;"><span style="color: #ff0000">*</span> Amount : </b>
                                <input id="txtAmount" type="text" readonly="readonly" />
                                    </div>
                                    <div  class="DivOrder">
                                        <b style="font-size: 14px;"><span style="color: #ff0000">*</span> Delivery Date : </b>

                                        <input id="txtDelDate" type="text" style="width: 150px" />
                                    </div>
                                    <div  class="DivOrder">
                                        <b style="font-size: 14px;"><span style="color: #ff0000">*</span> Debug Date : </b>

                                        <input id="txtDebugDate" type="text" style="width: 150px" />
                                    </div>
                                    <div  class="DivOrder">
                                        <b style="font-size: 14px;"><span style="color: #ff0000">*</span> Sending Date : </b>

                                        <input id="txtSendingDate" type="text" style="width: 150px" />
                                    </div>

                                    <div  class="DivOrder" style="display:none">
                                        <b style="font-size: 14px;">Supplier Target  1: </b>
                                        <select id="DDLT" style="width: 60%">
                                        </select>
                                    </div>
                                    <div  class="DivOrder" style="display:none">
                                        <b style="font-size: 14px;">Supplier Target  2: </b>

                                        <select id="DDLT1" style="width: 60%">
                                        </select>
                                    </div>
                                    <div  class="DivOrder" style="display:none">
                                        <b style="font-size: 14px;">Supplier Target  3: </b>

                                        <select id="DDLT2" style="width: 60%">
                                        </select>
                                    </div>
                                    <div class="DivOrder" style="display:none">
                                        <b style="font-size: 14px;">Vendor Actual : </b>
                                        <select id="ddlSupplier" style="width: 60%">
                                        </select>


                                    </div>
                                    
                        </div>
                        <div class="col-md-12"></div>
                    </div>

                    <table style="width: 100%">
                        <tr>
                            <td style="width: 30%;">
                                <div style="text-align: center; vertical-align: text-top">
                                </div>
                                <div style="border-width: 1px; border-color: #C0C0C0; margin-left: 20px; vertical-align: text-bottom;">

                                  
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

