<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="UserCheckStopUse.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.StopUse.UserCheckStopUse" %>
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
        function Approve(stockID, times) {

            if (confirm("Are you sure ?")) {
                var tempData = {};
                $.extend(tempData, {
                    STOCK_ID: (stockID),
                    TIMES: (times),
                    STATUS_STOPUSE: ("2"),
                });
                $.ajax({
                    type: "POST",
                    url: "UserCheckStopUse.aspx/AjaxUserCheckStopUse",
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

        }
        function Reject(stockID, times) {
            $("#txtStockID").val(stockID);
            $("#txtTimes").val(times); 
            $("#modalReject").modal();
        }
        function bindData() {
            $.ajax({
                type: "POST",
                url: "UserCheckStopUse.aspx/AjaxGetWaitUserCheckStopUse",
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
                            //{ "data": "REASON" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return '<textarea  class="form-control" style="font-size:11px">' + row.REASON + '</textarea>';

                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return row.STOP_BY + " [" + row.STOP_DATE +"]";
                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    if (sessionStorage.BrandID == "J3" || sessionStorage.BrandID == "J3S" || sessionStorage.BrandID == "J4" || sessionStorage.BrandID == "Admin") {
                                        return "<button type='button' class='btn btn-primary '  onclick='Approve(" + '"' + row.STOCK_ID + '"' + "," + '"' + row.TIMES + '"' + ");'   ><i class='fa fa-edit'></i> Approve</button>";
                                    }
                                    else {
                                        return "Wait Check";
                                    }
                                       
                                }
                            },

                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    if (sessionStorage.BrandID == "J3" || sessionStorage.BrandID == "J3S" || sessionStorage.BrandID == "J4" || sessionStorage.BrandID == "Admin") {
                                        return "<button type='button' class='btn btn-danger '  onclick='Reject(" + '"' + row.STOCK_ID + '"' + "," + '"' + row.TIMES + '"' + ");'    ><i class='fa fa-trash'></i> Reject</button>";
                                    }
                                    else {
                                        return "Wait Check";
                                    }
                                   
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
                url: "UserCheckStopUse.aspx/AjaxGetWaitUserCheckStopUse",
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
                      
                        deferRender: true,
                        destroy: true,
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
                            //{ "data": "REASON" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return '<textarea  class="form-control" style="font-size:11px">' + row.REASON + '</textarea>';

                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return row.STOP_BY + " [" + row.STOP_DATE + "]";
                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    if (sessionStorage.BrandID == "J3" || sessionStorage.BrandID == "J3S" || sessionStorage.BrandID == "J4" || sessionStorage.BrandID == "Admin") {
                                        return "<button type='button' class='btn btn-primary '  onclick='Approve(" + '"' + row.STOCK_ID + '"' + "," + '"' + row.TIMES + '"' + ");'   ><i class='fa fa-edit'></i> Approve</button>";
                                    }
                                    else {
                                        return "Wait Check";
                                    }

                                }
                            },

                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    if (sessionStorage.BrandID == "J3" || sessionStorage.BrandID == "J3S" || sessionStorage.BrandID == "J4" || sessionStorage.BrandID == "Admin") {
                                        return "<button type='button' class='btn btn-danger '  onclick='Reject(" + '"' + row.STOCK_ID + '"' + "," + '"' + row.TIMES + '"' + ");'    ><i class='fa fa-trash'></i> Reject</button>";
                                    }
                                    else {
                                        return "Wait Check";
                                    }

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

            

            bindData();
            $('body').on('click', '#btnComment', function () {

                if ($("#txtComment").val() == "") {
                    $("#txtComment").focus();
                    alert("Please input comment");
                    return false;
                }

                if (confirm("Are you sure ?")) {
                    var tempData = {};
                    $.extend(tempData, {
                        STOCK_ID: ($("#txtStockID").val()),
                        TIMES: ($("#txtTimes").val()),
                        STATUS_STOPUSE: ("10"),
                        REJECT_REASON: (sessionStorage.Welcome + " --> "+$("#txtComment").val()),
                    });
                    $.ajax({
                        type: "POST",
                        url: "UserCheckStopUse.aspx/AjaxUserRejectStopUse",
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
                                bindDataReload();
                                $("#modalReject").modal('toggle');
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
     <h2><b class="fa fa-qrcode"></b><b> J3Up Check Jig&Tool Stop Use</b></h2>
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
                    <th>Reason</th>
                    <th>Request By</th>
                    <th style="width: 5%"></th>
                    <th style="width: 5%"></th>
                </tr>
                <tr >
                    <th style="width: 3%"></th>
                    <th>Label ID</th> 
                    <th>Jig Name</th>
                    <th>Rev</th>
                    <th>Rank</th>
                    <th>Reason</th>
                    <th>Request By</th>
                    <th></th>
                    <th></th>
                </tr>

            </thead>


        </table>
    </div>
    <br />

    <div id="modalReject" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                    <h4 class="modal-title" id="myModalLabelSpare">Comment:<span id="txtOrderIDSpare" /></h4>
                </div>

                <div class="modal-body">
                    <input type="hidden" id="txtStockID"/>
                    <input type="hidden" id="txtTimes" />
                    <textarea id="txtComment" class="form-control" name="textarea" rows="5"></textarea>

                </div>
                <div class="modal-footer">

                    <button type="button" class="btn btn-default" data-dismiss="modal">ยกเลิก</button>
                    <button type="button" id="btnComment" class="btn btn-primary">Submit Reject</button>

                </div>
            </div>
        </div>
    </div>
</asp:Content>
