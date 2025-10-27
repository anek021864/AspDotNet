<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="LoadDesignFeeInsite.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.PRIssue.LoadDesignFeeInsite" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
      <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />
    <link href="../../vendor/bootstrap/css/bootstrap-datetimepicker.css" rel="stylesheet" />
    <link href="../../vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet" />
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
    <link href="../../vendor/loading-bar/loading-bar.css" rel="stylesheet" />
    <script src="../../vendor/loading-bar/loading-bar.js"></script>
    <script type="text/javascript" charset="utf-8">
        function ComfirmFile(OrderID) {
            //var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
            // if (r == true) {
            var tempData = {};

            $.ajax({
                type: "POST",
                url: "LoadDesignFeeInsite.aspx/exportConfirm",
                //    data: "{PRNumber: " + JSON.stringify(selectedItems) + "}",
                data: '{OrderID: "' + OrderID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                beforeSend: function () {


                },
                success: function (response) {
                    var _data = response.d;
                    if (_data == "true") {
                        $("#modalSending").modal('toggle');
                        bindDataAfter();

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
                    $(':loading').loading('stop');

                    // $("#modalMsgLoading").modal('toggle');
                }

            });
        }
        function ExportDesignFee(OrderID, PRNumber) {

            $("#modalSending").modal(
                {
                    backdrop: 'static',
                    keyboard: false
                });
            $("#txtTDMNo").val("");
            $("#txtOrderID").val(OrderID);
            $("#txtPRNumber").val(PRNumber);

            
        }
        function bindData() {
            selectedItems = []
            $.ajax({
                type: "POST",
                url: "LoadDesignFeeInsite.aspx/AjaxGetDataWaitDesignFreeInsite",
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
                    //$("#modalMsgLoading").modal({
                    //    backdrop: 'static',
                    //    keyboard: false
                    //});
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);


                    var table = $('#tbSending').DataTable({
                        responsive: true,
                        destroy: true,

                        "pageLength": 100,
                        dom:
                            "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'List_SoftwareControl',

                        }],
                        data: _data,

                        columns: [
                            //{
                            //    "data": "id",
                            //    render: function (data, type, row, meta) {
                            //        return meta.row + meta.settings._iDisplayStart + 1;
                            //    }
                            //},
                            //{ "data": "ORDER_ID" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    if (row.MODEL_ID == null) {
                                        return row.MODEL;
                                    }
                                    else {
                                        return row.MODEL_ID;
                                    }


                                }
                            },

                            // { "data": "MODEL" },
                            { "data": "JIG_CODE" },
                            { "data": "JIG_NAME" },
                            { "data": "PRNUMBER" },
                            { "data": "UPDRAWING" },
                            { "data": "SUBLEDGER" },
                            { "data": "ACTUC_PRICE" },
                            {
                                "targets": 0,
                                //"visible": false,
                                "data": function (row, type, val, meta) {
                                    return parseFloat(row.DESIGN_COST * 1000).toFixed(2);
                                    //return row.PROMISED_DATE;
                                }
                            },
                            {
                                "targets": 0,
                                //"visible": false,
                                "data": function (row, type, val, meta) {
                                    if (row.TYPE == "INHOUSE") {

                                        return "REV_UP";
                                    }
                                    else {
                                        return row.TYPE;
                                    }
                                    //return row.PROMISED_DATE;
                                }
                            },
                            // { "data": "PROMISED_DATE" },
                            {
                                "targets": 0,
                                "visible": false,
                                "data": function (row, type, val, meta) {
                                    if (row.PROMISED_DATE != null) {
                                        var ukDatea = row.PROMISED_DATE.split('/');
                                        var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
                                        var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
                                        return (ukDatea[2] + mm + dd) * 1;
                                    }
                                    else {
                                        return row.DELDATE;
                                    }
                                    //return row.PROMISED_DATE;
                                }
                            },
                            {
                                "targets": 0,

                                "data": function (row, type, val, meta) {
                                    if (row.PROMISED_DATE != null) {
                                        var ukDatea = row.PROMISED_DATE.split('/');
                                        var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
                                        var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
                                        return (ukDatea[2] + '-' + mm + '-' + dd);
                                    }
                                    else {
                                        return row.DELDATE;
                                    }
                                    //return row.PROMISED_DATE;
                                }
                            },
                            { "data": "USERORDER" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    //return "<button type='button' class='btn btn-primary btn-xs'  onclick='ExportSending(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-cloud-download'></i> Sending</button>";


                                    if (sessionStorage.WC == "5100" || sessionStorage.Brand == "Admin") {
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='ExportDesignFee(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-cloud-download'></i> Download</button>";
                                    }
                                    else {
                                        return "";
                                    }
                                }
                            },
                        ],
                        order: [[10, "asc"]],

                    });
                    $('#tbSending thead tr:eq(0) th').each(function (i) {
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
                    //$("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                    $(':loading').loading('stop');
                }
            });
        }
        function bindDataAfter() {
            $.ajax({
                type: "POST",
                url: "LoadDesignFeeInsite.aspx/AjaxGetDataWaitDesignFreeInsite",
                data: '{Column: "' + "0" + '",Keyword: "' + "" + '"}',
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
                    //countWaitcheck = _data.length;
                    //$("#rowsnum").empty();
                    //$("#rowsnum").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");
                    //$(function () {
                    //    $("#jsGrid").jsGrid({
                    //        width: "100%",
                    //        inserting: false,
                    //        sorting: false,
                    //        data: _data,
                    //        paging: true,
                    //        pageSize: 20,
                    //        pageButtonCount: 10,
                    //        pagerContainer: null,
                    //        pagerFormat: "หน้าปัจุบัน: {pageIndex} &nbsp;&nbsp; {first} {prev} {pages} {next} {last} &nbsp;&nbsp; จำนวนหน้าทั้งหมด: {pageCount}",
                    //        pagePrevText: "ก่อนหน้า",
                    //        pageNextText: "ถัดไป",
                    //        pageFirstText: "หน้าแรก",
                    //        pageLastText: "หน้าสุดท้าย",
                    //        pageNavigatorNextText: "&#8230;",
                    //        pageNavigatorPrevText: "&#8230;",
                    //        onRefreshing: function (args) {
                    //            CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
                    //        },
                    //        fields: [
                    //            {
                    //                headerTemplate: function () {
                    //                    return $("<input>").attr("type", "checkbox").attr("id", "selectAllCheckbox")
                    //                },
                    //                itemTemplate: function (_, item) {
                    //                    return $("<input>").attr("type", "checkbox").attr("class", "singleCheckbox")
                    //                    .prop("checked", $.inArray(item.firstName, selectedItems) > -1)
                    //                    .on("change", function () {
                    //                        $(this).is(":checked") ? selectItem($(this).parent().next().text()) : unselectItem($(this).parent().next().text());
                    //                    });
                    //                },
                    //                align: "center"
                    //                , width: "5%"
                    //            },
                    //            { name: "ORDER_ID", type: "text", width: "15%", title: "ID", css: "h6" },
                    //            { name: "JIG_NAME", type: "text", width: "20%", title: "Jig Name", css: "h6" },
                    //            { name: "JIG_CODE", type: "text", width: "15%", title: "Jig Code", css: "h6" },
                    //            { name: "MODEL", type: "text", width: "10%", title: "Model", css: "h6" },
                    //            { name: "USE", type: "text", width: "10%", title: "Used W.C.", css: "h6" },
                    //            { name: "QTY", type: "text", width: "5%", title: "Qty", css: "h6" },
                    //            { name: "TYPE", type: "text", width: "5%", title: "Making", css: "h6" },
                    //            { name: "USERORDER", type: "text", width: "5%", title: "By", css: "h6" },


                    //        ]
                    //    });
                    //});

                    var table = $('#tbSending').DataTable({
                        responsive: true,
                        destroy: true,

                        "pageLength": 100,
                        dom:
                            "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'List_SoftwareControl',

                        }],
                        data: _data,
                        columns: [
                            //{
                            //    "data": "id",
                            //    render: function (data, type, row, meta) {
                            //        return meta.row + meta.settings._iDisplayStart + 1;
                            //    }
                            //},
                            //{ "data": "ORDER_ID" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    if (row.MODEL_ID == null) {
                                        return row.MODEL;
                                    }
                                    else {
                                        return row.MODEL_ID;
                                    }


                                }
                            },

                            // { "data": "MODEL" },
                            { "data": "JIG_CODE" },
                            { "data": "JIG_NAME" },
                            { "data": "PRNUMBER" },
                            { "data": "UPDRAWING" },
                            { "data": "SUBLEDGER" },
                            { "data": "ACTUC_PRICE" },
                            {
                                "targets": 0,
                                //"visible": false,
                                "data": function (row, type, val, meta) {
                                    return parseFloat(row.DESIGN_COST * 1000).toFixed(2);
                                    //return row.PROMISED_DATE;
                                }
                            },
                            // { "data": "TYPE" },
                            {
                                "targets": 0,
                                //"visible": false,
                                "data": function (row, type, val, meta) {
                                    if (row.TYPE == "INHOUSE") {

                                        return "REV_UP";
                                    }
                                    else {
                                        return row.TYPE;
                                    }
                                    //return row.PROMISED_DATE;
                                }
                            },

                            // { "data": "PROMISED_DATE" },
                            {
                                "targets": 0,
                                "visible": false,
                                "data": function (row, type, val, meta) {
                                    if (row.PROMISED_DATE != null) {
                                        var ukDatea = row.PROMISED_DATE.split('/');
                                        var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
                                        var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
                                        return (ukDatea[2] + mm + dd) * 1;
                                    }
                                    else {
                                        return row.DELDATE;
                                    }
                                    //return row.PROMISED_DATE;
                                }
                            },
                            {
                                "targets": 0,

                                "data": function (row, type, val, meta) {
                                    if (row.PROMISED_DATE != null) {
                                        var ukDatea = row.PROMISED_DATE.split('/');
                                        var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
                                        var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
                                        return (ukDatea[2] + '-' + mm + '-' + dd);
                                    }
                                    else {
                                        return row.DELDATE;
                                    }
                                    //return row.PROMISED_DATE;
                                }
                            },
                            { "data": "USERORDER" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    //return "<button type='button' class='btn btn-primary btn-xs'  onclick='ExportSending(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-cloud-download'></i> Sending</button>";


                                    if (sessionStorage.WC == "5100" || sessionStorage.Brand == "Admin") {
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='ExportSending(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-cloud-download'></i> Sending</button>";
                                    }
                                    else {
                                        return "";
                                    }
                                }
                            },
                        ],
                        order: [[10, "asc"]],
                    });
                    $('#tbSending thead tr:eq(0) th').each(function (i) {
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

                    //$("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        $(document).ready(function () {

            bindData();
            $('body').on('click', '#btnInput', function (item) {


                if ($("#txtTDMNo").val() == "") {
                    $("#txtTDMNo").focus();
                    alert("Please input TDM number !!!!");
                    return false;
                }

                $.ajax({
                    type: "POST",
                    url: "LoadDesignFeeInsite.aspx/exportDesignFee",
                    data: '{OrderID: "' + $("#txtOrderID").val() + '",PONumber: "' + $("#txtTDMNo").val() + '"}',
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

                        $("#modalMsgLoading").modal('toggle');
                        var _data = response.d;
                        if (_data == "True") {

                            if (_data == "True") {
                                //window.open("/content/TempFile/DesignFee.xlsx");
                                window.open("/content/TempFile/" + $("#txtPRNumber").val().replace("/", "_") + "_DesignFee.xlsx");

                                const swalWithBootstrapButtons = Swal.mixin({
                                    customClass: {
                                        confirmButton: "btn btn-success btn-lg",
                                        cancelButton: "btn btn-danger btn-lg",
                                        popup: 'my-custom-popup-class',
                                        title: 'my-custom-title-class',
                                        htmlContainer: 'my-custom-content-class'

                                    },
                                    buttonsStyling: false
                                });
                                swalWithBootstrapButtons.fire({
                                    title: "Are you sure?",
                                    text: "คุณได้รับไฟล์ทั้งหมดแล้วใช่หรือไม่ ?",
                                    icon: "warning",
                                    showCancelButton: true,
                                    confirmButtonText: "ใช่, ได้รับแล้ว",
                                    cancelButtonText: "ไม่, ยังไม่ได้รับ",

                                    reverseButtons: false
                                }).then((result) => {
                                    if (result.isConfirmed) {
                                        ComfirmFile($("#txtOrderID").val());

                                    } else if (
                                        /* Read more about handling dismissals below */
                                        result.dismiss === Swal.DismissReason.cancel) {
                                        //swalWithBootstrapButtons.fire({
                                        //    title: "Cancelled",
                                        //    text: "Your imaginary file is safe :)",
                                        //    icon: "error"
                                        //});
                                    }
                                });

                            
                            }
                            else {

                                alert(_data);
                            }

                        }
                        else {
                            alert(_data);
                        }
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                        alert(errorThrown);
                        $("#modalMsgLoading").modal('toggle');
                    }

                });
                
            });

        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Download Design Fee for outsite order <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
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

    <br />
    <div class="table-responsive">
        <table id="tbSending" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 13px;">

            <thead>
                <tr>
                    <th style="width: 10%">Model</th>
                    <th style="width: 10%">Jig Code</th>
                    <th style="width: 20%">Jig Name</th>
                    <th style="width: 5%">PR</th>
                    <th style="width: 5%">PO</th>
                    <th style="width: 5%">Subledger</th>
                    <th style="width: 5%">Actual Price</th>
                    <th style="width: 5%">Design Cost</th>
                    <th style="width: 5%">Type</th>
                    <th style="width: 5%">PremisDate</th>
                    <th style="width: 5%">PremisDate</th>
                    <th style="width: 5%">Order By</th>
                    <th style="width: 8%"></th>
                </tr>
                <tr id="tbl_headerSpare1">

                    <th class="no-sort">Model</th>
                    <th class="no-sort">Jig Code</th>
                    <th class="no-sort">Jig Name</th>
                    <th class="no-sort">PR</th>
                    <th class="no-sort">PO</th>
                    <th class="no-sort">Subledger</th>
                    <th style="width: 12%">Actual Price</th>
                    <th>Design Cost</th>
                    <th>Type</th>
                    <th class="no-sort">PremisDate</th>
                    <th style="width: 12%">PremisDate</th>
                    <th class="no-sort">Order By </th>
                    <th class="no-sort"></th>
                </tr>

            </thead>


        </table>
    </div>

    <div id="modalSending" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">

                <div class="modal-content">
                    <div class="modal-header " style="font-weight: bold; font-size: x-large">
                        กรุณากรอกข้อมูลให้ถูกต้อง และครบถ้วน !!!
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">


                        <div class="form-horizontal ">

                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Order ID :</label>
                                <div class="col-sm-10">
                                    <input id="txtOrderID" type="text" class="form-control" readonly />

                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">PR Number :</label>
                                <div class="col-sm-10">
                                    <input id="txtPRNumber" readonly type="text" class="form-control"   />

                                </div>
                            </div> 
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">TDM Order No :</label>
                                <div class="col-sm-10">
                                    <input id="txtTDMNo" type="text" class="form-control" placeholder="Order No" />

                                </div>
                            </div>

                        </div>



                    </div>
                    <div class="modal-footer">
                        <button type="button" id="btnclose" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
                        <button type="button" id="btnInput" class="btn btn-primary">Download design fee</button>
                    </div>
                </div>
            </div>

        </div>
    </div>
</asp:Content>
