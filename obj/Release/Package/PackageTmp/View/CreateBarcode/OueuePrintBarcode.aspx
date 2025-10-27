<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="OueuePrintBarcode.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.CreateBarcode.OueuePrintBarcode" %>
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
    <link href="../../css/sweetalert.css" rel="stylesheet" />
    <script type="text/javascript" charset="utf-8">

        function bindData() {
            $.ajax({
                type: "POST",
                url: "OueuePrintBarcode.aspx/AjaxGetdataQueue",
              
                contentType: "application/json; charset=utf-8",
                sync: false,
                dataType: "json",
                beforeSend: function () {
                 
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    var table = $('#example').DataTable({

                        dom: 'Bfrtip',
                        buttons: [
                            {
                                extend: 'excelHtml5',
                                title: 'DataQueuePrintBarcode'
                            },

                        ],
                        data: _data, 
                        destroy: true,
                        "pageLength": 50,
                        columns: [
                            {
                                "width": "5%", "data": "id",
                                render: function (data, type, row, meta) {
                                    return meta.row + meta.settings._iDisplayStart + 1;
                                }
                            },
                            { "data": "STOCK_ID" },
                            { "data": "JIG_CODE" },
                            { "data": "JIG_NAME" },
                            { "data": "JIGRANK" },
                            { "data": "WCCODE" },
                            { "data": "MODEL" },
                            { "data": "USERORDER" },
                            { "data": "DATEORDER" },
                           
                           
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
                    
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        $(document).ready(function () {
            bindData();
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <table id="example" class="table table-striped table-bordered" style="font-size: 12px">
        <thead>
            <tr>
                <th  style="width:4px" >#</th>
                <th >ID</th>
                <th>JigCode</th>
                <th>JigName</th>
                 <th>RANK</th>
                <th>Dep</th>
                <th>Model</th>
                <th>OrderBy</th>
                 <th>Date</th>
                

            </tr>
              <tr>
                <th style="width:4px">#</th>
                <th >ID</th>
                <th>JigCode</th>
                <th>JigName</th>
                       <th>RANK</th>
                <th>Dep</th>
                <th>Model</th>
                <th>OrderBy</th> 
                    <th>Date</th>
            </tr>
        </thead>


    </table>
      
</asp:Content>
