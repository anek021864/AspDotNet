<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="SendingProgressive.aspx.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.PRIssue.SendingProgressive_aspx" %>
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
 <script src="../../dist/Scaner/jquery.scannerdetection.js"></script>
 <link href="../../css/sweetalert.css" rel="stylesheet" />
 <script>
     function bindData() {

         $.ajax({
             type: "POST",
             url: "SendingRoute.aspx/AjaxViewSendingRoute",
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


                 var table = $('#tbSendingRoute').DataTable({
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
                         { "data": "JIG_CODE" },
                         { "data": "JIG_NAME" },
                         { "data": "MODEL_ID" },
                         { "data": "TYPE" },
                         { "data": "QTY" },
                         { "data": "USERORDER" },
                         { "data": "PRNUMBER" },
                         { "data": "UPDRAWING" },
                         { "data": "SENDING_NUMBER" },
                         { "data": "PRINT_BY" },
                         { "data": "PRINT_DATE" },
                         { "data": "SEND1_BY" },
                         { "data": "SEND1_DATE" },
                         { "data": "MEMBER_RECEIVE1_BY" },
                         { "data": "MEMBER_RECEIVE1_DATE" },
                         { "data": "ADMIN_RECEIVE1_BY" },
                         { "data": "ADMIN_RECEIVE1_DATE" },
                         { "data": "REQUEST_FAM_BY" },
                         { "data": "REQUEST_FAM_DATE" },
                         { "data": "RECEIVE_FAM_BY" },
                         { "data": "RECEIVE_FAM_DATE" },
                         { "data": "SEND2_BY" },
                         { "data": "SEND2_DATE" },
                         { "data": "RECEIVE2_BY" },
                         { "data": "RECEIVE2_DATE" },
                         { "data": "COMPLETED_BY" },
                         { "data": "COMPLETED_DATE" },
                         { "data": "ROUTE_STATUS_NAME" },



                     ]
                 });

                 $('#tbSendingRoute thead tr:eq(0) th').each(function (i) {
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
     <table id="tbSendingRoute" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 11px">

     <thead>
         <tr>
             <th style="width: 3%"></th>
             <th>Tool Name</th>
             <th>Tool Code</th>
             <th>Model</th>
             <th>Type</th>
             <th>Qty</th>
             <th>Order By</th>
             <th>PR</th>
             <th>PO</th>
             <th>ControlNo</th>
             <th>Print By</th>
             <th>Print Date</th>
             <th>Send Sending1 By</th>
             <th>Send Sending1 Date</th>
             <th>Member Receive By</th>
             <th>Member Receive Date</th>
             <th>Admin Receive Sending Return By</th>
             <th>Admin Receive Sending Return Date</th>
             <th>Req FAM By</th>
             <th>Req FAM Date</th>
             <th>Receive FAM By</th>
             <th>Receive FAM Date</th>
             <th>Send Sending2 By</th>
             <th>Send Sending2 Date</th>
             <th>Member Receive2 By</th>
             <th>Member Receive2 Date</th>
             <th>Completed By</th>
             <th>Completed Date</th>
             <th>Status</th>


         </tr>
         <tr id="tbl_header1">
             <th style="width: 3%"></th>
             <th>Tool Name</th>
             <th>Tool Code</th>
             <th>Model</th>
             <th>Type</th>
             <th>Qty</th>
             <th>Order By</th>
             <th>PR</th>
             <th>PO</th>
             <th>ControlNo</th>
             <th>Print By</th>
             <th>Print Date</th>
             <th>Send Sending1 By</th>
             <th>Send Sending1 Date</th>
             <th>Member Receive By</th>
             <th>Member Receive Date</th>
             <th>Admin Receive Sending Return By</th>
             <th>Admin Receive Sending Return Date</th>
             <th>Req FAM By</th>
             <th>Req FAM Date</th>
             <th>Receive FAM By</th>
             <th>Receive FAM Date</th>
             <th>Send Sending2 By</th>
             <th>Send Sending2 Date</th>
             <th>Member Receive2 By</th>
             <th>Member Receive2 Date</th>
             <th>Completed By</th>
             <th>Completed Date</th>
             <th>Status</th>

         </tr>
     </thead>


 </table>
</asp:Content>

