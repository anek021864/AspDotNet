<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="JobTDM.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.PRIssue.JobTDM" %>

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
        function ComfirmFile(OrderID)
        { 
            //var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
            // if (r == true) {
            var tempData = {};

            $.ajax({
                type: "POST",
                url: "JobTDM.aspx/AjaxSetDataConfirmLoadTDM", 
                data: '{OrderID: "' + OrderID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {

                        
                },
                success: function (response) { 
                    var _data = response.d;
                    if (_data == "true") {
                       
                        bindDataReload();
                            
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

                       
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                    alert(errorThrown);
                    $(':loading').loading('stop');

                    // $("#modalMsgLoading").modal('toggle');
                }
                     
            }); 
        }
        function ExportSending(OrderID) {
            $.ajax({
                type: "POST",
                url: "JobTDM.aspx/exportTDM",
                data: '{Order_ID: "' + OrderID + '"}',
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

                   
                    var _data = response.d;
                    if (_data == "True") {
                        window.open("/content/TempFile/TDM.xlsx");
                        if (_data == "True") {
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
                                text: "คุณได้รับเอกสาร JOB REQUEST TDM แล้ว ใช่หรือไม่ ?",
                                icon: "warning",
                                showCancelButton: true,
                                confirmButtonText: "ใช่, ได้รับแล้ว",
                                cancelButtonText: "ไม่, ยังไม่ได้รับ",

                                reverseButtons: false
                            }).then((result) => {
                                if (result.isConfirmed) {
                                    ComfirmFile(OrderID);

                                } else if (
                                    /* Read more about handling dismissals below */
                                    result.dismiss === Swal.DismissReason.cancel) {
                                    //swalWithBootstrapButtons.fire({
                                    //    title: "Cancelled",
                                    //    text: "Your imaginary file is safe :)",
                                    //    icon: "error"
                                    //});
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

                    }

                    $(':loading').loading('stop');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                    alert(errorThrown);
                    $(':loading').loading('stop');
                }

            });
        }
        function bindData() {
            $.ajax({
                type: "POST",
                url: "JobTDM.aspx/AjaxGetDataWaitIssueTDM",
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
                        dom: "<'row'<'col-sm-6'><'col-sm-6'>>" + "<'row'<'col-sm-12'tr>>" + "<'row'<'col-sm-5'i><'col-sm-7'p>>",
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
                         { "data": "MODEL" },
                         { "data": "TYPE" },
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
                           {
                               "targets": 0,
                               "visible": false,
                               "data": function (row, type, val, meta) {
                                   var ukDatea = row.DATEORDER.split('-');
                                   var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
                                   var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
                                   return (ukDatea[2] + mm + dd) * 1;
                                   //return row.PROMISED_DATE;
                               }
                           },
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
                url: "JobTDM.aspx/AjaxGetDataWaitIssueTDM",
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
                        dom: "<'row'<'col-sm-6'><'col-sm-6'>>" + "<'row'<'col-sm-12'tr>>" + "<'row'<'col-sm-5'i><'col-sm-7'p>>",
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
                      { "data": "MODEL" },
                      { "data": "TYPE" },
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
                        {
                            "targets": 0,
                            "visible": false,
                            "data": function (row, type, val, meta) {
                                var ukDatea = row.DATEORDER.split('-');
                                var mm = ukDatea[1].length < 2 ? '0' + ukDatea[1] : ukDatea[1];
                                var dd = ukDatea[0].length < 2 ? '0' + ukDatea[0] : ukDatea[0];
                                return (ukDatea[2] + mm + dd) * 1;
                                //return row.PROMISED_DATE;
                            }
                        },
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
        $(document).ready(function () {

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
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : ออกเอกสาร JOB REQUEST FORM TO TDM DIV. <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>

  <%--  <br />
    <button type="button" id="btnExportTDM" class="btn btn-primary" data-toggle="modal" style="font-weight: bold">1. <i class="fa fa-file-excel-o"></i>&nbsp;โหลด TDM File </button>--%>
   <%-- <button type="button" id="btnExportSending" class="btn btn-primary" data-toggle="modal" style="font-weight: bold;" disabled="disabled">2. <i class="fa fa-file-excel-o"></i>&nbsp;โหลด Sending File</button>--%>
   <%-- <button type="button" id="btnConfirm" class="btn btn-primary" data-toggle="modal" style="font-weight: bold" disabled="disabled">2. <i class="fa fa-check-square-o"></i>&nbsp;Confirm File</button>--%>
    <div class="table-responsive">
        <br />
        <table id="example" class="table table-striped table-bordered table-hover" style="width: 100%;font-size:12px">

            <thead>
                <tr>
                    <%--<th style="width: 3%"></th>--%>
                    <th>Jig Name<i class="fa fa-sort"></i></th>
                    <th>Jig Code</th>
                    <th style="width: 5%">Qty</th>
                    <th style="width: 10%">Model</th>
                    <th style="width: 10%">Type</th>
                    <th style="width: 12%">Request Date</th>
                    <th style="width: 12%">Request Date</th>
                    <th style="width: 12%">Request By</th>
                     <th style="width: 7%"></th>
                </tr>
                  <tr id="tbl_header1">
                               <%--<th style="/*width: 3%*/"></th>--%>
                    <th>Jig Name<i class="fa fa-sort"></i></th>
                    <th>Jig Code</th>
                    <th style="width: 5%">Qty</th>
                    <th style="width: 10%">Model</th>
                    <th style="width: 10%">Type</th>
                    <th style="width: 12%">Request Date</th>
                    <th style="width: 12%">Request Date</th>
                    <th style="width: 12%">Request By</th>
                     <th style="width: 7%"></th>

                            </tr>
            </thead>


        </table>
    </div>
</asp:Content>
