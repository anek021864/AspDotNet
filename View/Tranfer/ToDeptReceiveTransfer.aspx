<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ToDeptReceiveTransfer.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Tranfer.ToDeptReceiveTransfer" %>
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
    <script>
        var Search = [];
        var infoPage;
        var pageLength;
        function seemore(stockID, times) {
            $.ajax({
                type: "POST",
                url: "FromDeptCheckTransfer.aspx/AjaxGetDetailTransfer",

                data: '{stockID: "' + stockID + '",times: "' + times + '"}',
                contentType: "application/json; charset=utf-8",
                async: false,
                dataType: "json",

                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                },
                success: function (response) {
                    var CountNo = 1;
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $("#hiddenStockID").val(_data[0]["STOCK_ID"]);
                    $("#hiddenTimes").val(_data[0]["TIMES"]);

                    $("#hiddenToDept").val(_data[0]["TO_DEPT"]);
                    $("#txtBarcode").val(_data[0]["STOCK_ID"]);
                    $("#txtTimes").val(_data[0]["TIMES"]);
                    $("#txtJigCode").val(_data[0]["JIG_CODE"]);
                    $("#txtJigName").val(_data[0]["JIG_NAME"]);
                    $("#txtReason").val(_data[0]["REASON"]);
                    $("#txtRank").val(_data[0]["JIGRANK"]);
                    $("#txtRev").val(_data[0]["REV_INSTOCK"]);




                    $("#lbFrom").html("WC: " + _data[0]["FROM_DEPT"] + "/Dept : " + _data[0]["FROM_NAME_DEPT"]);

                    $("#lbTo").html("WC: " + _data[0]["TO_WC"] + "/Dept :  " + _data[0]["TO_NAME_DEPT"]);


                    $("#lbReqBy").html(_data[0]["FROM_REQUEST_BY"] + "<br/>" + _data[0]["FROM_REQUEST_DATE"]);
                    $("#lbFromCheckBy").html(_data[0]["FROM_CHECK_BY"] + "<br/>" + _data[0]["FROM_CHECK_DATE"]);
                    $("#lbFromApproveBy").html(_data[0]["FROM_APPROVE_BY"] + "<br/>" + _data[0]["FROM_APPROVE_DATE"]);
                    $("#lbToCheckBy").html(_data[0]["TO_CHECK_BY"] + "<br/>" + _data[0]["TO_CHECK_DATE"]);
                    $("#lbToApproveBy").html(_data[0]["TO_APPROVE_BY"] + "<br/>" + _data[0]["TO_CHECK_DATE"]);

                    // $("#lbCheckBy").html(_data[0]["USER_CHECK_STOP_BY"] + "<br/>" + _data[0]["USER_CHECK_STOP_DATE"]);
                    var image = "../../content/FilePicture/" + _data[0]["IMAGE"] + "";
                    $("#imgJig").attr("src", image)
                    $("#modalSeemore").modal();

                    $(':loading').loading('stop');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                    $(':loading').loading('stop');
                }
            });
        }
        function bindData11() {
            $.ajax({
                type: "POST",
                url: "ToDeptReceiveTransfer.aspx/AjaxGetDataToDeptReceiveTransfer",
                contentType: "application/json; charset=utf-8",
                sync: false,
                dataType: "json",

                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                },
                success: function (response) {
                    var CountNo = 1;
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    var table = $('#tbList').DataTable({

                        deferRender: true,
                        dom:
                            "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'List_HDD_PC',
                            exportOptions: {
                                columns: ':not(.notexport)'
                            }
                        }],
                        data: _data,
                        columns: [
                            {
                                "data": "id",
                                render: function (data, type, row, meta) {
                                    return meta.row + meta.settings._iDisplayStart + 1;
                                }
                            },
                            { "data": "STOCK_ID" },
                            { "data": "JIG_NAME" },
                            { "data": "REV_INSTOCK" },
                            { "data": "JIGRANK" },
                            { "data": "TO_DEPT" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {

                                    return "<button type='button' class='btn btn-primary btn-sm '  onclick='seemore(" + '"' + row.STOCK_ID + '"' + "," + '"' + row.TIMES + '"' + ");'   ><i class='fa fa-chevron-circle-right'></i> See more </button>";


                                }
                            },
                        ]
                    });
                    $('#tbList thead tr:eq(0) th').each(function (i) {
                        var title = $(this).text();
                        $(this).html('<div><input type="text" placeholder="' + title + '" style="width:100%;font-size:13px" class="form-control input-sm" /></div>');

                        $('input', this).on('keyup change', function () {
                            if (table.column(i).search() !== this.value) {
                                table
                                    .column(i)
                                    .search(this.value)
                                    .draw();
                                Search[i] = this.value;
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
        function bindDataReload() {
            $.ajax({
                type: "POST",
                url: "ToDeptReceiveTransfer.aspx/AjaxGetDataToDeptReceiveTransfer",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                },
                success: function (response) {
                    var CountNo = 1;
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    var table = $('#tbList').DataTable();
                    var info = table.page.info();
                    var table = $('#tbList').DataTable({
                        destroy: true,
                        deferRender: true,
                        dom:
                            "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'List_HDD_PC',
                            exportOptions: {
                                columns: ':not(.notexport)'
                            }
                        }],
                        data: _data,
                        columns: [
                            {
                                "data": "id",
                                render: function (data, type, row, meta) {
                                    return meta.row + meta.settings._iDisplayStart + 1;
                                }
                            },
                            { "data": "STOCK_ID" },
                            { "data": "JIG_NAME" },
                            { "data": "REV_INSTOCK" },
                            { "data": "JIGRANK" },
                            { "data": "TO_DEPT" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {

                                    return "<button type='button' class='btn btn-primary btn-sm '  onclick='seemore(" + '"' + row.STOCK_ID + '"' + "," + '"' + row.TIMES + '"' + ");'   ><i class='fa fa-chevron-circle-right'></i> See more </button>";


                                }
                            },
                        ]
                    });
                    infoPage = table.page.info();
                    $('#tbList thead tr:eq(0) th').each(function (i) {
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
                    alert(errorThrown);
                    $(':loading').loading('stop');
                }
            });
        }
        function bindData() {


            var result = "";

            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            const data = {
                StockId: "4",
                Times: "5",
                StatusTransfer: "5",
                ToDept: sessionStorage.DivCls
            };

            $.ajax({
                type: "POST",
                url: URLAPI + "Transfer/GetDataToDeptCheckTransfer", // URL ของ API endpoint ที่ต้องการเรียกใช้
                data: JSON.stringify(data), // ส่งข้อมูลแบบ JSON
                contentType: "application/json; charset=utf-8", // ระบุ content type
                sync: false,
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                },
                success: function (response) {
                    var CountNo = 1;


                    var table = $('#tbList').DataTable({
                        responsive: true,
                        orderable: false,
                        destroy: true,
                        autoWidth: false,
                        deferRender: true,
                        dom:
                            "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'List_HDD_PC',
                            exportOptions: {
                                columns: ':not(.notexport)'
                            }
                        }],
                        data: response,
                        columns: [
                            {
                                "data": "id",
                                render: function (data, type, row, meta) {
                                    return meta.row + meta.settings._iDisplayStart + 1;
                                }
                            },

                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {

                                    return row.s.stockId;


                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {

                                    return row.s.jigName;


                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {

                                    return row.s.revInstock;


                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {

                                    return row.s.jigrank;


                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {

                                    return row.t.toDept;


                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {

                                    return "<button type='button' class='btn btn-primary btn-sm '  onclick='seemore(" + '"' + row.s.stockId + '"' + "," + '"' + row.t.times + '"' + ");'   ><i class='fa fa-chevron-circle-right'></i> See more </button>";


                                }
                            },
                        ]
                    });
                    $('#tbList thead tr:eq(0) th').each(function (i) {
                        var title = $(this).text();
                        $(this).html('<div><input type="text" placeholder="' + title + '" style="width:100%;font-size:13px" class="form-control input-sm" /></div>');

                        $('input', this).on('keyup change', function () {
                            if (table.column(i).search() !== this.value) {
                                table
                                    .column(i)
                                    .search(this.value)
                                    .draw();
                                Search[i] = this.value;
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
        $(document).ready(function () {
            //if ((sessionStorage.Brand == "M1" || sessionStorage.Brand == "Admin")) {
            $("#btnApprove").prop('disabled', false);
            //    $("#btnCancel").prop('disabled', false);
            //}
            //else {
            //    $("#btnApprove").prop('disabled', true);
            //    $("#btnCancel").prop('disabled', true);
            //}




            bindData();
            $('body').on('click', '#btnApprove', function () {

                //if ((sessionStorage.Brand == "M1" || sessionStorage.Brand == "Admin")) {

                //}
                //else {
                //    alert("คุณไม่ได้รับอนุญาติให้ใช้งาน !!!");
                //    return false;
                //}

                if (confirm("Are you sure ?")) {
                    var tempData = {};
                    $.extend(tempData, {
                        STOCK_ID: ($("#hiddenStockID").val()),
                        TIMES: ($("#hiddenTimes").val()),
                        STATUS_TRANSFER: ("6"),
                        TO_DEPT: ($("#hiddenToDept").val())

                        /* REJECT_REASON: (sessionStorage.Welcome + " --> " + $("#txtComment").val()),*/
                    });
                    $.ajax({
                        type: "POST",
                        url: "ToDeptReceiveTransfer.aspx/AjaxToDeptReceiveTransfer",
                        data: "{Tranfer: " + JSON.stringify(tempData) + "}",
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        async: false,
                        beforeSend: function () {
                            $("#modalMsgLoading").modal({
                                backdrop: 'static',
                                keyboard: false
                            });
                        },
                        success: function (response) {
                            var _data = response.d;

                            $("#modalMsgLoading").modal('toggle');
                            if (_data == "true") {
                                alert("Completed.");
                                $("#modalSeemore").modal('toggle');
                                bindData();

                            }
                            else {
                                alert("error :" + _data);
                            }
                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                            alert(errorThrown);
                        }
                    });
                }
            });
            $('body').on('click', '#btnCancel', function () {

                if ($("#txtComment").val() == "") {
                    $("#txtComment").focus();
                    alert("Please input comment");
                    return false;
                }

                if (confirm("Are you sure ?")) {
                    var tempData = {};
                    $.extend(tempData, {
                        STOCK_ID: ($("#hiddenStockID").val()),
                        TIMES: ($("#hiddenTimes").val()),
                        STATUS_TRANSFER: ("7"),
                        REASON_CANCEL: (sessionStorage.Welcome + " --> " + $("#txtComment").val())
                    });
                    $.ajax({
                        type: "POST",
                        url: "ToDeptReceiveTransfer.aspx/AjaxToDeptCancelReceiveTransfer",
                        data: "{Tranfer: " + JSON.stringify(tempData) + "}",
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        async: false,
                        beforeSend: function () {
                            $("#modalMsgLoading").modal({
                                backdrop: 'static',
                                keyboard: false
                            });
                        },
                        success: function (response) {
                            var _data = response.d;

                            $("#modalMsgLoading").modal('toggle');
                            if (_data == "true") {
                                alert("Completed.");
                                $("#modalSeemore").modal('toggle');
                                bindDataReload();

                            }
                            else {
                                alert("error :" + _data);
                            }
                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                            alert(errorThrown);
                        }
                    });
                }
            });
        });

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2><b class="fa fa-qrcode"></b><b> TO DEPT. RECEIVE TRANSFER</b></h2>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />
    <div class="row">
        <table id="tbList" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px">
            <thead>
                <tr>
                    <th style="width: 3%"></th>
                    <th>Label ID</th>
                    <th>Jig Name</th>
                    <th>Rev</th>
                    <th>Rank</th>
                    <th>Transfer to</th>
                    <th></th>
                </tr>
                <tr>
                    <th style="width: 3%"></th>
                    <th>Label ID</th>
                    <th>Jig Name</th>
                    <th>Rev</th>
                    <th>Rank</th>
                    <th>Transfer to</th>
                    <th></th>
                </tr>
            </thead>
        </table>
    </div>
    <br />

    <div id="modalSeemore" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog" style="width: 80%">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                    <h4 class="modal-title" id="myModalLabelSpare">Please check detail for transfer. :<span id="txtOrderIDSpare" /></h4>
                </div>
                <div class="modal-body">
                    <input type="hidden" id="hiddenStockID" />
                    <input type="hidden" id="hiddenTimes" />
                     <input type="hidden" id="hiddenToDept" />
                    <div class="row">
                        <div class="col-md-9" id="tr1">
                            <div class="form-group">
                                <table style="font-size: 12px" class="table table-sm table-bordered table-responsive-sm text-center">
                                    <tr style="font-weight: bold">
                                        <th colspan="3">FROM :
                                            <label style="color:#0b1c7e" id="lbFrom"></label>
                                        </th>
                                        <th colspan="3">TO :
                                            <label  style="color:#066411"  id="lbTo"></label>
                                        </th>

                                    </tr>
                                    <tr>
                                        <th style="width: 16.6%">Request</th>
                                        <th style="width: 16.6%">Check</th>
                                        <th style="width: 16.6%">Approve</th>
                                        <th style="width: 16.6%">Check</th>
                                        <th style="width: 16.6%">Approve</th>
                                        <th style="width: 16.6%">Receive</th>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label id="lbReqBy"></label>
                                        </td>
                                        <td>
                                            <label id="lbFromCheckBy"></label>
                                        </td>
                                        <td>
                                            <label id="lbFromApproveBy"></label>
                                        </td>
                                        <td>
                                             <label id="lbToCheckBy"></label>
                                        </td>
                                        <td>
                                              <label id="lbToApproveBy"></label>
                                        </td>
                                        <td>
                                            <div class="form-group">
                                                <button type="button" class="btn btn-primary btn-sm" id="btnApprove"><i class="fa fa-check-circle"></i>Approve</button>
                                                <button type="button" class="btn btn-danger btn-sm" id="btnCancel"><i class="fa fa-ban"></i>Cancel</button>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </div>


                        </div>
                        <div class="col-md-3">
                            <textarea id="txtComment" placeholder="Please input comment for cancel." class="form-control" name="textarea" rows="6"></textarea>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-2">
                            <img class="w3-border w3-round-medium" width="250" height="200" id="imgJig" src="../../images/Member/000051.jpeg" />
                        </div>
                    </div>
                    <div class="row">

                        <div class="col-md-6">
                            <div class="form-group">
                                <label>Label ID</label>
                                <input type="text" id="txtBarcode" readonly class="form-control">
                            </div>
                        </div>
                        <div class="col-md-2">
                            <div class="form-group">
                                <label>Times</label>
                                <input type="text" id="txtTimes" readonly class="form-control">
                            </div>
                        </div>
                        <div class="col-md-2">
                            <div class="form-group">
                                <label>Jig Revision</label>
                                <input type="text" id="txtRev" readonly class="form-control">
                            </div>
                        </div>
                        <div class="col-md-2">
                            <div class="form-group">
                                <label>Jig Rank</label>
                                <input type="text" id="txtRank" readonly class="form-control">
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-4">
                            <div class="form-group">
                                <label>Jig Code</label>
                                <input type="text" id="txtJigCode" readonly class="form-control">
                            </div>

                        </div>
                        <div class="col-md-8">
                            <div class="form-group">
                                <label>Jig Name</label>
                                <input type="text" id="txtJigName" readonly class="form-control">
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-12">
                            <div class="form-group">
                                <label>Reason</label>
                                <textarea class="form-control" id="txtReason" rows="5" readonly></textarea>
                            </div>

                        </div>

                    </div>
                    <div class="row">
                    </div>

                </div>
                <div class="modal-footer">
                    <%--<button type="button" class="btn btn-default" data-dismiss="modal"><i class="fa fa-ban"></i> Cancel</button>
                    <button type="button" id="btnComment" class="btn btn-primary"><i class="fa fa-check-square"></i> Approve Stop Use</button>--%>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
