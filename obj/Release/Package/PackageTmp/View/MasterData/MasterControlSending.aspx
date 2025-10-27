<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MasterControlSending.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.MasterData.MasterControlSending" %>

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
        function validation() {
            if ($("#txtPosition1").val() == "") {
                $("#txtPosition1").focus();
                toastr.error("กรุณาป้อน Position1!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtPosition2").val() == "") {
                $("#txtPosition2").focus();
                toastr.error("กรุณาป้อน Position2!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtPosition3").val() == "") {
                $("#txtPosition3").focus();
                toastr.error("กรุณาป้อน Position3!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        function setDataSendingControl(Model) {
            $.ajax({
                type: "POST",
                url: "MasterControlSending.aspx/AjaxGetDataModel",
                data: '{Column: "MODEL",Keyword: "' + Model + '"}',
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
                    $("#txtPosition1").val(_data[0]["POSITION1"]);
                    $("#txtPosition2").val(_data[0]["POSITION2"]);
                    $("#txtPosition3").val(_data[0]["POSITION3"]);
                    $("#txtModel").val(Model);
                    $("#modalSending").modal({
                        backdrop: 'static',
                        keyboard: false
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });



        }
        function setDataSendingControlNew(Model) {
            $.ajax({
                type: "POST",
                url: "MasterControlSending.aspx/AjaxGetDataModelNew",
                data: '{Column: "MODEL_ID",Keyword: "' + Model + '"}',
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
                    $("#txtPosition1").val(_data[0]["POSITION1"]);
                    $("#txtPosition2").val(_data[0]["POSITION2"]);
                    $("#txtPosition3").val(_data[0]["POSITION3"]);
                    $("#txtModel").val(Model);
                    $("#modalSending").modal({
                        backdrop: 'static',
                        keyboard: false
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });



        }
        var Search = [];
        var infoPage;
        var pageLength;
        function bindData() {

            $.ajax({
                type: "POST",
                url: "MasterControlSending.aspx/AjaxGetDataModel",
                data: '{Column: "0",Keyword: "' + "" + '"}',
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
                            { "data": "POSITION1" },
                            { "data": "POSITION2" },
                            { "data": "POSITION3" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' class='btn btn-primary btn-xs'  onclick='setDataSendingControl(" + '"' + row.MODEL + '"' + ");'   ><i class='fa fa-edit'></i> แก้ไข</button>";
                                }
                            },

                        ]
                    });

                    $('#example thead tr:eq(0) th').each(function (i) {
                        var title = $(this).text();
                        $(this).html('<div><input type="text" placeholder="' + title + '" style="width:100%;background-color:#ffffe8;" class="form-control  form-control-sm" /></div>');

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
                url: "MasterControlSending.aspx/AjaxGetDataModel",
                data: '{Column: "0",Keyword: "' + "" + '"}',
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
                            { "data": "POSITION1" },
                            { "data": "POSITION2" },
                            { "data": "POSITION3" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' class='btn btn-primary btn-xs'  onclick='setDataSendingControl(" + '"' + row.MODEL + '"' + ");'   ><i class='fa fa-edit'></i> แก้ไข</button>";
                                }
                            },

                        ]
                    });
                    var info = table.page.info();
                    $('#example thead tr:eq(0) th').each(function (i) {
                        var title = $(this).text();
                        if (Search[i] == undefined) {
                            Search[i] = "";
                        }
                        $(this).html('<div><input type="text" placeholder="' + title + '" value = "' + Search[i] + '"  style="width:100%;background-color:#ffffe8" class="form-control  form-control-sm" /></div>');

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

        function bindDataNew() {

            $.ajax({
                type: "POST",
                url: "MasterControlSending.aspx/AjaxGetDataModelNew",
                data: '{Column: "0",Keyword: "' + "" + '"}',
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


                    var table = $('#exampleNew').DataTable({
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
                            { "data": "MODEL_ID" },
                            { "data": "POSITION1" },
                            { "data": "POSITION2" },
                            { "data": "POSITION3" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' class='btn btn-primary btn-xs'  onclick='setDataSendingControlNew(" + '"' + row.MODEL_ID + '"' + ");'   ><i class='fa fa-edit'></i> แก้ไข</button>";
                                }
                            },

                        ]
                    });

                    $('#exampleNew thead tr:eq(0) th').each(function (i) {
                        var title = $(this).text();
                        $(this).html('<div><input type="text" placeholder="' + title + '" style="width:100%;background-color:#ffffe8;" class="form-control  form-control-sm" /></div>');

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

        function bindDataReloadNew() {

            $.ajax({
                type: "POST",
                url: "MasterControlSending.aspx/AjaxGetDataModelNew",
                data: '{Column: "0",Keyword: "' + "" + '"}',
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


                    var table = $('#exampleNew').DataTable({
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
                            { "data": "MODEL_ID" },
                            { "data": "POSITION1" },
                            { "data": "POSITION2" },
                            { "data": "POSITION3" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' class='btn btn-primary btn-xs'  onclick='setDataSendingControlNew(" + '"' + row.MODEL_ID + '"' + ");'   ><i class='fa fa-edit'></i> แก้ไข</button>";
                                }
                            },

                        ]
                    });
                    var info = table.page.info();
                    $('#exampleNew thead tr:eq(0) th').each(function (i) {
                        var title = $(this).text();
                        if (Search[i] == undefined) {
                            Search[i] = "";
                        }
                        $(this).html('<div><input type="text" placeholder="' + title + '" value = "' + Search[i] + '"  style="width:100%;background-color:#ffffe8" class="form-control  form-control-sm" /></div>');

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
            if (sessionStorage.BrandID == "Admin" || sessionStorage.BrandID == "J2ST") {

            }
            else {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }
            bindData();
            bindDataNew();

            $('body').on('click', '#btnSave', function () {
                if (validation()) {
                    $.ajax({
                        type: "POST",
                        url: "MasterControlSending.aspx/AjaxGetDataSending",
                        data: '{Model: "' + $("#txtModel").val() + '"}',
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
                            var tempData = {};
                            $.extend(tempData, {
                                MODEL: ($("#txtModel").val()),
                                POSITION1: ($("#txtPosition1").val()),
                                POSITION2: ($("#txtPosition2").val()),
                                POSITION3: ($("#txtPosition3").val()),

                            });
                            if (_data.length > 0) {
                                $.ajax({
                                    type: "POST",
                                    url: "MasterControlSending.aspx/AjaxUpdateDataFormatSending",
                                    data: "{SendingFormat: " + JSON.stringify(tempData) + "}",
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
                                            alert("Update Data Success");
                                        }
                                        else {
                                            alert(_data);
                                        }

                                        bindDataReload();
                                        bindDataReloadNew();
                                        $("#modalSending").modal('toggle');
                                    },
                                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                                        alert(errorThrown);
                                    }
                                });
                            }
                            else {
                                $.ajax({
                                    type: "POST",
                                    url: "MasterControlSending.aspx/AjaxSetDataFormatSending",
                                    data: "{SendingFormat: " + JSON.stringify(tempData) + "}",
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
                                            alert("Update Data Success");
                                        }
                                        else {
                                            alert(_data);
                                        }

                                        bindDataReload();
                                        $("#modalSending").modal('toggle');
                                    },
                                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                                        alert(errorThrown);
                                    }
                                });
                            }
                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {
                            alert(errorThrown);
                        }
                    });
                }

            });
            $('body').on('click', '#tabNew', function () {
                bindDataNew();

            });
            $('body').on('click', '#tabMod', function () {
                bindData();


            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <ul class="nav nav-tabs" role="tablist">
        <li id="tabNew" role="presentation" class="active"><a href="#new" aria-controls="home" id="menuModel" role="tab" data-toggle="tab">Format New</a></li>
        <li id="tabMod" role="presentation"><a href="#modify" aria-controls="profile" role="tab" id="menuChecker" data-toggle="tab">Format Old </a></li>

    </ul>
    <div class="tab-content">
        <div role="tabpanel" class="tab-pane active" id="new">
             <br />
                <table id="exampleNew" class="table table-striped table-bordered" style="font-size: 12px;width:100%">
                    <thead>
                        <tr>
                            <th style="width: 3%">#</th>
                            <th>Model<i class="fa fa-sort"></i></th>
                            <th>Po.1<i class="fa fa-sort"></i></th>
                            <th>Po.2<i class="fa fa-sort"></i></th>
                            <th>Po.3<i class="fa fa-sort"></i></th>
                            <th style="width: 10%"></th>
                        </tr>
                        <tr id="tbl_header1New">
                            <th style="width: 3%">#</th>
                            <th>Model<i class="fa fa-sort"></i></th>
                            <th>Po.1<i class="fa fa-sort"></i></th>
                            <th>Po.2<i class="fa fa-sort"></i></th>
                            <th>Po.3<i class="fa fa-sort"></i></th>

                            <th style="width: 10%"></th>
                        </tr>
                    </thead>
                </table>
         
        </div>
        <div role="tabpanel" class="tab-pane" id="modify">
            <br />
                <table id="example" class="table table-striped table-bordered" style="font-size: 12px;width:100%">
                    <thead>
                        <tr>
                            <th style="width: 3%">#</th>
                            <th>Model<i class="fa fa-sort"></i></th>
                            <th>Po.1<i class="fa fa-sort"></i></th>
                            <th>Po.2<i class="fa fa-sort"></i></th>
                            <th>Po.3<i class="fa fa-sort"></i></th>
                            <th style="width: 10%"></th>
                        </tr>
                        <tr id="tbl_header1">
                            <th style="width: 3%">#</th>
                            <th>Model<i class="fa fa-sort"></i></th>
                            <th>Po.1<i class="fa fa-sort"></i></th>
                            <th>Po.2<i class="fa fa-sort"></i></th>
                            <th>Po.3<i class="fa fa-sort"></i></th>

                            <th style="width: 10%"></th>
                        </tr>
                    </thead>
                </table>
             
        </div>
    </div>

    <div id="modalSending" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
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
                                    <label for="inputEmail3" class="col-sm-2 control-label">Model :</label>
                                    <div class="col-sm-10">
                                        <input id="txtModel" type="text" class="form-control" readonly />

                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Position1 :</label>
                                    <div class="col-sm-10">
                                        <input id="txtPosition1" type="text" class="form-control" />

                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Position2 :</label>
                                    <div class="col-sm-10">
                                        <input id="txtPosition2" type="text" class="form-control" />

                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Positon3 :</label>
                                    <div class="col-sm-10">
                                        <input id="txtPosition3" type="text" class="form-control" />

                                    </div>
                                </div>





                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label"></label>
                                    <div class="col-sm-10">

                                        <button type="button" class="btn btn-default" data-dismiss="modal">ยกเลิก</button>
                                        <button type="button" id="btnSave" class="btn btn-primary">บันทึก</button>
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
