<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="SendingControl.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.PRIssue.SendingControl" %>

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
        function bindData() {

            $.ajax({
                type: "POST",
                url: "SendingControl.aspx/AjaxGetDataSendingNumber",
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


                    var table = $('#example').DataTable({
                        destroy: true,
                        deferRender: true,
                        dom:
                            "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'Sending Number Control',

                        }],
                        data: _data,
                        "columnDefs": [{
                            "targets": 'no-sort',
                            "order": []
                        }],
                        data: _data,
                        columns: [
                            {
                                "data": "id",
                                render: function (data, type, row, meta) {
                                    return meta.row + meta.settings._iDisplayStart + 1;
                                }
                            },
                            { "data": "SENDING_NUMBER" },
                            { "data": "PR_NUMBER" },
                            { "data": "MODEL" },
                            { "data": "ROUTE_STATUS_NAME" },



                        ]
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

        $(document).ready(function () {
            bindData();
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table id="example" class="table table-striped table-bordered" style="font-size: 12px;">
        <thead>
            <tr>
                <th style="width: 3%">#</th>
                <th>Sedning Number<i class="fa fa-sort"></i></th>
                <th>PR Number<i class="fa fa-sort"></i></th>
                <th>Model<i class="fa fa-sort"></i></th>
                <th>Status<i class="fa fa-sort"></i></th>
            </tr>
            <tr id="tbl_header1">
                <th style="width: 3%">#</th>
                <th>Sedning Number<i class="fa fa-sort"></i></th>
                <th>PR Number<i class="fa fa-sort"></i></th>
                <th>Model<i class="fa fa-sort"></i></th>
                  <th>Status<i class="fa fa-sort"></i></th>
            </tr>
        </thead>
    </table>
</asp:Content>
