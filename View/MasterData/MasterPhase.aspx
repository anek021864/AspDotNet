<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MasterPhase.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.MasterData.MasterPhase" %>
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
    <link href="../../css/Popup.css" rel="stylesheet" />
       <script type="text/javascript" charset="utf-8">
        var Search = [];
        var infoPage;
        var pageLength;
        function CheckInput() {

            if ($("#txtAddClassifierID").val() == "") {
                $("#txtAddClassifierID").focus();
                toastr.error("กรุณาป้อน Classifier ID!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtAddClassifierName").val() == "") {
                $("#txtAddClassifierName").focus();
                toastr.error("กรุณาป้อน Classifier Name!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            if (!confirm("Are you sure!!!")) {
                return false;
            }
            return true;

        }

        function bindData() {
            $.ajax({
                type: "POST",
                url: "MasterPhase.aspx/AjaxGetDataPhase",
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
                             { "data": "PHASE_ID" },
                             { "data": "PHASE_NAME" },

                             {
                                 "targets": 0,
                                 "data": function (row, type, val, meta) {
                                     return "<button type='button' class='btn btn-primary btn-xs'  onclick='EditPhase(" + '"' + row.PHASE_ID + '"' + "," + '"' + row.PHASE_NAME + '"' + ");'   ><i class='fa fa-edit'></i> แก้ไข</button>";
                                 }
                             },

                             {
                                 "targets": 0,
                                 "data": function (row, type, val, meta) {
                                     return "<button type='button' class='btn btn-danger btn-xs'  onclick='DeletePhase(" + '"' + row.PHASE_ID + '"' + ");'   ><i class='fa fa-trash'></i> ลบ</button>";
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
        function bindDataReload() {
            $.ajax({
                type: "POST",
                url: "MasterPhase.aspx/AjaxGetDataPhase",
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
                    var CountNo = 1;
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    var table = $('#example').DataTable();
                    var info = table.page.info();
                    var table = $('#example').DataTable({
                        responsive: true,
                        destroy: true,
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
                           { "data": "PHASE_ID" },
                           { "data": "PHASE_NAME" },

                           {
                               "targets": 0,
                               "data": function (row, type, val, meta) {
                                   return "<button type='button' class='btn btn-primary btn-xs'  onclick='EditPhase(" + '"' + row.PHASE_ID + '"' + "," + '"' + row.PHASE_NAME + '"' + ");'   ><i class='fa fa-edit'></i> แก้ไข</button>";
                               }
                           },

                           {
                               "targets": 0,
                               "data": function (row, type, val, meta) {
                                   return "<button type='button' class='btn btn-danger btn-xs'  onclick='DeletePhase(" + '"' + row.PHASE_ID + '"' + ");'   ><i class='fa fa-trash'></i> ลบ</button>";
                               }
                           },
                        ]
                    });
                    infoPage = table.page.info();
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
                    $(':loading').loading('stop');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                    $(':loading').loading('stop');
                }
            });
        }

        function CheckInput() {

            if ($("#txtAddPhaseID").val() == "") {
                $("#txtAddPhaseID").focus();
                toastr.error("กรุณาป้อน PhaseID !!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtAddPhaseName").val() == "") {
                $("#txtAddPhaseName").focus();
                toastr.error("กรุณาป้อน PhaseName!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            if (!confirm("Are you sure!!!")) {
                return false;
            }
            return true;

        }
        function EditPhase(PHASE_ID, PHASE_NAME) {

            $("#modalEditPhase").modal({
                backdrop: 'static',
                keyboard: false
            });


            $("#txtEditPhaseID").val(PHASE_ID);
            $("#txtEditPhaseName").val(PHASE_NAME);
           // bindDataReload();
        }
        function DeletePhase(PHASE_ID) {
            if (!confirm("Are you sure!!!")) {
                return false;
            }
            $.ajax({
                type: "POST",
                url: "MasterPhase.aspx/AjaxDeleteDataPhase",
                data: '{PHASE_ID: "' + PHASE_ID + '"}',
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
                    if (_data == "true") {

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
                                bindDataReload();
                            }
                        }); 
                    }
                    else {
                        toastr.error(_data + "กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
            bindDataReload();
        }
        $(document).ready(function () {
            bindData();
            if (sessionStorage.Brand != "Admin") {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }

            $('body').on('click', '#btnShowModalAddPhase', function () {
                $("#modalAddPhase").modal({
                    backdrop: 'static',
                    keyboard: false
                });
            });

            $('body').on('click', '#btnAdd', function () {
                if (CheckInput()) {
                    var tempData = {};

                    $.ajax({
                        type: "POST",
                        url: "MasterPhase.aspx/AjaxSetDataPhase",
                        data: '{PHASE_ID: "' + $("#txtAddPhaseID").val() + '",PHASE_NAME: "' + $("#txtAddPhaseName").val() + '"}',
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
                            if (_data == "true") {
                                $("#modalAddPhase").modal('toggle');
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
                                        bindDataReload();
                                    }
                                }); 
                            }
                            else {
                                toastr.error(_data + "กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                        error: function (XMLHttpRequest, textStatus, errorThrown) {

                        }
                    });
                }
            });
            $('body').on('click', '#btnEdit', function () {


                if (!confirm("Are you sure!!!")) {
                    return false;
                }
                $.ajax({
                    type: "POST",
                    url: "MasterPhase.aspx/AjaxUpdateDataPhase",
                    data: '{PHASE_ID: "' + $("#txtEditPhaseID").val() + '",PHASE_NAME: "' + $("#txtEditPhaseName").val() + '"}',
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
                        if (_data == "true") {
                            $("#modalEditPhase").modal('toggle');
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
                                    bindDataReload();
                                }
                            }); 
                        }
                        else {
                            toastr.error(_data + "กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });

            });

        });
       </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <br />
    
    <div style="width: 80%">
        
       
        <button type="button" id="btnShowModalAddPhase" class="btn btn-primary"><i class="fa fa-plus-circle"></i>ต้องการเพิ่ม Phase Order Click</button>
        <br />
        <br />
        <table id="example" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
            <thead>
                <tr>
                    <th style="width: 3%">#</th>
                    <th style="width: 20%">Phase ID<i class="fa fa-sort"></i></th>
                    <th>Phase Name</th>
                    <th style="width: 5%"></th>
                    <th style="width: 5%"></th>
                </tr>
                <tr id="tbl_header1">
                    <th style="width: 3%">#</th>
                    <th style="width: 20%">Phase ID<i class="fa fa-sort"></i></th>
                    <th>Phase Name</th>
                    <th style="width: 5%"></th>
                    <th style="width: 5%"></th>
                </tr>
            </thead>
        </table>
    </div>

    <div id="modalAddPhase" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog ">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                    <button type="button" class="btn btn-default" data-dismiss="modal">ยกเลิก</button>
                    <button type="button" id="btnAdd" class="btn btn-primary">เพิ่ม Phase Order</button>
                </div>

                <div class="modal-body">
                    <div class="modal-content">

                        <div class="modal-body">
                            <div class="form-horizontal ">
                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Phase ID :</label>
                                    <div class="col-sm-10">
                                        <input id="txtAddPhaseID" type="text" class="form-control" />

                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Phase Name :</label>
                                    <div class="col-sm-10">
                                        <input id="txtAddPhaseName" type="text" class="form-control" />

                                    </div>
                                </div>
                            </div>



                        </div>

                    </div>
                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>
    <div id="modalEditPhase" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog ">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                    <button type="button" class="btn btn-default" data-dismiss="modal">ยกเลิก</button>
                    <button type="button" id="btnEdit" class="btn btn-primary">แก้ไข Phase Order</button>
                </div>

                <div class="modal-body">
                    <div class="modal-content">

                        <div class="modal-body">
                            <div class="form-horizontal ">
                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Phase ID :</label>
                                    <div class="col-sm-10">
                                        <input id="txtEditPhaseID" type="text" class="form-control" readonly />

                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Phase Name :</label>
                                    <div class="col-sm-10">
                                        <input id="txtEditPhaseName" type="text" class="form-control" />

                                    </div>
                                </div>
                            </div>



                        </div>

                    </div>
                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>
</asp:Content>
