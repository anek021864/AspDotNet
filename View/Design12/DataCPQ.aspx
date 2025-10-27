<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="DataCPQ.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Design.DataCPQ" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />

    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/jsgrid.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/theme.css" rel="stylesheet" />
    <script src="../../Scripts/jquery-3.3.1.min.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/external/qunit/qunit-1.10.0.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.min.js"></script>
    <script src="../../Scripts/toastr.min.js"></script>
    <script src="../../Scripts/toastr.js"></script>
    <script src="../../Scripts/numeral.min.js"></script>
     <script src="../../Scripts/sweetalert.js"></script>
    <script>
        function download(FileName)
        {

            window.open("/content/FileCPQ/"+FileName);
            //alert(FileName);
        }
        function bindData() {
            $.ajax({
                type: "POST",
                url: "DataCPQ.aspx/AjaxGetDataCPQ",
                // data: '{Dep: "' + sessionStorage.Depcode + '",WC: "' + sessionStorage.WC + '",JigCode: "' + $("#txtSearch").val() + '"}',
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
                    //$("#countAttachPicture").empty();
                    //$("#countAttachPicture").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "   รายการ"); 

                    var table = $('#example').DataTable({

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
                             { "data": "JIG_NAME" },
                             { "data": "JIG_CODE" },
                             { "data": "REV" },
                             { "data": "JIGRANK" },
                             //{ "data": "PREPARED" },
                             {
                                 "targets": 0,
                                 "data": function (row, type, val, meta) {
                                     
                                     return "<button type='button' class='btn btn-primary btn-xs'  onclick='download(" + '"' + row.CPQ + '"' + ");'   >  <i class='fa fa-file'></i> Download</button>";
                                 }
                             },
                        ]
                    });
                    $('#example thead tr:eq(0) th').each(function (i) {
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
            bindData();
           
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System :Data CPQ Jig/Tool<i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />
     <table id="example" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
        <thead>
            <tr>
                <th style="width: 3%">#</th>
                <th style="width: 25%">Jig Name<i class="fa fa-sort"></i></th>
                <th style="width: 15%">Jig Code</th>
                <th style="width: 5%">Rev</th>
                <th style="width: 5%">Rank</th>
                <%--<th>Regis By</th>--%>
                <th style="width:7%"></th>
            </tr>
        </thead>
    </table>
</asp:Content>
