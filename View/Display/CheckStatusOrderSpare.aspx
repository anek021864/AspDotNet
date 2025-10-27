<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="CheckStatusOrderSpare.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Display.CheckStatusOrderSpare" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />
    <link href="../../vendor/bootstrap/css/bootstrap-datetimepicker.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/jsgrid.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/theme.css" rel="stylesheet" />
    <script src="../../Scripts/jquery-3.3.1.min.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/external/qunit/qunit-1.10.0.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.min.js"></script>
    <script src="../../Scripts/toastr.min.js"></script>
    <script src="../../Scripts/toastr.js"></script>
    <script src="../../Scripts/numeral.min.js"></script>
    <script src="../../Scripts/moment-with-locales.min.js"></script>
    <script src="../../vendor/bootstrap/js/bootstrap-datetimepicker.min.js"></script>
    <script src="../../Scripts/excelexportjs.js"></script>
    <script type="text/javascript" charset="utf-8">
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
            $("#detailTransport").empty();
            $("#lbRequest").empty();
            $("#lbDate").empty();
            $("#lbChecked").empty();
            $("#lbDateChecked").empty();
            $("#lbCheckByMrg").empty();
            $("#lbDateCheckByMgr").empty();
            $("#lbCheckByStaffMrg").empty();
            $("#lbDateCheckByStaffMgr").empty();
            $("#detailModelId").empty();
            $("#detailInspection").empty();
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
                        $("#DDLT").append('<option value=' + value.SUP_ID + '>' + value.SUP_NAME + '</option>');
                        $("#ddlSupplier").append('<option value=' + value.SUP_ID + '>' + value.SUP_NAME + '</option>');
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
                        $("#DDLT1").append('<option value=' + value.SUP_ID + '>' + value.SUP_NAME + '</option>');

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
                        $("#DDLT2").append('<option value=' + value.SUP_ID + '>' + value.SUP_NAME + '</option>');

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
        function setPay() {

            $("#ddlPay").empty();
            $("#ddlPay").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            $("#ddlPay").append('<option value=' + "5600" + '>' + "5600" + '</option>');
            $("#ddlPay").append('<option value=' + "N560" + '>' + "N560" + '</option>');
            $("#ddlPay").append('<option value=' + "5100" + '>' + "5100" + '</option>');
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
                        $("#txtJigName").append(value.JIG_NAME);
                        $("#txtRev").append(value.REV);
                        $("#DDLT1").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                        $("#DDLT2").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                        setModel();
                        setCurrency();
                        setSendingCheck();
                        setSupplier();
                        setRequest();
                        setUse();
                        setPay();
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

            $("#modalOrder").modal();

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
        function getDataListOrder() {
            var _data;
            $.ajax({
                type: "POST",
                url: "CheckStatusOrderSpare.aspx/AjaxGetListOrderSpare",
                data: '{Column: "' + "0" + '",Keyword: "' + "" + '"}',
                contentType: "application/json; charset=utf-8",
                sync: false,
                dataType: "json",
                beforeSend: function () {
                    $('body').loading({
                        theme: 'dark',
                        message: 'Loading Loading Loading',
                        start: true
                    });
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#example").css("display", "block");
                    var table = $('#example').DataTable({
                        responsive: true,
                        processing: true,
                        deferRender: true,
                        destroy: true,
                        dom: "<'row'<'col-sm-6'Bl><'col-sm-6'f>>" + "<'row'<'col-sm-12'tr>>" + "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                        "orderable": false,
                        serverSide: false,
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'List_SoftwareControl',
                            text: '<i class="fa fa-file-excel-o"></i> Excel',
                            action: function (e, dt, button, config) {
                                $('body ').loading({
                                    theme: 'dark',
                                    message: 'Wait a moment while your download generates...',
                                    start: true
                                });
                                setTimeout(function () {

                                    $.ajax({
                                        type: "POST",
                                        url: "CheckStatusOrder.aspx/AjaxTest",
                                        data: '{JIG_NAME: "' + $("#JigName").val() + '",JIG_CODE: "' + $("#JigCode").val() + '",MODEL: "' + $("#Model").val() + '",TYPE: "' + $("#Type").val() + '",QTY: "' + $("#Qty").val() + '",PRNUMBER: "' + $("#PR").val() + '",PONUMBER: "' + $("#PO").val() + '",ORDERBY: "' + $("#OrderBy").val() + '",STATUS: "' + $("#Status").val() + '"}',
                                        contentType: "application/json; charset=utf-8",
                                        sync: false,
                                        dataType: "json",
                                        beforeSend: function () {

                                        },
                                        success: function (response) {
                                            document.getElementById('<%=btnExport.ClientID %>').click();
                                            $(':loading').loading('stop');

                                        },
                                        error: function (XMLHttpRequest, textStatus, errorThrown) {

                                        }

                                    });
                                }, 1000);
                            }

                        }
                        ],
                        data: _data,
                        "columnDefs": [{
                            "targets": 'no-sort',
                            "order": []
                        }

                        ],
                        columns: [

                            {
                                "width": "2%", "data": "id",
                                render: function (data, type, row, meta) {
                                    return meta.row + meta.settings._iDisplayStart + 1;
                                }
                            },
                         { "data": "JIG_NAME" },
                         { "data": "JIG_CODE" },
                         { "data": "MODEL" },
                         { "data": "TYPE" },
                         { "data": "QTY" },
                         { "data": "PRNUMBER" },
                         { "data": "PONUMBER" },
                         { "data": "ORDERBY" },
                         { "data": "STATUS" },
                         {
                             "targets": 0,
                             "data": function (row, type, val, meta) {
                                 return "<button type='button' class='btn btn-primary btn-xs'  onclick='detailOrder(" + '"' + row.ORDER_ID + '"' + ");'>Read More</button>";
                             }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    if (row.STATUS == "send back") {
                                        return "<button type='button' class='btn btn-danger btn-xs'  onclick='DeleteOrder(" + '"' + row.ORDER_ID + '"' + ");'>Delete</button>";
                                    }
                                    else {

                                        return "";
                                    }
                                }
                            }
                         //{ "data": "PHASE", "visible": false },
                         //{ "data": "ORDER_ID", "visible": false },
                         //{ "data": "CLASSIFIER", "visible": false },
                         //{ "data": "PRICE", "visible": false },
                         //{ "data": "ACTUC_PRICE", "visible": false },
                         //{ "data": "SUBLEDGER", "visible": false },
                         //{ "data": "BUDGET", "visible": false },
                         //{ "data": "CURRENCY", "visible": false },
                         //{ "data": "SENDINGCHECK", "visible": false },
                         //{ "data": "REQ", "visible": false },
                         //{ "data": "USE", "visible": false },
                         //{ "data": "PAY", "visible": false },
                         //{ "data": "DELDATE", "visible": false },
                         //{ "data": "PROMISED_DATE", "visible": false },
                         //{ "data": "REMARK", "visible": false },
                         //{ "data": "DATEORDER", "visible": false },
                         //{ "data": "CHECKORDERDATE", "visible": false },
                         //{ "data": "SUP_NAME1", "visible": false },
                         //{ "data": "SUP_NAME2", "visible": false },
                         //{ "data": "SUP_NAME3", "visible": false },
                         //{ "data": "ACTUALSUP", "visible": false },
                        ],
                    });

                    $(':loading').loading('stop');
                    $('#example thead tr:eq(0) th').each(function (i) {
                        var title = $(this).text();
                        $(this).html('<div><input type="text" id="' + title + '" placeholder="' + title + '" style="width:100%" class="form-control input-sm" /></div>');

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

                }
            });

                return _data;
            }
        function getDataExportOrder() {
            var _data;
            $.ajax({
                type: "POST",
                url: "CheckStatusOrder.aspx/AjaxGetListOrder",
                data: '{Column: "' + $("#ddlColumn").val() + '",Keyword: "' + $("#txtSearch").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    $("#modalMsgLoading").modal('toggle');
                    _data = response.d;
                    _data = $.parseJSON(_data);
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

            return _data;
        }

        function detailOrder(OrderID) {
            $.ajax({
                type: "POST",
                url: "CheckStatusOrderSpare.aspx/AjaxGetDetailOrder",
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
                        $("#detailJigCode").append(value.JIGCODE);
                        $("#detailJigName").append(value.JIGNAME);
                        $("#detailRev").append(value.REV);
                        $("#detailModel").append(value.MODEL);
                        $("#detailBudget").append(value.BUDGET);
                        $("#detailPHASE").append(value.PHASE);
                        $("#detailType").append(value.TYPE + "[" + value.SUB_QTY + "]");
                        $("#detailQty").append(value.QTY);
                        $("#detailClassifier").append(value.CLASSIFIER);
                        $("#detailPrice").append(formatCurrency(value.PRICE) + " --- [<span  style='background-color: #ebf875'> Actual Price :" + formatCurrency(value.ACTUC_PRICE / 1000) + " </span>]");
                        $("#detailCurrency").append(value.CURRENCY);
                        $("#detailAmount").append(formatCurrency(value.AMOUNT));
                        $("#detailDelDate").append(value.DELDATE + "--- [<span  style='background-color: #ebf875'> PROMISED_DATE :" + value.PROMISED_DATE + " </span>]");
                        $("#detailDebugDate").append(value.DEBUGDATE);
                        $("#detailSendingDate").append(value.SENDINGDATE);
                        $("#detailT").append(value.SUP_NAME2);
                        $("#detailT1").append(value.SUP_NAME3);
                        $("#detailT2").append(value.SUP_NAME4);
                        $("#detailSupplier").append(value.ACTUALSUP + " --- [<span  style='background-color: #ebf875'> Actual :" + value.ACTUC_SUPP_NAME + " </span>]");
                        $("#detailReq").append(value.REQ);
                        $("#detailUse").append(value.USE);
                        $("#detailPay").append(value.PAY);
                        $("#detailSubledger").append(value.SUBLEDGER);
                        $("#detailCountry").append(value.COUNTRY);
                        $("#detailFixAsset").append(value.MODIFYFIX);
                        $("#detailRemark").append(value.REMARK);
                        $("#detailPartList").val(value.PARTLIST_MODIFY);
                        $("#lbRequest").append(value.FIRST_NAME);
                        $("#lbDate").append(value.DATEORDER);
                        $("#lbChecked").append(value.SENDINGCHECK1);
                        $("#lbDateChecked").append(value.CHECKORDERDATE);
                        $("#txtComment").val(value.CHT);
                        $("#detailTransport").append(value.TRANSPORT);
                        $("#detailModelId").append(value.MODEL_ID);
                        

                        $("#txtREQ_CREATION_DATE").empty();
                        $("#txtNEED_BY_DATE").empty();
                        $("#txtAPPROVED_DATE").empty();
                        $("#txtORDERED_DATE").empty();
                        $("#txtPROMISED_DATE").empty();

                        if (value.REQ_CREATION_DATE != null) {
                            var REQ_CREATION_DATE = value.REQ_CREATION_DATE.split(" ");
                            $("#txtREQ_CREATION_DATE").html(REQ_CREATION_DATE[0]);
                        }
                        if (value.NEED_BY_DATE != null) {
                            var NEED_BY_DATE = value.NEED_BY_DATE.split(" ");
                            $("#txtNEED_BY_DATE").html(NEED_BY_DATE[0]);
                        }
                        if (value.APPROVED_DATE != null) {
                            var APPROVED_DATE = value.APPROVED_DATE.split(" ");
                            $("#txtAPPROVED_DATE").html(APPROVED_DATE[0]);
                        }
                        if (value.ORDERED_DATE != null) {
                            var ORDERED_DATE = value.ORDERED_DATE.split(" ");
                            $("#txtORDERED_DATE").html(ORDERED_DATE[0]);
                        }
                        if (value.PROMISED_DATE != null) {
                            var PROMISED_DATE = value.PROMISED_DATE.split(" ");
                            $("#txtPROMISED_DATE").html(PROMISED_DATE[0]);
                        }
                        if (value.INSPECTION == "Y") {
                            $("#detailInspection").append("Yes");
                        }
                        else {
                            $("#detailInspection").append("No");
                        }

                        $("#lbCheckByMrg").append(value.APPROVE2);
                        $("#lbDateCheckByMgr").append(value.APPROVE2_DATE);

                        $("#lbCheckByStaffMrg").append(value.JAPANAPPROVE);
                        $("#lbDateCheckByStaffMgr").append(value.DATEAPPROVEORDER);
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
            $("#modalDetailOrder").modal();
        }
        function JSONToCSVConvertor(JSONData, ReportTitle, ShowLabel) {
            //If JSONData is not an object then JSON.parse will parse the JSON string in an Object
            var arrData = typeof JSONData != 'object' ? JSON.parse(JSONData) : JSONData;

            var CSV = '';
            //Set Report title in first row or line

            CSV += ReportTitle + '\r\n\n';

            //This condition will generate the Label/Header
            if (ShowLabel) {
                var row = "";

                //This loop will extract the label from 1st index of on array
                for (var index in arrData[0]) {
                    if (index == "__type") {
                        index = "";
                    }
                    //Now convert each value to string and comma-seprated
                    row += index + ',';
                }

                row = row.slice(0, -1);

                //append Label row with line break
                CSV += row + '\r\n';
            }

            //1st loop is to extract each row
            for (var i = 0; i < arrData.length; i++) {
                var row = "";

                //2nd loop will extract each column and convert it in string comma-seprated
                for (var index in arrData[i]) {
                    if (index == "ORDER_DATE") {
                        var mydate = new Date(parseInt(arrData[i][index].replace("/Date(", "").replace(")/", ""), 10));
                        if (moment(mydate).format() == "0001-01-01T07:00:00+07:00")
                            arrData[i][index] = '-'
                        arrData[i][index] = moment(mydate).format('DD-MM-YYYY HH:mm:ss');
                    }
                    else if (index == "__type") {
                        arrData[i][index] = "";
                    }
                    row += '"' + arrData[i][index] + '",';
                }

                row.slice(0, row.length - 1);

                //add a line break after each row
                CSV += row + '\r\n';
            }

            if (CSV == '') {
                alert("Invalid data");
                return;
            }

            //Generate a file name
            var fileName = "StatusOrder";
            //this will remove the blank-spaces from the title and replace it with an underscore
            fileName += ReportTitle.replace(/ /g, "_");

            var blob = new Blob([CSV], { type: "text/csv;charset=utf-8;" });

            if (navigator.msSaveBlob) { // IE 10+
                navigator.msSaveBlob(blob, fileName + ".csv")
            } else {
                var link = document.createElement("a");
                if (link.download !== undefined) { // feature detection
                    // Browsers that support HTML5 download attribute
                    var url = URL.createObjectURL(blob);
                    link.setAttribute("href", url);
                    link.setAttribute("download", fileName + ".csv");
                    link.style = "visibility:hidden";
                    document.body.appendChild(link);
                    link.click();
                    document.body.removeChild(link);
                }
            }
        }
        var CountNo = 0;
        function DeleteOrder(OrderID) {
            if (confirm("Are you sure delete ?") == false) {
                return false;
            }
            else {
                $.ajax({
                    type: "POST",
                    url: "CheckStatusOrderSpare.aspx/DeleteOrder",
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


                            getDataListOrder();
                            alert("Delete Order Success");
                            $("#modalMsgLoading").modal('toggle');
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
        $(document).ready(function () {

            document.getElementById('<%=btnExport.ClientID %>').style.display = "none";
                getDataListOrder();


                $(function () {
                    $("#txtDelDate").datetimepicker({ format: 'YYMMDD' });
                    $("#txtDebugDate").datetimepicker({ format: 'YYMMDD' });
                    $("#txtSendingDate").datetimepicker({ format: 'YYMMDD' });
                });

                $('body').on('click', '#btnSearch', function () {
                    getDataListOrder();
                });

                $('body').on('click', '#btnExport', function () {
                    //var result_json = JSON.stringify($("#jsGrid").jsGrid("option", "data"));

                    //JSONToCSVConvertor(result_json, "Excel", true);


                });

                $('body').on('click', '#lbtnOrder', function () {

                    if (!ValidFrom()) {
                        return false;
                    }
                    else {

                        alert("success");
                        window.location = "../../View/Order/NewOrder.aspx";

                    }

                });

                $("#jsGrid").jsGrid({
                    //....................... Load Data ........................................
                    onDataLoading: function (args)// before controller.loadData
                    {

                        $("#modalMsgLoading").modal({
                            backdrop: 'static',
                            keyboard: false
                        });

                    },
                    onDataLoaded: function (args) // on done of controller.loadData
                    {
                        $("#modalMsgLoading").modal('toggle');

                    },
                    //......................................................................... 
                    //..................... On Chang Page ......................................
                    onRefreshing: function (args) {

                        CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
                    },
                    //...........................................................................
                });

            });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : ติดตามคำสั่งซื้อ Jig/Tool <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <div id="modalMsgLoading" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">

            <div class="modal-content" style="text-align: center">
                <br />
                <img alt="" src="../../images/loading/load.gif" width="250" height="250" />
                <br />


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
                    <div class="row">
                        <div class="col-md-12">
                            <table style="font-size: 10px" class="table table-bordered table-responsive">
                                <tr>
                                    <th style="width: 20%">ISSUE_PR_DATE</th>
                                    <th style="width: 20%">NEED_BY_DATE</th>
                                    <th style="width: 20%">APPROVED_DATE</th>
                                    <th style="width: 20%">ORDERED_DATE</th>
                                    <th style="width: 20%">PROMISED_DATE</th>

                                </tr>
                                <tr>
                                    <td>
                                        <label id="txtREQ_CREATION_DATE" />
                                    </td>
                                    <td>
                                        <label id="txtNEED_BY_DATE" />
                                    </td>
                                    <td>
                                        <label id="txtAPPROVED_DATE" />
                                    </td>
                                    <td>
                                        <label id="txtORDERED_DATE" />
                                    </td>
                                    <td>
                                        <label id="txtPROMISED_DATE" />
                                    </td>

                                </tr>
                            </table>
                        </div>
                        <div class="col-md-4">
                            <div style="border: 2px solid #000000; height: 225px">
                                <img alt="" src="#" id="imgDetail" width="250" height="220" data-zoom-image="images/large/image1.jpg" class="w3-border w3-round-medium" />
                            </div>
                            <div class="DivOrder">
                                <b>Subledger : </b>

                                <span id="detailSubledger"></span>
                            </div>

                            <div class="DivOrder">
                                <b>Country : </b>
                                <span id="detailCountry"></span>
                            </div>

                            <div class="DivOrder">
                                <b>Free : </b>
                                <span id="detailFree"></span>

                            </div>
                            <div class="DivOrder">
                                <b>Modify Fixasset : </b>
                                <span id="detailFixAsset"></span>
                            </div>
                            <div class="DivOrder">
                                <b>Remark : </b>
                                <span id="detailRemark"></span>
                            </div>
                            <div class="DivOrder">
                                <b>PartList : </b>

                                <textarea id="detailPartList" cols="30" rows="10" style="background-color: #f6f8b2"></textarea>
                                <%--<span id="detailPartList" ></span>--%>
                            </div>
                               <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Request : </b>
                                <span id="detailReq"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Use : </b>

                                <span id="detailUse"></span>

                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Pay : </b>

                                <span id="detailPay"></span>
                            </div>
                                <div class="DivOrder">
                                <b >Inspection : </b>
                                <span id="detailInspection"></span>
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
                                <b><span style="color: #ff0000">*</span> Budget name : </b>
                                <span id="detailModel"></span>

                            </div>

                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Budget : </b>
                                <span id="detailBudget"></span>
                            </div>
                               <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Model : </b>
                                <span id="detailModelId"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Phase : </b>
                                <span id="detailPHASE"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Type : </b>

                                <span id="detailType"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Qty : </b>
                                <span id="detailQty"></span>
                            </div>

                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Classifier : </b>
                                <span id="detailClassifier"></span>
                            </div>

                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span>Estimate Price : </b>
                                <span id="detailPrice"></span>

                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Currency : </b>

                                <span id="detailCurrency"></span>

                            </div>

                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Amount : </b>
                                <span id="detailAmount"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Delivery Date : </b>
                                <span id="detailDelDate"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Debug Date : </b>
                                <span id="detailDebugDate"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Sending Date : </b>
                                <span id="detailSendingDate"></span>
                            </div>

                            <div class="DivOrder">
                                <b>Supplier Target  1: </b>

                                <span id="detailT"></span>
                            </div>
                            <div class="DivOrder">
                                <b>Supplier Target  2: </b>
                                <span id="detailT1"></span>
                            </div>
                            <div class="DivOrder">
                                <b>Supplier Target  3: </b>
                                <span id="detailT2"></span>
                            </div>
                            <div class="DivOrder">
                                <b>Brand Name : </b>
                                <span id="detailSupplier"></span>
                            </div>
                         
                        </div>
                    </div>
                    <div class="clo-md-12">
                            <textarea class="form-control" rows="5" id="txtComment" readonly="readonly"></textarea>
                    </div>
                    <table style="width: 100%">
                           <tr>
                            <td colspan="2">
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 30%;">
                                <div style="text-align: center; vertical-align: text-top">
                                </div>
                                <div style="border-width: 1px; border-color: #C0C0C0; margin-left: 20px; vertical-align: text-bottom;">
                                </div>
                                <br />
                            </td>
                            <td>
                                <div style="margin-left: 40px">
                                    <br />
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <br />
                            </td>
                        </tr>
                    </table>

                    

                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>
    <div style="color: #8b0707" id="countListOrder"></div>
    <br />
    <div class="table-responsive">
        <table id="example" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px; display: none">
            <thead>
                <tr>
                    <th></th>
                    <th style="width: 25%">JigName</th>
                    <th style="width: 12%">JigCode</th>
                    <th>Model</th>
                    <th>Type</th>
                    <th>Qty</th>
                    <th>PR</th>
                    <th>PO</th>
                    <th>OrderBy</th>
                    <th>Status</th>
                    <th></th>
                      <th></th>
                   <%-- <th>Phase</th>
                    <th>OrderID</th>
                    <th>Classifier</th>
                    <th>Price</th>
                    <th>ActucePrice</th>
                    <th>Subledger</th>
                    <th>Budget</th>
                    <th>Currency</th>
                    <th>CheckBy</th>
                    <th>Req</th>
                    <th>Use</th>
                    <th>Pay</th>
                    <th>DelviryDate</th>
                    <th>PromidedDate</th>
                    <th>Renark</th>
                    <th>OrderDate</th>
                    <th>CheckDate</th>
                    <th>Sup1</th>
                    <th>Sup2</th>
                    <th>Sup3</th>
                    <th>ActuceSup</th>--%>
                </tr>
                <tr id="tbl_header1">
                    <th></th>
                    <th class="no-sort">JigName</th>
                    <th class="no-sort">JigCode</th>
                    <th class="no-sort">Model</th>
                    <th class="no-sort">Type</th>
                    <th class="no-sort">Qty</th>
                    <th class="no-sort">PR</th>
                    <th class="no-sort">PO</th>
                    <th class="no-sort">OrderBy</th>
                    <th class="no-sort">Status</th>
                    <th></th>
                      <th></th>
                    <%--<th class="no-sort">Phase</th>
                    <th class="no-sort">OrderID</th>
                    <th class="no-sort">Classifier</th>
                    <th class="no-sort">Price</th>
                    <th class="no-sort">ActucePrice</th>
                    <th class="no-sort">Subledger</th>
                    <th class="no-sort">Budget</th>
                    <th class="no-sort">Currency</th>
                    <th class="no-sort">CheckBy</th>
                    <th class="no-sort">Req</th>
                    <th class="no-sort">Use</th>
                    <th class="no-sort">Pay</th>
                    <th class="no-sort">DelviryDate</th>
                    <th class="no-sort">PromidedDate</th>
                    <th class="no-sort">Renark</th>
                    <th class="no-sort">OrderDate</th>
                    <th class="no-sort">CheckDate</th>
                    <th class="no-sort">Sup1</th>
                    <th class="no-sort">Sup2</th>
                    <th class="no-sort">Sup3</th>
                    <th class="no-sort">ActuceSup</th>--%>
                </tr>

            </thead>


        </table>
    </div>
    <%--<asp:GridView ID="GridView1" runat="server"></asp:GridView>--%>

       <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="false">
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
            <asp:BoundField DataField="ACTUC_SUPP_NAME" HeaderText="Actual Supp." />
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

            <asp:BoundField DataField="SUB_QTY" HeaderText="Type Sub" />
            <%--<asp:BoundField DataField="COST3D" HeaderText="COST3D (Min)" />--%>
         
        </Columns>
    </asp:GridView>
    <asp:Button ID="btnExport" runat="server" Text="Button" OnClick="btnExport_Click" />
</asp:Content>
