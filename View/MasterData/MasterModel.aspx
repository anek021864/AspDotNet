<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MasterModel.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.MasterData.MasterModel" %>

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
        function CheckInput() {

            if ($("#txtBudget").val() == "") {
                $("#txtBudget").focus();
                toastr.error("กรุณาป้อน Budget!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtAmount").val() == "") {
                $("#txtAmount").focus();
                toastr.error("กรุณาป้อน Amount!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtWC").val() == "") {
                $("#txtWC").focus();
                toastr.error("กรุณาป้อน WC!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            if ($("#txtYear").val() == "") {
                $("#txtYear").focus();
                toastr.error("กรุณาป้อน Year!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            return true;

        }

        function CheckInputAdd() {

            if ($("#txtAddBudget").val() == "") {
                $("#txtAddBudget").focus();
                toastr.error("กรุณาป้อน Budget!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtAddAmount").val() == "") {
                $("#txtAddAmount").focus();
                toastr.error("กรุณาป้อน Amount!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtAddWC").val() == "") {
                $("#txtAddWC").focus();
                toastr.error("กรุณาป้อน WC!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            if ($("#txtAddYear").val() == "") {
                $("#txtAddYear").focus();
                toastr.error("กรุณาป้อน Year!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            return true;

        }


        function setDataBudget(ModelOrder) {

            $('#txtModel').prop('readonly', true);
            $("#txtModel").val(ModelOrder);
            bindDataBudget(ModelOrder);
            $("#modaAddBG").modal({
                backdrop: 'static',
                keyboard: false
            });
        }
        function bindDataBudget(ModelOrder) {
            $.ajax({
                type: "POST",
                url: "MasterModel.aspx/AjaxGetDataBudget",
                data: '{ModelOrder: "' + ModelOrder + '"}',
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
                    var table = $('#tbBudgetCode').DataTable({

                        deferRender: true,
                        dom:
"<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'f>>" +
"<'row'<'col-sm-12'tr>>" +
"<'row'<'col-sm-6'i><'col-sm-6'p>>",
                        "destroy": true,
                        data: _data,
                        columns: [
                             {
                                 "data": "id",
                                 render: function (data, type, row, meta) {
                                     return meta.row + meta.settings._iDisplayStart + 1;
                                 }
                             },
                             { "data": "BG" },
                               { "data": "AMOUNT" },
                                 { "data": "WC" },
                             {
                                 "targets": 0,
                                 "data": function (row, type, val, meta) {
                                     return "<button type='button' class='btn btn-primary btn-xs'  onclick='setDataBudget1(" + '"' + row.MODEL + '"' + ");'   ><i class='fa fa-edit'></i> แก้ไข</button>";
                                 }
                             },
                             {
                                 "targets": 0,
                                 "data": function (row, type, val, meta) {
                                     return "<button type='button' class='btn btn-danger btn-xs'  onclick='setDataBudget1(" + '"' + row.MODEL + '"' + ");'   ><i class='fa fa-trash'></i> ลบ</button>";
                                 }
                             },

                        ]
                    });
                    //$(function () {
                    //    $("#jsGridCell").jsGrid({
                    //        width: "100%",

                    //        inserting: false,
                    //        sorting: false,
                    //        paging: true,
                    //        data: _data,
                    //        paging: true,
                    //        pageIndex: 1,
                    //        pageSize: 15,
                    //        pageButtonCount: 5,
                    //        pagerContainer: null,
                    //        pagerFormat: "หน้าปัจุบัน: {pageIndex} &nbsp;&nbsp; {first} {prev} {pages} {next} {last} &nbsp;&nbsp; จำนวนหน้าทั้งหมด: {pageCount}",
                    //        pagePrevText: "ก่อนหน้า",
                    //        pageNextText: "ถัดไป",
                    //        pageFirstText: "หน้าแรก",
                    //        pageLastText: "หน้าสุดท้าย",
                    //        pageNavigatorNextText: "&#8230;",
                    //        pageNavigatorPrevText: "&#8230;",
                    //        pageLoading: false,
                    //        onRefreshing: function (args) {

                    //            CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
                    //        },

                    //        fields: [

                    //                 { name: "BG", width: "15%", type: "text", title: "Budget" },
                    //                     { name: "AMOUNT", width: "15%", type: "text", title: "Amount" },
                    //                         { name: "WC", width: "15%", type: "text", title: "WC" },



                    //         {
                    //             width: "8%", itemTemplate: function (value, item) {
                    //                 var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);
                    //                 var $customButton = $(" <button type='button'   class='btn btn-danger btn-sm ' data-toggle='modal' ><i class='fa fa-edit'></i>&nbsp;แก้ไข</button>")
                    //                     .text(item.Name)
                    //                     .click(function (e) {

                    //                         e.stopPropagation();
                    //                     });
                    //                 return $result.add($customButton);
                    //             }
                    //         },





                    //        ]
                    //    });
                    //});

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function bindData() {

            $.ajax({
                type: "POST",
                url: "MasterModel.aspx/AjaxGetDataModelOrder",
                data: '{Column: "MODEL",Keyword: "' + $("#txtSearch").val() + '"}',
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
                             { "data": "MODEL" },
                              
                             {
                                 "targets": 0,
                                 "data": function (row, type, val, meta) {
                                     return "<button type='button' class='btn btn-primary btn-xs'  onclick='setDataBudget(" + '"' + row.MODEL + '"' + ");'   ><i class='fa fa-edit'></i> แก้ไข</button>";
                                 }
                             },

                        ]
                    });

                    ////$(function () {
                    //    $("#jsGrid").jsGrid({
                    //        width: "50%",

                    //        inserting: false,
                    //        sorting: false,
                    //        paging: true,
                    //        data: _data,
                    //        paging: true,
                    //        pageIndex: 1,
                    //        pageSize: 15,
                    //        pageButtonCount: 5,
                    //        pagerContainer: null,
                    //        pagerFormat: "หน้าปัจุบัน: {pageIndex} &nbsp;&nbsp; {first} {prev} {pages} {next} {last} &nbsp;&nbsp; จำนวนหน้าทั้งหมด: {pageCount}",
                    //        pagePrevText: "ก่อนหน้า",
                    //        pageNextText: "ถัดไป",
                    //        pageFirstText: "หน้าแรก",
                    //        pageLastText: "หน้าสุดท้าย",
                    //        pageNavigatorNextText: "&#8230;",
                    //        pageNavigatorPrevText: "&#8230;",
                    //        pageLoading: false,
                    //        onRefreshing: function (args) {

                    //            CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
                    //        },

                    //        fields: [

                    //                 { name: "MODEL", width: "32%", type: "text", title: "ID" },



                    //         {
                    //             width: "8%", itemTemplate: function (value, item) {
                    //                 var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);
                    //                 var $customButton = $(" <button type='button'   class='btn btn-success btn-sm ' data-toggle='modal' ><i class='fa fa-plus-square'></i>&nbsp;เพิ่ม Budget</button>")
                    //                     .text(item.Name)
                    //                     .click(function (e) {
                    //                         setDataBudget(item.MODEL);


                    //                         $("#modaAddBG").modal({
                    //                             backdrop: 'static',
                    //                             keyboard: false
                    //                         });
                    //                         e.stopPropagation();
                    //                     });
                    //                 return $result.add($customButton);
                    //             }
                    //         }




                    //        ]
                    //    });
                    //});

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }

        function managementCell() {

        }
        $(document).ready(function () {
            if (sessionStorage.Brand != "Admin") {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }
            bindData();
            $('body').on('click', '#btnShowModalAddPosition', function () {
                $("#modalAddModel").modal({
                    backdrop: 'static',
                    keyboard: false
                });



            });
            $("#txtSearch").on('keydown', function postinput() {
                var key = event.keyCode;
                if (key == 13) {
                    bindData();
                }
            });
            $('body').on('click', '#btnEditPositiom', function () {


                var tempData = {};
                $.extend(tempData, {
                    ID: ($("#txtEditID").val()),
                    BRAND: ($("#txtEditBarnd").val()),
                    POSITION: ($("#txtEditPosition").val()),
                });

                $.ajax({
                    type: "POST",
                    url: "MasterPosition.aspx/AjaxUpdatePosition",
                    data: "{Position: " + JSON.stringify(tempData) + "}",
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
                            $("#modaEditPosotion").modal('toggle');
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
                                    bindData();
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
            $('body').on('click', '#btnAddBudget', function () {

                if (CheckInput()) {
                    var tempData = {};
                    $.extend(tempData, {
                        MODEL: ($("#txtModel").val()),
                        BG: ($("#txtBudget").val()),
                        AMOUNT: ($("#txtAmount").val()),
                        WC: ($("#txtWC").val()),
                        DATEADD: ($("#txtYear").val()),
                    });

                    $.ajax({
                        type: "POST",
                        url: "MasterModel.aspx/InsertBudget",
                        data: "{Budget: " + JSON.stringify(tempData) + "}",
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
                                $("#modalAddPosotion").modal('toggle');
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
                                        bindDataBudget($("#txtModel").val());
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
            $('body').on('click', '#btnAddModel', function () {

                if (CheckInputAdd()) {
                    var tempData = {};
                    $.extend(tempData, {
                        MODEL: ($("#txtAddModel").val()),
                        BG: ($("#txtAddBudget").val()),
                        AMOUNT: ($("#txtAddAmount").val()),
                        WC: ($("#txtAddWC").val()),
                        DATEADD: ($("#txtAddYear").val()),
                    });

                    $.ajax({
                        type: "POST",
                        url: "MasterModel.aspx/InsertBudget",
                        data: "{Budget: " + JSON.stringify(tempData) + "}",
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
                                $("#modalAddModel").modal('toggle');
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
                                        bindData();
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




        });
        // ตัวอย่างการใช้งาน:
        async function handleFileSelection(event) {
            // event.target คือองค์ประกอบ input type="file"
            const fileInput = event.target;
            const outputArea = document.getElementById('base64Output');
            const fileNameDisplay = document.getElementById('fileNameDisplay');
            const message = document.getElementById('message');

            //outputArea.value = '';
            //message.textContent = '';

            if (fileInput.files.length === 0) {
                fileNameDisplay.textContent = 'ยังไม่ได้เลือกไฟล์';
                return;
            }

            const file = fileInput.files[0];
          //  fileNameDisplay.textContent = `กำลังแปลง: ${file.name} (Size: ${file.size} bytes)...`;

            try {
                // แปลงไฟล์เป็น Base64
                const base64Data = await fileToBase64(file);

                const payload = {
                    zipData: base64Data,
                    fileName: "1222"
                };


                var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                //URLAPI = "http://localhost:5246/";
                try {
                    const res2 = await fetch(URLAPI + 'PR/UploadZipFile', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/json' },
                        // ส่ง credential เพื่อแลก token
                        body: JSON.stringify(payload),
                    });

                    const result = await res2.json();

                    if (!res2.ok) {
                        // กรณี error (HTTP 400)
                        console.error('เกิดข้อผิดพลาดจาก API ' + URLAPI + 'PR/UpdateStatusLoadSending/' + type + ': ', result.exception, result.innerException);
                        //alert(`ข้อผิดพลาด: ${result.exception}\n${result.exception}`);
                        return;
                    }

                   
                }
                catch (error) {
                    console.error('ข้อผิดพลาดในการเชื่อมต่อ:', error.message);
                    alert('ไม่สามารถเชื่อมต่อกับเซิร์ฟเวอร์ได้');
                }

            } catch (error) {
                console.error('Error during conversion:', error);
                message.textContent = `เกิดข้อผิดพลาดในการแปลงไฟล์: ${error.message} ❌`;
            }
        }


        function fileToBase64(file) {
            return new Promise((resolve, reject) => {
                const reader = new FileReader();
                // reader.readAsDataURL() จะให้ผลลัพธ์เป็น "data:mime/type;base64,xxxxxxxx..."
                reader.readAsDataURL(file);

                reader.onload = () => {
                    // เราตัดส่วนหัว "data:mime/type;base64," ออก เพื่อให้เหลือแค่ Base64 String
                    const base64String = reader.result.split(',')[1];
                    resolve(base64String);
                };
                reader.onerror = error => reject(error);
            });
        }

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <a href="../../View/MasterData/MasterData.aspx"><i class="btn btn-default fa fa-home fa-2x" style="width: 100%; text-align: left">Main Master Data |</i></a>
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

    <input type="file" onchange="handleFileSelection(event)" />

    <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">
                <div class="input-group custom-search-form">
                    <input type="text" class="form-control" id="txtSearch" placeholder="enter key......" style="width: 300px">
                    <span class="input-group-btn">
                        <button class="btn btn-success" type="button" id="btnExport">
                            <i class="fa fa-file"></i>&nbsp;&nbsp;Excel
                        </button>
                    </span>
                </div>
                <button type="button" id="btnShowModalAddPosition" class="btn btn-primary"><i class="fa fa-plus-circle"></i>ต้องการเพิ่ม Budget Click</button>
            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>
    <div style="color: #8b0707" id="rowsnum"></div>
    <div id="jsGrid"></div>
    <div style="width:70%">
    <table id="example" class="table table-striped table-bordered" style="font-size: 12px;">
        <thead>
            <tr>
                <th style="width: 3%">#</th>
                <th>Budget<i class="fa fa-sort"></i></th>

                <th style="width: 10%"></th>
            </tr>
            <tr id="tbl_header1">
                <th style="width: 3%">#</th>
                <th>Budget<i class="fa fa-sort"></i></th>


                <th style="width: 10%"></th>
            </tr>
        </thead>
    </table>
    </div>

    <div id="modalAddModel" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                </div>

                <div class="modal-body">
                    <div class="modal-content">

                        <div class="modal-body">


                            <div class="form-horizontal ">
                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Budget Name :</label>
                                    <div class="col-sm-10">
                                        <input id="txtAddModel" type="text" class="form-control" />

                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Budget Code:</label>
                                    <div class="col-sm-10">
                                        <input id="txtAddBudget" type="text" class="form-control" />

                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Amount(K THB) :</label>
                                    <div class="col-sm-10">
                                        <input id="txtAddAmount" type="text" class="form-control" />

                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">WC :</label>
                                    <div class="col-sm-10">
                                        <input id="txtAddWC" type="text" class="form-control" />

                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Year Budget :</label>
                                    <div class="col-sm-10">
                                        <input id="txtAddYear" type="text" class="form-control" placeholder="201X" />

                                    </div>
                                </div>



                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label"></label>
                                    <div class="col-sm-10">

                                        <button type="button" class="btn btn-default" data-dismiss="modal">ยกเลิก</button>
                                        <button type="button" id="btnAddModel" class="btn btn-primary">เพิ่ม Budget Name</button>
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
    <div id="modaAddBG" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                </div>

                <div class="modal-body">
                    <div class="modal-content">

                        <div class="modal-body">


                            <div class="form-horizontal ">
                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Budget Name :</label>
                                    <div class="col-sm-10">
                                        <input id="txtModel" type="text" class="form-control" />

                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Budget Code:</label>
                                    <div class="col-sm-10">
                                        <input id="txtBudget" type="text" class="form-control" />

                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Amount(K THB) :</label>
                                    <div class="col-sm-10">
                                        <input id="txtAmount" type="text" class="form-control" />

                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">WC :</label>
                                    <div class="col-sm-10">
                                        <input id="txtWC" type="text" class="form-control" />

                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Year Budget :</label>
                                    <div class="col-sm-10">
                                        <input id="txtYear" type="text" class="form-control" placeholder="201X" />

                                    </div>
                                </div>



                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label"></label>
                                    <div class="col-sm-10">

                                        <button type="button" class="btn btn-default" data-dismiss="modal">ยกเลิก</button>
                                        <button type="button" id="btnAddBudget" class="btn btn-primary">เพิ่ม Budget</button>
                                    </div>
                                </div>

                            </div>

                            

                            <div id="jsGridCell"></div>
                            <table id="tbBudgetCode" class="table table-striped table-bordered" style="font-size: 12px;">
                                <thead>
                                    <tr>
                                        <th style="width: 3%">#</th>
                                         <th>Budget<i class="fa fa-sort"></i></th>
                                           <th>Amount<i class="fa fa-sort"></i></th>
                                           <th>WC<i class="fa fa-sort"></i></th>
                                         <th style="width: 10%"></th>
                                        <th style="width: 10%"></th>
                                    </tr>
                                    <tr id="tbl_header2">
                                        <th style="width: 3%">#</th>
                                        <th>Budget<i class="fa fa-sort"></i></th>
                                           <th>Amount<i class="fa fa-sort"></i></th>
                                           <th>WC<i class="fa fa-sort"></i></th>
                                        <th style="width: 10%"></th>
                                         <th style="width: 10%"></th>
                                    </tr>
                                </thead>
                            </table>
                        </div>

                    </div>
                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>

</asp:Content>
