<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ApproveOrder.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Order.ApproveOrder" %>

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
    <script type="text/javascript" charset="utf-8">
        var CountNo = 0;
        var typeSub = "";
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
        function RejectInstrumentTool(OrderID) {
            $("#txtOrderIDInstrument").empty();
            $("#txtOrderIDInstrument").append(OrderID);
            $("#modalRejectInstrument").modal();
        }



        function CheckOrder(ORDER_ID, Qty, JigCode, RevInStock, Type, Email) {
            if (!confirm("Are you sure ?")) {

                return false;
            }
            if ($('#terms').is(':checked')) {
                $.ajax({
                    type: "POST",
                    url: "ApproveOrder.aspx/AjaxSetOrder",
                    data: '{OrderID: "' + ORDER_ID + '",Qty: "' + Qty + '",JigCode: "' + JigCode + '",RevInStock: "' + RevInStock + '",Type: "' + Type + '",ApproveBy: "' + sessionStorage.Empno + '",Subbarcode: "' + "" + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    // sync: false,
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
                        if (_data == true) {
                            $("#modalDetailOrder").modal("toggle");
                            $("#modalMsgLoading").modal('toggle');


                            swal.fire({
                                title: "System notification message",
                                text: "Order approved successfully",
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
                                    var table = $('#example').DataTable();
                                    table.destroy();
                                    bindData();
                                }
                            });
                        }
                        else {
                            $("#modalReject").modal();
                            toastr.error("Can not Check Order Please try again or contact admin!!!", "Message Box", {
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
                        Alert(errorThrown);
                    }
                });
            }
            else {
                $('#terms').focus();
                $("#terms").removeAttr();
                $('#terms').wrap("<span></span>").parent().css({ border: "3px red solid" });
                toastr.error("Are you accept !!!", "Message box", {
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
        function CheckOrderSpare(ORDER_ID, Qty, JigCode, RevInStock, Type, Email) {
            var tempData = {};
            $.extend(tempData, {
                OrderID: (ORDER_ID),
                Qty: (Qty),
                JigCode: (JigCode),
                JigName: (""),
                RevInStock: (RevInStock),
                Type: ("SPARE"),
                OrderBy: (""),
                Comment: (""),
                ApproveBy: (sessionStorage.Empno),

            });
            if ($('#termsSpare').is(':checked')) {
                $.ajax({
                    type: "POST",
                    url: "ApproveOrder.aspx/AjaxSetOrderSpare",
                    // data: '{OrderID: "' + ORDER_ID + '",Qty: "' + Qty + '",JigCode: "' + JigCode + '",RevInStock: "' + RevInStock + '",Type: "' + Type + '",ApproveBy: "' + sessionStorage.Empno + '",Subbarcode: "' + "" + '"}',

                    data: "{SetOrderSparePart: " + JSON.stringify(tempData) + "}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    sync: false,
                    success: function (response) {
                        _data = response.d;
                        _data = $.parseJSON(_data);
                        if (_data == true) {
                            $("#modalDetailOrderSpare").modal("toggle");

                            swal.fire({
                                title: "System notification message",
                                text: "Order approved successfully",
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
                            toastr.error("Can not Check Order Please tyr again or contact admin!!!", "Message Box", {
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
                $('#termsSpare').focus();
                $("#termsSpare").removeAttr();
                $('#termsSpare').wrap("<span></span>").parent().css({ border: "3px red solid" });
                toastr.error("Are you accept !!!", "Message box", {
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
        function detailOrder(OrderID) {

            if (sessionStorage.Brand == 'HP1' || sessionStorage.Brand == 'Admin' || sessionStorage.Brand == 'M1') {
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
                            //$("#detailOrderID").append(value.ORDER_ID);
                            $("#imgDetail").attr("src", image)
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

                            $("#detailJigCode").append(value.JIG_CODE);
                            $("#detailJigName").append(value.JIG_NAME);
                            $("#detailRev").append(value.REV);
                            $("#detailModel").append(value.MODEL);
                            $("#detailBudget").append(value.BUDGET);
                            $("#detailPHASE").append(value.PHASE);
                            $("#detailType").append(value.TYPE);
                            $("#detailTypeSub").append(value.TYPE_SUB);
                            typeSub = value.TYPE_SUB;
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
                            $("#detailCurrency").append(value.CURRENCY);
                            $("#detailDelDate").append(value.DELDATE);
                            $("#detailDebugDate").append(value.DEBUGDATE);
                            $("#detailSendingDate").append(value.SENDINGDATE);
                            $("#detailT").append(value.SUP_NAME2);
                            $("#detailT1").append(value.SUP_NAME3);
                            $("#detailT2").append(value.SUP_NAME4);
                            $("#detailSupplier").append(value.SUP_NAME1);
                            $("#detailReq").append(value.REQ);
                            $("#detailUse").append(value.USE);
                            $("#detailPay").append(value.PAY);
                            $("#detailSubledger").append(value.SUBLEDGER);
                            $("#detailCountry").append(value.COUNTRY);
                            $("#detailFixAsset").append(value.MODIFYFIX);
                            $("#detailRemark").append(value.REMARK);
                            $("#detailPiece").append(value.SUB_QTY);
                            $("#lbRequest").append(value.FIRST_NAME);
                            $("#lbDate").append(value.DATEORDER);
                            $("#lbChecked").append(value.SENDINGCHECK1);
                            $("#lbDateChecked").append(value.CHECKORDERDATE);
                            $("#spanLinkDownLoad").append(value.DRAWING);
                            $("#txtReadComment").val(value.CHT);
                            $("#detailPartList").val(value.PARTLIST_MODIFY);
                            $("#detailTransport").val(value.TRANSPORT);

                            $("#lbCheckByMrg").append(value.APPROVE2);
                            $("#lbDateCheckByMgr").append(value.APPROVE2_DATE);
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
                            $("#hiddenTypeSub").val(value.TYPE_SUB);
                            $("#hiddenType").val(value.TYPE);
                            if (value.TYPE == "NEW" || value.TYPE == "REP" || value.TYPE_SUB == "INHOUSE_NEW") {


                                $("#detailDesignCost").append(value.DESIGN_COST);


                            }
                            else {



                            }
                            $("#detailModelId").append(value.MODEL_ID);
                            if (value.INSPECTION == "Y") {
                                $("#detailCheckInspection").append("Yes");
                            }
                            else {
                                $("#detailCheckInspection").append("No");
                            }
                            //if (value.TYPE == "NEW") {
                            //    $("#detailDesignCost").append(value.DESIGN_COST);

                            //}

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
            else {
                toastr.error("Not access !!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            if (sessionStorage.Brand == 'HP1' || sessionStorage.Brand == 'Admin' || sessionStorage.Brand == 'M1') {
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
                            $("#detailRevSpare").append(value.REV);
                            $("#detailModelSpare").append(value.MODEL);
                            $("#detailBudgetSpare").append(value.BUDGET);
                            $("#detailPHASESpare").append(value.PHASE);
                            $("#detailTypeSpare").append(value.TYPE);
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

                            $("#detailCurrencySpare").append(value.CURRENCY);
                            $("#detailCatgory").append(value.SUB_QTY);
                            $("#detailDelDateSpare").append(value.DELDATE);
                            $("#detailDebugDateSpare").append(value.DEBUGDATE);
                            $("#detailSendingDateSpare").append(value.SENDINGDATE);
                            //$("#detailT").append(value.SUP_NAME2);
                            //$("#detailT1").append(value.SUP_NAME3);
                            //$("#detailT2").append(value.SUP_NAME4);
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
                            $("#detailRemarkSpare").append(value.REMARK);
                            $("#detailPieceSpare").append(value.SUB_QTY);
                            $("#lbRequestSpare").append(value.FIRST_NAME);
                            $("#lbDateSpare").append(value.DATEORDER);

                            $("#lbCheckedSpare").append(value.SENDINGCHECK1);
                            $("#lbDateCheckedSpare").append(value.CHECKORDERDATE);
                            $("#spanLinkDownLoadSpare").append(value.DRAWING);
                            $("#txtReadCommentSpare").val(value.CHT);



                            $("#detailPartListSpare").val(value.PARTLIST_MODIFY);
                            $("#detailTransportSpare").append(value.TRANSPORT);
                            $("#lbCheckSpareByMrg").append(value.APPROVE2);
                            $("#lbDateCheckSpareByMgr").append(value.APPROVE2_DATE);


                        });

                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });
                $("#modalDetailOrderSpare").modal();
            }
            else {
                toastr.error("Not access !!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                    $("#lbPrepareBy").empty();
                    $("#lbPrepareBy").html(_data[0]["PREPARE_BY"] + "<br/>" + _data[0]["PREPARE_DATE"]);
                    $("#lbCheckBy").empty();
                    $("#lbCheckBy").html(_data[0]["CHECK_BY"] + "<br/>" + _data[0]["CHECK_DATE"]);
                    $("#lbApprove1By").empty();
                    $("#lbApprove1By").html(_data[0]["APPROVE1_BY"] + "<br/>" + _data[0]["APPROVE1_DATE"]);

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
            $("#detailTypeSub").empty();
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
            $("#detailTransport").empty();
            $("#detailOrderID").empty();
            $("#detailDesignCost").empty();
            $("#lbCheckByMrg").empty();
            $("#lbDateCheckByMgr").empty();
            $("#detailPriceOfSupp").empty();
            $("#detail3DModel").empty();
            $("#detailCheckInspection").empty();
            $("#detailModelId").empty();
        }
        function clearOrderSpare() {
            $("#detailCatgory").empty();
            $("#spanLinkDownLoadSpare").empty();
            $("#detailOrderIDSpare").empty();
            $("#detailJigCodeSpare").empty();
            $("#detailJigNameSpare").empty();
            //$("#detailRev").empty();
            // $("#centerID").empty();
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
            $("#detailTransportSpare").empty();
            $("#lbCheckSpareByStaffMrg").empty();
            $("#lbDateCheckSpareByStaffMgr").empty();

            $("#lbCheckSpareByMrg").empty();
            $("#lbDateCheckSpareByMgr").empty();

        }
        function bindData() {
            if (sessionStorage.Brand == 'HP1' || sessionStorage.Brand == 'Admin' || sessionStorage.Brand == 'M1') {
                $.ajax({
                    type: "POST",
                    url: "ApproveOrder.aspx/AjaxGetDataWaitCheckOrder",
                    data: '{Empno: "' + sessionStorage.Empno + '",JigCode: "' + "" + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    sync: false,
                    beforeSend: function () {
                        //$("#modalMsgLoading").modal({
                        //    backdrop: 'static',
                        //    keyboard: false
                        //});

                        $('body ').loading({
                            theme: 'dark',
                            message: 'Please wait...',
                            start: true
                        });
                        //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                    },

                    success: function (response) {
                        //  $("#modalMsgLoading").modal('toggle');
                        _data = response.d;
                        _data = $.parseJSON(_data);
                        countWaitcheck = _data.length;
                        $("#lbCountNew").empty();
                        $("#lbCountNew").append(_data.length);
                        var table = $('#example').DataTable({
                            responsive: true,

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
                                { "data": "FIRST_NAME" },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='detailOrder(" + '"' + row.ORDER_ID + '"' + ");'><i class='fa fa-check'></i> Approve</button>";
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
                        $(':loading').loading('stop');
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                        alert(errorThrown);
                        $(':loading').loading('stop');
                    }
                });
            }
            else {
                $.ajax({
                    type: "POST",
                    url: "ApproveOrder.aspx/AjaxGetDataWaitCheckOrder",
                    data: '{Empno: "' + sessionStorage.Empno + '",JigCode: "' + "" + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    // sync: true,
                    beforeSend: function () {
                        $('body ').loading({
                            theme: 'dark',
                            message: 'Please wait...',
                            start: true
                        });
                    },

                    success: function (response) {

                        _data = response.d;
                        _data = $.parseJSON(_data);
                        countWaitcheck = _data.length;
                        $("#lbCountNew").empty();
                        $("#lbCountNew").append(_data.length);
                        var table = $('#example').DataTable({
                            responsive: true,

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
                                { "data": "FIRST_NAME" },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return "WaitJapanMember";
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
                        $(':loading').loading('stop');
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                        $(':loading').loading('stop');
                    }
                });
            }


        }
        function bindDataSpare() {
            if (sessionStorage.Brand == 'HP1' || sessionStorage.Brand == 'Admin' || sessionStorage.Brand == 'M1') {
                $.ajax({
                    type: "POST",
                    url: "ApproveOrder.aspx/AjaxGetDataWaitCheckOrderSpare",
                    data: '{Empno: "' + sessionStorage.Empno + '",JigCode: "' + "" + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    sync: false,
                    beforeSend: function () {
                        //$("#modalMsgLoading").modal({
                        //    backdrop: 'static',
                        //    keyboard: false
                        //});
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
                        //countWaitcheck = _data.length;
                        $("#lbCountSpare").empty();
                        $("#lbCountSpare").append(_data.length);
                        var table = $('#tbApproveOrderSpare').DataTable({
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
                                { "data": "JIGNAME" },
                                { "data": "JIGCODE" },
                                { "data": "QTY" },
                                { "data": "MODEL_ID" },
                                { "data": "TYPE" },
                                { "data": "DATEORDER" },
                                { "data": "FIRST_NAME" },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='detailOrderSpare(" + '"' + row.ORDER_ID + '"' + ");'><i class='fa fa-check'></i> Approve</button>";
                                    }
                                },
                            ],
                        });
                        $('#tbApproveOrderSpare thead tr:eq(0) th').each(function (i) {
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
                        //$("#modalMsgLoading").modal('toggle');
                        $(':loading').loading('stop');
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                        alert(errorThrown);
                        // $("#modalMsgLoading").modal('toggle');
                        $(':loading').loading('stop');
                    }
                });

            }
            else {
                $.ajax({
                    type: "POST",
                    url: "ApproveOrder.aspx/AjaxGetDataWaitCheckOrderSpare",
                    data: '{Empno: "' + sessionStorage.Empno + '",JigCode: "' + "" + '"}',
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
                        countWaitcheck = _data.length;
                        $("#lbCountSpare").empty();
                        $("#lbCountSpare").append(_data.length);
                        var table = $('#tbApproveOrderSpare').DataTable({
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
                                { "data": "JIGNAME" },
                                { "data": "JIGCODE" },
                                { "data": "QTY" },
                                { "data": "MODEL_ID" },
                                { "data": "TYPE" },
                                { "data": "DATEORDER" },
                                { "data": "FIRST_NAME" },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return "WaitJapanMember";
                                    }
                                },
                            ],
                        });

                        $('#tbApproveOrderSpare thead tr:eq(0) th').each(function (i) {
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


        }
        function bindDataPartRequest() {
            $.ajax({
                type: "POST",
                url: "MgrApprove.aspx/AjaxGetWaitCheckCoverDataPartRequest",
                data: '{_Status: "' + "MgrCheck" + '",CheckBy: "' + "" + '"}',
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
                    $("#lbCountPartRequest").empty();
                    $("#lbCountPartRequest").append(_data.length);
                    var table = $('#tbPartRequest').DataTable({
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
                            { "data": "ISSUE_NUMBER" },
                            { "data": "PAY_WC" },
                            { "data": "PRODUCT_GROUP_NAME" },
                            { "data": "TYPE_NAME" },

                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {

                                    if (sessionStorage.BrandID == "Admin" || sessionStorage.BrandID == "HP1" || sessionStorage.BrandID == "M1") {
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='detailPartRequest(" + '"' + row.ISSUE_NUMBER + '"' + ");'><i class='fa fa-check'></i> Click </button>";
                                    }
                                    else {
                                        return "Wait japan member";
                                    }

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
        function bindDataWaitCheckOrderInstrument() {
            $.ajax({
                type: "POST",
                url: "ApproveOrder.aspx/AjaxGetDataWaitCheckOrderInstrument",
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
                                title: 'Instrument-tool',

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

                                        if (sessionStorage.BrandID == "Admin" || sessionStorage.BrandID == "HP1" || sessionStorage.BrandID == "M1") {
                                            return "<button type='button' class='btn btn-primary btn-xs'  onclick='detailOrderInstrument(" + '"' + row.ORDER_ID + '"' + ");'><i class='fa fa-check'></i> Checked</button>";
                                        }
                                        else {
                                            return "Wait japan member";
                                        }

                                    }
                                }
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
                                        title: 'Instrument-tool',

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


        function call_api_jobrequest_tdm(orderID) {

            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>';
            //URLAPI = "http://localhost:5246/";
            getCookie('token');
            checkToken(URLAPI);
            var checkApi = true;
            $.ajax({
                type: "POST",
                url: "ApproveOrder.aspx/AjaxGetDataForTDM",
                data: '{OrderID: "' + orderID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                //async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    var accCode = "";
                    var bgCode = "";
                    if (_data[0]["SUBLEDGER"] == "001000") {
                        accCode = "2170";
                        bgCode = _data[0]["BUDGET"];
                    }
                    else {
                        //accCode = "1530"; //A212
                        accCode = "A212"; //A212
                    }

                    var place = "";
                    var useWc = _data[0]["USE"];// แก้ไขวันที่ 17/10/2025 เนื่องจากส่งข้อมูลไป tdm ไม่ถูกต้อง
                    const isFirstLetterUppercaseN = useWc.startsWith('N'); // true
                    if (isFirstLetterUppercaseN) {
                        // if (sessionStorage.WC == "N560" || sessionStorage.WC == "N563") { Janya request : 22/9/2025
                        place = "RA PHASE1";
                    }
                    else {
                        place = "HT-95";
                    }

                    var memo = "";
                    var designCost = "0";
                    if (_data[0]["DESIGN_COST"] != "") {
                        designCost = (_data[0]["DESIGN_COST"] * 1000).toFixed(2);
                    }

                    //var partList = (_data[0]["PARTLIST_MODIFY"]).toString();



                    var partList = (_data[0]["PARTLIST_MODIFY"])?.toString() ?? ""

                    if (_data[0]["TYPE_SUB"] != "INHOUSE_NEW") {
                        memo = _data[0]["PARTLIST_MODIFY"];
                    }
                    else {
                        memo = "[Design cost = " + designCost + " THB]  " + partList;
                    }
                    var price = (_data[0]["PRICE"] * 1000).toString();
                    var amount = parseFloat(_data[0]["QTY"]) * parseFloat(price);
                    // var amount = (_data[0]["AMOUNT"] * 1000).toString();
                    const tempData = {
                        "jobNumber": _data[0]["DEP"],
                        "orderID": _data[0]["ORDER_ID"],
                        "jobType": _data[0]["TDM_TYPE_NAME"],
                        "classify": _data[0]["TYPE_SUB"],
                        "wcRequest": _data[0]["REQ"],
                        "accountCode": accCode,
                        "subledger": _data[0]["SUBLEDGER"],
                        "budgetCode": bgCode,
                        "chargeWC": _data[0]["PAY"],
                        "place": place,
                        "contactPers": _data[0]["FIRST_NAME"],
                        "tel": _data[0]["PHONNUMBER"],
                        "useFor": _data[0]["REMARK"],
                        "objective": "",
                        "model": _data[0]["MODEL_ID"],
                        "partName": _data[0]["JIG_NAME"].replace("-", ""),
                        "partNo": _data[0]["JIG_CODE"],
                        "qty": _data[0]["QTY"],
                        "unit": _data[0]["CLASSIFIER"],
                        "unitPrice": price,
                        "priceOf": _data[0]["PRIC_OF_SUP"],
                        "amount": amount.toString(),
                        "model3D": _data[0]["MODEL_3D"],
                        "deliveryDate": "",
                        "deliveryDateRemark": "",
                        "memo": memo,
                        "productType": _data[0]["CATEGORY_NAME"],
                        "productDetail": _data[0]["DETAIL_NAME"],
                        "productFunction": _data[0]["FUNCTION_NAME"],
                        "productFunctionStep": _data[0]["STEP_NAME"],
                        "estDueDate": _data[0]["DELDATE"],
                        "issueDate": sessionStorage.Empno,
                        "currentStatusID": "4",
                        "designCost": designCost,
                        "urgent": _data[0]["URGENT"],
                        "urgentRemark": _data[0]["URGENT_RESON"]
                        /*
                        "urgent": "normal",
                        "urgentRemark": "",
                        "abilityAdjustment": "",
                        "abilityAdjustmentRemark": "",
                        "targetCost": "",
                        "variableCost": "",
                        "processCost": "",
                        "totalCost": "",
                        "vsTarget": "",
                        "ratio": "",
                        "result": "",
                        "jigType": "",
                        "requesterAccept": "",
                        "orderNo": "",
                        "issueDate": "",
                        "completeDate": ""
                        */

                    };

                    var jsonData = JSON.stringify(tempData);

                    $.ajax({
                        url: URLAPI + "Process2/JobRequest", // URL ของ API endpoint ที่ต้องการเรียกใช้
                        type: 'POST',
                        headers: {
                            'Authorization': 'Bearer ' + valAccess,
                            'Content-Type': 'application/json'
                        },
                        beforeSend: function () {
                            $('#modalDetailOrder').loading({
                                theme: 'dark',
                                message: 'Please wait...',
                                start: true
                            });
                        },
                        //async: false,
                        data: jsonData,
                        success: function (response, status, xhr) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้

                            $(':loading').loading('stop');
                            if (xhr.status != "200") {
                                alert(status);
                                alert("Can't read data job request. Please try again or loguot and login again.");
                                checkApi = false;
                            }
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

                        }
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                }

            });
            return checkApi;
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
            var wc = '<%=ConfigurationManager.ConnectionStrings["CHT"].ToString() %>'
            if (sessionStorage.Depcode != wc) {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }

            bindData();
            bindDataSpare();
            bindDataPartRequest();
            bindDataWaitCheckOrderInstrument();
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
                                    window.location = "../../View/Order/ApproveOrder.aspx";
                                }
                            });


                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {

                        }
                    });


                    var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                    var jsonData = JSON.stringify($("#txtOrderID").html());
                    $.ajax({
                        url: URLAPI + "Process2/RejectOrder", // URL ของ API endpoint ที่ต้องการเรียกใช้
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
                                        window.location = "../../View/Order/ApproveOrder.aspx";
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
                var type;
                if ($("#detailType").html() == "NEW" || $("#detailType").html() == "REP" || $("#detailType").html() == "REP_COMPARE") {
                    type = "0";
                }
                else if ($("#detailType").html() == "MODIFY" || $("#detailType").html() == "INHOUSE" || $("#detailType").html() == "MODIFYCOMPARE" || $("#detailType").html() == "SPACAIL") {
                    type = "1";
                }
                else if ($("#detailType").html() == "TDM" || $("#detailType").html() == "PDE-I") {
                    if ($("#detailTypeSub").html() == "INHOUSE_NEW" || $("#detailTypeSub").html() == "INHOUSE_REP") {
                        type = "0";
                    }
                    else if ($("#detailTypeSub").html() == "INHOUSE_MODIFY") {
                        type = "1";
                    }
                    else {
                        type = "3";
                    }

                    var resultApi = call_api_jobrequest_tdm($("#detailOrderID").html());
                    if (!resultApi) {
                        alert("Can't contact TDM Server.");
                        return false;
                    }
                }
                else if ($("#detailType").html() == "REPAIR" || $("#detailType").html() == "REPAIRCOMPARE") {
                    type = "3";
                }

                CheckOrder($("#detailOrderID").html(), $("#detailQty").html(), $("#detailJigCode").html(), $("#detailRev").html(), type);
            });
            $('body').on('click', '#lbtnOrderSpare', function () {

                // Check Order New and Modify
                //var type;
                //if ($("#detailType").html() == "NEW" || $("#detailType").html() == "REP") {
                //    type = "0";
                //}
                //else if ($("#detailType").html() == "MODIFY" || $("#detailType").html() == "INHOUSE") {
                //    type = "1";
                //}
                // CheckOrder($("#detailOrderID").html(), $("#detailQty").html(), $("#detailJigCode").html(), $("#detailRev").html(), type, $("#detailPiece").html());
                CheckOrderSpare($("#detailOrderIDSpare").html(), $("#detailQtySpare").html(), $("#detailJigCodeSpare").html(), $("#detailRevSpare").html(), "");
            });
            $('body').on('click', '#btnSearch', function () {
                bindData();
            });


            $('body').on('click', '#btnCheckRepuestPart__', function () {
                if (!confirm("Are you sure?")) {
                    return false;
                }
                var tempData1 = {};
                $.extend(tempData1, {
                    ISSUE_NUMBER: $("#txtIssueNumber").val(),
                    APPROVE1_BY: sessionStorage.Empno
                });
                $.ajax({
                    type: "POST",
                    url: "ApproveOrder.aspx/AjaxApprvedPartRequestCover",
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
                            alert("Approve request part completed.");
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
            $('body').on('click', '#btnRejectRepuestPart__', function () {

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
                    url: "ApproveOrder.aspx/AjaxRejectedPartRequestCover",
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
                        ownloadEstimateCostMR($("#detailOrderID").html());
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
                        url: "ApproveOrder.aspx/HelperApproveOrderInstrument",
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


                $("#modalDetailOrderInstrument").modal("toggle");
                RejectInstrumentTool($("#lbOrderID1").text());
            });
            $('body').on('click', '#btnCommentInstrument', function () {

                if (document.getElementById("txtCommentInstrument").value == "") {
                    document.getElementById("txtCommentInstrument").focus();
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

                var listReturn = [];

                var tempData1 = {};
                $.extend(tempData1, {
                    ORDER_ID: ($("#lbOrderID1").text()),
                    COMMENT: (sessionStorage.Welcome + " : " + $("#txtCommentInstrument").val()),

                });
                var tempData2 = {};
                $.extend(tempData2, {
                    ORDER_ID: ($("#lbOrderID2").text()),
                    COMMENT: (sessionStorage.Welcome + " : " + $("#txtCommentInstrument").val()),

                });

                listReturn.push(tempData1);
                listReturn.push(tempData2);

                $.ajax({
                    type: "POST",
                    url: "CheckOrder.aspx/RejectOrderInstrument",
                    data: "{OrderSparePart: " + JSON.stringify(listReturn) + "}",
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
                                    window.location = "../../View/Order/ApproveOrder.aspx";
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

            });
            $('body').on('click', '#btnDownloadRNE', function () {
                downloadREN('jig');
            });

        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Check Order <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>

    <br />
    <ul class="nav nav-tabs" role="tablist">
        <li role="presentation" class="active"><a href="#home" aria-controls="home" id="menuModel" role="tab" data-toggle="tab">Jig / Tool / FA  <span id="lbCountNew" class="badge" style="background-color: #930606; color: #ffffff">0</span></a></li>
        <li role="presentation"><a href="#profile" aria-controls="profile" role="tab" id="menuChecker" data-toggle="tab">Spare Part <span id="lbCountSpare" class="badge" style="background-color: #930606; color: #ffffff">0</span></a></li>

        <li role="presentation"><a href="#instrument" aria-controls="profile" role="tab" id="menuInstument" data-toggle="tab">Measuring Instrument <span id="lbCountInstrument" class="badge" style="background-color: #930606; color: #ffffff">0</span></a></li>

    </ul>
    <div class="tab-content">
        <div role="tabpanel" class="tab-pane active" id="home">
            <br />
            <div style="color: #8b0707" id="countWaitCheckOrder"></div>

            <div class="table-responsive">

                <table id="example" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px">

                    <thead>
                        <tr>
                            <th style="width: 3%"></th>
                            <th>Jig Name<i class="fa fa-sort"></i></th>
                            <th>Jig Code</th>
                            <th style="width: 5%">Qty</th>
                            <th style="width: 10%">Model</th>
                            <th style="width: 10%">Type</th>
                            <th style="width: 12%">Date Order</th>
                            <th style="width: 12%">Order By</th>
                            <th style="width: 8%"></th>


                        </tr>
                        <tr id="tbl_header1">
                            <th></th>
                            <th class="no-sort" style="width: 30%">Jig Name  </th>
                            <th class="no-sort" style="width: 20%">Jig Code </th>
                            <th class="no-sort">Qty  </th>
                            <th class="no-sort">Model  </th>
                            <th class="no-sort">Type  </th>
                            <th style="width: 12%">Date Order</th>
                            <th class="no-sort">Order By  </th>
                            <th class="no-sort"></th>
                        </tr>

                    </thead>


                </table>
            </div>

        </div>
        <div role="tabpanel" class="tab-pane" id="profile">
            <br />
            <div class="table-responsive">

                <table id="tbApproveOrderSpare" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px">
                    <thead>
                        <tr>
                            <th style="width: 3%"></th>
                            <th>Jig Name<i class="fa fa-sort"></i></th>
                            <th>Jig Code</th>
                            <th style="width: 5%">Qty</th>
                            <th style="width: 10%">Model</th>
                            <th style="width: 10%">Type</th>
                            <th style="width: 12%">Date Order</th>
                            <th style="width: 12%">Order By</th>
                            <th style="width: 8%"></th>


                        </tr>
                        <tr id="tbl_headerSpare1">
                            <th></th>
                            <th class="no-sort">Jig Name  </th>
                            <th class="no-sort">Jig Code </th>
                            <th class="no-sort">Qty  </th>
                            <th class="no-sort">Model  </th>
                            <th class="no-sort">Type  </th>
                            <th style="width: 12%">Date Order</th>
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
    </div>

    <div id="modalReject" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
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

                    <button type="button" class="btn btn-default" data-dismiss="modal">Cancle</button>
                    <button type="button" id="btnComment" class="btn btn-primary">Confirm</button>

                </div>
            </div>
        </div>
    </div>

    <div id="modalRejectSpare" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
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

                    <button type="button" class="btn btn-default" data-dismiss="modal">Cancel</button>
                    <button type="button" id="btnCommentSpare" class="btn btn-primary">Confirm</button>

                </div>
            </div>
        </div>
    </div>


    <div id="modalRejectInstrument" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                    <h4 class="modal-title" id="myModalLabelInstrument">Comment:<span id="txtOrderIDInstrument" /></h4>
                </div>

                <div class="modal-body">
                    <textarea id="txtCommentInstrument" class="form-control" name="textarea" rows="5"></textarea>

                </div>
                <div class="modal-footer">

                    <button type="button" class="btn btn-default" data-dismiss="modal">Cancel</button>
                    <button type="button" id="btnCommentInstrument" class="btn btn-primary">Confirm</button>

                </div>
            </div>
        </div>
    </div>

    <div id="modalDetailOrder" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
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

                                <img alt="" src="#" id="imgDetail" style="width: 100%" height="220" data-zoom-image="images/large/image1.jpg" class="w3-border w3-round-medium" />

                            </div>
                            <div style="text-align: center; vertical-align: text-top">

                                <br />

                                <a href="#" id="lbtnOrder" class="btn btn-primary" style="font-weight: bold"><span class="fa fa-check-square" style="font-size: 20px"></span>Approve </a>
                                <a href="#" id="lbtnReject" class="btn btn-default" style="font-weight: bold"><span class="fa fa-eject" style="font-size: 20px"></span>Return</a>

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
                                <b>PartList : </b>

                                <textarea id="detailPartList" cols="30" rows="10" style="background-color: #f6f8b2"></textarea>
                                <%--<span id="detailPartList" ></span>--%>
                            </div>
                            <div class="DivOrder">
                                <b>Inspection : </b>
                                <span id="detailCheckInspection" style="background-color: #f6f8b2"></span>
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
                                <label id="lbOutsideReason" style="background-color: #f6f8b2"></label>

                            </div>
                            <div class="DivOrder">
                                <b>Inspection : </b>
                                <label id="lbInspection" style="background-color: #f6f8b2"></label>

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
                                <h4 style="color: #d9534f">Terms and Conditions</h4>
                                <div class="input-group">
                                    <input type="checkbox" id="terms" />&nbsp;
                                    <label for="terms">I accept the system requirements and confirm the Order </label>
                                </div>
                            </div>
                            <br />

                            <div class="DivOrder" id="divUrgent">
                                <b style="color: #ff0000">Urgent : </b>
                                <label id="lbUrgent">No</label>

                                <textarea id="urgentReason" style="width: 500px" class="form-control" readonly></textarea>

                            </div>
                            <div class="DivOrder">
                                <b>Order ID :</b>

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
                                <b><span style="color: #ff0000">*</span> Budget Code: </b>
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
                                <span id="detailType" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Type Sub: </b>

                                <span id="detailTypeSub" style="background-color: #f6f8b2"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Qty : </b>
                                <span id="detailQty" style="background-color: #f6f8b2"></span>&nbsp;
                                        <%--/          <span id="detailPiece" style="background-color:#f6f8b2"></span>  Piece--%>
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
                                <%-- <span id="spanEstCostFile">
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
                            <%--    <div class="DivOrder">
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

    <div id="modalDetailOrderSpare" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                    <span class="alert-info" style="font-weight: bold"><i class="fa fa-download"></i>Check Drawing Click-->:<a href="#" id="spanLinkDownLoadSpare" onclick="LoadDrawing();">QC5-000-0000.pdf</a></span>

                </div>

                <div class="modal-body">
                    <div class="row">

                        <div class="col-md-4">

                            <div style="border: 2px solid #000000; height: 225px">

                                <img alt="" src="#" id="imgDetailSpare" style="width: 100%" height="220" data-zoom-image="images/large/image1.jpg" class="w3-border w3-round-medium" />

                            </div>
                            <div style="text-align: center; vertical-align: text-top">


                                <br />

                                <a href="#" id="lbtnOrderSpare" class="btn btn-primary" style="font-weight: bold"><span class="fa fa-check-square" style="font-size: 20px"></span>Approve </a>
                                <a href="#" id="lbtnRejectSpare" class="btn btn-default" style="font-weight: bold"><span class="fa fa-eject" style="font-size: 20px"></span>Return</a>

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
                                <h4 style="color: #d9534f">Terms and Conditions</h4>
                                <div class="input-group">
                                    <input type="checkbox" id="termsSpare" />
                                    <label for="terms">I accept the system requirements and confirm the Order </label>
                                </div>
                            </div>
                            <br />
                            <div class="DivOrder">
                                <b>Order ID :</b>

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
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Qty : </b>
                                <span id="detailQtySpare" style="background-color: #f6f8b2"></span>&nbsp;
                                        <%--/          <span id="detailPiece" style="background-color:#f6f8b2"></span>  Piece--%>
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


    <div id="modalDetailOrderInstrument" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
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
                                        <button type="button" id="lbtnCheckOrderInstrument" class="btn btn-primary" style="font-weight: bold"><span class="fa fa-check-square" style="font-size: 20px"></span>Approve </button>
                                        <button type="button" id="lbtnRejectOrderInstrument" class="btn btn-default" style="font-weight: bold"><span class="fa fa-eject" style="font-size: 20px"></span>Return</button>
                                    </div>
                                    <br />
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Transport By : </b>
                                        <label id="lbTransport" style="background-color: #f6f8b2">AIR</label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Subledger : </b>
                                        <label id="lbSubledger1" style="background-color: #f6f8b2"></label>
                                    </div>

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
                                        <label id="lbCategoryOrder1" style="background-color: #f6f8b2"></label>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Request : </b>

                                        <label id="lbReq1" style="background-color: #f6f8b2"></label>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Use : </b>

                                        <label id="lbUse1" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Pay : </b>
                                        <label id="lbPay1" style="background-color: #f6f8b2"></label>

                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Use for : </b>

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

                                        <h4 style="color: #d9534f">Terms and Conditions</h4>
                                        <div class="input-group">
                                            <input type="checkbox" id="terms1" />
                                            <label for="terms">I accept the system requirements and confirm the Order </label>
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
                                        <label id="lbJigCode1" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px">Tool Name : </b>
                                        <label id="lbJigName1" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px; float: left"><span style="color: #ff0000">*</span> Model :  </b>
                                        <label id="lbModelName1" style="background-color: #f6f8b2">F49</label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Phase : </b>
                                        <label id="lbPhase1" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Type : </b>
                                        <label id="lbTypeOrder1" style="background-color: #f6f8b2">Instrument</label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Qty : </b>
                                        <label id="lbQty1" style="background-color: #f6f8b2">1</label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Classifier : </b>
                                        <label id="lbClassifier1" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Price : </b>

                                        <label id="lbPrice1" style="background-color: #f6f8b2"></label>
                                        KTB
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Currency : </b>
                                        <label id="lbCurrency1" style="background-color: #f6f8b2"></label>
                                    </div>
                                    <div class="DivOrder">
                                        <b style="font-size: 14px"><span style="color: #ff0000">*</span> Amount : </b>
                                        <label id="lbAmount1" style="background-color: #f6f8b2"></label>
                                        KTB
                                    </div>
                                    <div id="DivBGName1">
                                        <div class="DivOrder">
                                            <b style="font-size: 14px"><span style="color: #ff0000">*</span> Budget Name : </b>
                                            <label id="lbBGName1" style="background-color: #f6f8b2"></label>

                                        </div>
                                        <div class="DivOrder">
                                            <b style="font-size: 14px"><span style="color: #ff0000">*</span> Budget : </b>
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

                                    <div style="height: 140px"></div>
                                    <div class="alert alert-success" role="alert" id="success_message2">Order Certificate <i class="fa fa-bell"></i><b>Please check data</b></div>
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
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>

    <div id="modalDetailRequestPart" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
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
                                        <td>
                                            <button type="button" id="btnCheckRepuestPart" class="btn btn-primary"><i class="fa fa-save"></i>Approved </button>
                                            <button type="button" id="btnRejectRepuestPart" class="btn btn-danger"><i class="fa fa-eject"></i>Reject </button>
                                        </td>
                                        <td>
                                            <label id="lbApprove1By">
                                                Anek<br />
                                                2023-01-12</label>
                                        </td>
                                        <td>
                                            <label id="lbCheckBy">
                                                Anek<br />
                                                2023-01-12</label>
                                        </td>
                                        <td>
                                            <label id="lbPrepareBy">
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


    <%--   <asp:GridView ID="GridView1" runat="server"></asp:GridView>--%>
</asp:Content>
