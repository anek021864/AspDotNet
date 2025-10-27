<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ReturnOrderRevisonUp.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Order.ReturnOrderRevisonUp" %>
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
            $("#txtListPart").empty();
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
            $("#ddlReq").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            $("#ddlReq").append('<option value=' + sessionStorage.WC + '>' + sessionStorage.WC + '</option>');

        }
        function setUse11() {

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
                        $("#ddlUse").append('<option value=' + value.WC_CODE + '>' + value.WC_CODE + '</option>');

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
                    $("#ddlUse").append('<option value=' + "0" + '>' + " Please select " + '</option>');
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
        function setOrderSlip(Order_ID) {
            var _data;


            $.ajax({
                type: "POST",
                url: "ReturnOrderModify.aspx/AjaxGetDetailOrder",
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



                        if (value.TYPE_SUB == "MOD_MODIFY") {
                            $("#Modify").prop("checked", true);
                            document.getElementById('txtListPart').style.display = "none";
                            $("#txtListPart").val("");
                        }
                        else if (value.TYPE_SUB == "MOD_REPAIR_SUP") {
                            $("#Repair").prop("checked", true);
                            $("#txtSubledger").val("307800");
                            document.getElementById('txtListPart').style.display = "block";
                            $("#txtListPart").val(value.PARTLIST_MODIFY);
                        }
                        else if (value.TYPE_SUB == "MOD_REPAIR_CHT") {
                            $("#RepairCHT").prop("checked", true);
                            $("#txtSubledger").val("307800");
                            document.getElementById('txtListPart').style.display = "block";
                            $("#txtListPart").val(value.PARTLIST_MODIFY);
                        }
                        else if (value.TYPE_SUB == "MOD_NEW") {
                            $("#NewPartModify").prop("checked", true);
                            document.getElementById('txtListPart').style.display = "block";
                            $("#txtListPart").val(value.PARTLIST_MODIFY);
                        } else if (value.TYPE_SUB == "MOD_NEW_CHT") {
                            $("#NewPartModifyCHT").prop("checked", true);
                            document.getElementById('txtListPart').style.display = "block";
                            $("#txtListPart").val(value.PARTLIST_MODIFY);
                        }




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
                        $("#ddlSupplier").val(value.ACTUALSUP);
                        //setRequest();
                        setUse();
                        $("#ddlUse").val(value.USE);
                       // setPay();

                        $("#spnComment").empty();
                        $("#spnComment").append("Comment : " + value.REV_ORDER);

                        $("#txtRemark").val(value.REMARK);

                        listData = [];
                        $("#lbIDSelect").empty();
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                }
            });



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
            
            if (listData.length == 0) {
                toastr.error("Can't revision up because in process.", "ข้อความแจ้งเตือนจากระบบ", {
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
        function bindData() {
            $.ajax({
                type: "POST",
                url: "ReturnOrderRevisonUp.aspx/AjaxGetDataReturnOrderRevisionUp",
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
                url: "ReturnOrderRevisonUp.aspx/AjaxGetDataReturnOrderRevisionUp",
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

        function EditOrder(tempData) {
            $.ajax({
                type: "POST",
                url: "ReturnOrderModify.aspx/AjaxEditOrder",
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
                   // _data = $.parseJSON(_data);
                    $("#modalMsgLoading").modal('toggle');
                    if (_data == "true") {
                        //  $("#modalReject").modal('toggle');
                        $("#modalOrder").modal("toggle");

                        swal.fire({
                            title: "System notification message",
                            text: "Edit successfully",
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
                                window.location = "../../View/Order/ReturnOrderModify.aspx";
                            }
                        });
                         
                    }
                    else {
                        $("#modalReject").modal();
                        toastr.error(_data+" หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        $(document).ready(function () {
            bindData();
              var wc = '<%=ConfigurationManager.ConnectionStrings["CHT"].ToString() %>'
            if (sessionStorage.Depcode != wc) {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }
            calandar();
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
                            AMOUNT: ("0"),
                            DELDATE: ($("#txtDelDate").val()),
                            SUPPLIER: ($("#ddlWC").val()),
                            REQ: (""),
                            USE: ($("#ddlUse").val()),
                            PAY: (""),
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
                            ACTUALSUP: ("0"),
                            FREE: (""),
                            REMARK: ($("#txtRemark").val()),
                            SENDINGCHECK: ($("#DDLJ3UP").val()),
                            DATEORDER: (""),
                            MODIFYFIX: (""),
                            CURRENCY: ($("#DDLCurrency").val()),
                            BUDGET: ("Inhouse"),
                            REV_ORDER: ($("#txtRev").html()),
                            UPBARCODE: (""),
                            PARTLIST_MODIFY: (""),
                            MODEL_ID: $("#DDLModelName").val()


                        });
                        $.ajax({
                            type: "POST",
                            url: "ReturnOrderRevisonUp.aspx/AjaxEditOrderRevisionUp",
                          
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
                                _data = $.parseJSON(_data);
                                $("#modalMsgLoading").modal('toggle');
                                if (_data == true) {
                                    //  $("#modalReject").modal('toggle');
                                    $("#modalOrder").modal("toggle");
                                    swal.fire({
                                        title: "System notification message",
                                        text: "Edit successfully",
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
                                            window.location = "../../View/Order/ReturnOrderRevisonUp.aspx";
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
                            dom:
                                "<'row'<'col-sm-4'<'toolbar'>><'col-sm-2'><'col-sm-2'><'col-sm-4'f>>" +
                                "<'row'<'col-sm-12'tr>>" +
                                "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                            // "dom": '<"toolbar">rtip',
                            order: [[1, 'asc']],
                            'columnDefs': [
                                {
                                    'targets': 0,
                                    'checkboxes': {
                                        'selectRow': true
                                    }
                                }
                            ],
                            'select': {
                                'style': 'multi'
                            },
                            "pageLength": 10,
                            data: _data,
                            columns: [
                             
                                { "data": "STOCK_ID" },
                                { "data": "STOCK_ID" },
                                { "data": "JIG_NAME" },
                                { "data": "JIG_CODE" },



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

                // var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
                var table = $('#tbChoose').DataTable();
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

                $("#modalChooseID").modal('toggle');
 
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

    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Edit Data Revision Up <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />
    <div id="jsGrid"></div>


    <div id="modalOrder" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <span id="spnComment"></span>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>
                <div class="modal-body">
                    <!-- Success message -->

                    <div class="row">
                        <div class ="col-md-4">
                            <div style="border: 2px solid #000000; height: 225px;">

                                <img alt="" src="#" id="Image1" width="250" height="220" data-zoom-image="images/large/image1.jpg" class="w3-border w3-round-medium" />

                            </div>



                            <div class="DivOrder">
                                <b>Sending Check: </b>

                                <select id="DDLJ3UP">
                                    <option></option>
                                </select>
                            </div>
                          <%--  <div>
                                <a href="#" id="lbtnOrder" class="btn btn-primary btn-sm" style="font-weight: bold"><span class="glyphicon glyphicon-circle-arrow-right" style="font-size: 20px"></span><span style="font-family: 'Angsana New'; font-weight: bold; font-size: 30px">สั่งซื้อ/Order </span></a>
                                <asp:LinkButton ID="lbtnCancel" runat="server" CssClass="btn btn-default btn-sm" Font-Bold="true"><span class="glyphicon glyphicon-remove"style="font-size:20px"></span><span  style="font-family: 'Angsana New'; font-weight: bold; font-size:30px">ยกเลิก </span></asp:LinkButton>
                            </div>--%>

                              <div style="font-size: 30px; vertical-align: text-bottom;">
                                <a href="#" id="lbtnOrder" class="btn btn-primary" style="font-weight: bold"><span class="fa fa-check-circle"></span><span style="font-weight: bold;"> สั่งซื้อ/Order </span></a>
                                <asp:LinkButton ID="LinkButton1" runat="server" CssClass="btn btn-default" Font-Bold="true"><span class="fa fa-stop-circle" ></span><span  style=" font-weight: bold;  "> ยกเลิก </span></asp:LinkButton>
                            </div>
                            <div class="DivOrder">

                                <div>Remark : </div>
                                <textarea id="txtRemark" rows="6" style="width: 100%"></textarea>

                            </div>
                        </div>
                        <div class ="col-md-8">
                            <h4 style="color: #d9534f">ข้อตกลงและเงื่อนไข</h4>
                                    <div class="input-group">
                                        <input type="checkbox" id="terms" />
                                        <label for="terms">ฉันยอมรับข้อกำหนดของระบบ และยืนยันข้อมูลการสั่งซื้อ(Order) Jig/Tool</label>
                                    </div>

                                    <div class="alert alert-success" role="alert" id="success_message">System <i class="glyphicon glyphicon-thumbs-up"></i> Edit Data Revision Up</div>

                                    <div class="DivOrder">
                                        <b>OrderID/รหัสสั่งซื้อ :</b>

                                        <span id="txtOrderID"></span>

                                    </div>
                                    <div class="DivOrder">
                                        <b>Jig Code :</b>
                                        <span id="txtJigCode"></span>----------><span id="centerID"></span>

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
                                        <b ><span style="color: #ff0000">*</span> Model : </b>

                                        <select id="DDLModel">
                                            <option></option>
                                        </select>
                                    </div>

                                

                                    <div class="DivOrder"">
                                        <b ><span style="color: #ff0000">*</span> Phase : </b>
                                        <select id="DDLPHASE">
                                            <option value="0">กรุณาเลือก</option>
                                            <option>MT1</option>
                                            <option>MT2</option>
                                            <option>MP</option>
                                        </select>

                                    </div>
                                    <div class="DivOrder">
                                        <b ><span style="color: #ff0000">*</span> Type : </b>
                                        <select id="ddlType">
                                            <option value="INHOUSE">RevUp</option>
                                        </select>

                                    </div>
                                     <div class="DivOrder">
                                        <b ><span style="color: #ff0000">*</span> Choose ID for modify : </b>
                                        <button type="button" id="btnChoose" class="btn btn-warning btn-sm">Choose..</button>
                                         <br /><span style="font-size:10px" id="lbIDSelect"></span>
                                    </div>
                                    <div class="DivOrder">
                                        <b ><span style="color: #ff0000">*</span> Qty : </b>
                                        <input readonly id="txtQty" onkeypress="return isNumberKey(event)"   maxlength="4" type="text" />&nbsp;  <span style="color: #ff0000"> ป้อนจำนวนที่ต้องการ Modify(Set)</span>
                                    </div>

                                    <div class="DivOrder">
                                        <b ><span style="color: #ff0000">*</span> Classifier : </b>
                                        <select id="ddlClassifier">
                                            <option value="0">กรุณาเลือก</option>
                                            <option value="SET">SET</option>
                                            <option value="PCS">PCS</option>

                                        </select>
                                    </div>

                                   
                                    <div class="DivOrder">
                                        <b><span style="color: #ff0000">*</span> Delivery Date : </b>

                                        <input id="txtDelDate" type="text" style="width: 150px" />
                                    </div>
                                    <div class="DivOrder">
                                        <b ><span style="color: #ff0000">*</span> Debug Date : </b>

                                        <input id="txtDebugDate" type="text" style="width: 150px" />
                                    </div>
                                    <div class="DivOrder">
                                        <b ><span style="color: #ff0000">*</span> Sending Date : </b>

                                        <input id="txtSendingDate" type="text" style="width: 150px" />
                                    </div> 
                                    <div class="DivOrder">
                                        <b ><span style="color: #ff0000">*</span> Use : </b>
                                        <select id="ddlUse">
                                        </select>


                                    </div>
                        </div>
                    </div>
                    <table style="width: 100%">
                        <tr>
                            <td style="width: 30%;">
                                <div style="text-align: center; vertical-align: text-top">
                                  


                                </div>


                                <div style="border-width: 1px; border-color: #C0C0C0; margin-left: 20px; vertical-align: text-bottom;">
                                   <%-- <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <div style="font-family: 'Angsana New'; font-size: 20px">Modify Part : </div>
                                        <textarea id="txtListPart" rows="6" style="width: 100%"></textarea>

                                    </div>--%>
                                  <%--  <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%; border-top-style: dashed;">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Subledger : </b>

                                        <input id="txtSubledger" type="text" />
                                    </div>--%>

                                    <%-- <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Country : </b>

                                        <input id="txtCountry" type="text" />
                                    </div>--%>

                                    <%-- <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%;">
                                        <div style="font-family: 'Angsana New'; font-size: 20px">Free : </div>
                                        <input id="txtFree" type="text" />

                                    </div>--%>
                                  <%--  <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%">
                                        <b style="font-family: 'Angsana New'; font-size: 20px">Modify Fixasset : </b>
                                        <input id="txtFixAsset" type="text" />

                                    </div>--%>
                                  
                                </div>
                            </td>
                            <td>

                                <div style="margin-left: 40px">

                                    
                                 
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
      <div id="modalChooseID" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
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


                                </tr>
                                <tr id="tbl_header1">
                                    <th>#</th>
                                    <th>ID</th>
                                    <th>JigName</th>
                                    <th>JigCode</th>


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
</asp:Content>
