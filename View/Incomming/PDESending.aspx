<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="PDESending.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Incomming.PDESending" %>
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

         function bindData(stockId) {
             var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
             //URLAPI = "http://localhost:5246/";
             fetch(URLAPI + 'Incoming/GetDataWaitSendToUser', {
                  method: 'POST', // ระบุ Method เป็น POST
                  headers: {
                      'Content-Type': 'application/json', // ระบุ Content-Type ว่าข้อมูลที่เราส่งไปเป็น JSON
                  },
                 body: JSON.stringify(stockId), // แปลง JavaScript object เป็น JSON string
              })
                  .then(response => {
                      if (!response.ok) {
                          throw new Error(`HTTP error! status: ${response.status}`);
                      }
                      return response.json();
                  })
                  .then(dataJson => {
                     
                      console.log('GetDataWaitSendToUser:', data);
                  })
                  .catch(error => {
                      console.error('GetDataWaitSendToUser:', error);
                  });
          }

         $(document).ready(function () {
             $("#txtSearch").focus();
             $("#txtSearch").on('keydown', function postinput() {

                 var key = event.keyCode;
                 if (key == 13) {
                     var table = document.getElementById('tbbeforeRegister');
                     var CheckReplete = false;
                     for (var r = 0, n = table.rows.length; r < n; r++) {

                         if (table.rows[r].cells[1].innerHTML == $('#txtSearch').val()) {
                             CheckReplete = true;
                         }

                     }

                     if (!CheckReplete) {
                         var result = "";
                         bindData($("#txtSearch").val());

                         //$.ajax({
                         //    type: "POST",
                         //    url: "Sending.aspx/AjaxGetDataStock",
                         //    data: '{Column: "' + "STOCK_ID" + '",Keyword: "' + $("#txtSearch").val() + '"}',
                         //    contentType: "application/json; charset=utf-8",
                         //    dataType: "json",
                         //    beforeSend: function () {
                         //        $("#modalMsgLoading").modal({
                         //            backdrop: 'static',
                         //            keyboard: false
                         //        });
                         //        //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                         //    },
                         //    success: function (response) {
                         //        var CountNo = 1;
                         //        _data = response.d;
                         //        _data = $.parseJSON(_data);
                         //        if (_data.length > 0) {
                         //            result += "<tr>";
                         //            result += "<td>" + parseInt(table.rows.length + 1) + "</td>";
                         //            result += "<td>" + _data[0]["STOCK_ID"] + "</td>";
                         //            result += "<td>" + _data[0]["JIG_NAME"] + "</td>";
                         //            result += "<td>" + _data[0]["JIG_CODE"] + "</td>";
                         //            result += "<td>" + _data[0]["REV_INSTOCK"] + "</td>";
                         //            result += "<td>" + _data[0]["JIGRANK"] + "</td>";

                         //            result += "</tr>";
                         //            $("#tbbeforeRegister").append(result);

                         //            $("#countScan").empty();
                         //            $("#countScan").append(table.rows.length);

                         //        }
                         //        else {
                         //            //toastr.error("ไม่พบข้อมูล กรุณาตรวจสอบสถานของ Jig/Tool!!!", "ข้อความแจ้งเตือนจากระบบ", {
                         //            //    "closeButton": false,
                         //            //    "debug": false,
                         //            //    "newestOnTop": false,
                         //            //    "progressBar": true,
                         //            //    "positionClass": "toast-top-left",
                         //            //    "preventDuplicates": false,
                         //            //    "onclick": null,
                         //            //    "showDuration": "300",
                         //            //    "hideDuration": "1000",
                         //            //    "timeOut": "3000",
                         //            //    "extendedTimeOut": "1000",
                         //            //    "showEasing": "swing",
                         //            //    "hideEasing": "linear",
                         //            //    "showMethod": "fadeIn",
                         //            //    "hideMethod": "fadeOut"

                         //            //});

                         //        }
                         //        $("#modalMsgLoading").modal('toggle');
                         //    },
                         //    error: function (XMLHttpRequest, textStatus, errorThrown) {

                         //    }

                         //});
                     }
                     else {
                         toastr.error("ข้อมูลซ้ำ มีในรายการแล้ว!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

                 }


             });
             $("#ddlWC").change(function () {
                 setDep($("#ddlWC").val());
             });
             $('body').on('click', '#btnBeforeSending', function () {
                 var table = document.getElementById('tbbeforeRegister');
                 if (table.rows.length > 0) {
                     setMember();
                     setWC();
                     $("#modalSending").modal();
                 }
                 else {
                     toastr.error("ไม่มีข้อมูล!!!", "ข้อความแจ้งเตือนจากระบบ", {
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


             });
             $('body').on('click', '#btnCancel', function () {

                 window.location = "../../View/Incomming/Sending.aspx";
             });
             $('body').on('click', '#btnSave', function () {


                 if (CheckInput()) {

                     var listData = [];
                     var table = document.getElementById('tbbeforeRegister');
                     if (table.rows.length > 0) {
                         for (var r = 0, n = table.rows.length; r < n; r++) {

                             var tempData = {};

                             $.extend(tempData, {
                                 STOCK_ID: (table.rows[r].cells[1].innerHTML),
                                 STATUS: ("Sending"),
                                 MEMBER_SENDING: (sessionStorage.Empno),
                                 DATE_SENDING: (""),
                                 USERRECEIVE: ($("#ddlUserReceive").val()),
                                 DATE_USERRECEIVE: (""),
                                 WC_INSTOCK: ($("#ddlWC").val()),
                                 DEP_INSTOCK: ($("#ddlDep").val()),
                             });
                             listData.push(tempData)
                         }

                         $.ajax({
                             type: "POST",
                             url: "Sending.aspx/AjaxSetSending",
                             data: "{Sending: " + JSON.stringify(listData) + "}",
                             contentType: "application/json; charset=utf-8",
                             dataType: "json",
                             beforeSend: function () {
                                 $("#modalMsgLoading").modal({
                                     backdrop: 'static',
                                     keyboard: false
                                 });
                             },
                             success: function (response) {
                                 $("#modalMsgLoading").modal('toggle');
                                 var _data = response.d;
                                 _data = $.parseJSON(_data);
                                 if (_data == true) {
                                     $("#modalSending").modal("toggle");
                                     swal.fire({
                                         title: "System notification message",
                                         text: "Sending Jig/Tool successfully",
                                         icon: "success",
                                         dangerMode: true,
                                         confirmButtonClass: "btn-success",
                                         confirmButtonText: "OK",
                                         customClass: {
                                             popup: 'my-custom-popup-class',
                                             title: 'my-custom-title-class',
                                             htmlContainer: 'my-custom-content-class'
                                         }
                                     }).then((result) => {
                                         if (result.isConfirmed) {
                                             window.location = "../../View/Incomming/Sending.aspx";
                                         }
                                     });


                                     
                                 }
                                 else {
                                     toastr.error("Debug Fail กรุณาลองใหม่อีกครั้ง!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

                     }



                 }
             });
         });
     </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <br />
    <h2><i class="fa fa-qrcode"></i><i>ระบบรับ Jig/Tool (Production Engineering Jig) </i></h2>
    <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">
                <input type="text" class="form-control" id="txtSearch" placeholder="Scan Barcode......" style="width: 600px;">
            </div>

        </div>
    </div>
</asp:Content>
