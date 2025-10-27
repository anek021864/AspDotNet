<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="CRSNAttachSparePart.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.PRIssue.CRSNAttachSparePart" %>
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
     <script>
         function popUp(OrderId, PrNumber) {
             $("#txtOrderId").val(OrderId);
             $("#txtPR").val(PrNumber);
             $("#modelAttach").modal();

         }
         function bindData() {
             $.ajax({
                 type: "POST",
                 url: "CRSNAttachSparePart.aspx/GetDataWaitAttachCRNSSparePart",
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
                     _data = response.d;
                     _data = $.parseJSON(_data);
                     var table = $('#tbCRNS').DataTable({
                         responsive: true,
                         destroy: true,
                         dom:
                             "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                             "<'row'<'col-sm-12'tr>>" +
                             "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                         buttons: [{
                             extend: 'excelHtml5',
                             title: 'CRNS',

                         }],
                         data: _data,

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
                             { "data": "MODEL" },
                             { "data": "TYPE" },
                             { "data": "DATEORDER" },
                             { "data": "FIRST_NAME" },
                             {
                                 "targets": 0,
                                 "data": function (row, type, val, meta) {
                                     return "<button type='button' class='btn btn-primary btn-xs'  onclick='popUp(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-check'></i> Click</button>";
                                 }
                             },
                         ],
                         //order: [[6, "asc"]],

                     });
                     $('#tbCRNS thead tr:eq(0) th').each(function (i) {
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

         $(document).ready(function () {
             bindData();
         });

     </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table id="tbCRNS" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px">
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
    <div id="modelAttach" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>
                <div class="modal-body">
                    <div class="form-horizontal ">
                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-3 control-label">Order ID :</label>
                            <div class="col-sm-9">
                                <input id="txtOrderId" type="text" class="form-control" readonly="readonly" />
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-3 control-label">PR Number :</label>
                            <div class="col-sm-9">
                                <input id="txtPR" type="text" class="form-control" readonly="readonly" />
                            </div>
                        </div>
                        <div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-3 control-label">CRNS Attach :</label>
                                <div class="col-sm-9">
                                    <input id="fileCRNS" type="file" class="form-control" accept=".pdf" onchange="PDFLoad(this,'img');" />
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" id="btnSaveFiel" class="btn btn-primary">Save</button>
                    <button type="button" class="btn btn-default" data-dismiss="modal">Cancel</button>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
