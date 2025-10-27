<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="OverAllStopUse.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.StopUse.OverAllStopUse" %>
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
                url: "J3UpPDECheckStopUse.aspx/AjaxGetAllStopUse",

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
                    $("#txtBarcode").val(_data[0]["STOCK_ID"]);
                    $("#txtTimes").val(_data[0]["TIMES"]);
                    $("#txtJigCode").val(_data[0]["JIG_CODE"]);
                    $("#txtJigName").val(_data[0]["JIG_NAME"]);
                    $("#txtReason").val(_data[0]["REASON"]);
                    $("#txtRank").val(_data[0]["JIGRANK"]);
                    $("#txtRev").val(_data[0]["REV_INSTOCK"]);

                    $("#lbReqBy").html(_data[0]["STOP_BY"] + "<br/>" + _data[0]["STOP_DATE"]);
                    $("#lbCheckBy").html(_data[0]["USER_CHECK_STOP_BY"] + "<br/>" + _data[0]["USER_CHECK_STOP_DATE"]);
                    $("#lbPDECheckBy").html(_data[0]["PDE_CHECK_STOP_BY"] + "<br/>" + _data[0]["PDE_CHECK_STOP_DATE"]);
                    $("#lbPDEApproveBy").html(_data[0]["PDE_APPROVE_STOP_BY"] + "<br/>" + _data[0]["PDE_APPROVE_STOP_DATE"]);
                    $("#lbCompleteBy").html(_data[0]["COMPLETE_STOP_BY"] + "<br/>" + _data[0]["COMPLETE_STOP_DATE"]);
                    $("#lbReqRestartBy").html(_data[0]["RESTART_BY"] + "<br/>" + _data[0]["RESTART_DATE"]);
                    $("#lbCheckRestartBy").html(_data[0]["USER_CHECK_RESTART_BY"] + "<br/>" + _data[0]["USER_CHECK_RESTART_DATE"]);
                    $("#lbPDECheckRestartBy").html(_data[0]["PDE_APPROVE_RESTART_BY"] + "<br/>" + _data[0]["PDE_APPROVE_RESTART_DATE"]);
                    $("#lbRestartCompleteBy").html(_data[0]["COMPLETE_RESTART_BY"] + "<br/>" + _data[0]["COMPLETE_RESTART_DATE"]);
                    $("#txtComment").val(_data[0]["REJECT_REASON"]);
                 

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
        function bindData() {
            $.ajax({
                type: "POST",
                url: "OverAllStopUse.aspx/AjaxGetOverAllStopUse",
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
                            { "data": "JIG_CODE" },
                            { "data": "JIG_NAME" },
                            { "data": "REV_INSTOCK" },
                            { "data": "JIGRANK" },
                            { "data": "USIGN_NAME" },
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
                url: "PDEApproveRestart.aspx/AjaxGetPDEApproveRestart",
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
                            { "data": "JIG_CODE" },
                            { "data": "JIG_NAME" },
                            { "data": "REV_INSTOCK" },
                            { "data": "JIGRANK" },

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
        $(document).ready(function () {


            //if ((sessionStorage.WC == "N560" || sessionStorage.WC == "5600") && (sessionStorage.Brand == "J3" || sessionStorage.Brand == "J4" || sessionStorage.Brand == "M1" || sessionStorage.Brand == "Admin")) {

            //    $("#btnApprove").prop('disabled', false);
            //    $("#btnCancel").prop('disabled', false);
            //    alert("เปิด");
            //}
            //else {
            //    $("#btnApprove").prop('disabled', true);
            //    $("#btnCancel").prop('disabled', true);

            //    alert("ปิด");
            //}
            bindData();
            if ((sessionStorage.WC == "N560" || sessionStorage.WC == "5600") && (sessionStorage.Brand == "M1" || sessionStorage.Brand == "Admin" || sessionStorage.Brand == "J3" || sessionStorage.Brand == "J4")) {

                $("#btnApprove").prop('disabled', false);
                $("#btnCancel").prop('disabled', false);

            }
            else {
                $("#btnApprove").prop('disabled', true);
                $("#btnCancel").prop('disabled', true);
            }
            $('body').on('click', '#btnApprove', function () {
                if ((sessionStorage.WC == "N560" || sessionStorage.WC == "5600") && (sessionStorage.Brand == "M1" || sessionStorage.Brand == "Admin" || sessionStorage.Brand == "J3" || sessionStorage.Brand == "J4")) {

                }
                else {
                    alert("คุณไม่ได้รับอนุญาติให้ใช้งาน !!!");
                    return false;
                }
                if (confirm("Are you sure ?")) {
                    var tempData = {};
                    $.extend(tempData, {
                        STOCK_ID: ($("#hiddenStockID").val()),
                        TIMES: ($("#hiddenTimes").val()),
                        STATUS_STOPUSE: ("8")
                        /* REJECT_REASON: (sessionStorage.Welcome + " --> " + $("#txtComment").val()),*/
                    });
                    $.ajax({
                        type: "POST",
                        url: "PDEApproveRestart.aspx/AjaxSetPDEApproveRestart",
                        data: "{StopUse: " + JSON.stringify(tempData) + "}",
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
                        STATUS_STOPUSE: ("10"),
                        REJECT_REASON: (sessionStorage.Welcome + " --> " + $("#txtComment").val()),
                    });
                    $.ajax({
                        type: "POST",
                        url: "PDEApproveRestart.aspx/AjaxJ3UpPDERejectRestart",
                        data: "{StopUse: " + JSON.stringify(tempData) + "}",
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
    <h2><b class="fa fa-qrcode"></b><b> Over All Stop Use Jig&Tool</b></h2>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />
    <div class="row">
        <table id="tbList" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px">
            <thead>
                <tr>
                    <th style="width: 3%"></th>
                    <th>Label ID</th>
                    <th>Jig Code</th>
                    <th>Jig Name</th>
                    <th>Rev</th>
                    <th>Rank</th>
                      <th>Status Using</th>
                    <%--<th>Reason</th>--%>
                    <th></th>
                </tr>
                <tr>
                    <th style="width: 3%"></th>
                    <th>Label ID</th>
                    <th>Jig Code</th>
                    <th>Jig Name</th>
                    <th>Rev</th>
                    <th>Rank</th>
                       <th>Status Using</th>
                    <%--<th>Reason</th>--%>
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
                    <h4 class="modal-title" id="myModalLabelSpare">More information. :<span id="txtOrderIDSpare" /></h4>
                </div>
                <div class="modal-body">
                    <input type="hidden" id="hiddenStockID" />
                    <input type="hidden" id="hiddenTimes" />
                    <div class="row">
                        <div class="col-md-6" id="tr1">
                            <div class="form-group">
                                <table style="font-size: 12px" class="table table-sm table-bordered table-responsive-sm text-center">
                                    <tr>
                                        <th colspan="5">Flow Stop Use</th>
                                    </tr>
                                    <tr style="font-weight: bold">
                                        <th colspan="2">USER</th>
                                        <th colspan="2">PDE</th>
                                        <th>USER</th>
                                    </tr>
                                    <tr>
                                        <th style="width: 20%">Request</th>
                                        <th style="width: 20%">Check</th>
                                        <th style="width: 20%">Check</th>
                                        <th style="width: 20%">Approve</th>
                                        <th style="width: 20%">Completed</th>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label id="lbReqBy"></label>
                                        </td>
                                        <td>
                                            <label id="lbCheckBy"></label>
                                        </td>
                                        <td> <label id="lbPDECheckBy"></label></td>
                                        <td> <label id="lbPDEApproveBy"></label></td>
                                        <td> <label id="lbCompleteBy"></label></td>
                                    </tr>
                                </table>
                            </div>


                        </div>

                        <div class="col-md-6" id="tr2">
                            <div class="form-group">
                                <table style="font-size: 12px" class="table table-sm table-bordered table-responsive-sm text-center">
                                      <tr>
                                        <th colspan="4">Flow Restart Use</th>
                                    </tr>
                                    <tr style="font-weight: bold">
                                        <th colspan="2">USER</th>
                                        <th>PDE</th>
                                        <th>USER</th>
                                    </tr>
                                    <tr>
                                        <th style="width: 25%">Request</th>
                                        <th style="width: 25%">Check</th>
                                        <th style="width: 25%">Approve</th>

                                        <th style="width: 25%">Completed</th>
                                    </tr>
                                    <tr>
                                        <td>
                                            <label id="lbReqRestartBy"></label>
                                        </td>
                                        <td>
                                            <label id="lbCheckRestartBy"></label>
                                        </td>
                                        <td> <label id="lbPDECheckRestartBy"></label></td>

                                        <td> <label id="lbRestartCompleteBy"></label></td>
                                    </tr>
                                </table>
                            </div>


                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-2">
                            <img class="w3-border w3-round-medium" width="250" height="200" id="imgJig" src="../../images/Member/000051.jpeg" />
                        </div>
                        <div class="col-md-4"></div>
                        <div class="col-md-6"> 
                              <div class="form-group">
                                <label>Reason for cancel process </label>
                                <textarea id="txtComment" class="form-control" name="textarea" rows="5"></textarea>
                            </div>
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
                    <div class="row"  >
                        <div class="col-md-12">
                            <div class="form-group">
                                <label>Reason for stop use</label>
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

