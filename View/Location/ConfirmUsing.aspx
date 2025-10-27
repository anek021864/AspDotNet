<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ConfirmUsing.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Location.ConfirmUsing" %>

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
        function confirmUsing(stockID, status) {
            alert(stockID);
            $.ajax({
                type: "POST",
                url: "ConfirmUsing.aspx/AjaxConfirmUsing",
                data: '{stockID: "' + stockID + '",status: "' + status + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                },
                success: function (response) {
                    _data = response.d;
                    if (_data == "OK") {
                        alert(" Update status using success !!!! ");
                    }
                    else {
                        alert(_data);
                    }
                    $(':loading').loading('stop');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                    $(':loading').loading('stop');
                }
            });
        }
        
        function bindDataConfrimUsing() {
            $.ajax({
                type: "POST",
                url: "ConfirmUsing.aspx/AjaxGetWaitConfirmUsing",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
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

                    var table = $('#tbWaitConfirm').DataTable({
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
                            { "data": "STOCK_ID" },
                            { "data": "JIG_CODE" },
                            { "data": "JIG_NAME" },
                            { "data": "LOCATION" },
                            { "data": "DOCUMENT" },
                            { "data": "FIRST_NAME" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    if ((sessionStorage.Brand == "J4" || sessionStorage.Brand == "M1" || sessionStorage.Brand == "Admin") && (sessionStorage.WC == "N560" || sessionStorage.WC =="5600")) {
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='confirmUsing(" + '"' + row.STOCK_ID + '"' + "," + '"' + row.LOCATION + '"' + ");'><i class='fa fa-check'></i> Confrim</button>";
                                    }
                                    else {
                                        return ""
                                    }
                                }
                            },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    if ((sessionStorage.Brand == "J4" || sessionStorage.Brand == "M1" || sessionStorage.Brand == "Admin") && (sessionStorage.WC == "N560" || sessionStorage.WC == "5600")) {
                                        return "<button type='button' class='btn btn-danger btn-xs'  onclick='confirmUsing(" + '"' + row.STOCK_ID + '"' + "," + '"' + row.LOCATION + '"' + ");'><i class='fa fa-stop'></i> Cancel</button>";
                                    } else {
                                        return ""
                                    }
                                }
                            },
                        ],
                    });
                    $('#tbWaitConfirm thead tr:eq(0) th').each(function (i) {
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
        $(document).ready(function () {
            bindDataConfrimUsing();
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Request using or stop using jig/tool <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />
    <table id="tbWaitConfirm" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px">

        <thead>
            <tr>
                <th style="width: 3%"></th>
                <th style="width: 10%">Label ID</th>
                <th>Jig Code</th>
                <th>Jig Name</th>
                <th style="width: 8%">Status Using</th>
                <th style="width: 9%">Request Date</th>
                <th style="width: 7%">Request By</th>
                <th style="width: 5%"></th>
                <th style="width: 5%"></th>
            </tr>
            <tr id="tbl_headerSpare1">
                <th style="width: 3%"></th>
                <th>Label ID</th>
                <th>Jig Code</th>
                <th>Jig Name</th>
                <th>Status Using</th>
                <th>Request Date</th>
                <th>Request By</th>
                <th></th>
                <th></th>
            </tr>

        </thead>


    </table>
</asp:Content>
