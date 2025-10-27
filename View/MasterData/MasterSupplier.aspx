<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MasterSupplier.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.MasterData.MasterSupplier" %>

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

            if ($("#txtAddSupID").val() == "") {
                $("#txtAddSupID").focus();
                toastr.error("กรุณาป้อน ID!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtAddSupName").val() == "") {
                $("#txtAddSupName").focus();
                toastr.error("กรุณาป้อน Name!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtAddCountry").val() == "") {
                $("#txtAddCountry").focus();
                toastr.error("กรุณาป้อน Country!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        function setDataSup(SUP_ID) {
            $.ajax({
                type: "POST",
                url: "MasterSupplier.aspx/AjaxGetDataSuppiler",
                data: '{Column: " SUP_ID ",Keyword: "' + SUP_ID + '"}',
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

                    $("#modalMsgLoading").modal('toggle');

                    $("#txtSupID").val(_data[0]["SUP_ID"]);
                    $("#txtSupName").val(_data[0]["SUP_NAME"]);
                    $("#txtSupNameSub").val(_data[0]["SUP_NAME_SUB"]);
                    $("#txtCountry").val(_data[0]["COUNTRY"]);

                    $("#modalEditSupplier").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function DeleteSupplier(SUP_ID) {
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
                text: "Are you sure delete?",
                icon: "warning",
                showCancelButton: true,
                confirmButtonText: "Yes, Delete",
                cancelButtonText: "No, Cancel delete",

                reverseButtons: false
            }).then((result) => {
                if (result.isConfirmed) {
                    $.ajax({
                        type: "POST",
                        url: "MasterSupplier.aspx/AjaxDeleteSuppiler",
                        data: '{SUP_ID: "' + SUP_ID + '"}',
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
                            $("#modalMsgLoading").modal('toggle');
                            if (_data == "true") {
                                toastr.success("เรียบร้อยแล้วครับ !!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                                bindDataReload();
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

                    return true;

                } else if (
                    /* Read more about handling dismissals below */
                    result.dismiss === Swal.DismissReason.cancel) {
                    
                }
            }); 

        }

        function bindData() {

            $.ajax({
                type: "POST",
                url: "MasterSupplier.aspx/AjaxGetDataSuppiler",
                data: '{Column: "' + "0" + '",Keyword: "' + ""+ '"}',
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
                    countWaitcheck = _data.length;
                    $("#modalMsgLoading").modal('toggle');
                    $("#rowsnum").empty();
                    $("#rowsnum").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");

       
                    var table = $('#example').DataTable({

                        deferRender: true,
                        dom:
"<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'f>>" +
"<'row'<'col-sm-12'tr>>" +
"<'row'<'col-sm-6'i><'col-sm-6'p>>",

                        data: _data,
                        columns: [
                             {
                                 "data": "id",
                                 render: function (data, type, row, meta) {
                                     return meta.row + meta.settings._iDisplayStart + 1;
                                 }
                             },
                             { "data": "SUP_ID" },
                             { "data": "SUP_NAME" },
                             { "data": "SUP_NAME_SUB" }, 
                             { "data": "COUNTRY" },
                             {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' class='btn btn-primary btn-xs'  onclick='setDataSup(" + '"' + row.SUP_ID + '"' + "," + '"' + row.PAY_NAME + '"' + ");'   ><i class='fa fa-edit'></i> แก้ไข</button>";
                                }
                              },

                              {
                                 "targets": 0,
                                 "data": function (row, type, val, meta) {
                                     return "<button type='button' class='btn btn-danger btn-xs'  onclick='DeleteSupplier(" + '"' + row.SUP_ID + '"' + ");'   ><i class='fa fa-trash'></i> ลบ</button>";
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
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function bindDataReload() {

            $.ajax({
                type: "POST",
                url: "MasterSupplier.aspx/AjaxGetDataSuppiler",
                data: '{Column: "' + "0" + '",Keyword: "' + "" + '"}',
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
                    countWaitcheck = _data.length;
                    $("#modalMsgLoading").modal('toggle');
                   

                    var table = $('#example').DataTable();
                    var info = table.page.info();
                    var table = $('#example').DataTable({

                        responsive: true,
                        destroy: true,
                        deferRender: true,
                        dom:
"<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'f>>" +
"<'row'<'col-sm-12'tr>>" +
"<'row'<'col-sm-6'i><'col-sm-6'p>>",

                        data: _data,
                        columns: [
                             {
                                 "data": "id",
                                 render: function (data, type, row, meta) {
                                     return meta.row + meta.settings._iDisplayStart + 1;
                                 }
                             },
                             { "data": "SUP_ID" },
                             { "data": "SUP_NAME" },
                             { "data": "SUP_NAME_SUB" },
                             { "data": "COUNTRY" },
                             {
                                 "targets": 0,
                                 "data": function (row, type, val, meta) {
                                     return "<button type='button' class='btn btn-primary btn-xs'  onclick='setDataSup(" + '"' + row.SUP_ID + '"' + "," + '"' + row.PAY_NAME + '"' + ");'   ><i class='fa fa-edit'></i> แก้ไข</button>";
                                 }
                             },

                              {
                                  "targets": 0,
                                  "data": function (row, type, val, meta) {
                                      return "<button type='button' class='btn btn-danger btn-xs'  onclick='DeleteSupplier(" + '"' + row.SUP_ID + '"' + ");'   ><i class='fa fa-trash'></i> ลบ</button>";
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
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    $("#modalMsgLoading").modal('toggle');
                }
            });
        }
        $(document).ready(function () {
            if (sessionStorage.Brand != "Admin") {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }
            bindData();
            $("#txtSearch").on('keydown', function postinput() {
                var key = event.keyCode;
                if (key == 13) {
                    bindData();
                }
            });
            $('body').on('click', '#btnShowModalAddSupplier', function () {
                $("#modalAddSupplier").modal({
                    backdrop: 'static',
                    keyboard: false
                });
            });
            $('body').on('click', '#btnAdd', function () {

                if (CheckInput()) {
                    var tempData = {};
                    $.extend(tempData, {
                        SUP_ID: ($("#txtAddSupID").val()),
                        SUP_NAME: ($("#txtAddSupName").val()),
                        SUP_NAME_SUB: ($("#txtAddSupNameSub").val()),
                        COUNTRY: ($("#txtAddCountry").val()),
                    });

                    $.ajax({
                        type: "POST",
                        url: "MasterSupplier.aspx/AjaxInsertSuppiler",
                        data: "{Suppiler: " + JSON.stringify(tempData) + "}",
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
                            $("#modalMsgLoading").modal('toggle');
                            if (_data == "true") {
                                $("#modalAddSupplier").modal('toggle');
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

            $('body').on('click', '#btnSave', function () {


                if (!confirm("Are you sure!!!")) {
                    return false;
                }
                var tempData = {};
                $.extend(tempData, {
                    SUP_ID: ($("#txtSupID").val()),
                    SUP_NAME: ($("#txtSupName").val()),
                    SUP_NAME_SUB: ($("#txtSupNameSub").val()),
                    COUNTRY: ($("#txtCountry").val()),
                });
                $.ajax({
                    type: "POST",
                    url: "MasterSupplier.aspx/AjaxUpdateSuppiler",
                    data: "{Suppiler: " + JSON.stringify(tempData) + "}",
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

                        $("#modalMsgLoading").modal('toggle');
                        if (_data == "true") {
                            $("#modalEditSupplier").modal('toggle');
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
    
    <div id="modalEditSupplier" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog ">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                    <button type="button" class="btn btn-default" data-dismiss="modal">ยกเลิก</button>
                    <button type="button" id="btnSave" class="btn btn-primary">บันทึกการเปลี่ยนแปลง</button>
                </div>

                <div class="modal-body">
                    <div class="modal-content">

                        <div class="modal-body">


                            <div class="form-horizontal ">
                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">ID :</label>
                                    <div class="col-sm-10">
                                        <input id="txtSupID" type="text" class="form-control" readonly="readonly" />

                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">ชื่อเต็ม :</label>
                                    <div class="col-sm-10">
                                        <input id="txtSupName" type="text" class="form-control" />

                                    </div>
                                </div>
                                 <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">ชื่อย่อ :</label>
                                    <div class="col-sm-10">
                                        <input id="txtSupNameSub" type="text" class="form-control" />

                                    </div>
                                </div>
                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Country :</label>
                                    <div class="col-sm-10">
                                        <input id="txtCountry" type="text" class="form-control" />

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


    <div id="modalAddSupplier" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog ">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                    <button type="button" class="btn btn-default" data-dismiss="modal">ยกเลิก</button>
                    <button type="button" id="btnAdd" class="btn btn-primary">เพิ่ม Supplier</button>
                </div>

                <div class="modal-body">
                    <div class="modal-content">

                        <div class="modal-body">


                            <div class="form-horizontal ">
                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Supp. Code :</label>
                                    <div class="col-sm-10">
                                        <input id="txtAddSupID" type="text" class="form-control" />

                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">ชื่อเต็ม :</label>
                                    <div class="col-sm-10">
                                        <input id="txtAddSupName" type="text" class="form-control" />

                                    </div>
                                </div>
                                  <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">ชื่อย่อ :</label>
                                    <div class="col-sm-10">
                                        <input id="txtAddSupNameSub" type="text" class="form-control" />

                                    </div>
                                </div>
                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Country :</label>
                                    <div class="col-sm-10">
                                        <input id="txtAddCountry" type="text" class="form-control" />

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

    <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">
               

                <button type="button" id="btnShowModalAddSupplier" class="btn btn-primary"><i class="fa fa-plus-circle"></i>ต้องการเพิ่ม Supplier Click</button>
            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>

  

    <table id="example" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
            <thead>
                <tr>
                    <th style="width: 3%">#</th>
                    <th style="width: 15%">SupID<i class="fa fa-sort"></i></th>
                    <th>ชื่อเต็ม</th>
                      <th>ชื่อย่อ</th>
                    <th>Country</th>
                  
                    <th style="width: 5%"></th>
                    <th style="width: 5%"></th>
                </tr>
                <tr id="tbl_header1">
                    <th style="width: 3%">#</th>
                    <th style="width: 15%">SupID<i class="fa fa-sort"></i></th>
                    <th>ชื่อเต็ม</th>
                    <th>ชื่อย่อ</th>
                    <th>Country</th>
                  
                    <th style="width: 5%"></th>
                    <th style="width: 5%"></th>
                </tr>
            </thead>
        </table>
</asp:Content>
