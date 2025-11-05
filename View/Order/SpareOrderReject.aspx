<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="SpareOrderReject.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Order.SpareOrderReject" %>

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
        function checkBG() {
            if ($("#txtSubledger").val() == "001000") {
                //alert($("#txtSubledger").val());
                $("#DivBGName").show();

            }
            else {
                $("#DivBGName").hide();
            }
        }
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
                url: "SpareOrderReject.aspx/AjaxGetDetailOrder",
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
                        // $("#Image1").attr("src", image)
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



                        setCurrency("");
                        setSendingCheck();
                        setModel();
                        setModelName();
                        $("#DDLModel").val(value.MODEL);
                        setBG($("#DDLModel").val());
                        $("#ddlBudget").val(value.BUDGET);
                        $("#DDLPHASE").val(value.PHASE);
                        $("#ddlType").val(value.TYPE);
                        $("#ddlClassifier").val(value.CLASSIFIER);

                        //  setSupplier();
                        $("#txtVenderName").val(value.ACTUALSUP);
                        setRequest();
                        setUse();
                        setPay();

                        setClassifier();
                        setPhase();

                        $("#DDLCatOrder").val(value.SUB_QTY);
                        $("#spnComment").empty();
                        $("#spnComment").append("Comment : " + value.REV_ORDER);

                        $("#txtRemark").val(value.REMARK);
                        $("#txtComment").val(value.CHT);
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
        function bindData() {
            $.ajax({
                type: "POST",
                url: "SpareOrderReject.aspx/AjaxGetDataReturnOrder",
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

                                { name: "JIGNAME", type: "text", width: "30%", title: "JigName", css: "h6" },
                                { name: "JIGCODE", type: "text", width: "20%", title: "JigCode", css: "h6" },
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
        function bindDataNoRefreh() {
            $.ajax({
                type: "POST",
                url: "SpareOrderReject.aspx/AjaxGetDataReturnOrder",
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

                                { name: "JIGNAME", type: "text", width: "30%", title: "JigName", css: "h6" },
                                { name: "JIGCODE", type: "text", width: "20%", title: "JigCode", css: "h6" },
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
        function EditOrder(tempData) {
            $.ajax({
                type: "POST",
                url: "SpareOrderReject.aspx/AjaxEditOrder",
                data: "{SparePart: " + JSON.stringify(tempData) + "}",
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
                                window.location = "../../View/Order/SpareOrderReject.aspx";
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
                    url: "SpareOrderReject.aspx/DeleteOrder",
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
                            bindDataNoRefreh();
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
                bindDataNoRefreh();
            }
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
        async function bindDataFirstJig(JigCode) {
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";
            try {
                const response = await fetch(URLAPI + 'PR/GetDataFirstJig/' + JigCode);
                if (!response.ok) {
                    throw new Error(`HTTP error! status: ${response.status}`);
                }

                const dataJson = await response.json();


                const firstRow = dataJson.length > 0 ? [dataJson[0]] : [];

                // ✅ รอให้ getCurrency ทำงานเสร็จก่อน

                var pCurrencyActual = dataJson[0].currencyActual || "THB";
                var pActucPrice = dataJson[0].actucPrice || 0;
                actualPrice = await getCurrency(pCurrencyActual, pActucPrice);

                // ✅ ค่อยทำ DataTable หลังจากได้ actualPrice แล้ว
                var tbWaitCheck = $('#tbMainJig').DataTable({
                    responsive: true,
                    orderable: false,
                    destroy: true,
                    autoWidth: false,
                    deferRender: true,
                    stateSave: true,
                    dom:
                        "<'row'<'col-sm-4'><'col-sm-2'><'col-sm-2'><'col-sm-4'>>" +
                        "<'row'<'col-sm-12'tr>>" +
                        "<'row'<'col-sm-6'><'col-sm-6'>>",
                    buttons: [{
                        extend: 'excelHtml5',
                        title: 'OnProcess-list',
                    }],
                    data: firstRow,
                    columns: [
                        { "data": row => row.stockId },
                        { "data": row => row.jigName },
                        { "data": row => row.jigCode },
                        { "data": row => row.use },
                        { "data": row => row.fixassetOfficial },
                        { "data": row => row.fixassetTemp },
                        { "data": row => row.prnumber },
                        { "data": row => row.actucPrice },
                        { "data": row => row.currencyActual },
                    ]
                });

                // ✅ เช็ค actualPrice หลังจากได้ค่าแล้ว



                if (actualPrice >= 20000) {

                    var fixassetOfficial = dataJson[0].fixassetOfficial || "";
                    if (fixassetOfficial.length > 4) {
                        //ตัวแรก มากกว่า 20000 และ ลงทะเบียนแล้ว
                        $("#lbStatus").text("Registering the fixed asset is a success.")
                        $("#lbStatus").css("color", "green");
                        $("#hdnStatusRegister").val("yes");
                        if (parseFloat($("#txtPrice").val()) >= 20) {
                            $("#txtSubledger").val("001000");
                            checkBG();
                        }
                        else {
                            $("#txtSubledger").val("307800");
                        }


                    }
                    else {
                        //ตัวที่สอง น้อยกว่า 20000 และ ไม่ได้ลงทะเบียน
                        $("#lbStatus").text("Does not register the fixed asset")
                        $("#lbStatus").css("color", "red");
                        $("#hdnStatusRegister").val("no");
                        $("#txtSubledger").val("001000");

                    }
                    $("#hdnStatusModify").val("yes");
                    $("#hdnStstusFixed").val("yes");
                }
                else if (actualPrice > 0 && actualPrice < 20000) {
                    $("#lbStatus").text("No registration required.")
                    $("#lbStatus").css("color", "blue");

                    $("#hdnStatusRegister").val("not");
                    $("#hdnStstusFixed").val("no");
                    $("#hdnStatusModify").val("yes");
                }
                else {
                    var fixassetOfficial = dataJson[0].fixassetOfficial || "";
                    if (fixassetOfficial.length > 4) {
                        $("#lbStatus").text("Registering the fixed asset is a success.")
                        $("#lbStatus").css("color", "green");
                        $("#hdnStatusRegister").val("yes");
                        if (parseFloat($("#txtPrice").val()) >= 20) {
                            $("#txtSubledger").val("001000");
                        }
                        else {
                            $("#txtSubledger").val("307800");
                        }
                    }
                    else {
                        $("#lbStatus").text("Does not modify the fixed asset")
                        $("#lbStatus").css("color", "red");

                        $("#hdnStatusRegister").val("not");
                        $("#hdnStstusFixed").val("no");
                        $("#hdnStatusModify").val("no");
                    }

                }


            } catch (error) {
                alert("ไม่สามารถเชื่อมต่อ API " + URLAPI + 'PR/GetDataFirstJig/' + JigCode + " ได้ :" + error);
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
        async function improveFixedAsset(imporve) {
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";

            try {
                const response = await fetch(URLAPI + 'PR/SpareImproveFixedAsset', {

                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json'
                    },
                    body: JSON.stringify(imporve)

                });
                if (!response.ok) {
                    throw new Error(`HTTP error! status: ${response.status}`);
                }

                const dataJson = await response.json();


            } catch (error) {
                console.error("ไม่สามารถเชื่อมต่อ API ได้ : " + error);
                return null;
            }
        }
        $(document).ready(function () {
            bindData();
            $("#txtSubledger").prop('disabled', true);
            $("#DDLModel").change(function () {
                setBG($("#DDLModel").val());
            });
            $("#DDLCurrency").change(function () {
                $("#txtSubledger").val("307800");
                $("#ddlPay").val(sessionStorage.WC);
                $("#DDLOrderBy").attr("disabled", false);
                if ($("#DDLCurrency").val() == "THB") {
                    $("#DDLOrderBy").attr("disabled", true);
                }
              



            });
            var currentText = $("#txtRemark").val();
            var newText = "** Include order Certificate of Calibration";
            $("#ddlType").change(function () {
                if ($("#ddlType").val() == "Instrument") {
                    var newContent = newText + currentText;
                    $("#txtRemark").val(newContent);
                }
                else {
                    currentText = $("#txtRemark").val();
                    currentText = currentText.replace("** Include order Certificate of Calibration", "");
                    $("#txtRemark").val(currentText);
                }
            });
            $(function () {
                $("#txtDelDate").datetimepicker({ format: 'YYYY-MM-DD' });
                $("#txtDebugDate").datetimepicker({ format: 'YYYY-MM-DD' });
                $("#txtSendingDate").datetimepicker({ format: 'YYYY-MM-DD' });
            });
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
                            $("#modalDetailOrder").modal();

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
                            $("#modalDetailOrder").modal();
                        }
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
                            UPBARCODE: (""),
                            PARTLIST_MODIFY: (""),
                            COMMENT: ($("#txtComment").val()),
                            TYPE_SUB: (supType),
                            SUB_QTY: $("#DDLCatOrder").val(),
                            TRANSPORT: ($("#DDLOrderBy").val()),
                            MODEL_ID: $("#DDLModelName").val(),
                            USE_FOR: $("#ddlUseFor").val()

                        });

                        $.ajax({
                            type: "POST",
                            url: "SpareOrderReject.aspx/AjaxCheckBudget",
                            data: "{SparePart: " + JSON.stringify(tempData) + "}",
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
            $('body').on('click', '#btnChoose', function () {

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

                $("#modalDetailOrder").modal('toggle');
                Swal.fire({
                    title: "Please input the jig code to select.  ",
                    input: "text",
                    inputAttributes: {
                        autocapitalize: "off"
                    },
                    //showCancelButton: true,
                    confirmButtonText: "Submit",
                    showLoaderOnConfirm: true,
                    customClass: {
                        popup: 'my-custom-popup-class',
                        title: 'my-custom-title-class',
                        htmlContainer: 'my-custom-content-class'
                    }
                }).then((result) => {
                    if (result.isConfirmed) {


                        //ต้องมีหลาย สกุลเงินด้วย


                        // bindDataFirstJig(result.value);
                        selectedDept = [];
                        $.ajax({
                            type: "POST",
                            url: "InhouseOrder.aspx/AjaxGetIDSpare",
                            data: '{column: "' + "JIG_CODE" + '",jigcode: "' + result.value + '"}',
                            contentType: "application/json; charset=utf-8",
                            dataType: "json",
                            async: false,
                            success: function (response) {
                                _data = response.d;
                                _data = $.parseJSON(_data);
                                //for (i = 0; i < _data.length; i++) {
                                //    var tempData = {};

                                //    $.extend(tempData, {
                                //        STOCK_ID: (_data[i]["STOCK_ID"]),
                                //        ORDER_ID: ($("#txtOrderID").html()),

                                //    });
                                //    data1.push(tempData);
                                //}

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

                                                    if ($("#txtQty" + currentStockId).val() === "") {
                                                        alert("Please input Qty ");
                                                        $("#txtQty" + currentStockId).focus();
                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                        return false;
                                                    }



                                                    const currentQty = $("#txtQty" + currentStockId).val()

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
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentFixed, type: "Fixed", subledger: "001000", modifySheet: "y", qty: currentQty });
                                                                    }
                                                                    else if (currentTemp.length > 4 != "") {
                                                                        //New is improve Temp
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n", qty: currentQty });
                                                                    }
                                                                    else if (currentPR.length > 4 != "") {
                                                                        //New is improve PR
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n", qty: currentQty });
                                                                    }
                                                                }
                                                                else {//Expense
                                                                    if (currentStatus == "InLine") {
                                                                        //Current not improve
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n", qty: currentQty });
                                                                    }
                                                                    else {
                                                                        //New is improve PR
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n", qty: currentQty });
                                                                    }
                                                                }
                                                            }
                                                            else {
                                                                if (budget == "Equipment") {
                                                                    if (currentFixed.length > 4 != "") {
                                                                        //Current is not impprove
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "Fixed", subledger: "307800", modifySheet: "y", qty: currentQty });
                                                                    }
                                                                    else if (currentTemp.length > 4 != "") {
                                                                        //New is improve Temp
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n", qty: currentQty });
                                                                    }
                                                                    else if (currentPR.length > 4 != "") {
                                                                        //New is improve PR
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n", qty: currentQty });
                                                                    }
                                                                }
                                                                else {//Expense
                                                                    if (currentStatus == "InLine") {
                                                                        //Current not improve
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n", qty: currentQty });
                                                                    }
                                                                    else {
                                                                        //New is improve PR
                                                                        if (actualPrice > 0 && actualPrice < 2000) {
                                                                            selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "103000", modifySheet: "n", qty: currentQty });
                                                                        }
                                                                        else {
                                                                            selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "104010", modifySheet: "n", qty: currentQty });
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
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentFixed, type: "Fixed", subledger: "001000", modifySheet: "y", qty: currentQty });
                                                                    }
                                                                    else if (currentTemp.length > 4 != "") {
                                                                        //New is improve Temp
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n", qty: currentQty });
                                                                    }
                                                                    else if (currentPR.length > 4 != "") {
                                                                        //New is improve PR
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n", qty: currentQty });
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
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n", qty: currentQty });
                                                                    }
                                                                    else {
                                                                        //New is improve PR
                                                                        if (firstSubledger != "001000") {
                                                                            alert("Can't be modify in the same order.");
                                                                            $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                            table.row($(nodes[0]).closest('tr')).deselect();
                                                                            return false;
                                                                        }
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n", qty: currentQty });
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
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "Fixed", subledger: "307800", modifySheet: "y", qty: currentQty });
                                                                    }
                                                                    else if (currentTemp.length > 4 != "") {
                                                                        //New is improve Temp
                                                                        if (firstSubledger != "001000") {
                                                                            alert("Can't be modify in the same order.");
                                                                            $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                            table.row($(nodes[0]).closest('tr')).deselect();
                                                                            return false;
                                                                        }
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n", qty: currentQty });
                                                                    }
                                                                    else if (currentPR.length > 4 != "") {
                                                                        //New is improve PR
                                                                        if (firstSubledger != "001000") {
                                                                            alert("Can't be modify in the same order.");
                                                                            $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                            table.row($(nodes[0]).closest('tr')).deselect();
                                                                            return false;
                                                                        }
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n", qty: currentQty });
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
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n", qty: currentQty });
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
                                                                            selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "103000", modifySheet: "n", qty: currentQty });
                                                                        }
                                                                        else {

                                                                            if (firstSubledger != "104010") {
                                                                                alert("Can't be modify in the same order.");
                                                                                $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                                table.row($(nodes[0]).closest('tr')).deselect();
                                                                                return false;
                                                                            }
                                                                            selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "104010", modifySheet: "n", qty: currentQty });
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
                                                return '<input class="form-control" name = "text"  type="number" id="txtQty' + row.STOCK_ID + '"/>';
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
                        swal.close()
                    }
                    else {
                        $("#modalDetailOrder").modal({
                            backdrop: 'static',
                            keyboard: false
                        });
                    }
                });



            });
            var listImprove2 = [];
            $('body').on('click', '#btnSelectID', async function () {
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
                //$.each(rows_selected, function (index, rowId) {
                //    var tempData = {};

                //    $.extend(tempData, {
                //        STOCK_ID: (rowId),
                //        ORDER_ID: ($("#txtOrderID").html()),

                //    });
                //    listData.push(tempData)

                //});


                var improvFixed = "";
                let listImprove = [];

                var qty = 0;
                await $.each(selectedDept, function (data, value) {

                    listImprove.push(value.improve);
                    var improve = {
                        "OrderId": $("#txtOrderID").html(),
                        "Improve": value.improve,
                        "Qty": value.qty,

                    };
                    listImprove2.push(improve);
                    qty += parseInt(value.qty);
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


                //console.log(listImprove2);
                //if (listImprove.length > 0) {
                //    $("#txtFixAsset").val(listImprove.join(','));
                //}

                // if (listImprove2.length > 0) {
                $("#txtQty").val(qty);
                //}
                //else {
                //    alert("Please select id for modify.");
                //}

                $("#modalChooseID").modal('toggle');

                var price = parseFloat($("#txtPrice").val());
                var qty = parseFloat($("#txtQty").val());
                var amount = price * qty;

                $("#txtAmount").val(amount);
                $("#modalDetailOrder").modal({
                    backdrop: 'static',
                    keyboard: false
                });
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central">
        <i class="glyphicon glyphicon-send"></i>System : Spare part Order <i class="glyphicon glyphicon-send"></i>
    </div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <div style="color: #8b0707" id="countListOrder"></div>
    <div id="jsGrid"></div>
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
    <div id="modalEditSubledger" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-content">
                    <br />
                    <div style="width: 80%">
                        <div class="form-group">
                            <label class="sr-only" for="exampleInputEmail3">Email address</label>
                            <input class="form-control" id="txtUser" placeholder="User">
                        </div>
                        <div class="form-group">
                            <label class="sr-only" for="exampleInputPassword3">Password</label>
                            <input type="password" class="form-control" id="txtPass" placeholder="Password">
                        </div>

                        <a href="#" type="submit" id="btnCheckJ4" class="btn btn-default">Confirm</a>
                    </div>
                </div>
            </div>

        </div>
    </div>
    <br />
    <div id="modalDetailOrder" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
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

                                <img alt="" src="../../images/w3f7x6.jpg" id="Image1" style="width: 100%" height="220" data-zoom-image="" class="w3-border w3-round-medium" />

                            </div>
                            <br />

                            <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%; border-top-style: dashed;">
                                <b style="font-size: 14px">Send To J4 : </b>

                                <select id="DDLJ3UP">
                                    <option></option>
                                </select>
                            </div>
                            <div style="font-size: 30px; vertical-align: text-bottom;">
                                <a href="#" id="lbtnOrder" class="btn btn-primary" style="font-weight: bold"><span class="fa fa-check-circle"></span><span style="font-weight: bold;">สั่งซื้อ/Order </span></a>
                                <asp:LinkButton ID="lbtnCancel" runat="server" CssClass="btn btn-default" Font-Bold="true"><span class="fa fa-stop-circle" ></span><span  style="  font-weight: bold;  ">ยกเลิก </span></asp:LinkButton>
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
                            <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%; border-top-style: dashed;">
                                <b style="font-size: 14px">Subledger : </b>
                                <input id="txtSubledger" style="width: 100px" type="text" onkeyup="checkBG();" />
                                <a id="btnEditSubledger" class="btn btn-default btn-sm" href="#"><i class="fa fa-edit"></i>Edit</a>
                            </div>

                            <div class="DivOrder">
                                <b style="font-size: 14px">Country : </b>

                                <input id="txtCountry" type="text" />
                            </div>

                            <div style="border-width: 1px; border-color: #C0C0C0; border-bottom-style: dashed; width: 95%; display: none">
                                <b style="font-size: 14px">Free : </b>
                                <br />
                                <input id="txtFree" type="text" />

                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px">Modify Fixasset : </b>
                                <textarea id="txtFixAsset" type="text" style="width:100%" ></textarea>

                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px">Category Order : </b>
                                <br />
                                <select id="DDLCatOrder">
                                    <option value="0">กรุณาเลือก</option>
                                    <option>C-Catalog</option>
                                    <option>Z-Order</option>
                                    <option>Misumi</option>
                                    <option>Jig</option>
                                    <option>SUS Catalog</option>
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
                            <div class="DivOrder">
                                <b style="font-size: 14px">Remark : </b>
                                <textarea id="txtRemark" rows="6" style="width: 100%"> </textarea>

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
                            <div class="alert alert-success" role="alert" id="success_message">Edit Order Spare <i class="fa fa-bell"></i><b>กรุณากรอกข้อมูลให้ครบถ้วนก่อนนะครับ</b></div>
                            <div class="DivOrder">
                                <b>OrderID/รหัสสั่งซื้อ :</b>

                                <span id="txtOrderID"></span>

                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px">Tool Code : </b>
                                <input id="txtJigCode" type="text" style="width: 400px" />

                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px">Tool Name : </b>
                                <input id="txtJigName" type="text" style="width: 400px" />

                            </div>
                            <div class="DivOrder">

                                <b style="font-size: 14px; float: left"><span style="color: #ff0000">*</span> Model :  </b>

                                <select id="DDLModelName">
                                    <option></option>
                                </select>
                            </div>
                            <div id="DivBGName" style="display: none">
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
                                    <option>SPARE</option>
                                    <%--<option>Instrument</option>--%>
                                </select>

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


                                <span class="glyphicon glyphicon-hand-left w3-animate-fading" style="color: #ff0000"></span><span style="color: #ff0000" class="w3-animate-fading">Please select currency</span>
                            </div>

                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Choose ID for modify : </b>
                                <button type="button" id="btnChoose" class="btn btn-primary btn-sm"><i class="fa fa-search"></i>Select</button>
                                <br />
                                <span style="font-size: 10px; height: 200px" id="lbIDSelect"></span>

                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px"><span style="color: #ff0000">*</span> Qty : </b>
                                <input id="txtQty" onkeypress="return isNumberKeyQty(event)" maxlength="4" type="text" style="width: 150px">&nbsp;
              <%--/   <input id="txtsubQty" onkeypress="return isNumberKey(event)" maxlength="4" value="1" type="text" style="width: 50px">Piece กรุณากรอกตัวเลขเท่านั้น--%>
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
                            <div class="DivOrder">
                                <b style="font-size: 14px">Brand Name: </b>
                                <input id="txtVenderName" type="text" style="width: 400px" />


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
                        <div class="col-md-12"></div>
                    </div>
                    <table style="width: 100%">
                        <tr style="vertical-align: top">
                            <td style="width: 30%;">
                                <div style="text-align: center; vertical-align: text-top">
                                </div>


                                <div style="border-width: 1px; border-color: #C0C0C0; margin-left: 20px;">
                                </div>
                            </td>
                            <td>
                                <div style="margin-left: 40px; vertical-align: text-top">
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
                                            <th>PR Number</th>
                                            <th colspan="4"></th>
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
                                            <th style="width: 8%">Qty</th>
                                            <th style="width: 5%">Actual Price</th>
                                            <th style="width: 5%">Actual Currency</th>
                                            <th style="width: 15%"></th>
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
                    </div>

                </div>
                <div class="modal-footer">
                    <button id="btnSelectID" type="button" class="btn btn-primary">Save </button>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
