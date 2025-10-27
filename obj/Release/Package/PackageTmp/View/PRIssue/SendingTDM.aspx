<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="SendingTDM.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.PRIssue.SendingTDM" %>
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

        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode != 46 && charCode > 31
              && (charCode < 48 || charCode > 57))
                return false;

            return true;
        }
        function ComfirmFile(OrderID)
        { 
            //var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
            // if (r == true) {
            var tempData = {};

            $.ajax({
                type: "POST",
                url: "SendingTDM.aspx/exportConfirm",
                data: '{OrderID: "' + OrderID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                beforeSend: function () {

                        
                },
                success: function (response) { 
                    var _data = response.d;
                    if (_data == "True") {
                        bindDataReload(); 
                        $("#modalSending").modal('toggle');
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
                    alert(errorThrown);
                    $(':loading').loading('stop');

                    // $("#modalMsgLoading").modal('toggle');
                }
                     
            }); 
        }
        function ExportSending(OrderID,PRNumber,PONumber) {
            
            $("#modalSending").modal(
               {
                   backdrop: 'static',
                   keyboard: false
               });
            $("#txtOrderID").val(OrderID);
            $("#txtPRNumber").val(PRNumber);
            if (PONumber != "undefined") {
                $("#txtTDMNo").val(PONumber);
            }
            
            
    
        }
        function bindData() {
            $.ajax({
                type: "POST",
                url: "SendingTDM.aspx/AjaxGetDataWaitSendingTDM",
                data: '{Column: "' + "0" + '",Keyword: "' + "" + '",Count: "' + "5" + '"}',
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

                    var table = $('#example').DataTable({
                        responsive: true,

                        "orderable": false,
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'List_SoftwareControl',

                        }],
                        dom:
                            "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                        data: _data,
                        "columnDefs": [{
                            "targets": 'no-sort',
                            "order": []
                        }],
                        columns: [
                         //{
                         //    "data": "id",
                         //    render: function (data, type, row, meta) {
                         //        return meta.row + meta.settings._iDisplayStart + 1;
                         //    }
                         //},
                         { "data": "JIG_NAME" },
                         { "data": "JIG_CODE" },
                         { "data": "QTY" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    if (row.MODEL_ID == null) {
                                        return row.MODEL;
                                    }
                                    else {
                                        return row.MODEL_ID;
                                    }


                                }
                            },
                            { "data": "TYPE" },
                            { "data": "TYPE_SUB" },
                            { "data": "PRNUMBER" },
                            
                        // { "data": "DATEORDER" },

                       
                        
                            { "data": "FIRST_NAME" },
                            {
                                "targets": 0,
                                "visible": false,
                                "data": function (row, type, val, meta) {
                                    if (row.PROMISED_DATE != null) {
                                        var ukDatea = row.PROMISED_DATE.split('/');
                                        var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
                                        var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
                                        return (ukDatea[2] + mm + dd) * 1;
                                    }
                                    else {
                                        return row.DELDATE;
                                    }
                                    //return row.PROMISED_DATE;
                                }
                            },
                          {
                              "targets": 0,

                              "data": function (row, type, val, meta) {
                                  var ukDatea = row.DATEORDER.split('-');
                                  var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
                                  var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
                                  return (ukDatea[2] + '-' + mm + '-' + dd);
                                  //return row.PROMISED_DATE;
                              }
                          },
                           //{
                           //    "targets": 0,
                           //    "visible": false,
                           //    "data": function (row, type, val, meta) {
                           //        var ukDatea = row.DATEORDER.split('-');
                           //        var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
                           //        var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
                           //        return (ukDatea[2] + mm + dd) * 1;
                           //        //return row.PROMISED_DATE;
                           //    }
                           // },
                          //  { "data": "TYPE_SUB" },
                         {
                             "targets": 0,
                             "data": function (row, type, val, meta) {


                                 if (sessionStorage.WC == "5100" || sessionStorage.Brand == "Admin") {

                                     return "<button type='button' class='btn btn-primary btn-xs'  onclick='ExportSending(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + "," + '"' + row.UPDRAWING + '"' + ");'><i class='fa fa-cloud-download'></i> Download</button>";
                                 }
                                 else {
                                     return "";
                                 }

                             }
                         },
                        ],
                        order: [[8, "asc"]],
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
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }

        function bindDataReload() {
            $.ajax({
                type: "POST",
                url: "SendingTDM.aspx/AjaxGetDataWaitSendingTDM",
                data: '{Column: "' + "0" + '",Keyword: "' + "" + '",Count: "' + "5" + '"}',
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
                    var table = $('#example').DataTable();
                    var info = table.page.info();
                    var table = $('#example').DataTable({
                        responsive: true,
                        destroy: true,
                        "orderable": false,
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'List_SoftwareControl',

                        }],
                        dom:
                            "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                        data: _data,
                        "columnDefs": [{
                            "targets": 'no-sort',
                            "order": []
                        }],
                        columns: [
                            //{
                            //    "data": "id",
                            //    render: function (data, type, row, meta) {
                            //        return meta.row + meta.settings._iDisplayStart + 1;
                            //    }
                            //},
                            { "data": "JIG_NAME" },
                            { "data": "JIG_CODE" },
                            { "data": "QTY" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    if (row.MODEL_ID == null) {
                                        return row.MODEL;
                                    }
                                    else {
                                        return row.MODEL_ID;
                                    }


                                }
                            },
                            { "data": "TYPE" },
                            { "data": "TYPE_SUB" },
                            { "data": "PRNUMBER" },

                            // { "data": "DATEORDER" },



                            { "data": "FIRST_NAME" },
                            {
                                "targets": 0,

                                "data": function (row, type, val, meta) {
                                    var ukDatea = row.DATEORDER.split('-');
                                    var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
                                    var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
                                    return (ukDatea[2] + '-' + mm + '-' + dd);
                                    //return row.PROMISED_DATE;
                                }
                            },
                            //{
                            //    "targets": 0,
                            //    "visible": false,
                            //    "data": function (row, type, val, meta) {
                            //        var ukDatea = row.DATEORDER.split('-');
                            //        var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
                            //        var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
                            //        return (ukDatea[2] + mm + dd) * 1;
                            //        //return row.PROMISED_DATE;
                            //    }
                            // },
                            //  { "data": "TYPE_SUB" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {


                                    if (sessionStorage.WC == "5100" || sessionStorage.Brand == "Admin") {

                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='ExportSending(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-cloud-download'></i> Download</button>";
                                    }
                                    else {
                                        return "";
                                    }

                                }
                            },
                        ],
                        order: [[8, "asc"]],
                    });
             
                    $('#example thead tr:eq(0) th').each(function (i) {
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
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }

        function CheckInput() {

            if ($("#txtPrice").val() == "") {
                $("#txtPrice").focus();
                toastr.error("กรุณาป้อน Price!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                return false;
            }
            if ($("#txtPromisedDate").val()=="") {
                $("#txtPromisedDate").focus();
                toastr.error(" กรุณาป้อน PromisedDate", "ข้อความแจ้งเตือนจากระบบ", {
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
                return false;
            }
            if ($("#txtTDMNo").val() == "") {
                $("#txtTDMNo").focus();
                toastr.error(" กรุณาป้อน TDM Number", "ข้อความแจ้งเตือนจากระบบ", {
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
                return false;
            }
            if (confirm("Are you sure !!!")) {
                return true;
            }
            else {
                return false;
            }
           

        }
        $(document).ready(function () {
            $(function () {
                $("#txtPromisedDate").datetimepicker({ format: 'D/M/YYYY' });


            });
            bindData();
            $('body').on('click', '#btnExportTDM', function (item) {

                var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
                if (r == true) {
                    var tempData = {};

                    $.ajax({
                        type: "POST",
                        url: "JobTDM.aspx/exportTDM",
                       // data: "{PRNumber: " + JSON.stringify(selectedItems) + "}",
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        async: false,
                        beforeSend: function () {
                            $('body ').loading({
                                theme: 'dark',
                                message: 'Please wait...',
                                start: true
                            });
                        },
                        success: function (response) {

                         
                            var _data = response.d;
                            if (_data == "True") {
                                swal.fire({
                                    title: "System notification message",
                                    text: "Successfully",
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
                                        window.open("/content/TempFile/TDM.xlsx");
                                        $('#btnExportTDM').attr('disabled', 'disabled');
                                        $('#btnExportSending').removeAttr("disabled");
                                    }
                                });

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

                            $(':loading').loading('stop');
                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                            alert(errorThrown);
                            $(':loading').loading('stop');
                        }

                    });
                }
            });
            $('body').on('click', '#btnInput', function (item) {
                if (CheckInput()) {
                    $.ajax({
                        type: "POST",
                        url: "SendingTDM.aspx/exportSendingEpplus",
                        data: '{OrderID: "' + $("#txtOrderID").val() + '",ActualPrice: "' + $("#txtPrice").val() + '",PromisedDate: "' + $("#txtPromisedDate").val() + '",TDMNo: "' + $("#txtTDMNo").val() + '"}',
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        beforeSend: function () {
                            $("#modalMsgLoading").modal({
                                backdrop: 'static',
                                keyboard: false
                            });
                            //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                        },
                        success: function (response) {

                            $("#modalMsgLoading").modal('toggle');
                            var _data = response.d;
                            if (_data == "True") {

                                if (_data == "True") {
                                   // window.open("/content/TempFile/.xlsx");

                                    window.open("/content/TempFile/" + $("#txtPRNumber").val().replace("/", "_") + ".xlsx");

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
                                        text: "คุณได้รับไฟล์ทั้งหมดแล้วใช่หรือไม่ ?",
                                        icon: "warning",
                                        showCancelButton: true,
                                        confirmButtonText: "ใช่, ได้รับแล้ว",
                                        cancelButtonText: "ไม่, ยังไม่ได้รับ",

                                        reverseButtons: false
                                    }).then((result) => {
                                        if (result.isConfirmed) {
                                            ComfirmFile($("#txtOrderID").val());

                                        } else if (
                                            /* Read more about handling dismissals below */
                                            result.dismiss === Swal.DismissReason.cancel) {
                                            
                                        }
                                    });

                                     
                                }
                                else {
                                    //toastr.error(_data, "ข้อความแจ้งเตือนจากระบบ", {
                                    //    "closeButton": false,
                                    //    "debug": false,
                                    //    "newestOnTop": false,
                                    //    "progressBar": true,
                                    //    "positionClass": "toast-top-left",
                                    //    "preventDuplicates": false,
                                    //    "onclick": null,
                                    //    "showDuration": "300",
                                    //    "hideDuration": "1000",
                                    //    "timeOut": "3000",
                                    //    "extendedTimeOut": "1000",
                                    //    "showEasing": "swing",
                                    //    "hideEasing": "linear",
                                    //    "showMethod": "fadeIn",
                                    //    "hideMethod": "fadeOut"

                                    //});
                                    alert(_data);
                                }

                            }
                            else {
                                alert(_data);
                            }
                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                            alert(errorThrown);
                            $("#modalMsgLoading").modal('toggle');
                        }

                    });
                }
            });
            
        });



      </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : ออกเอกสาร Sending สำหรับงาน TDM<i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>

    <div class="table-responsive">
        <br />
        <table id="example" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px">
            <thead>
                <tr>
                    <th>Jig Name<i class="fa fa-sort"></i></th>
                    <th>Jig Code</th>
                    <th style="width: 5%">Qty</th>
                    <th style="width: 10%">Model</th>
                    <th style="width: 5%">Type</th>
                    <th style="width: 12%">Type sub</th>
                    <th style="width: 10%">PR</th>
                     <th style="width: 12%">Request Date</th>
                    <th style="width: 12%">Request Date</th>
                    <th style="width: 12%">Request By</th>
                    <th style="width: 7%"></th>
                </tr>
                <tr id="tbl_header1">
                    <th>Jig Name<i class="fa fa-sort"></i></th>
                    <th>Jig Code</th>
                    <th style="width: 5%">Qty</th>
                    <th style="width: 10%">Model</th>
                    <th style="width: 5%">Type</th>
                    <th style="width: 12%">Type sub</th>
                    <th style="width: 10%">PR</th>
                     <th style="width: 12%">Request Date</th>
                    <th style="width: 12%">Request Date</th>
                    <th style="width: 12%">Request By</th>
                    <th style="width: 7%"></th>

                </tr>
            </thead>
        </table>
    </div>



     <div id="modalSending" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">

                <div class="modal-content">
                    <div class="modal-header " style="font-weight: bold; font-size: x-large">
                        กรุณากรอกข้อมูลให้ถูกต้อง และครบถ้วน !!!
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">


                        <div class="form-horizontal ">

                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Order ID :</label>
                                <div class="col-sm-10">
                                    <input id="txtOrderID" type="text" class="form-control" readonly />

                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">PR Number:</label>
                                <div class="col-sm-10">
                                    <input id="txtPRNumber" type="text" class="form-control" readonly />

                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Actual Price :</label>
                                <div class="col-sm-10">
                                    <input id="txtPrice" type="text" class="form-control" placeholder="Price" onkeypress="return isNumberKey(event)"/>

                                </div>
                            </div>

                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Promised Date :</label>
                                <div class="col-sm-10">
                                    <input id="txtPromisedDate" type="text" class="form-control" placeholder="Date" />

                                </div>
                            </div>
                              <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">TDM Order No :</label>
                                <div class="col-sm-10">
                                    <input id="txtTDMNo" type="text" class="form-control" placeholder="Order No" />

                                </div>
                            </div>
                            
                        </div>



                    </div>
                    <div class="modal-footer">
                        <button type="button" id="btnclose" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
                        <button type="button" id="btnInput" class="btn btn-primary">Save</button>
                    </div>
                </div>
            </div>

        </div>
    </div>
</asp:Content>
