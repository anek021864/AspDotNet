<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MasterManualOrder.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.MasterData.MasterManualOrder" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />
    <link href="../../vendor/bootstrap/css/bootstrap-datetimepicker.css" rel="stylesheet" />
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
     <script type="text/javascript" charset="utf-8">
         function deleteOrder(ORDER_ID) {
             $("#OrderID").empty();
             $("#OrderID").html(ORDER_ID);
             $.ajax({
                 type: "POST",
                 url: "MasterManualOrder.aspx/AjaxGetDeleteOrder",
                 data: '{Column: "' + "ORDER_ID" + '",Keyword: "' + ORDER_ID + '"}',
                 contentType: "application/json; charset=utf-8",
                 dataType: "json",
                 sync: false,
                 beforeSend: function () {
                     $("#modalMsgLoading").modal({
                         backdrop: 'static',
                         keyboard: false
                     });
                     //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                 },
                 success: function (response) {

                     _data = response.d;
                     _data = $.parseJSON(_data);
                     $("#countListOrder").empty();
                     $("#countListOrder").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");
                     $(function () {
                         $("#jsGridDeleteOrder").jsGrid({
                             width: "100%",

                             inserting: false,
                             sorting: true,
                             paging: true,
                             data: _data,
                             paging: true,
                             pageSize: 15,
                             pageButtonCount: 5,
                             pagerContainer: null,
                             pagerFormat: "หน้าปัจุบัน: {pageIndex} &nbsp;&nbsp; {first} {prev} {pages} {next} {last} &nbsp;&nbsp; จำนวนหน้าทั้งหมด: {pageCount}",
                             pagePrevText: "ก่อนหน้า",
                             pageNextText: "ถัดไป",
                             pageFirstText: "หน้าแรก",
                             pageLastText: "หน้าสุดท้าย",
                             pageNavigatorNextText: "&#8230;",
                             pageNavigatorPrevText: "&#8230;",

                             onRefreshing: function (args) {

                                 CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
                             },

                             fields: [
                                  {
                                      css: "h6", width: "5%", align: "center", title: "No", itemTemplate: function (value) {
                                          return CountNo++;
                                      }
                                  },

                                     { name: "STOCK_ID", type: "text", width: "15%", title: "ID", css: "h6" },
                                      { name: "JIG_CODE", type: "text", width: "15%", title: "JigCode", css: "h6" },
                                { name: "JIG_NAME", type: "text", width: "30%", title: "JigName", css: "h6" },
                                { name: "REV_INSTOCK", type: "text", width: "5%", title: "Rev", css: "h6" },
                                 { name: "JIGRANK", type: "text", width: "5%", title: "Rank", css: "h6" },


                             ]
                         });

                     });
                     $("#modalMsgLoading").modal('toggle');
                     $("#modalDelete").modal();
                 },
                 error: function (XMLHttpRequest, textStatus, errorThrown) {

                 }

             });

         }
         function bindData() {
             $.ajax({
                 type: "POST",
                 url: "MasterManualOrder.aspx/AjaxGetDataManualOrder",
                 data: '{Column: "' + $("#ddlColumn").val() + '",Keyword: "' + $("#txtSearch").val() + '"}',
                 contentType: "application/json; charset=utf-8",
                 dataType: "json",
                 sync: false,
                 beforeSend: function () {
                     $("#modalMsgLoading").modal({
                         backdrop: 'static',
                         keyboard: false
                     });
                     //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                 },
                 success: function (response) {
                     $("#modalMsgLoading").modal('toggle');
                     _data = response.d;
                     _data = $.parseJSON(_data);
                     $("#countListOrder").empty();
                     $("#countListOrder").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");
                     $(function () {
                         $("#jsGrid").jsGrid({
                             width: "100%",

                             inserting: false,
                             sorting: true,
                             paging: true,
                             data: _data,
                             paging: true,
                             index: 1,
                             pageSize: 15,
                             pageButtonCount: 5,
                             pagerContainer: null,
                             pagerFormat: "หน้าปัจุบัน: {pageIndex} &nbsp;&nbsp; {first} {prev} {pages} {next} {last} &nbsp;&nbsp; จำนวนหน้าทั้งหมด: {pageCount}",
                             pagePrevText: "ก่อนหน้า",
                             pageNextText: "ถัดไป",
                             pageFirstText: "หน้าแรก",
                             pageLastText: "หน้าสุดท้าย",
                             pageNavigatorNextText: "&#8230;",
                             pageNavigatorPrevText: "&#8230;",

                             onRefreshing: function (args) {

                                 CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
                             },

                             fields: [
                                  {
                                      css: "h6", width: 5, align: "center", title: "No", itemTemplate: function (value) {
                                          return CountNo++;
                                      }
                                  },
                                
                                { name: "JIG_NAME", type: "text", width: "30%", title: "JigName", css: "h6" },
                                { name: "JIG_CODE", type: "text", width: "20%", title: "JigCode", css: "h6" },
                                { name: "REV", type: "text", width: "5%", title: "Rev.", css: "h6" },
                                { name: "QTY", type: "text", width: "5%", title: "QTy", css: "h6" },
                                { name: "STATUS", type: "text", title: "Status", css: "h6" }, 
                                {
                                       width: "7%", css: "h6", itemTemplate: function (value, item) {
                                           var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);
                                           var $customButton = $(" <button type='button'   class='btn btn-danger btn-sm ' data-toggle='modal' ><i class='fa fa-archive'></i>&nbsp;ลบ</button>")
                                               .text(item.Name)
                                               .click(function (e) {
                                                   deleteOrder(item.ORDER_ID);
                                                   e.stopPropagation();
                                               });

                                           return $result.add($customButton);
                                       }
                                   }

                             ]
                         });
                     });

                 },
                 error: function (XMLHttpRequest, textStatus, errorThrown) {

                 }
             });
         }
         var CountNo = 0;
         $(document).ready(function () {
             if (sessionStorage.Brand != "Admin") {
                 $('#modalAccess').modal({
                     backdrop: 'static',
                     keyboard: false
                 });
             }
             $(function () {
                 $("#txtDelDate").datetimepicker({ format: 'YYYY-MM-DD' });
                 $("#txtDebugDate").datetimepicker({ format: 'YYYY-MM-DD' });
                 $("#txtSendingDate").datetimepicker({ format: 'YYYY-MM-DD' });
             });

             bindData();

             $("#txtSearch").on('keydown', function postinput() {
                 var key = event.keyCode;
                 if (key == 13) {
                     bindData();
                 }
             }); 
             $('body').on('click', '#btnDeleteOrder', function () {
                 $("#modalDelete").modal('toggle');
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
                     text: "Are you sure delete ?",
                     icon: "warning",
                     showCancelButton: true,
                     confirmButtonText: "Yes, Delete",
                     cancelButtonText: "No, Cancel delete",

                     reverseButtons: false
                 }).then((result) => {
                     if (result.isConfirmed) {
                         $.ajax({
                             type: "POST",
                             url: "MasterOrder.aspx/DeleteOrder",
                             data: '{OrderID: "' + $("#OrderID").html() + '"}',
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
                                 var _data = response.d;
                                 $("#modalMsgLoading").modal('toggle');

                                 if (_data == "true") {
                                     toastr.success("ลบข้อมูลเรียบร้อยแล้วครับ", "ข้อความแจ้งเตือนจากระบบ", {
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

                                     bindData();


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
                                 if (XMLHttpRequest.responseJSON == undefined) {
                                     if (XMLHttpRequest.statusText == 'timeout') {
                                         result = [false, 'มีการโหลดข้อมูลที่ใช้เวลานาน \r\n' + url + ' \r\n' + XMLHttpRequest.statusText + ' ( Status : ' + XMLHttpRequest.status + ' )'];
                                     } else if (XMLHttpRequest.statusText == 'NetworkError') {
                                         result = [false, 'NetworkError'];
                                     } else {
                                         result = [false, url + ' \r\n' + XMLHttpRequest.statusText + ' ( Status : ' + XMLHttpRequest.status + ' )'];
                                     }
                                 } else if (XMLHttpRequest.responseJSON.Message != undefined)
                                     result = [false, url + ' \r\n' + XMLHttpRequest.responseJSON.Message];
                             }
                         });

                     } else if (
                         /* Read more about handling dismissals below */
                         result.dismiss === Swal.DismissReason.cancel) {
                         $("#modalDelete").modal();
                     }
                 }); 

             });
         });
     </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">
                <select id="ddlColumn" class="btn btn-default" style="width:150px">
                    <option value="0">กรุณาเลือก</option>
                    <option value="ORDER_ID">Order ID</option>
                    <option value="T_STJIG_CENTER.JIG_NAME">Jig Name</option>
                    <option value="T_STJIG_CENTER.JIG_CODE">Jig Code</option> 



                </select>
                <div class="input-group custom-search-form">
                    <input type="text" class="form-control" id="txtSearch" placeholder="enter key......" style="width: 300px">
                    <span class="input-group-btn">

                        <button class="btn btn-success" type="button" id="btnExport">
                            <i class="fa fa-file"></i>&nbsp;&nbsp;Excel
                        </button>
                    </span>
                </div>
            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>
      <div id="modalMsgLoading" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-content" style="text-align: center;">
                    <br />
                    <img alt="" src="../../images/loading/Preloader_1.gif" width="50" height="50" />
                    <br />
                    <p style="font-weight: bold; color: #8b0707">กรุณารอ...</p>

                </div>
            </div>

        </div>
    </div>
    <div style="color: #8b0707" id="countListOrder"></div>
    <div id="jsGrid"></div>

    <div id="modalDelete" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                 <button type="button" class="btn btn-default" data-dismiss="modal">ยกเลิก</button>
                    <button type="button" id="btnDeleteOrder" class="btn btn-danger">ลบทั้งหมด</button>
                </div>
                <div class="modal-body">
                    Order ID = <span id="OrderID" style="color:#ac0a0a"></span>
                    <br />
                   <span style="color:#ac0a0a">หากคุณลบ Jig ที่มีอยู่ใน List ข้างล้าง จะถูกลบไปด้วย</span>
                    <div id="jsGridDeleteOrder"></div> 
                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>
</asp:Content>
