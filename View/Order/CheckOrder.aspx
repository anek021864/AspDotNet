<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="CheckOrder.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Order.CheckOrder" %>

 <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />
    <link href="../../vendor/bootstrap/css/bootstrap-datetimepicker.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/jsgrid.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/theme.css" rel="stylesheet" />
    <link href="../../css/sweetalert.css" rel="stylesheet" />
    <script src="../../Scripts/jquery-3.3.1.min.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/external/qunit/qunit-1.10.0.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.min.js"></script>
    <script src="../../Scripts/toastr.min.js"></script>
    <script src="../../Scripts/toastr.js"></script>
    <script src="../../Scripts/numeral.min.js"></script>
    <script src="../../Scripts/moment-with-locales.min.js"></script>
    <script src="../../vendor/bootstrap/js/bootstrap-datetimepicker.min.js"></script>
    <script src="../../Scripts/sweetalert.js"></script>
    <script src="../../vendor/Datables/DataTables-1.10.18/js/jquery.dataTables.min.js"></script>
    <script src="../bower_components/Datables/DataTables-1.10.18/js/dataTables.bootstrap.min.js"></script>
    <script src="../bower_components/bootstrap-toggle-master/js/bootstrap-toggle.min.js"></script>
    <link href="../../vendor/bootstrap/css/bootstrap-datetimepicker.css" rel="stylesheet" />
    <script src="../../Scripts/moment-with-locales.min.js"></script>
    <script src="../../vendor/bootstrap/js/bootstrap-datetimepicker.min.js"></script>

    <script src="../../vendor/Datables/Buttons-1.5.2/js/buttons.html5.min.js"></script>
    <script src="../../vendor/Datables/Buttons-1.5.2/js/buttons.print.min.js"></script>
    <script src="../../vendor/Datables/Buttons-1.5.2/js/dataTables.buttons.min.js"></script>
    <script src=".../../vendor/Datables/Buttons-1.5.2/js/buttons.flash.min.js"></script>
    <script src="../../vendor/Datables/Buttons-1.5.2/js/jszip.min.js"></script>
    <link href="../../vendor/Datables/DataTables-1.10.18/css/dataTables.bootstrap.min.css" rel="stylesheet" />
    <link href="../../vendor/Datables/Buttons-1.5.2/css/buttons.dataTables.min.css" rel="stylesheet" />
    <link href="../../vendor/Datables/Buttons-1.5.2/css/buttons.jqueryui.min.css" rel="stylesheet" />
    <script type="text/javascript" charset="utf-8">
        var CountNo = 0;
        var empNo;
        var typeSub = "";

        function ValidFromComment() {
            if (document.getElementById("txtComment").value == "") {
                document.getElementById("txtComment").focus();
                toastr.error("Please Input Comment !!!", "Message from system", {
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
            if (confirm("Are you sure?") == false) {
                return false;
            }
            else {

                return true;
            }

        }
        function ValidFromCommentSpare() {
            if (document.getElementById("txtCommentSpare").value == "") {
                document.getElementById("txtCommentSapre").focus();
                toastr.error("Please Input Comment !!!", "Message from system", {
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
            if (confirm("Are you sure?") == false) {
                return false;
            }
            else {

                return true;
            }
        }


        function ModalComment(OrderID) {
            $("#txtOrderID").empty();
            $("#txtOrderID").append(OrderID);
            $("#modalReject").modal();
        }
        function ModalCommentSpare(OrderID) {
            $("#txtOrderIDSpare").empty();
            $("#txtOrderIDSpare").append(OrderID);
            $("#modalRejectSpare").modal();
        }


        function CheckOrder(ORDER_ID, Qty, JigCode, RevInStock, Type, JigName, OrderBy, Checkby) {
            var tempData = {};
            $.extend(tempData, {
                ORDER_ID: ORDER_ID,
                CENTER_ID: JigCode,
                TYPE: Type,
                QTY: Qty,
                CLASSIFIER: "",
                PRICE: "",
                SUBLEDGER: "",
                AMOUNT: "",
                DELDATE: "",
                SUPPLIER: "",
                REQ: "",
                USE: "",
                PAY: "",
                COUNTRY: "",
                STATUS: "",
                REQUESTBY: OrderBy,
                MODEL: "",
                PHASE: "",
                DEBUGDATE: "",
                SENDINGDATE: "",
                S1: "",
                S2: "",
                S3: "",
                ACTUALSUP: "",
                FREE: "",
                REMARK: "",
                SENDINGCHECK: Checkby,
                DATEORDER: "",
                MODIFYFIX: "",
                CURRENCY: "",
                BUDGET: "",
                REV_ORDER: "",
                UPBARCODE: (""),
                SUB_QTY: "",
                COMMENT: $("#txtReadComment").val(),
                TRANSPORT: "",
                DESIGN_COST: "",
                SUBLEDGER_NEW_DESIGN: "",
                MODEL_ID: "",
                REASON_ORDER_OUTSIDE: "",
                INSPECTION: "",
                JIG_NAME: JigName,
                REV_ORDER: RevInStock

            });

            if ($('#terms').is(':checked')) {
                $.ajax({
                    type: "POST",
                    url: "CheckOrder.aspx/AjaxSetOrder",
                    // data: '{OrderID: "' + ORDER_ID + '",Qty: "' + Qty + '",JigCode: "' + JigCode + '",JigName: "' + JigName + '",RevInStock: "' + RevInStock + '",Type: "' + Type + '",OrderBy: "' + OrderBy + '",Comment: "' + $("#txtReadComment").val() + '",ApproveBy: "' + Checkby + '"}',
                    data: "{order: " + JSON.stringify(tempData) + "}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    sync: false,
                    beforeSend: function () {
                        $("#modalDetailOrder").modal("toggle");
                        $("#modalMsgLoading").modal({
                            backdrop: 'static',
                            keyboard: false
                        });
                        //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                    },
                    success: function (response) {
                        _data = response.d;
                        _data = $.parseJSON(_data);
                        if (_data == true) {

                            $("#modalMsgLoading").modal('toggle');
                            swal.fire({
                                title: "System notification message",
                                text: "Order checked successfully",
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
                                    bindData();
                                }
                            });
                        }
                        else {
                            $("#modalReject").modal();
                            toastr.error("ไม่สามารถเช็คข้อมูลการ Order ได้ กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                        alert(errorThrown);
                    }
                });
            }
            else {
                $('#terms').focus();
                $("#terms").removeAttr();
                $('#terms').wrap("<span></span>").parent().css({ border: "3px red solid" });
                toastr.error("กรุณากดยอมรับเงือนไข ก่อนอนุมติคำสั่งซื้อ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        function CheckOrderSpare(ORDER_ID, Qty, JigCode, RevInStock, Type, JigName, OrderBy, Checkby) {
            var tempData = {};
            $.extend(tempData, {
                OrderID: (ORDER_ID),
                Qty: (Qty),
                JigCode: (JigCode),
                JigName: (JigName),
                RevInStock: (RevInStock),
                Type: ("SPARE"),
                OrderBy: (OrderBy),
                Comment: (""),
                ApproveBy: (Checkby),

            });


            if ($('#termsSpare').is(':checked')) {
                $.ajax({
                    type: "POST",
                    url: "CheckOrder.aspx/AjaxSetOrderSpare",
                    // data: '{OrderID: "' + ORDER_ID + '",Qty: "' + Qty + '",JigCode: "' + JigCode + '",JigName: "' + JigName + '",RevInStock: "' + RevInStock + '",Type: "' + "SPARE" + '",OrderBy: "' + OrderBy + '",Comment: "' +"" + '",ApproveBy: "' + Checkby + '"}',
                    data: "{SetOrderSparePart: " + JSON.stringify(tempData) + "}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    sync: false,
                    beforeSend: function () {
                        $("#modalDetailOrderSpare").modal("toggle");
                        $("#modalMsgLoading").modal({
                            backdrop: 'static',
                            keyboard: false
                        });
                        //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                    },
                    success: function (response) {
                        _data = response.d;
                        _data = $.parseJSON(_data);
                        if (_data == true) {
                            $("#modalMsgLoading").modal('toggle');
                            swal.fire({
                                title: "System notification message",
                                text: "Order checked successfully",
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
                                    bindDataSpare();
                                }
                            });
                        }
                        else {
                            $("#modalReject").modal();
                            toastr.error("ไม่สามารถเช็คข้อมูลการ Order ได้ กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                $('#termsSpare').focus();
                $("#termsSpare").removeAttr();
                $('#termsSpare').wrap("<span></span>").parent().css({ border: "3px red solid" });
                toastr.error("กรุณากดยอมรับเงือนไข ก่อนอนุมติคำสั่งซื้อ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

        function detailOrderSpare(OrderID) {

            $('#termsSpare').prop('checked', false);
            $.ajax({
                type: "POST",
                url: "CheckOrder.aspx/AjaxGetDetailOrderSpare",
                data: '{OrderID: "' + OrderID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    clearOrderSpare();
                    $.each(_data, function (_data, value) {
                        var user = value;
                        if (user.IMAGE != null) {
                            image = "../../content/FilePicture/" + user.IMAGE + "";
                        }
                        else {
                            image = "../../content/FilePicture/no_image.png";
                        }
                        $("#imgDetailSpare").attr("src", image)
                        $("#detailOrderIDSpare").append(value.ORDER_ID);





                        $("#detailJigCodeSpare").append(value.JIGCODE);
                        $("#detailJigNameSpare").append(value.JIGNAME);
                        // $("#detailRevSpare").append(value.REV);
                        $("#detailModelSpare").append(value.MODEL);
                        $("#detailBudgetSpare").append(value.BUDGET);
                        $("#detailPHASESpare").append(value.PHASE);
                        if (value.TYPE_SUB != null) {
                            $("#detailTypeSpare").append(value.TYPE + "(" + value.TYPE_SUB + ")");
                        }

                        else {

                            $("#detailTypeSpare").append(value.TYPE);
                        }

                        $("#detailQtySpare").append(value.QTY);
                        $("#detailClassifierSpare").append(value.CLASSIFIER);

                        if (value.CURRENCY == "THB") {
                            $("#detailPriceSpare").append(value.PRICE + " K THB");
                            $("#detailAmountSpare").append(value.AMOUNT + " K THB");
                        }
                        else {
                            $("#detailPriceSpare").append(value.PRICE);
                            $("#detailAmountSpare").append(value.AMOUNT);
                        }
                        //$("#detailPrice").append(value.PRICE);
                        $("#detailCurrencySpare").append(value.CURRENCY);
                        //$("#detailAmount").append(value.AMOUNT + "  K THB");
                        $("#detailDelDateSpare").append(value.DELDATE);
                        $("#detailDebugDateSpare").append(value.DEBUGDATE);
                        $("#detailSendingDateSpare").append(value.SENDINGDATE);
                        // $("#detailTSpare").append(value.SUP_NAME2);
                        // $("#detailT1Spare").append(value.SUP_NAME3);
                        // $("#detailT2Spare").append(value.SUP_NAME4);
                        $("#detailSupplierSpare").append(value.ACTUALSUP);
                        $("#detailReqSpare").append(value.REQ);
                        $("#detailUseSpare").append(value.USE);
                        $("#detailPaySpare").append(value.PAY);
                        $("#detailSubledgerSpare").append(value.SUBLEDGER);

                        if (value.SUBLEDGER == "001000") {
                            $("#DivBGName").show();
                        }
                        else {
                            $("#DivBGName").hide();
                        }

                        $("#detailModelIdSpare").append(value.MODEL_ID);

                        $("#detailCountrySpare").append(value.COUNTRY);
                        $("#detailFixAssetSpare").append(value.MODIFYFIX);
                        $("#detailRemarkSpare").val(value.REMARK);
                        $("#detailPieceSpare").append(value.SUB_QTY);
                        $("#lbRequestSpare").append(value.FIRST_NAME);
                        $("#lbDateSpare").append(value.DATEORDER);
                        $("#spanLinkDownLoadSpare").append(value.DRAWING);
                        $("#txtReadCommentSpare").val(value.CHT);
                        $("#detailCatgory").append(value.SUB_QTY);

                        $("#detailPartListSpare").val(value.PARTLIST_MODIFY);
                        $("#detailTransportSpare").append(value.TRANSPORT);

                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
            $("#modalDetailOrderSpare").modal();
        }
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
        function detailOrder(OrderID) {

            $('#terms').prop('checked', false);
            $.ajax({
                type: "POST",
                url: "CheckOrder.aspx/AjaxGetDetailOrder",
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
                        //$("#detailOrderID").append(value.ORDER_ID);
                        $("#detailJigCode").append(value.JIG_CODE);
                        $("#detailJigName").append(value.JIG_NAME);
                        $("#detailRev").append(value.REV);
                        $("#detailModel").append(value.MODEL);
                        $("#detailBudget").append(value.BUDGET);
                        $("#detailPHASE").append(value.PHASE);
                        $("#detailOrderID").append(value.ORDER_ID);


                        if (value.TYPE == "TDM") {

                            if (value.URGENT == "Y") {
                                $("#lbUrgent").text("Yes");
                                $("#urgentReason").val(value.URGENT_RESON);
                            }
                            else {
                                $("#lbUrgent").text("No");
                                $("#urgentReason").val("");
                            }
                            $("#divUrgent").css("display", "block");

                        }
                        else {
                            $("#divUrgent").css("display", "none");
                        }



                        $("#detailTypeOfWork").append(value.TDM_TYPE_NAME);

                        if (value.TYPE_SUB != null) {
                            $("#detailType").append(value.TYPE + "(" + value.TYPE_SUB + ")");
                            typeSub = value.TYPE_SUB;
                        }

                        else {
                            if (value.TYPE == "INHOUSE") {
                                $("#detailType").append("RevisionUp");
                            }
                            else {
                                $("#detailType").append(value.TYPE);
                            }
                            //$("#detailType").append(value.TYPE);
                        }
                        //if (value.TYPE == "TDM" || value.TYPE == "PDE-I") {
                        //      $("#detailType").append( "   Ref No. :" + value.PRNUMBER);
                        //  }
                        $("#detailQty").append(value.QTY);
                        $("#detailClassifier").append(value.CLASSIFIER);

                        if (value.CURRENCY == "THB") {
                            $("#detailPrice").append(value.PRICE + " K THB");
                            $("#detailAmount").append(value.AMOUNT + " K THB");
                        }
                        else {
                            $("#detailPrice").append(value.PRICE);
                            $("#detailAmount").append(value.AMOUNT);
                        }
                        //$("#detailPrice").append(value.PRICE);
                        $("#detailCurrency").append(value.CURRENCY);
                        //$("#detailAmount").append(value.AMOUNT + "  K THB");
                        $("#detailDelDate").append(value.DELDATE);
                        $("#detailDebugDate").append(value.DEBUGDATE);
                        $("#detailSendingDate").append(value.SENDINGDATE);

                        if (value.TYPE == "SPACAIL") {

                            $("#detailSupplier").append(value.S1);
                        }
                        else {
                            $("#detailT").append(value.SUP_NAME2);
                            $("#detailT1").append(value.SUP_NAME3);
                            $("#detailT2").append(value.SUP_NAME4);
                            $("#detailSupplier").append(value.SUP_NAME1);
                        }
                        $("#detailReq").append(value.REQ);
                        $("#detailUse").append(value.USE);
                        $("#detailPay").append(value.PAY);
                        $("#detailSubledger").append(value.SUBLEDGER);
                        $("#detailTransport").append(value.TRANSPORT);


                        $("#detailCountry").append(value.COUNTRY);
                        $("#detailFixAsset").append(value.MODIFYFIX);
                        $("#detailRemark").val(value.REMARK);
                        $("#detailPiece").append(value.SUB_QTY);
                        $("#lbRequest").append(value.FIRST_NAME);
                        $("#lbDate").append(value.DATEORDER);
                        $("#spanLinkDownLoad").append(value.DRAWING);
                        var remarkOld = value.CHT;
                        if (value.TYPE == "NEW") {
                            // CHT design only
                            remarkOld = remarkOld.replace("*Include Amount Design Cost > 50  K THB (FM Approver)", "");
                            remarkOld = remarkOld.replace("*Include Amount Design Cost > 250  K THB (President Approver)", "");


                            if (value.TYPE_ATTACH == "1") {
                                var amount = value.AMOUNT;
                                if (value.CURRENCY == "THB") {
                                    amount = amount * 1000;
                                }
                                else if (value.CURRENCY == "USD") {
                                    var EXCHANGE_RATE = setExchaneRate("USD");
                                    amount = amount * EXCHANGE_RATE;
                                }
                                else if (value.CURRENCY == "JPY") {
                                    var EXCHANGE_RATE = setExchaneRate("USD");
                                    amount = amount / EXCHANGE_RATE;
                                }

                                if (parseFloat(amount) <= 50000) {
                                    $("#txtReadComment").val(remarkOld);
                                }
                                else if (parseFloat(amount) > 50000 && parseFloat(amount) <= 250000) {
                                    $("#txtReadComment").val(remarkOld + "\n *Include Amount Design Cost > 50  K THB (FM Approver)");
                                }
                                else if (parseFloat(amount) > 250000) {
                                    $("#txtReadComment").val(remarkOld + "\n *Include Amount Design Cost > 250  K THB (President Approver)");
                                }
                                else {
                                    $("#txtReadComment").val(remarkOld);
                                }
                            }
                            else {
                                $("#txtReadComment").val(remarkOld);
                            }
                        }
                        else {
                            $("#txtReadComment").val(remarkOld);
                        }

                        $("#detailPartList").val(value.PARTLIST_MODIFY);
                        $("#fileEstCost").val(value.CPQ);
                        $("#fileIns").val(value.INS_FILE);


                        if (value.TYPE == "TDM" && value.PRIC_OF_SUP != null) {
                            if (value.PRIC_OF_SUP == "true") {
                                $("#detailPriceOfSupp").append("Supplier");
                            }
                            else {
                                $("#detailPriceOfSupp").append("Estimate");
                            }
                            if (value.MODEL_3D == "true") {
                                $("#detail3DModel").append("Have");
                            }
                            else {
                                $("#detail3DModel").append("Not have");
                            }
                        }
                        if (value.INSPECTION == "Y") {
                            $("#detailCheckInspection").append("Yes");
                        }
                        else {
                            $("#detailCheckInspection").append("No");
                        }


                        $("#detailProdCategory").append(value.CATEGORY_NAME);
                        $("#detailProdDetail").append(value.DETAIL_NAME);
                        $("#detailProdFunction").append(value.FUNCTION_NAME);
                        $("#detailProdStep").append(value.STEP_NAME);
                        $("#detailModelId").append(value.MODEL_ID);
                        $("#hiddenTypeSub").val(value.TYPE_SUB);
                        $("#hiddenType").val(value.TYPE);
                        if (value.TYPE == "NEW" || value.TYPE == "REP" || value.TYPE_SUB == "INHOUSE_NEW") {
                            $("#detailDesignCost").append(value.DESIGN_COST);
                        }
                        else {
                        }
                        if (value.INCLUDE_CERT == "Y") {
                            $("#lbInstrument").text("Include");
                            $("#btnDownloadRNE").show();


                        }
                        else {
                            $("#lbInstrument").text("Exclude");
                            $("#btnDownloadRNE").hide();
                        }


                        $("#lbOutsideReason").text(value.REASON_ORDER_OUTSIDE);
                        $("#lbInspection").text(value.INSPECTION);
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
            $("#modalDetailOrder").modal();
        }
        function detailOrderInstrument(OrderID) {

            $.ajax({
                type: "POST",
                url: "CheckOrder.aspx/AjaxGetDetailOrderInstrument",
                data: '{OrderID: "' + OrderID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);


                    $("#lbRequestInstrument").text(_data[0].FIRST_NAME);
                    $("#lbDateInstrument").text(_data[0].DATEORDER);
                    $("#lbCheckedInstrument").text(_data[0].SENDINGCHECK1);
                    $("#lbDateCheckedInstrument").text(_data[0].CHECKORDERDATE);
                    $("#lbCheckInstrumentByMrg").text(_data[0].APPROVE2);
                    $("#lbDateCheckInstrumentByMgr").text(_data[0].APPROVE2_DATE);
                    $("#lbCheckInstrumentByStaffMrg").text(_data[0].JAPANAPPROVE);
                    $("#lbDateCheckInstrumentByStaffMgr").text(_data[0].DATEAPPROVEORDER);

                    $("#lbOrderID1").text(_data[0].ORDER_ID);
                    $("#lbOrderID2").text(_data[1].ORDER_ID);
                    $("#lbJigCode1").text(_data[0].JIGCODE);
                    $("#lbJigCode2").text(_data[1].JIGCODE);
                    $("#lbJigName1").text(_data[0].JIGNAME);
                    $("#lbJigName2").text(_data[1].JIGNAME);
                    $("#lbModelName1").text(_data[0].MODEL_ID);
                    $("#lbModelName2").text(_data[1].MODEL_ID);
                    $("#lbPhase1").text(_data[0].PHASE);
                    $("#lbPhase2").text(_data[1].PHASE);
                    $("#lbQty1").text(_data[0].QTY);
                    $("#lbQty2").text(_data[1].QTY);
                    $("#lbClassifier1").text(_data[0].CLASSIFIER);
                    $("#lbClassifier2").text(_data[1].CLASSIFIER);
                    $("#lbPrice1").text(_data[0].PRICE);
                    $("#lbPrice2").text(_data[1].PRICE);
                    $("#lbCurrency1").text(_data[0].CURRENCY);
                    $("#lbCurrency2").text(_data[1].CURRENCY);
                    $("#lbAmount1").text(_data[0].AMOUNT);
                    $("#lbAmount2").text(_data[1].AMOUNT);
                    $("#lbBGName1").text(_data[0].MODEL);
                    $("#lbBGName2").text(_data[1].MODEL);
                    $("#lbBGCode1").text(_data[0].BUDGET);
                    $("#lbBGCode2").text(_data[1].BUDGET);
                    $("#lbDelDate1").text(_data[0].DELDATE);
                    $("#lbDelDate2").text(_data[1].DELDATE);
                    $("#lbDebugDate1").text(_data[0].DEBUGDATE);
                    $("#lbDebugDate2").text(_data[1].DEBUGDATE);
                    $("#lbSendingDate1").text(_data[0].SENDINGDATE);
                    $("#lbSendingDate2").text(_data[1].SENDINGDATE);
                    $("#lbVenderName1").text(_data[0].ACTUALSUP);
                    $("#lbVenderName2").text(_data[1].ACTUALSUP);
                    $("#lbTransport").text(_data[0].TRANSPORT);
                    $("#lbSubledger1").text(_data[0].SUBLEDGER);
                    $("#lbSubledger2").text(_data[1].SUBLEDGER);
                    $("#lbCategoryOrder1").text(_data[0].SUB_QTY);
                    $("#lbCategoryOrder2").text(_data[1].SUB_QTY);
                    $("#lbReq1").text(_data[0].REQ);
                    $("#lbReq2").text(_data[1].REQ);
                    $("#lbUse1").text(_data[0].USE);
                    $("#lbUse2").text(_data[1].USE);
                    $("#lbPay1").text(_data[0].PAY);
                    $("#lbPay2").text(_data[1].PAY);
                    $("#lbUseFor1").text(_data[0].TYPE_SUB);
                    $("#lbUseFor2").text(_data[1].TYPE_SUB);

                    $("#txtRemark1").val(_data[0].REMARK);
                    $("#txtComment1").val(_data[0].CHT);

                    $("#modalDetailOrderInstrument").modal()

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });


        }

        function detailPartRequest(issueNumber) {
            $.ajax({
                type: "POST",
                url: "CheckOrder.aspx/AjaxGetDataPartRequestCover",
                data: '{IssueNumber: "' + issueNumber + '"}',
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
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    var checkboxes = document.querySelectorAll("input[type='checkbox']");

                    // Loop through all the checkboxes
                    for (var i = 0; i < checkboxes.length; i++) {
                        // Set the state of the checkbox
                        checkboxes[i].checked = false;
                    }

                    $("#txtPayWC").val(_data[0]["PAY_WC"]);
                    $("#txtProductGroup").val(_data[0]["PRODUCT_GROUP_NAME"]);
                    $("#txtProductType").val(_data[0]["TYPE_NAME"]);
                    $("#txtPurpose").val(_data[0]["PURPOSE"]);
                    $("#txtModel").val(_data[0]["MODEL"]);
                    $("#txtNeedDate").val(_data[0]["NEED_DATE"]);
                    $("#txtIssueNumber").val(_data[0]["ISSUE_NUMBER"]);

                    //$("#checkboxSupplier").val(_data[0]["SUPP_ID"]);

                    var chkbox = false;
                    if (_data[0]["SUPP_ID"] == "True") {
                        chkbox = true;
                    }


                    $('#checkboxSupplier').prop('checked', chkbox);
                    $("#txtSumAmount").val(_data[0]["AMOUNT"]);
                    $("#txtSubledger").val(_data[0]["SUBLEDGER"]);
                    $("#lbCheckBy").empty();
                    $("#lbCheckBy").html(_data[0]["PREPARE_BY"] + "<br/>" + _data[0]["PREPARE_DATE"]);

                    var str = _data[0]["DISTRIBUTION"];
                    var chkData = str.split(",");

                    for (i = 0; i < chkData.length; i++) {
                        //  var chkName = "#checkbox" + chkData[i];

                        $("#checkbox" + chkData[i]).prop('checked', true);
                    }

                    //$("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                    $("#modalMsgLoading").modal('toggle');
                }
            });


            $.ajax({
                type: "POST",
                url: "CheckOrder.aspx/AjaxGetDataListPartRequest",
                data: '{IssueNumber: "' + issueNumber + '"}',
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
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    var table = $('#tbRequestPartList').DataTable({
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
                            //{
                            //    "data": "id",
                            //    render: function (data, type, row, meta) {
                            //        return meta.row + meta.settings._iDisplayStart + 1;
                            //    }
                            //},
                            { "data": "PART_NO" },
                            { "data": "PART_NAME" },
                            { "data": "DIM" },
                            { "data": "PROCESS" },
                            { "data": "QTY" },
                            { "data": "UNIT_PRICE" },
                            { "data": "AMOUNT" },


                        ],
                    });
                    //$("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                    // $("#modalMsgLoading").modal('toggle');
                }
            });

            $("#modalDetailRequestPart").modal();
        }
        function clearOrder() {
            $("#spanLinkDownLoad").empty();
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
            $("#detailPartList").empty();
            $("#lbRequest").empty();
            $("#lbDate").empty();
            $("#lbChecked").empty();
            $("#lbDateChecked").empty();
            $("#detailOrderID").empty();
            $("#detailTransport").empty();
            $("#detailDesignCost").empty();
            $("#detailPriceOfSupp").empty();
            $("#detail3DModel").empty();

            $("#detailProdCategory").empty();
            $("#detailProdDetail").empty();
            $("#detailProdFunction").empty();
            $("#detailProdStep").empty();
            $("#detailTypeOfWork").empty();
            $("#detailModelId").empty();
            $("#detailModelSpare").empty();
            $("#detailCheckInspection").empty();

        }
        function clearOrderSpare() {
            $("#spanLinkDownLoadSpare").empty();
            $("#detailOrderIDSpare").empty();
            $("#detailJigCodeSpare").empty();
            $("#detailJigNameSpare").empty();
            //$("#detailRev").empty();
            //$("#centerID").empty();
            $("#detailModelSpare").empty();
            $("#detailBudgetSpare").empty();
            $("#detailPHASESpare").empty();
            $("#detailTypeSpare").empty();
            $("#detailQtySpare").empty();
            $("#detailClassifierSpare").empty();
            $("#detailPriceSpare").empty();
            $("#detailCurrencySpare").empty();

            $("#detailAmountSpare").empty();
            $("#detailDelDateSpare").empty();
            $("#detailDebugDateSpare").empty();
            $("#detailSendingDateSpare").empty();
            //$("#detailT").empty();
            //$("#detailT1").empty();
            //$("#detailT2").empty();
            $("#detailModelIdSpare").empty();

            $("#detailSupplierSpare").empty();
            $("#detailReqSpare").empty();
            $("#detailUseSpare").empty();
            $("#detailPaySpare").empty();
            $("#detailSubledgerSpare").empty();
            $("#detailCountrySpare").empty();
            $("#detailFixAssetSpare").empty();
            $("#detailRemarkSpare").empty();
            $("#detailPartListSpare").empty();
            $("#lbRequestSpare").empty();
            $("#lbDateSpare").empty();
            $("#lbCheckedSpare").empty();
            $("#lbDateCheckedSpare").empty();
            $("#detailCatgory").empty();
            $("#detailTransportSpare").empty();
            $("#detailOrderID").empty();
        }
        function bindData() {
            $.ajax({
                type: "POST",
                url: "CheckOrder.aspx/AjaxGetDataWaitCheckOrder",
                data: '{Empno: "' + sessionStorage.Empno + '",JigCode: "' + "" + '"}',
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
                    countWaitcheck = _data.length;
                    $("#lbCountNew").empty();
                    $("#lbCountNew").append(_data.length);
                    if (_data.length > 0) {
                        var table = $('#example').DataTable({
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
                                    "width": "5%", "data": "id",
                                    render: function (data, type, row, meta) {
                                        return meta.row + meta.settings._iDisplayStart + 1;
                                    }
                                },
                                { "data": "JIG_NAME" },
                                { "data": "JIG_CODE" },
                                { "data": "QTY" },
                                { "data": "MODEL" },
                                // { "data": "TYPE" },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        if (row.TYPE == "INHOUSE") {
                                            return "RevisionUp";
                                        }
                                        else {
                                            return row.TYPE;
                                        }
                                    }
                                },
                                { "data": "DATEORDER" },
                                { "data": "ORDERBY" },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='detailOrder(" + '"' + row.ORDER_ID + '"' + ");'><i class='fa fa-check'></i> Checked</button>";
                                    }
                                },
                            ],
                        });

                        $('#example thead tr:eq(0) th').each(function (i) {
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
                    }
                    else {
                        $.ajax({
                            type: "POST",
                            url: "CheckOrder.aspx/AjaxGetDataWaitCheckOrder",
                            data: '{Empno: "' + "" + '",JigCode: "' + "" + '"}',
                            contentType: "application/json; charset=utf-8",
                            dataType: "json",
                            sync: false,
                            beforeSend: function () {

                                //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                            },

                            success: function (response) {

                                _data = response.d;
                                _data = $.parseJSON(_data);
                                countWaitcheck = _data.length;
                                //$("#countWaitCheckOrder").empty();
                                //$("#countWaitCheckOrder").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");

                                $("#lbCountNew").empty();
                                $("#lbCountNew").append(_data.length);

                                if (_data.length > 0) {
                                    var table = $('#example').DataTable({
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
                                            { "data": "JIG_NAME" },
                                            { "data": "JIG_CODE" },
                                            { "data": "QTY" },
                                            { "data": "MODEL" },
                                            // { "data": "TYPE" },
                                            {
                                                "targets": 0,
                                                "data": function (row, type, val, meta) {
                                                    if (row.TYPE == "INHOUSE") {
                                                        return "RevisionUp";
                                                    }
                                                    else {
                                                        return row.TYPE;
                                                    }


                                                }
                                            },
                                            { "data": "DATEORDER" },
                                            { "data": "ORDERBY" },
                                            {
                                                "targets": 0,
                                                "data": function (row, type, val, meta) {
                                                    return "Wait->" + row.SENDINGCHECK1;
                                                }
                                            },
                                        ],
                                    });
                                    $('#example thead tr:eq(0) th').each(function (i) {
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
                                }
                                else {
                                    var table = $('#example').DataTable({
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
                                            { "data": "JIG_NAME" },
                                            { "data": "JIG_CODE" },
                                            { "data": "QTY" },
                                            { "data": "MODEL" },
                                            //{ "data": "TYPE" },
                                            {
                                                "targets": 0,
                                                "data": function (row, type, val, meta) {
                                                    if (row.TYPE == "INHOUSE") {
                                                        return "RevisionUp";
                                                    }
                                                    else {
                                                        return row.TYPE;
                                                    }


                                                }
                                            },
                                            { "data": "DATEORDER" },
                                            { "data": "ORDERBY" },
                                            {
                                                "targets": 0,
                                                "data": function (row, type, val, meta) {
                                                    return "Wait->" + row.SENDINGCHECK1;
                                                }
                                            },
                                        ],
                                    });

                                    $('#example thead tr:eq(0) th').each(function (i) {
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
                                }


                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) {

                            }
                        });
                    }
                    $("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }


        function bindDataSpare() {
            $.ajax({
                type: "POST",
                url: "CheckOrder.aspx/AjaxGetDataWaitCheckOrderSpare",
                data: '{Empno: "' + sessionStorage.Empno + '",JigCode: "' + "" + '"}',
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

                    _data = response.d;
                    _data = $.parseJSON(_data);
                    countWaitcheck = _data.length;
                    $("#lbCountSpare").empty();
                    $("#lbCountSpare").append(+_data.length);
                    if (_data.length > 0) {
                        var table = $('#tbCheckOrderSpare').DataTable({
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
                                { "data": "JIG_NAME" },
                                { "data": "JIG_CODE" },
                                { "data": "QTY" },
                                { "data": "MODEL_ID" },
                                { "data": "TYPE" },
                                { "data": "DATEORDER" },
                                { "data": "ORDERBY" },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='detailOrderSpare(" + '"' + row.ORDER_ID + '"' + ");'><i class='fa fa-check'></i> Checked</button>";
                                    }
                                },
                            ],
                        });
                        $('#tbCheckOrderSpare thead tr:eq(0) th').each(function (i) {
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
                    }
                    else {
                        $.ajax({
                            type: "POST",
                            url: "CheckOrder.aspx/AjaxGetDataWaitCheckOrderSpare",
                            data: '{Empno: "' + "" + '",JigCode: "' + "" + '"}',
                            contentType: "application/json; charset=utf-8",
                            dataType: "json",
                            sync: false,
                            beforeSend: function () {

                                //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                            },

                            success: function (response) {

                                _data = response.d;
                                _data = $.parseJSON(_data);
                                // countWaitcheck = _data.length;
                                //  $("#countWaitCheckOrder").empty();
                                // $("#countWaitCheckOrder").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");
                                $("#lbCountSpare").empty();
                                $("#lbCountSpare").append(+_data.length);
                                if (_data.length > 0) {
                                    var table = $('#tbCheckOrderSpare').DataTable({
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
                                            { "data": "JIG_NAME" },
                                            { "data": "JIG_CODE" },
                                            { "data": "QTY" },
                                            { "data": "MODEL_ID" },
                                            { "data": "TYPE" },
                                            { "data": "DATEORDER" },
                                            { "data": "ORDERBY" },
                                            {
                                                "targets": 0,
                                                "data": function (row, type, val, meta) {
                                                    return "Wait->" + row.SENDINGCHECK;
                                                }
                                            },
                                        ],
                                    });
                                    $('#tbCheckOrderSpare thead tr:eq(0) th').each(function (i) {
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
                                }
                                else {
                                    var table = $('#tbCheckOrderSpare').DataTable({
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
                                            { "data": "JIG_NAME" },
                                            { "data": "JIG_CODE" },
                                            { "data": "QTY" },
                                            { "data": "MODEL" },
                                            { "data": "TYPE" },
                                            { "data": "DATEORDER" },
                                            { "data": "ORDERBY" },
                                            {
                                                "targets": 0,
                                                "data": function (row, type, val, meta) {
                                                    return "Wait->" + row.SENDINGCHECK;
                                                }
                                            },
                                        ],
                                    });
                                    $('#tbCheckOrderSpare thead tr:eq(0) th').each(function (i) {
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
                                }


                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) {
                                alert(errorThrown);
                            }
                        });
                    }
                    //$("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function bindDataWaitCheckOrderInstrument() {
            $.ajax({
                type: "POST",
                url: "CheckOrder.aspx/AjaxGetDataWaitCheckOrderInstrument",
                data: '{Empno: "' + sessionStorage.Empno + '",JigCode: "' + "" + '"}',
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

                    _data = response.d;
                    _data = $.parseJSON(_data);
                    countWaitcheck = _data.length;
                    $("#lbCountInstrument").empty();
                    $("#lbCountInstrument").append(+_data.length);
                    if (_data.length > 0) {
                        var table = $('#tbCheckOrderInstument').DataTable({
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
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='detailOrderInstrument(" + '"' + row.ORDER_ID + '"' + ");'><i class='fa fa-check'></i> Checked</button>";
                                    }
                                },
                            ],
                        });
                        $('#tbCheckOrderSpare thead tr:eq(0) th').each(function (i) {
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
                    }
                    else {
                        $.ajax({
                            type: "POST",
                            url: "CheckOrder.aspx/AjaxGetDataWaitCheckOrderInstrument",
                            data: '{Empno: "' + "" + '",JigCode: "' + "" + '"}',
                            contentType: "application/json; charset=utf-8",
                            dataType: "json",
                            sync: false,
                            beforeSend: function () {

                                //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                            },

                            success: function (response) {

                                _data = response.d;
                                _data = $.parseJSON(_data);
                                $("#lbCountInstrument").empty();
                                $("#lbCountInstrument").append(+_data.length);
                                var table = $('#tbCheckOrderInstument').DataTable({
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

                                        { "data": "JIGCODE" },
                                        { "data": "QTY" },
                                        { "data": "MODEL_ID" },
                                        { "data": "TYPE" },
                                        { "data": "DATEORDER" },
                                        { "data": "ORDERBY" },
                                        {
                                            "targets": 0,
                                            "data": function (row, type, val, meta) {
                                                return "Wait->" + row.SENDINGCHECK;
                                            }
                                        },
                                    ],
                                });
                                $('#tbCheckOrderInstument thead tr:eq(0) th').each(function (i) {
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


                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) {
                                alert(errorThrown);
                            }
                        });
                    }
                    //$("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function bindDataPartRequest() {
            $.ajax({
                type: "POST",
                url: "CheckOrder.aspx/AjaxGetWaitCheckCoverDataPartRequest",
                data: '{_Status: "' + "Prepare" + '",CheckBy: "' + sessionStorage.Empno + '"}',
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

                    _data = response.d;
                    _data = $.parseJSON(_data);
                    if (_data.length > 0) {
                        $("#lbCountPartRequest").empty();
                        $("#lbCountPartRequest").append(_data.length);
                        var table = $('#tbPartRequest').DataTable({
                            responsive: true,
                            destroy: true,
                            "orderable": false,
                            dom:
                                "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                                "<'row'<'col-sm-12'tr>>" +
                                "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                            buttons: [{
                                extend: 'excelHtml5',
                                title: 'PartRequest',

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
                                { "data": "ISSUE_NUMBER" },
                                { "data": "PAY_WC" },
                                { "data": "PRODUCT_GROUP_NAME" },
                                { "data": "TYPE_NAME" },

                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {


                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='detailPartRequest(" + '"' + row.ISSUE_NUMBER + '"' + ");'><i class='fa fa-check'></i> Click</button>";


                                    }
                                },
                            ],
                        });
                        $('#tbPartRequest thead tr:eq(0) th').each(function (i) {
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
                    }
                    else {
                        $.ajax({
                            type: "POST",
                            url: "CheckOrder.aspx/AjaxGetWaitCheckCoverDataPartRequest",
                            data: '{_Status: "' + "Prepare" + '",CheckBy: "' + "" + '"}',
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

                                _data = response.d;
                                _data = $.parseJSON(_data);


                                var table = $('#tbPartRequest').DataTable({
                                    responsive: true,
                                    destroy: true,
                                    "orderable": false,
                                    dom:
                                        "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                                        "<'row'<'col-sm-12'tr>>" +
                                        "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                                    buttons: [{
                                        extend: 'excelHtml5',
                                        title: 'PartRequest',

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
                                        { "data": "ISSUE_NUMBER" },
                                        { "data": "PAY_WC" },
                                        { "data": "PRODUCT_GROUP_NAME" },
                                        { "data": "TYPE_NAME" },

                                        {
                                            "targets": 0,
                                            "data": function (row, type, val, meta) {


                                                return "Wait -->" + row.CHECK_BY;


                                            }
                                        },
                                    ],
                                });
                                $('#tbPartRequest thead tr:eq(0) th').each(function (i) {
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


                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) {
                                alert(errorThrown);
                            }
                        });
                    }

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                }
            });
        }
        function downloadInspection() {

        }
        function downloadREN(category) {
            if (category == "jig") {
                var url = "../../content/FileRNE/REN_" + $("#detailOrderID").text() + ".pdf";
                window.open(url);

            }
            else {
                var url = "../../content/FileRNE/REN_" + $("#lbOrderID1").text() + ".pdf";
                window.open(url);
            }

        }


        $(document).ready(function () {
            var wc = '<%=ConfigurationManager.ConnectionStrings["CHT"].ToString()%>'
            if (sessionStorage.Depcode != wc && sessionStorage.Depcode != "5601") {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }

            bindData();
            bindDataSpare();
            bindDataWaitCheckOrderInstrument();
            bindDataPartRequest();

            $('body').on('click', '#btnComment', function () {
                if (!ValidFromComment()) {
                    return false;
                }
                else {
                    $.ajax({
                        type: "POST",
                        url: "CheckOrder.aspx/AjaxGetRejectOrderNewDesign",
                        data: '{OrderID: "' + $("#txtOrderID").html() + '",Comment: "' + sessionStorage.Welcome + " : " + $("#txtComment").val() + '"}',
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: function (response) {
                            _data = response.d;
                            _data = $.parseJSON(_data);
                            $("#modalDetailOrder").modal("toggle");
                            swal.fire({
                                title: "System notification message",
                                text: "Order returned successfully",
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
                                    window.location = "../../View/Order/CheckOrder.aspx";
                                }
                            });

                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {

                        }
                    });

                    var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                    var jsonData = JSON.stringify($("#txtOrderID").html());
                    $.ajax({
                        url: jsonData + "Process2/RejectOrder", // URL ของ API endpoint ที่ต้องการเรียกใช้
                        type: 'POST',
                        headers: {
                            'Content-Type': 'application/json'
                        },
                        sync: false,
                        data: jsonData,
                        beforeSend: function () {
                            $('body ').loading({
                                theme: 'dark',
                                message: 'Please wait...',
                                start: true
                            });
                        },
                        success: function (response, status, xhr) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้
                            if (xhr.status != "200") {
                                alert(xhr.status);
                            }



                            $(':loading').loading('stop');

                        },
                        error: function (error, t, u) { // ถ้าเกิด error ในการส่ง request ให้ทำงานในฟังก์ชันนี้
                            if (error.status == "405") {
                                alert(error.responseText); // แสดง error message ใน console''
                            }
                            if (error.status == "404") {
                                alert(error.statusText); // แสดง error message ใน console''
                            }
                            if (error.status == "401") {
                                alert(error.statusText);
                                alert("Time out. Please logout and login again.");
                            }
                            checkApi = false;
                            $(':loading').loading('stop');
                        }
                    });
                }
            });
            $('body').on('click', '#btnCommentSpare', function () {

                if (!ValidFromCommentSpare()) {
                    return false;
                }
                else {
                    $.ajax({
                        type: "POST",
                        url: "CheckOrder.aspx/AjaxGetRejectOrderSpare",
                        data: '{OrderID: "' + $("#txtOrderIDSpare").html() + '",Comment: "' + sessionStorage.Welcome + " : " + $("#txtCommentSpare").val() + '"}',
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: function (response) {
                            _data = response.d;
                            //_data = $.parseJSON(_data);

                            if (_data == "true") {
                                $("#modalDetailOrder").modal("toggle");
                                swal.fire({
                                    title: "System notification message",
                                    text: "Order returned successfully",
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
                                        window.location = "../../View/Order/CheckOrder.aspx";
                                    }
                                });
                            }
                            else {
                                toastr.error("Error !!!" + _data, "Message from system", {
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
            });
            $('body').on('click', '#lbtnReject', function () {
                $("#modalDetailOrder").modal("toggle");
                ModalComment($("#detailOrderID").html());
            });
            $('body').on('click', '#lbtnRejectSpare', function () {
                $("#modalDetailOrderSpare").modal("toggle");
                ModalCommentSpare($("#detailOrderIDSpare").html());
            });
            $('body').on('click', '#lbtnOrder', function () {
                // Check Order New and Modify
                var type;
                if ($("#detailType").html() == "NEW" || $("#detailType").html() == "REP" || $("#detailType").html() == "TDM" || $("#detailType").html() == "PDE-I") {
                    type = "0";
                }
                else if ($("#detailType").html() == "MODIFY" || $("#detailType").html() == "MODIFYCOMPARE") {
                    type = "1";
                }
                else if ($("#detailType").html() == "INHOUSE" || $("#detailType").html() == "RevisionUp") {
                    type = "2";
                }
                CheckOrder($("#detailOrderID").html(), $("#detailQty").html(), $("#detailJigCode").html(), $("#detailRev").html(), type, $("#detailJigName").html(), $("#lbRequest").html(), sessionStorage.Empno);
            });
            $('body').on('click', '#lbtnOrderSpare', function () {
                // Check Order New and Modify
                CheckOrderSpare($("#detailOrderIDSpare").html(), $("#detailQtySpare").html(), $("#detailJigCodeSpare").html(), "", "SPARE", $("#detailJigNameSpare").html(), $("#lbRequestSpare").html(), sessionStorage.Empno);
            });
            $('body').on('click', '#btnSearch', function () {
                bindData();
            });
            $('body').on('click', '#btnCheckRepuestPart', function () {
                if (!confirm("Are you sure?")) {
                    return false;
                }
                var tempData1 = {};
                $.extend(tempData1, {
                    ISSUE_NUMBER: $("#txtIssueNumber").val()

                });
                $.ajax({
                    type: "POST",
                    url: "CheckOrder.aspx/AjaxCheckedPartRequestCover",
                    data: "{PropertyCoverPartRequest: " + JSON.stringify(tempData1) + "}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    beforeSend: function () {
                        $("#modalMsgLoading").modal({
                            backdrop: 'static',
                            keyboard: false
                        });
                    },
                    success: function (response) {
                        if (response.d == "true") {
                            alert("Check request part completed.");
                            $("#modalDetailRequestPart").modal("toggle");
                            bindDataPartRequest();
                        }
                        else {
                            alert(response.d);
                        }
                        $("#modalMsgLoading").modal("toggle");
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                        alert(errorThrown);
                        $("#modalMsgLoading").modal("toggle");
                    }
                });
            });
            $('body').on('click', '#btnRejectRepuestPart', function () {

                if ($("#txtCommentReject").val() == "") {
                    $("#txtCommentReject").focus();
                    alert("Please input commemt for reject.");
                    return false
                }
                if (!confirm("Are you sure?")) {
                    return false;
                }
                var tempData1 = {};
                $.extend(tempData1, {
                    ISSUE_NUMBER: $("#txtIssueNumber").val(),
                    REJECT_COMMENT: sessionStorage.Welcome + " --> " + $("#txtCommentReject").val()

                });


                $.ajax({
                    type: "POST",
                    url: "CheckOrder.aspx/AjaxRejectedPartRequestCover",
                    data: "{PropertyCoverPartRequest: " + JSON.stringify(tempData1) + "}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    beforeSend: function () {
                        $("#modalMsgLoading").modal({
                            backdrop: 'static',
                            keyboard: false
                        });
                    },
                    success: function (response) {
                        if (response.d == "true") {
                            alert("Reject request part completed.");
                            $("#modalDetailRequestPart").modal("toggle");
                            bindDataPartRequest();
                        }
                        else {
                            alert(response.d);
                        }
                        $("#modalMsgLoading").modal("toggle");
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                        alert(errorThrown);
                        $("#modalMsgLoading").modal("toggle");
                    }
                });
            });


            $('body').on('click', '#btnDownloadDrawing', function () {

                if ($("#hiddenType").val() == "TDM") {
                    if ($("#hiddenTypeSub").val() == "INHOUSE_MODIFY" || $("#hiddenTypeSub").val() == "INHOUSE_REPAIR") {
                        downloadDrawingMR($("#detailOrderID").html());
                    }
                    else {
                        DownloadDrawing($("#detailJigCode").html());
                    }
                }
                else {
                    if ($("#hiddenType").val() == "NEW" || $("#hiddenType").val() == "REP") {
                        DownloadDrawing($("#detailJigCode").html());
                    }
                    else {
                        alert("You can check attach file in comment !!!");
                    }
                }



            });
            $('body').on('click', '#btnDownloadInspectionStandard', function () {
                if ($("#hiddenType").val() == "TDM") {
                    if ($("#hiddenTypeSub").val() == "INHOUSE_MODIFY" || $("#hiddenTypeSub").val() == "INHOUSE_REPAIR") {
                        downloadInspectionMR($("#detailOrderID").html());
                    }
                    else {
                        DownloadInspection($("#detailJigCode").html());
                    }
                }
                else {
                    if ($("#hiddenType").val() == "NEW" || $("#hiddenType").val() == "REP") {
                        DownloadInspection($("#detailJigCode").html());
                    }
                    else {
                        alert("You can check attach file in comment !!!");
                    }
                }

            });
            $('body').on('click', '#btnDownloadEstimateCost', function () {
                if ($("#hiddenType").val() == "TDM") {
                    if ($("#hiddenTypeSub").val() == "INHOUSE_MODIFY" || $("#hiddenTypeSub").val() == "INHOUSE_REPAIR") {
                        downloadEstimateCostMR($("#detailOrderID").html());
                    }
                    else {
                        DownloadEstimateCost($("#detailJigCode").html());
                    }
                }
                else {
                    if ($("#hiddenType").val() == "NEW" || $("#hiddenType").val() == "REP") {
                        DownloadEstimateCost($("#detailJigCode").html());
                    }
                    else {
                        alert("You can check attach file in comment !!!");
                    }
                }
            });

            $('body').on('click', '#btnDownloadOther', function () {
                DownloadOtherFile($("#detailOrderID").html());
            });

            $('body').on('click', '#lbtnCheckOrderInstrument', function () {


                if ($('#terms1').is(':checked')) {
                    if (!confirm("Are you sure")) {
                        return false;
                    }

                    var listOrderId = [];
                    listOrderId.push($("#lbOrderID1").text());
                    listOrderId.push($("#lbOrderID2").text());
                    $.ajax({
                        type: "POST",
                        url: "CheckOrder.aspx/CheckOrderInstrumentTool",
                        data: "{listOrderId: " + JSON.stringify(listOrderId) + "}",
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        beforeSend: function () {
                            $("#modalMsgLoading").modal({
                                backdrop: 'static',
                                keyboard: false
                            });
                        },
                        success: function (response) {
                            if (response.d == "OK") {
                                $("#modalDetailOrderInstrument").modal('toggle')

                                swal.fire({
                                    title: "System notification message",
                                    text: "Order checked successfully",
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
                                        bindDataWaitCheckOrderInstrument();
                                    }
                                });


                            }
                            else {
                                alert(response.d);
                            }
                            $("#modalMsgLoading").modal("toggle");
                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                            alert(errorThrown);
                            $("#modalMsgLoading").modal("toggle");
                        }
                    });
                }
                else {
                    $('#terms1').focus();
                    $("#terms1").removeAttr();
                    $('#terms1').wrap("<span></span>").parent().css({ border: "3px red solid" });
                    toastr.error("กรุณากดยอมรับเงือนไข ก่อนอนุมติคำสั่งซื้อ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            });
            $('body').on('click', '#lbtnRejectOrderInstrument', function () {


                if ($('#terms1').is(':checked')) {


                    $("#modalDetailOrderInstrument").modal('toggle');
                    Swal.fire({
                        title: "Submit your comment",
                        input: "textarea",
                        inputAttributes: {
                            autocapitalize: "off"
                        },
                        showCancelButton: true,
                        confirmButtonText: "Return",
                        showLoaderOnConfirm: true,
                        customClass: {
                            popup: 'my-custom-popup-class',
                            title: 'my-custom-title-class',
                            htmlContainer: 'my-custom-content-class'
                        }

                    }).then((result) => {
                        if (result.isConfirmed) {
                            var tempData = {};
                            $.extend(tempData, {
                                ORDER_ID: ($("#lbOrderID1").text()),
                                JIGCODE: ($("#txtJigCode").val()),
                                JIGNAME: ($("#txtJigName").val()),
                                TYPE: ($("#ddlType").val()),
                                QTY: ($("#txtQty").val()),
                                CLASSIFIER: ($("#ddlClassifier").val()),
                                PRICE: ($("#txtPrice").val()),
                                SUBLEDGER: ($("#txtSubledger").val()),
                                AMOUNT: (""),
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
                                COMMENT: (sessionStorage.Welcome + " --> " + result.value),
                                TYPE_SUB: (""),
                                SUB_QTY: $("#DDLCatOrder").val(),
                                TRANSPORT: ($("#DDLOrderBy").val()),
                                MODEL_ID: $("#DDLModelName").val(),
                                USE_FOR: $("#ddlUseFor").val()
                            });


                            var tempData2 = {};
                            $.extend(tempData2, {
                                ORDER_ID: ($("#lbOrderID2").text()),
                                JIGCODE: ($("#txtJigCode").val()),
                                JIGNAME: ($("#txtJigName").val()),
                                TYPE: ($("#ddlType").val()),
                                QTY: ($("#txtQty").val()),
                                CLASSIFIER: ($("#ddlClassifier").val()),
                                PRICE: ($("#txtPrice").val()),
                                SUBLEDGER: ($("#txtSubledger").val()),
                                AMOUNT: (""),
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
                                COMMENT: (sessionStorage.Welcome + " --> " + result.value),
                                TYPE_SUB: (""),
                                SUB_QTY: $("#DDLCatOrder").val(),
                                TRANSPORT: ($("#DDLOrderBy").val()),
                                MODEL_ID: $("#DDLModelName").val(),
                                USE_FOR: $("#ddlUseFor").val()

                            });
                            var listOrder = [];
                            listOrder.push(tempData);
                            listOrder.push(tempData2);

                            $.ajax({
                                type: "POST",
                                url: "CheckOrder.aspx/RejectOrderInstrument",
                                data: "{OrderSparePart: " + JSON.stringify(listOrder) + "}",

                                contentType: "application/json; charset=utf-8",
                                dataType: "json",

                                success: function (response) {
                                    var _data = response.d;
                                    if (_data == "true") {
                                        swal.fire({
                                            title: "System notification message",
                                            text: "Return is complete",
                                            icon: "success",
                                            dangerMode: true,
                                            confirmButtonClass: "btn-success",
                                            confirmButtonText: "OK",
                                            customClass: {
                                                popup: 'my-custom-popup-class',
                                                title: 'my-custom-title-class',
                                                htmlContainer: 'my-custom-content-class'
                                            }
                                        });

                                    }
                                    else {
                                        alert(_data);
                                    }

                                },
                                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                                    alert(errorThrown);
                                }
                            });


                        }
                    });




                } else {
                    $('#terms1').focus();
                    $("#terms1").removeAttr();
                    $('#terms1').wrap("<span></span>").parent().css({ border: "3px red solid" });
                    toastr.error("กรุณากดยอมรับเงือนไข ก่อนอนุมติคำสั่งซื้อ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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





            });
            $('body').on('click', '#btnDownloadRNE', function () {
                downloadREN('jig');
            });

        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>Order list wait check <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />

    <ul class="nav nav-tabs" role="tablist">
        <li role="presentation" class="active"><a href="#home" aria-controls="home" id="menuModel" role="tab" data-toggle="tab">Jig / Tool / FA  <span id="lbCountNew" class="badge" style="background-color: #930606; color: #ffffff">0</span></a></li>
        <li role="presentation"><a href="#profile" aria-controls="profile" role="tab" id="menuChecker" data-toggle="tab">Spare Part <span id="lbCountSpare" class="badge" style="background-color: #930606; color: #ffffff">0</span></a></li>
        <li role="presentation"><a href="#instrument" aria-controls="profile" role="tab" id="menuInstument" data-toggle="tab">Measuring Instrument  <span id="lbCountInstrument" class="badge" style="background-color: #930606; color: #ffffff">0</span></a></li>
        <li role="presentation"><a href="#part_request" aria-controls="profile" role="tab" id="menuPartRequest" data-toggle="tab">Part Request <span id="lbCountPartRequest" class="badge" style="background-color: #930606; color: #ffffff">0</span></a></li>
    </ul>
    <div class="tab-content">
        <div role="tabpanel" class="tab-pane active" id="home">
            <br />


            <div style="color: #8b0707" id="countWaitCheckOrder"></div>
            <asp:Button ID="btnExport" runat="server" Text="Excel" CssClass="btn btn-success" OnClick="btnExport_Click" />

            <div class="table-responsive">
                <table id="example" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 13px; font-weight: 400">
                    <thead>
                        <tr>
                            <th style="width: 3%"></th>
                            <th>Jig Name<i class="fa fa-sort"></i></th>
                            <th>Jig Code</th>
                            <th style="width: 5%">Qty</th>
                            <th style="width: 10%">Model</th>
                            <th style="width: 10%">Type</th>
                            <th style="width: 10%">Order Date</th>
                            <th style="width: 10%">Order By</th>
                            <th style="width: 8%"></th>


                        </tr>
                        <tr id="tbl_header1">
                            <th></th>
                            <th class="no-sort">Jig Name  </th>
                            <th class="no-sort">Jig Code </th>
                            <th class="no-sort">Qty</th>
                            <th>Model</th>
                            <th>Type</th>
                            <th style="width: 12%">Order Date</th>
                            <th class="no-sort">Order By</th>
                            <th class="no-sort"></th>


                        </tr>
                    </thead>
                </table>
            </div>
        </div>

        <div role="tabpanel" class="tab-pane" id="profile">
            <br />
            <div style="color: #8b0707" id="countWaitCheckOrderSpare"></div>

            <div class="table-responsive">
                <asp:Button ID="btnExportSpare" runat="server" Text="Excel" CssClass="btn btn-success" OnClick="btnExportSpare_Click" />
                <table id="tbCheckOrderSpare" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 13px; font-weight: 400">

                    <thead>
                        <tr>
                            <th style="width: 3%"></th>
                            <th>Jig Name<i class="fa fa-sort"></i></th>
                            <th>Jig Code</th>
                            <th style="width: 5%">Qty</th>
                            <th style="width: 10%">Model</th>
                            <th style="width: 10%">Type</th>
                            <th style="width: 8%">Order Date</th>
                            <th style="width: 10%">Order By</th>
                            <th style="width: 8%"></th>
                        </tr>
                        <tr id="tbl_header2">
                            <th></th>
                            <th class="no-sort">Jig Name  </th>
                            <th class="no-sort">Jig Code </th>
                            <th class="no-sort">Qty</th>
                            <th>Model</th>
                            <th>Type</th>
                            <th style="width: 12%">Order Date</th>
                            <th class="no-sort">Order By  </th>
                            <th class="no-sort"></th>
                        </tr>
                    </thead>
                </table>
            </div>

        </div>


        <div role="tabpanel" class="tab-pane" id="instrument">
            <br />
            <div style="color: #8b0707" id="countWaitCheckOrderInstument"></div>

            <div class="table-responsive">
                <asp:Button ID="Button1" runat="server" Text="Excel" CssClass="btn btn-success" OnClick="btnExportSpare_Click" />
                <table id="tbCheckOrderInstument" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 13px; font-weight: 400">

                    <thead>
                        <tr>
                            <th style="width: 3%"></th>
                            <th>Jig Code</th>
                            <th style="width: 5%">Qty</th>
                            <th style="width: 10%">Model</th>
                            <th style="width: 10%">Type</th>
                            <th style="width: 8%">Order Date</th>
                            <th style="width: 10%">Order By</th>
                            <th style="width: 8%"></th>
                        </tr>
                        <tr>
                            <th></th>
                            <th class="no-sort">Jig Code </th>
                            <th class="no-sort">Qty</th>
                            <th>Model</th>
                            <th>Type</th>
                            <th style="width: 12%">Order Date</th>
                            <th class="no-sort">Order By  </th>
                            <th class="no-sort"></th>
                        </tr>

                    </thead>


                </table>
            </div>

        </div>


        <div role="tabpanel" class="tab-pane" id="part_request">
            <br />
            <div style="color: #8b0707" id="countWaitCheckPartRequest"></div>
            <div class="table-responsive">
                <table id="tbPartRequest" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 13px; font-weight: 400">
                    <thead>
                        <tr>
                            <th style="width: 5%"></th>
                            <th>Issue number</th>
                            <th>PAY WC</th>
                            <th>Product group</th>
                            <th>Product type</th>
                            <th style="width: 10%"></th>
                        </tr>
                        <tr>
                            <th></th>
                            <th>Issue number</th>
                            <th>PAY WC</th>
                            <th>Product group</th>
                            <th>Product type</th>
                            <th></th>
                        </tr>
                    </thead>
                </table>
            </div>

        </div>
    </div>

    <div id="modalReject" class="modal" data-bs-focus="false">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                    <h4 class="modal-title" id="myModalLabel">Comment:<span id="txtOrderID" /></h4>
                </div>
                <div class="modal-body">
                    <textarea id="txtComment" class="form-control" name="textarea" rows="5"></textarea>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-default" data-dismiss="modal">ยกเลิก</button>
                    <button type="button" id="btnComment" class="btn btn-primary">ยืนยัน</button>
                </div>
            </div>
        </div>
    </div>

    <div id="modalRejectSpare" class="modal" data-bs-focus="false">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                    <h4 class="modal-title" id="myModalLabelSpare">Comment:<span id="txtOrderIDSpare" /></h4>
                </div>

                <div class="modal-body">
                    <textarea id="txtCommentSpare" class="form-control" name="textarea" rows="5"></textarea>

                </div>
                <div class="modal-footer">

                    <button type="button" class="btn btn-default" data-dismiss="modal">ยกเลิก</button>
                    <button type="button" id="btnCommentSpare" class="btn btn-primary">ยืนยัน</button>

                </div>
            </div>
        </div>
    </div>






    <div id="modalDetailOrder" class="modal" data-bs-focus="false">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                    <%--<span class="alert-info" style="font-weight: bold"><i class="fa fa-download"></i>Check Drawing Click-->:<a href="#" id="spanLinkDownLoad" onclick="LoadDrawing();">QC5-000-0000.pdf</a></span>--%>
                </div>

                <div class="modal-body">

                    <div class="row">
                        <div class="col-md-4">
                            <div>
                                <img alt="" src="#" id="imgDetail" height="220" data-zoom-image="images/large/image1.jpg" style="border: 2px solid #000080; width: 100%" />
                            </div>
                            <div style="text-align: center">
                                <br />
                                <a href="#" id="lbtnOrder" class="btn btn-primary" style="font-weight: bold"><span class="fa fa-check-square" style="font-size: 20px"></span>Checked </a>
                                <a href="#" id="lbtnReject" class="btn btn-default" style="font-weight: bold"><span class="fa fa-eject" style="font-size: 20px"></span>Reject</a>

                            </div>
                            <br />
                            <div class="DivOrder">
                                <b>Transport By : </b>

                                <span id="detailTransport" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b>Subledger : </b>

                                <span id="detailSubledger" style="background-color: #f6f8b2"></span>
                            </div>

                            <div class="DivOrder">
                                <b>Country : </b>
                                <span id="detailCountry" style="background-color: #f6f8b2"></span>
                            </div>

                            <div class="DivOrder">
                                <b>Free : </b>
                                <span id="detailFree" style="background-color: #f6f8b2"></span>

                            </div>
                            <div class="DivOrder">
                                <b>Modify Fixasset : </b>
                                <span id="detailFixAsset" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b>Type of work TDM : </b>
                                <span id="detailTypeOfWork" style="background-color: #f6f8b2"></span>
                            </div>

                            <div class="DivOrder">
                                <b>PartList : </b>

                                <textarea id="detailPartList" cols="30" rows="10" style="background-color: #f6f8b2"></textarea>
                                <%--<span id="detailPartList" ></span>--%>
                            </div>

                            <div class="DivOrder">
                                <b>Drawing : </b>
                                <button id="btnDownloadDrawing" type="button" class="btn btn-default btn-sm"><i class="fa fa-download"></i>Download</button>
                            </div>
                            <div class="DivOrder">
                                <b>Estimat Cost : </b>
                                <button id="btnDownloadEstimateCost" type="button" class="btn btn-default btn-sm"><i class="fa fa-download"></i>Download</button>
                            </div>
                            <div class="DivOrder">
                                <b>Inspection Stadard : </b>
                                <button id="btnDownloadInspectionStandard" type="button" class="btn btn-default btn-sm"><i class="fa fa-download"></i>Download</button>
                            </div>
                            <div class="DivOrder">
                                <b>Other : </b>
                                <button id="btnDownloadOther" type="button" class="btn btn-default btn-sm"><i class="fa fa-download"></i>Download</button>
                            </div>
                            <div class="DivOrder">
                                <b>Reason outside order : </b>
                                <label id="lbOutsideReason"></label>

                            </div>
                            <div class="DivOrder">
                                <b>Inspection : </b>
                                <span id="lbInspection" style="background-color: #f6f8b2"></span>
                            </div>
                        </div>
                        <div class="col-md-8">
                            <table style="width: 100%">
                                <tr style="background-color: #F0F8FF; border: 2px solid #000080; font-weight: bold; text-align: center">
                                    <td style="border: 2px solid #000080; width: 25%">Order 
                                    </td>
                                    <td style="border: 2px solid #000080; width: 25%">Check
                                    </td>
                                    <td style="border: 2px solid #000080; width: 25%">Approve1
                                    </td>
                                    <td style="border: 2px solid #000080; width: 25%">Approve2
                                    </td>
                                </tr>
                                <tr style="background-color: #F0F8FF; border: 2px solid #000080; text-align: center; height: 50px; vertical-align: middle">
                                    <td>
                                        <span id="lbRequest"></span>

                                        <br />
                                        <span id="lbDate"></span>
                                    </td>
                                    <td style="border: 2px solid #000080;">
                                        <span id="lbChecked"></span>
                                        <br />
                                        <span id="lbDateChecked"></span>

                                    </td>
                                    <td style="border: 2px solid #000080;">
                                        <span id="lbCheckByMrg"></span>
                                        <br />
                                        <span id="lbDateCheckByMgr"></span>

                                    </td>
                                    <td style="border: 2px solid #000080;">
                                        <span id="lbCheckByStaffMrg"></span>
                                        <br />
                                        <span id="lbDateCheckByStaffMgr"></span>

                                    </td>
                                </tr>
                            </table>
                            <div class="row">
                                <h4 style="color: #d9534f">ข้อตกลงและเงื่อนไข</h4>
                                <div class="input-group">
                                    <input type="checkbox" id="terms" />
                                    <label for="terms">ฉันยอมรับข้อกำหนดของระบบ และยืนยันข้อมูลการสั่งซื้อ(Order) Jig/Tool</label>
                                </div>
                            </div>
                            <div class="DivOrder" id="divUrgent">
                                <b style="color: #ff0000">Urgent : </b>
                                <label id="lbUrgent">No</label>

                                <textarea id="urgentReason" style="width: 500px" class="form-control" readonly></textarea>

                            </div>
                            <div class="DivOrder">
                                <b>OrderID/รหัสสั่งซื้อ :</b>
                                <span id="detailOrderID" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b>Jig Code :</b>
                                <span id="detailJigCode" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b>Jig Name :</b>
                                <span id="detailJigName" style="background-color: #f6f8b2"></span>

                            </div>
                            <div class="DivOrder">
                                <b>Rev. : </b>
                                <span id="detailRev" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Model : </b>
                                <span id="detailModelId" style="background-color: #f6f8b2"></span>

                            </div>

                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Budget Name : </b>
                                <span id="detailModel" style="background-color: #f6f8b2"></span>

                            </div>

                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Budget Code : </b>
                                <span id="detailBudget" style="background-color: #f6f8b2"></span>
                            </div>

                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Phase : </b>
                                <span id="detailPHASE" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Type : </b>
                                <input type="hidden" id="hiddenTypeSub" />
                                <input type="hidden" id="hiddenType" />
                                <span id="detailType" style="background-color: #f6f8b2"></span><span id="detailSubType" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Qty : </b>
                                <span id="detailQty" style="background-color: #f6f8b2"></span>
                                <%--&nbsp;/          <span id="detailPiece" style="background-color:#f6f8b2"></span>  Piece--%>
                            </div>


                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Classifier : </b>
                                <span id="detailClassifier" style="background-color: #f6f8b2"></span>
                            </div>


                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span>Design Cost : </b>
                                <span style="background-color: #f6f8b2" id="detailDesignCost"></span>

                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span>Estimate Price : </b>
                                <span id="detailPrice" style="background-color: #f6f8b2"></span>
                                <%--      <span id="spanEstCostFile">
                                    <a href="#" onclick="downloadFileEstCost();">Download file Click </a>

                                </span>--%>
                                <input type="hidden" id="fileEstCost" />
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Currency : </b>

                                <span id="detailCurrency" style="background-color: #f6f8b2"></span>

                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px"><span style="color: #ff0000">*</span> Measuring Instrument : </b>
                                <label id="lbInstrument" style="background-color: #f6f8b2"></label>
                                &nbsp&nbsp&nbsp
                                <a href="#" id="btnDownloadRNE"><i class="fa fa-download"></i>Download RNE File</a>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Amount : </b>
                                <span id="detailAmount" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Delivery Date : </b>
                                <span id="detailDelDate" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Debug Date : </b>
                                <span id="detailDebugDate" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Sending Date : </b>
                                <span id="detailSendingDate" style="background-color: #f6f8b2"></span>
                            </div>

                            <div class="DivOrder" style="display: none">
                                <b>Supplier Target  1: </b>

                                <span id="detailT" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder" style="display: none">
                                <b>Supplier Target  2: </b>
                                <span id="detailT1" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder" style="display: none">
                                <b>Supplier Target  3: </b>
                                <span id="detailT2" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder" style="display: none">
                                <b>Vendor Actual : </b>

                                <span id="detailSupplier" style="background-color: #f6f8b2"></span>

                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Request : </b>
                                <span id="detailReq" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Use : </b>

                                <span id="detailUse" style="background-color: #f6f8b2"></span>

                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Pay : </b>

                                <span id="detailPay" style="background-color: #f6f8b2;"></span>
                            </div>
                            <%--   <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span>Inspection file : </b>

                                <span id="spanInsFile">
                                    <a href="#" onclick="downloadFileInspection();">Download file Click </a>

                                </span>
                                <input type="hidden" id="fileIns" />
                            </div>--%>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Price of supp. : </b>

                                <span id="detailPriceOfSupp" style="background-color: #f6f8b2;"></span>

                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> 3D Model : </b>
                                <span id="detail3DModel" style="background-color: #f6f8b2;"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> ประเภทสินค้า : </b>
                                <span id="detailProdCategory" style="background-color: #f6f8b2;"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> รายละเอียดสินค้า : </b>
                                <span id="detailProdDetail" style="background-color: #f6f8b2;"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> หน้าที่ของสินค้า :  </b>
                                <span id="detailProdFunction" style="background-color: #f6f8b2;"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> ขั้นตอนการใช้งาน : </b>
                                <span id="detailProdStep" style="background-color: #f6f8b2;"></span>
                            </div>

                        </div>

                    </div>

                    <table style="width: 100%">
                        <tr>

                            <td colspan="2">

                                <div class="DivOrder">
                                    <b>Remark for attach champ: : </b>

                                    <textarea style="background-color: #f6f8b2;" class="form-control" rows="5" id="detailRemark"></textarea>
                                </div>
                            </td>
                        </tr>

                        <tr>

                            <td colspan="2" class="DivOrder">
                                <b>Comment for japan member : </b>
                                <textarea style="background-color: #f6f8b2;" class="form-control" rows="5" id="txtReadComment"></textarea>
                            </td>
                        </tr>
                    </table>

                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>

    <div id="modalDetailOrderSpare" class="modal" data-bs-focus="false">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                    <%--<span class="alert-info" style="font-weight: bold"><i class="fa fa-download"></i>Check Drawing Click-->:<a href="#" id="spanLinkDownLoad" onclick="LoadDrawing();">QC5-000-0000.pdf</a></span>--%>
                </div>

                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-4">

                            <div style="border: 2px solid #000000; height: 225px">
                                <img alt="" src="#" id="imgDetailSpare" style="width: 100%" height="220" data-zoom-image="images/large/image1.jpg" class="w3-border w3-round-medium" />
                            </div>
                            <div style="text-align: center; vertical-align: text-top">


                                <br />

                                <a href="#" id="lbtnOrderSpare" class="btn btn-primary" style="font-weight: bold"><span class="fa fa-check-square" style="font-size: 20px"></span>Checked </a>
                                <a href="#" id="lbtnRejectSpare" class="btn btn-default" style="font-weight: bold"><span class="fa fa-eject" style="font-size: 20px"></span>Reject</a>

                            </div>

                            <br />
                            <div class="DivOrder">
                                <b>Transport By : </b>

                                <span id="detailTransportSpare" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b>Subledger : </b>

                                <span id="detailSubledgerSpare" style="background-color: #f6f8b2"></span>
                            </div>

                            <div class="DivOrder">
                                <b>Country : </b>
                                <span id="detailCountrySpare" style="background-color: #f6f8b2"></span>
                            </div>

                            <div class="DivOrder">
                                <b>Free : </b>
                                <span id="detailFreeSpare" style="background-color: #f6f8b2"></span>

                            </div>
                            <div class="DivOrder">
                                <b>Modify Fixasset : </b>
                                <span id="detailFixAssetSpare" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b>Category Order : </b>
                                <br />
                                <span id="detailCatgory" style="background-color: #f6f8b2"></span>

                            </div>
                            <div class="DivOrder">
                            </div>
                            <div class="DivOrder" style="display: none">
                                <b>PartList : </b>

                                <textarea id="detailPartListSpare" cols="30" rows="10" style="background-color: #f6f8b2"></textarea>
                                <%--<span id="detailPartList" ></span>--%>
                            </div>
                        </div>
                        <div class="col-md-8">
                            <table style="width: 100%">
                                <tr style="background-color: #F0F8FF; border: 2px solid #000080; font-weight: bold; text-align: center">
                                    <td style="border: 2px solid #000080; width: 25%">Order 
                                    </td>
                                    <td style="border: 2px solid #000080; width: 25%">Check
                                    </td>
                                    <td style="border: 2px solid #000080; width: 25%">Approve1
                                    </td>
                                    <td style="border: 2px solid #000080; width: 25%">Approve2
                                    </td>
                                </tr>
                                <tr style="background-color: #F0F8FF; border: 2px solid #000080; text-align: center; height: 50px; vertical-align: middle">
                                    <td>
                                        <span id="lbRequestSpare"></span>

                                        <br />
                                        <span id="lbDateSpare"></span>
                                    </td>
                                    <td style="border: 2px solid #000080;">
                                        <span id="lbCheckedSpare"></span>
                                        <br />
                                        <span id="lbDateCheckedSpare"></span>

                                    </td>
                                    <td style="border: 2px solid #000080;">
                                        <span id="lbCheckSpareByMrg"></span>
                                        <br />
                                        <span id="lbDateCheckSpareByMgr"></span>

                                    </td>
                                    <td style="border: 2px solid #000080;">
                                        <span id="lbCheckSpareByStaffMrg"></span>
                                        <br />
                                        <span id="lbDateCheckSpareByStaffMgr"></span>

                                    </td>
                                </tr>
                            </table>
                            <div class="row">
                                <h4 style="color: #d9534f">ข้อตกลงและเงื่อนไข</h4>
                                <div class="input-group">
                                    <input type="checkbox" id="termsSpare" />
                                    <label for="terms">ฉันยอมรับข้อกำหนดของระบบ และยืนยันข้อมูลการสั่งซื้อ(Order) Jig/Tool</label>
                                </div>
                            </div>
                            <br />
                            <div class="DivOrder">
                                <b>OrderID/รหัสสั่งซื้อ :</b>

                                <span id="detailOrderIDSpare" style="background-color: #f6f8b2"></span>

                            </div>
                            <div class="DivOrder">
                                <b>Jig Code :</b>

                                <span id="detailJigCodeSpare" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b>Jig Name :</b>
                                <span id="detailJigNameSpare" style="background-color: #f6f8b2"></span>

                            </div>
                            <div class="DivOrder" style="display: none">
                                <b>Rev. : </b>
                                <span id="detailRevSpare" style="background-color: #f6f8b2"></span>
                            </div>

                            <div class="DivOrder">
                                <b>Model : </b>
                                <span id="detailModelIdSpare" style="background-color: #f6f8b2"></span>
                            </div>

                            <div id="DivBGName" style="display: none">
                                <div class="DivOrder">
                                    <b><span style="color: #ff0000">*</span> Budget Name : </b>
                                    <span id="detailModelSpare" style="background-color: #f6f8b2"></span>

                                </div>

                                <div class="DivOrder">
                                    <b><span style="color: #ff0000">*</span> Budget : </b>
                                    <span id="detailBudgetSpare" style="background-color: #f6f8b2"></span>
                                </div>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Phase : </b>
                                <span id="detailPHASESpare" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Type : </b>

                                <span id="detailTypeSpare" style="background-color: #f6f8b2"></span>
                                <%--<span id="detailSubType" style="background-color: #f6f8b2"></span>--%>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Qty : </b>
                                <span id="detailQtySpare" style="background-color: #f6f8b2"></span>
                                <%--&nbsp;/          <span id="detailPiece" style="background-color:#f6f8b2"></span>  Piece--%>
                            </div>


                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Classifier : </b>
                                <span id="detailClassifierSpare" style="background-color: #f6f8b2"></span>
                            </div>

                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span>Estimate Price : </b>
                                <span id="detailPriceSpare" style="background-color: #f6f8b2"></span>

                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Currency : </b>

                                <span id="detailCurrencySpare" style="background-color: #f6f8b2"></span>

                            </div>

                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Amount : </b>
                                <span id="detailAmountSpare" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Delivery Date : </b>
                                <span id="detailDelDateSpare" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Debug Date : </b>
                                <span id="detailDebugDateSpare" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Sending Date : </b>
                                <span id="detailSendingDateSpare" style="background-color: #f6f8b2"></span>
                            </div>

                            <div class="DivOrder">
                                <b>Brand Name : </b>

                                <span id="detailSupplierSpare" style="background-color: #f6f8b2"></span>

                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Request : </b>
                                <span id="detailReqSpare" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Use : </b>

                                <span id="detailUseSpare" style="background-color: #f6f8b2"></span>

                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Pay : </b>

                                <span id="detailPaySpare" style="background-color: #f6f8b2;"></span>
                            </div>
                        </div>
                        <div class="col-md-12"></div>
                    </div>


                    <table style="width: 100%">
                        <tr>

                            <td colspan="2">

                                <div class="DivOrder">
                                    <b>Remark for attach champ: : </b>

                                    <textarea style="background-color: #f6f8b2;" class="form-control" rows="5" id="detailRemarkSpare"></textarea>
                                </div>
                            </td>
                        </tr>

                        <tr>

                            <td colspan="2" class="DivOrder">
                                <b>Comment for japan member : </b>
                                <textarea style="background-color: #f6f8b2;" class="form-control" rows="5" id="txtReadCommentSpare"></textarea>
                            </td>
                        </tr>
                    </table>

                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>

    <div id="modalDetailOrderInstrument" class="modal" data-bs-focus="false">
        <div class="modal-dialog modal-lg" style="width: 99%">
            <div class="modal-content">
                <div class="modal-header">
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
                                    <div style="font-size: 30px; vertical-align: text-bottom;">
                                        <button type="button" id="lbtnCheckOrderInstrument" class="btn btn-primary" style="font-weight: bold"><span class="fa fa-check-square" style="font-size: 20px"></span>Checked </button>
                                        <button type="button" id="lbtnRejectOrderInstrument" class="btn btn-default" style="font-weight: bold"><span class="fa fa-eject" style="font-size: 20px"></span>Reject</button>
                                    </div>
                                    <br />
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Transport By : </b>
                                        <%-- <select id="DDLOrderBy" style="width: 130px">
                                          <option value="0">--- กรุณาเลือก ---</option>
                                          <option value="AIR">AIR</option>
                                          <option value="OCEAN">OCEAN</option>
                                          <option value="TRUCK">TRUCK</option>
                                      </select>--%>
                                        <label id="lbTransport" style="background-color: #f6f8b2">AIR</label>


                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Subledger : </b>
                                        <%--<input id="txtSubledger1" style="width: 100px" type="text" onkeyup="checkBG();" />--%>
                                        <label id="lbSubledger1" style="background-color: #f6f8b2"></label>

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
                                        <textarea id="txtFixAsset" type="text" style="width:100%" ></textarea>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Category Order : </b>

                                        <%--   <select id="DDLCatOrder" style="width: 120px">
                                          <option value="0">กรุณาเลือก</option>
                                          <option>C-Catalog</option>
                                          <option>Z-Order</option>
                                          <option>Misumi</option>
                                          <option>Jig</option>
                                          <option>SUS Catalog</option>


                                      </select>--%>
                                        <label id="lbCategoryOrder1" style="background-color: #f6f8b2"></label>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Request : </b>

                                        <%-- <select id="ddlReq">
                                      </select>--%>

                                        <label id="lbReq1" style="background-color: #f6f8b2"></label>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Use : </b>
                                        <%--  <select id="ddlUse">
                                      </select>--%>

                                        <label id="lbUse1" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Pay : </b>
                                        <%--  <select id="ddlPay">
                                      </select>--%>
                                        <label id="lbPay1" style="background-color: #f6f8b2"></label>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Use for : </b>
                                        <%--  <select id="ddlUseFor">
                                          <option value="0">Please select </option>
                                          <option>Jig_Tool</option>
                                          <option>FA_Machine</option>
                                          <option>AGV</option>
                                          <option>Ink_Head</option>
                                          <option>Media</option>
                                      </select>--%>

                                        <label id="lbUseFor1" style="background-color: #f6f8b2"></label>

                                    </div>
                                    <br />
                                </div>
                                <div class="col-md-8">
                                    <table style="width: 100%">
                                        <tr style="background-color: #F0F8FF; border: 2px solid #000080; font-weight: bold; text-align: center">
                                            <td style="border: 2px solid #000080; width: 25%">Order 
                                            </td>
                                            <td style="border: 2px solid #000080; width: 25%">Check
                                            </td>
                                            <td style="border: 2px solid #000080; width: 25%">Approve1
                                            </td>
                                            <td style="border: 2px solid #000080; width: 25%">Approve2
                                            </td>
                                        </tr>
                                        <tr style="background-color: #F0F8FF; border: 2px solid #000080; text-align: center; height: 50px; vertical-align: middle">
                                            <td>
                                                <label id="lbRequestInstrument"></label>

                                                <br />
                                                <label id="lbDateInstrument"></label>
                                            </td>
                                            <td style="border: 2px solid #000080;">
                                                <label id="lbCheckedInstrument"></label>
                                                <br />
                                                <label id="lbDateCheckedInstrument"></label>

                                            </td>
                                            <td style="border: 2px solid #000080;">
                                                <label id="lbCheckInstrumentByMrg"></label>
                                                <br />
                                                <label id="lbDateCheckInstrumentByMgr"></label>

                                            </td>
                                            <td style="border: 2px solid #000080;">
                                                <label id="lbCheckInstrumentByStaffMrg"></label>
                                                <br />
                                                <label id="lbDateCheckInstrumentByStaffMgr"></label>

                                            </td>
                                        </tr>
                                    </table>
                                    <div class="row">
                                        <h4 style="color: #d9534f">ข้อตกลงและเงื่อนไข</h4>
                                        <div class="input-group">
                                            <input type="checkbox" id="terms1" />
                                            <label for="terms">ฉันยอมรับข้อกำหนดของระบบ และยืนยันข้อมูลการสั่งซื้อ(Order Jig/Tool)</label>
                                        </div>
                                    </div>
                                    <div class="alert alert-success" role="alert" id="success_message">
                                        Order instrument tool
                                      <i class="fa fa-bell"></i><b>Please check data</b>
                                    </div>
                                    <div class="DivOrder">
                                        <b>OrderID/รหัสสั่งซื้อ :</b>
                                        <label id="lbOrderID1" style="background-color: #f6f8b2"></label>


                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Tool Code : </b>
                                        <%--<input id="txtJigCode" type="text" style="width: 400px" onkeyup="KeyJigCode(event);" />--%>
                                        <label id="lbJigCode1" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Tool Name : </b>
                                        <%--<input id="txtJigName" type="text" style="width: 400px" onkeyup="KeyJigName(event);" />--%>
                                        <label id="lbJigName1" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">

                                        <b style="font-size: 14px; float: left"><span style="color: #ff0000">*</span> Model :  </b>

                                        <%-- <select id="DDLModelName">
                                          <option></option>
                                      </select>--%>

                                        <label id="lbModelName1" style="background-color: #f6f8b2">F49</label>
                                    </div>


                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Phase : </b>
                                        <%--  <select id="DDLPHASE">
                                          <option value="0">กรุณาเลือก</option>
                                          <option>MT1</option>
                                          <option>MT2</option>
                                          <option>MP</option>
                                      </select>--%>
                                        <label id="lbPhase1" style="background-color: #f6f8b2"></label>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Type : </b>
                                        <%--  <select id="ddlType">
                                          <option>Instrument</option>
                                      </select>--%>
                                        <label id="lbTypeOrder1" style="background-color: #f6f8b2">Instrument</label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Qty : </b>
                                        <%--<input id="txtQty" min="0" step="1" onkeyup="KeyQty(event)" maxlength="4" type="number" style="width: 150px">--%>&nbsp;
                                        <label id="lbQty1" style="background-color: #f6f8b2">1</label>
                                    </div>

                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Classifier : </b>
                                        <%-- <select id="ddlClassifier">
                                          <option value="0">กรุณาเลือก</option>
                                          <option value="SET">SET</option>
                                          <option value="PCS">PCS</option>
                                          <option value="SHT">SHT</option>
                                          <option value="RL">RL</option>
                                          <option value="PK">PK</option>
                                      </select>--%>
                                        <label id="lbClassifier1" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Price : </b>
                                        <%--     <input id="txtPrice" onkeypress="return isNumberKey(event)" onkeyup="SetDelay(event);" type="text" style="width: 150px">
                                      &nbsp; ตัวเลขเท่านั้น--%>
                                        <label id="lbPrice1" style="background-color: #f6f8b2"></label>
                                        KTB
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Currency : </b>
                                        <%-- <select id="DDLCurrency">
                                      </select>--%>

                                        <label id="lbCurrency1" style="background-color: #f6f8b2"></label>

                                    </div>

                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Amount : </b>
                                        <%--   <input id="txtAmount" type="text" readonly="readonly" />--%>
                                        <label id="lbAmount1" style="background-color: #f6f8b2"></label>
                                        KTB
                                    </div>
                                    <div id="DivBGName1">
                                        <div class="DivOrder">
                                            <b style="font-size: 14px"><span style="color: #ff0000">*</span> Budget Name : </b>

                                            <%--   <select id="DDLModel">
                                              <option></option>
                                          </select>--%>

                                            <label id="lbBGName1" style="background-color: #f6f8b2"></label>

                                        </div>
                                        <div class="DivOrder">
                                            <b style="font-size: 14px"><span style="color: #ff0000">*</span> Budget : </b>
                                            <%--  <select id="ddlBudget">
                                              <option></option>
                                          </select>--%>
                                            <label id="lbBGCode1" style="background-color: #f6f8b2"></label>
                                        </div>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Delivery Date : </b>
                                        <label id="lbDelDate1" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Debug Date : </b>
                                        <label id="lbDebugDate1" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Sending Date : </b>
                                        <label id="lbSendingDate1" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Brand Name:</b>
                                        <label id="lbVenderName1" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">RNE Attach :</b>
                                        <a href="#" onclick="downloadREN('instrument');">Download Cick</a>
                                    </div>

                                </div>
                                <div class="col-md-12">
                                    <b style="font-size: 14px">Note to Buyer: </b>
                                    <textarea id="txtRemark1" rows="6" class="form-control" placeholder="Comment English Only for attach champ"> </textarea>
                                </div>
                                <div class="col-md-12">
                                    <b style="font-size: 14px">Note to Supervisor: </b>
                                    <textarea class="form-control" rows="5" id="txtComment1" placeholder="Comment English Only for japan member"></textarea>
                                </div>
                            </div>


                        </div>
                        <div class="col-md-6 col-sm-12">
                            <div class="row">
                                <div class="col-md-4">
                                    <div style="border: 2px solid #000000; height: 225px;">

                                        <img alt="" src="../../images/Certificate.jpg" id="Image12" style="width: 100%" height="220" data-zoom-image="" class="w3-border w3-round-medium" />

                                    </div>
                                    <div style="height: 95px"></div>

                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Subledger : </b>
                                        <label id="lbSubledger2" style="background-color: #f6f8b2"></label>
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
                                        <label id="lbCategoryOrder2" style="background-color: #f6f8b2"></label>


                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Request : </b>
                                        <label id="lbReq2" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Use : </b>

                                        <label id="lbUse2" style="background-color: #f6f8b2"></label>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Pay : </b>
                                        <label id="lbPay2" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Use for : </b>
                                        <label id="lbUseFor2" style="background-color: #f6f8b2"></label>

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
                                    <div style="height: 140px"></div>
                                    <div class="alert alert-success" role="alert" id="success_message2">Order Certificate <i class="fa fa-bell"></i><b>กรุณากรอกข้อมูลให้ครบถ้วนก่อนนะครับ</b></div>
                                    <div class="DivOrder">
                                        <b>OrderID/รหัสสั่งซื้อ :</b>
                                        <label id="lbOrderID2" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Tool Code : </b>
                                        <label id="lbJigCode2" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Tool Name : </b>
                                        <label id="lbJigName2" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">

                                        <b style="font-size: 14px; float: left"><span style="color: #ff0000">*</span> Model :  </b>
                                        <label id="lbModelName2" style="background-color: #f6f8b2">F42</label>

                                    </div>


                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Phase : </b>
                                        <label id="lbPhase2" style="background-color: #f6f8b2">MT1</label>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Type : </b>
                                        <label id="lbType1" style="background-color: #f6f8b2">Instrument</label>


                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Qty : </b>
                                        <label id="lbQty2" style="background-color: #f6f8b2"></label>
                                    </div>

                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Classifier : </b>
                                        <label id="lbClassifier2" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Price : </b>
                                        <label id="lbPrice2" style="background-color: #f6f8b2"></label>
                                        KTB
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Currency : </b>
                                        <label id="lbCurrency2" style="background-color: #f6f8b2"></label>
                                    </div>

                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Amount : </b>
                                        <label id="lbAmount2" style="background-color: #f6f8b2"></label>
                                        KTB
                                    </div>
                                    <div id="DivBGName2">
                                        <div class="DivOrder">
                                            <b style="font-size: 14px"><span style="color: #ff0000">*</span> Budget Name : </b>
                                            <label id="lbBGName2" style="background-color: #f6f8b2"></label>

                                        </div>
                                        <div class="DivOrder">
                                            <b style="font-size: 14px"><span style="color: #ff0000">*</span> Budget : </b>
                                            <label id="lbBGCode2" style="background-color: #f6f8b2"></label>
                                        </div>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Delivery Date : </b>
                                        <label id="lbDelDate2" style="background-color: #f6f8b2"></label>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Debug Date : </b>
                                        <label id="lbDebugDate2" style="background-color: #f6f8b2"></label>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Sending Date : </b>
                                        <label id="lbSendingDate2" style="background-color: #f6f8b2"></label>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Brand Name:</b>
                                        <label id="lbVenderName2" style="background-color: #f6f8b2"></label>
                                    </div>

                                </div>
                                <%--    <div class="col-md-12">
                   <b style="font-size: 14px">Note to Buyer: </b>
                   <textarea id="txtRemark2" rows="6" class="form-control" placeholder="Comment English Only for attach champ"> </textarea>
               </div>
               <div class="col-md-12">
                   <b style="font-size: 14px">Note to Supervisor: </b>
                   <textarea class="form-control" rows="5" id="txtComment2" placeholder="Comment English Only for japan member"></textarea>
               </div>--%>
                            </div>


                        </div>
                    </div>




                </div>

            </div>
        </div>
    </div>

    <div id="modalDetailRequestPart" class="modal" data-bs-focus="false">
        <div class="modal-dialog modal-lg" style="width: 98%">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>

                <div class="modal-body">

                    <div>
                        <div class="row" style="border: double 1px #808080; padding: 5px">
                            <div class="col-md-3">
                                <div class="form-group row" style="text-align: right">
                                    <label for="staticEmail" class="col-sm-4 col-form-label">Issue Number :</label>
                                    <div class="col-sm-8">
                                        <input type="text" class="form-control" id="txtIssueNumber" readonly />
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <textarea rows="5" id="txtCommentReject" class="form-control" placeholder="Reason for reject"></textarea>
                            </div>
                            <div class="col-md-6">
                                <table style="width: 100%; font-size: 13px; font-weight: bold; text-align: center" class="table table-bordered table-responsive">
                                    <tr>
                                        <th style="width: 25%">Approve2</th>
                                        <th style="width: 25%">Approve1</th>
                                        <th style="width: 25%">Check</th>
                                        <th style="width: 25%">Prepare</th>
                                    </tr>
                                    <tr>
                                        <td></td>
                                        <td></td>
                                        <td>
                                            <button type="button" id="btnCheckRepuestPart" class="btn btn-primary"><i class="fa fa-save"></i>Checked </button>
                                            <button type="button" id="btnRejectRepuestPart" class="btn btn-danger"><i class="fa fa-eject"></i>Reject </button>
                                        </td>
                                        <td>
                                            <label id="lbCheckBy">
                                                Anek<br />
                                                2023-01-12</label>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </div>

                        <div class="row" style="border: double 1px #808080; padding: 5px">

                            <div class="col-md-6">
                                <div class="form-group row" style="text-align: right">
                                    <label for="staticEmail" class="col-sm-3 col-form-label">Pay WC :</label>
                                    <div class="col-sm-3">
                                        <input type="text" class="form-control" id="txtPayWC" readonly />
                                    </div>
                                </div>
                                <div class="form-group row" style="text-align: right">
                                    <label for="inputPassword" class="col-sm-3 col-form-label">Product Group :</label>
                                    <div class="col-sm-4">
                                        <input type="text" class="form-control" id="txtProductGroup" readonly />
                                    </div>
                                </div>
                                <div class="form-group row" style="text-align: right">
                                    <label for="inputPassword" class="col-sm-3 col-form-label">Type :</label>
                                    <div class="col-sm-4">
                                        <input type="text" class="form-control" id="txtProductType" readonly />
                                    </div>
                                </div>
                                <div class="form-group row" style="text-align: right">
                                    <label for="inputPassword" class="col-sm-3 col-form-label">Purpose :</label>
                                    <div class="col-sm-9">
                                        <textarea id="txtPurpose" rows="5" class="form-control" readonly></textarea>
                                    </div>
                                </div>

                            </div>
                            <div class="col-md-6">
                                <div class="form-group row" style="text-align: right">
                                    <label for="staticEmail" class="col-sm-3 col-form-label">Supplier :</label>
                                    <div class="col-sm-1">
                                        <input type="checkbox" name="supplier" id="checkboxSupplier" class="checkbox checkbox-inline" />
                                    </div>
                                </div>

                                <div class="form-group row" style="text-align: right">
                                    <label for="staticEmail" class="col-sm-3 col-form-label">Model :</label>
                                    <div class="col-sm-5">
                                        <input type="text" class="form-control" id="txtModel" readonly />
                                    </div>
                                </div>
                                <div class="form-group row" style="text-align: right">
                                    <label for="inputPassword" class="col-sm-3 col-form-label">Need date :</label>
                                    <div class="col-sm-5">
                                        <input id="txtNeedDate" type="text" class="form-control" readonly />
                                    </div>
                                </div>
                            </div>


                        </div>

                        <div class="row" style="border: double 1px #808080; padding: 5px">

                            <%--  <div class="col-md-2">
                                 <div class="form-group row" style="text-align: right">

                                     <div class="col-sm-2">
                                         <button type="button" id="addRow" class="btn btn-primary"><i class="fa fa-plus-circle"></i>Add Part  </button>
                                     </div>
                                 </div>

                             </div>--%>
                            <div class="col-md-3">
                                <div class="form-group row" style="text-align: right">
                                    <label for="staticEmail" class="col-sm-3 col-form-label">Subledger :</label>
                                    <div class="col-sm-5">
                                        <input id="txtSubledger" readonly type="text" class="form-control" />
                                    </div>
                                </div>

                            </div>
                            <div class="col-md-4">
                                <div class="form-group row" style="text-align: right">
                                    <label for="staticEmail" class="col-sm-3 col-form-label">Amount :</label>
                                    <div class="col-sm-5">
                                        <input id="txtSumAmount" readonly type="text" class="form-control" />
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-12">




                                <table id="tbRequestPartList" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px">
                                    <thead>
                                        <tr>
                                            <th>Part No </th>
                                            <th>Part Name</th>
                                            <th>Dim</th>
                                            <th>Process</th>
                                            <th>Qty</th>
                                            <th>Unit Price[THB]</th>
                                            <th>Sum Price[THB]</th>

                                        </tr>

                                    </thead>


                                </table>
                            </div>

                        </div>
                        <div class="row" style="border: double 1px #808080; padding: 5px">
                            <div class="col-md-12">
                                <h4>Distribution</h4>
                            </div>
                            <div class="col-md-2">
                                <div class="form-check">
                                    <input type="checkbox" value="PAD-HT" class="form-check-input" name="checkbox" id="checkboxPAD-HT">
                                    <label class="form-check-label" for="exampleCheck1">PAD-HT</label>
                                </div>
                                <div class="form-check">
                                    <input type="checkbox" value="PAD-RA" name="checkbox" class="form-check-input" id="checkboxPAD-RA">
                                    <label class="form-check-label" for="exampleCheck1">PAD-RA</label>
                                </div>
                                <div class="form-check">
                                    <input type="checkbox" value="PC" name="checkbox" class="form-check-input" id="checkboxPC">
                                    <label class="form-check-label" for="exampleCheck1">PC</label>
                                </div>
                            </div>
                            <div class="col-md-2">
                                <div class="form-check">
                                    <input type="checkbox" value="ITC-HT" class="form-check-input" name="checkbox" id="checkboxITC-HT">
                                    <label class="form-check-label" for="exampleCheck1">ITC-HT</label>
                                </div>
                                <div class="form-check">
                                    <input type="checkbox" value="ITC-RA" class="form-check-input" name="checkbox" id="checkboxITC-RA">
                                    <label class="form-check-label" for="exampleCheck1">ITC-RA</label>
                                </div>

                            </div>
                            <div class="col-md-2">
                                <div class="form-check">
                                    <input type="checkbox" value="DBC-HT" class="form-check-input" name="checkbox" id="checkboxDBC-HT">
                                    <label class="form-check-label" for="exampleCheck1">DBC-HT</label>
                                </div>
                                <div class="form-check">
                                    <input type="checkbox" value="DBC-RA" class="form-check-input" name="checkbox" id="checkboxDBC-RA">
                                    <label class="form-check-label" for="exampleCheck1">DBC-RA</label>
                                </div>
                            </div>
                            <div class="col-md-2">
                                <div class="form-check">
                                    <input type="checkbox" value="PUR-1" class="form-check-input" name="checkbox" id="checkboxPUR-1">
                                    <label class="form-check-label" for="exampleCheck1">PUR-1</label>
                                </div>
                                <div class="form-check">
                                    <input type="checkbox" value="PUR-2" class="form-check-input" name="checkbox" id="checkboxPUR-2">
                                    <label class="form-check-label" for="exampleCheck1">PUR-2</label>
                                </div>
                                <div class="form-check">
                                    <input type="checkbox" value="PUR-3" class="form-check-input" name="checkbox" id="checkboxPUR-3">
                                    <label class="form-check-label" for="exampleCheck1">PUR-3</label>
                                </div>
                            </div>
                            <div class="col-md-2">
                                <div class="form-check">
                                    <input type="checkbox" value="MO-HT" class="form-check-input" name="checkbox" id="checkboxMO-HT">
                                    <label class="form-check-label" for="exampleCheck1">MO-HT</label>
                                </div>
                                <div class="form-check">
                                    <input type="checkbox" value="MO-RA" class="form-check-input" name="checkbox" id="checkboxMO-RA">
                                    <label class="form-check-label" for="exampleCheck1">MO-RA</label>
                                </div>
                                <div class="form-check">
                                    <input type="checkbox" value="OTHER" class="form-check-input" name="checkbox" id="checkboxOTHER">
                                    <label class="form-check-label" for="exampleCheck1">OTHER</label>
                                </div>

                            </div>
                            <div class="col-md-2">
                                <div class="form-check">
                                    <input type="checkbox" value="MFG1-HT" class="form-check-input" name="checkbox" id="checkboxMFG1-HT">
                                    <label class="form-check-label" for="exampleCheck1">MFG1-HT</label>
                                </div>
                                <div class="form-check">
                                    <input type="checkbox" value="MFG1-RA" class="form-check-input" name="checkbox" id="checkboxMFG1-RA">
                                    <label class="form-check-label" for="exampleCheck1">MFG1-RA</label>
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

    <div id="modalMsgLoading" class="modal" data-bs-focus="false">
        <div class="modal-dialog">
            <div class="modal-content" style="text-align: center">
                <br />
                <img alt="" src="../../images/loading/load.gif" width="250" height="250" />
                <br />
            </div>
        </div>
    </div>
    <%--<asp:GridView ID="GridView1" runat="server"></asp:GridView>--%>
    <asp:GridView ID="GridViewNew" runat="server" AutoGenerateColumns="false">
        <HeaderStyle ForeColor="#ffffff" BackColor="#1e1e1e" />
        <Columns>
            <asp:BoundField DataField="ORDER_ID" HeaderText="ORDER_ID" />
            <asp:BoundField DataField="MODEL" HeaderText="Model" />

            <asp:BoundField DataField="JIG_NAME" HeaderText="JigName" />
            <asp:BoundField DataField="JIG_CODE" HeaderText="JigCode" />

            <asp:BoundField DataField="REV" HeaderText="Rev" />
            <asp:BoundField DataField="PHASE" HeaderText="Phase" />
            <asp:BoundField DataField="TYPE" HeaderText="Type" />
            <asp:BoundField DataField="TYPE_SUB" HeaderText="Type Sub" />
            <asp:BoundField DataField="QTY" HeaderText="Q'ty" />
            <asp:BoundField DataField="CLASSIFIER" HeaderText="Classifier" />
            <asp:BoundField DataField="ORDERBY" HeaderText="Order By" />
            <asp:BoundField DataField="PRNUMBER" HeaderText="PR Number" />
            <asp:BoundField DataField="PONUMBER" HeaderText="PO Number" />
            <asp:BoundField DataField="DATEORDER" HeaderText="Order Date" />
            <asp:BoundField DataField="CHECKORDERDATE" HeaderText="J4 Check Date" />
            <asp:BoundField DataField="ORDERED_DATE" HeaderText="PO Issued" />
            <asp:BoundField DataField="NEED_BY_DATE" HeaderText="Need by date" />
            <asp:BoundField DataField="DELDATE" HeaderText="Del Date" />
            <asp:BoundField DataField="PROMISED_DATE" HeaderText="Promiss Date" />
            <asp:BoundField DataField="BUDGET" HeaderText="Budget Code" />
            <asp:BoundField DataField="PAY" HeaderText="Pay" />
            <asp:BoundField DataField="USE" HeaderText="Use" />
            <asp:BoundField DataField="STATUS" HeaderText="Status" />
            <asp:BoundField DataField="SUP_NAME2" HeaderText="Supp. Compare1" />
            <asp:BoundField DataField="SUP_NAME3" HeaderText="Supp. Compare2" />
            <asp:BoundField DataField="SUP_NAME4" HeaderText="Supp. Compare3" />
            <asp:BoundField DataField="SUP_NAME_SUB" HeaderText="Actual Supp." />
            <asp:BoundField DataField="REMARK1" HeaderText="Remark for japan member" />
            <asp:BoundField DataField="REMARK2" HeaderText="Remark for Champe" />
            <asp:BoundField DataField="REQ_CREATION_DATE" HeaderText="REQ Creation Date" />
            <asp:BoundField DataField="PRICE" HeaderText="Est Price" />
            <%--<asp:BoundField DataField="CURRENCY" HeaderText="Est Currency" />--%>
            <asp:TemplateField HeaderText="Est Currency">
                <ItemTemplate>
                    <asp:Label Text='<%# Eval("CURRENCY").ToString() == "THB" ? "KTHB" : Eval("CURRENCY") %>'
                        runat="server" />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="AMOUNT" HeaderText="Est Amount" />
            <asp:BoundField DataField="ACTUAL_AMOUNT" HeaderText="Actual Amount" />
            <asp:BoundField DataField="ACTUC_PRICE" HeaderText="Actual Price" />
            <asp:BoundField DataField="CURRENCY_ACTUAL" HeaderText="Actual Currency" />



            <asp:BoundField DataField="COST3D" HeaderText="COST3D (Min)" />
            <asp:BoundField DataField="COST2D" HeaderText="COST2D (Min)" />

            <asp:BoundField DataField="SUBLEDGER" HeaderText="Subledger" />
            <asp:BoundField DataField="PARTLIST_MODIFY" HeaderText="PartList" />
        </Columns>
    </asp:GridView>
    <asp:GridView ID="GridViewSparePart" runat="server" AutoGenerateColumns="false">
        <HeaderStyle ForeColor="#ffffff" BackColor="#1e1e1e" />
        <Columns>
            <asp:BoundField DataField="ORDER_ID" HeaderText="ORDER_ID" />
            <asp:BoundField DataField="MODEL" HeaderText="Model" />
            <asp:BoundField DataField="JIG_NAME" HeaderText="JigName" />
            <asp:BoundField DataField="JIG_CODE" HeaderText="JigCode" />

            <%-- <asp:BoundField DataField="REV" HeaderText="Rev" />--%>
            <asp:BoundField DataField="PHASE" HeaderText="Phase" />
            <asp:BoundField DataField="TYPE" HeaderText="Type" />
            <%--<asp:BoundField DataField="TYPE_SUB" HeaderText="Type Sub" />--%>
            <asp:BoundField DataField="QTY" HeaderText="Q'ty" />
            <asp:BoundField DataField="CLASSIFIER" HeaderText="Classifier" />
            <asp:BoundField DataField="ORDERBY" HeaderText="Order By" />
            <asp:BoundField DataField="PRNUMBER" HeaderText="PR Number" />
            <asp:BoundField DataField="PONUMBER" HeaderText="PO Number" />
            <asp:BoundField DataField="DATEORDER" HeaderText="Order Date" />
            <asp:BoundField DataField="CHECKORDERDATE" HeaderText="J4 Check Date" />
            <asp:BoundField DataField="ORDERED_DATE" HeaderText="PO Issued" />
            <asp:BoundField DataField="NEED_BY_DATE" HeaderText="Need by date" />
            <asp:BoundField DataField="DELDATE" HeaderText="Del Date" />
            <asp:BoundField DataField="PROMISED_DATE" HeaderText="Promiss Date" />
            <asp:BoundField DataField="BUDGET" HeaderText="Budget Code" />
            <asp:BoundField DataField="PAY" HeaderText="Pay" />
            <asp:BoundField DataField="USE" HeaderText="Use" />
            <asp:BoundField DataField="STATUS" HeaderText="Status" />
            <asp:BoundField DataField="SUPPLIER" HeaderText="Supp. Compare1" />
            <asp:BoundField DataField="SUP_NAME3" HeaderText="Supp. Compare2" />
            <asp:BoundField DataField="SUP_NAME4" HeaderText="Supp. Compare3" />
            <%--<asp:BoundField DataField="SUP_NAME_SUB" HeaderText="Actual Supp." />--%>
            <asp:BoundField DataField="REMARK" HeaderText="Remark for japan member" />
            <%--<asp:BoundField DataField="REMARK2" HeaderText="Remark for Champe" />--%>
            <asp:BoundField DataField="REQ_CREATION_DATE" HeaderText="REQ Creation Date" />
            <asp:BoundField DataField="PRICE" HeaderText="Est Price" />
            <%--<asp:BoundField DataField="CURRENCY" HeaderText="Est Currency" />--%>
            <asp:TemplateField HeaderText="Est Currency">
                <ItemTemplate>
                    <asp:Label Text='<%# Eval("CURRENCY").ToString() == "THB" ? "KTHB" : Eval("CURRENCY") %>'
                        runat="server" />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="AMOUNT" HeaderText="Est Amount" />
            <asp:BoundField DataField="ACTUAL_AMOUNT" HeaderText="Actual Amount" />
            <asp:BoundField DataField="ACTUC_PRICE" HeaderText="Actual Price" />
            <asp:BoundField DataField="CURRENCY_ACTUAL" HeaderText="Actual Currency" />
            <asp:BoundField DataField="SUBLEDGER" HeaderText="Subledger" />


            <%--<asp:BoundField DataField="COST3D" HeaderText="COST3D (Min)" />--%>
        </Columns>
    </asp:GridView>
</asp:Content>
