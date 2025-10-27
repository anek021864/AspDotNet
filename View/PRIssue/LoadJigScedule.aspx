<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="LoadJigScedule.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.PRIssue.LoadJigScedule" %>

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
    <script type="text/javascript" charset="utf-8">
        function countData() {
            $.ajax({
                type: "POST",
                url: "LoadJigScedule.aspx/AjaxGetDataWaitIssuePR",
                data: '{RowsNum: "' + $("#ddlRowsNum").val() + '",CateOrder: "' + "" + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {
                    //$("#modalMsgLoading").modal({
                    //    backdrop: 'static',
                    //    keyboard: false
                    //});
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },

                success: function (response) {
                    //$("#modalMsgLoading").modal('toggle');
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $("#lbCountNew").empty();
                    $("#lbCountNew").append(_data.length);




                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

            $.ajax({
                type: "POST",
                url: "LoadJigScedule.aspx/AjaxGetDataWaitIssuePRModify",
                data: '{RowsNum: "' + $("#ddlRowsNumMod").val() + '",CateOrder: "' + "" + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {
                    //$("#modalMsgLoading").modal({
                    //    backdrop: 'static',
                    //    keyboard: false
                    //});
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },

                success: function (response) {
                    //$("#modalMsgLoading").modal('toggle');
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $("#lbCountMod").empty();
                    $("#lbCountMod").append(_data.length);


                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

            $.ajax({
                type: "POST",
                url: "LoadJigScedule.aspx/AjaxGetDataWaitIssuePRSpare",
                data: '{RowsNum: "' + $("#ddlRowsNumSpare").val() + '",CateOrder: "' + "1" + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {
                    //$("#modalMsgLoading").modal({
                    //    backdrop: 'static',
                    //    keyboard: false
                    //});
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },

                success: function (response) {
                    //$("#modalMsgLoading").modal('toggle');
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $("#lbCountSpare").empty();
                    $("#lbCountSpare").append(_data.length);


                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

            $.ajax({
                type: "POST",
                url: "LoadJigScedule.aspx/AjaxGetDataWaitIssuePRSpareZOrder",
                data: '{RowsNum: "' + $("#ddlRowsNumSpare").val() + '",CateOrder: "' + "" + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {
                    //$("#modalMsgLoading").modal({
                    //    backdrop: 'static',
                    //    keyboard: false
                    //});
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },

                success: function (response) {
                    //$("#modalMsgLoading").modal('toggle');
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $("#lbCountSpareZOrder").empty();
                    $("#lbCountSpareZOrder").append(_data.length);


                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

            $.ajax({
                type: "POST",
                url: "LoadJigScedule.aspx/AjaxGetDataWaitIssuePRSpare",
                data: '{RowsNum: "' + $("#ddlRowsNumSpare").val() + '",CateOrder: "' + "2" + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {
                    //$("#modalMsgLoading").modal({
                    //    backdrop: 'static',
                    //    keyboard: false
                    //});
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },

                success: function (response) {
                    //$("#modalMsgLoading").modal('toggle');
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $("#lbCountSpareAbroad").empty();
                    $("#lbCountSpareAbroad").append(_data.length);


                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

        }
        function bindDataNew(CountPage, CateOrder) {
            //$("#divStep1").removeClass();
            //$("#divStep2").removeClass();
            //$("#divStep3").removeClass();
            //$("#divStep4").removeClass();
            //$("#divStep1").addClass("panel panel-default");
            //$("#divStep2").addClass("panel panel-default");
            //$("#divStep3").addClass("panel panel-default");
            //$("#divStep4").addClass("panel panel-default");
            //$('#prStep2').attr('disabled', 'disabled');
            //$('#prStep3').attr('disabled', 'disabled');
            //$('#prStep4').attr('disabled', 'disabled');


            $.ajax({
                type: "POST",
                url: "LoadJigScedule.aspx/AjaxGetDataWaitIssuePRAllNew",
                data: '{RowsNum: "' + $("#ddlRowsNum").val() + '",CateOrder: "' + CateOrder + '",Type: "' + $("#ddlOrderType").val() + '"    }',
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
                            {
                                "data": "id",
                                render: function (data, type, row, meta) {
                                    return meta.row + meta.settings._iDisplayStart + 1;
                                }
                            },
                            { "data": "JIG_NAME" },
                            { "data": "JIG_CODE" },
                            { "data": "QTY" },
                            { "data": "MODEL" },
                            { "data": "TYPE" },
                            { "data": "DATEORDER" },
                            { "data": "FIRST_NAME" },
                            //{
                            //    "targets": 0,
                            //    "data": function (row, type, val, meta) {
                            //        return "<button type='button' class='btn btn-primary btn-xs'  onclick='detailOrder(" + '"' + row.ORDER_ID + '"' + ");'><i class='fa fa-check'></i> Approve</button>";
                            //    }
                            //},
                        ],
                    });
                    //$('#example thead tr:eq(0) th').each(function (i) {
                    //    var title = $(this).text();
                    //    $(this).html('<div><input type="text" placeholder="' + title + '" style="width:100%" class="form-control input-sm" /></div>');

                    //    $('input', this).on('keyup change', function () {
                    //        if (table.column(i).search() !== this.value) {
                    //            table
                    //                .column(i)
                    //                .search(this.value)
                    //                .draw();
                    //        }
                    //    });
                    //});
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });


        }
        function bindDataMod(CountPage, CateOrder) {
            //$('#ddlRowsNumMod').attr('disabled', false);
            //$('#ddlCatOrderMod').attr('disabled', false);
            //$('#prStep1Mod').attr('disabled', false);
            //$('#prStep2Mod').attr('disabled', 'disabled');
            //$("#divStep1Mod").removeClass();
            //$("#divStep2Mod").removeClass();
            //$("#divStep1Mod").addClass("panel panel-default");
            //$("#divStep2Mod").addClass("panel panel-default");
            //$('#prStep2Mod').attr('disabled', 'disabled');
            //$('#prStep3Mod').attr('disabled', 'disabled');
            //$("#tabMod").removeClass("active");
            //$("#tabNew").removeClass("active");
            //$("#tabMod").addClass("active");
            //$("#tabPRNewOrReplace").css("display", "none");
            //$("#tabPRMod").css("display", "block");
            //$("#tabPRNewOrReplace").css("display", "none");

            $.ajax({
                type: "POST",
                url: "LoadJigScedule.aspx/AjaxGetDataWaitIssuePRModify",
                data: '{RowsNum: "' + $("#ddlRowsNumMod").val() + '",CateOrder: "' + CateOrder + '"}',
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

                    //$("#lbCountMod").empty();
                    //$("#lbCountMod").append(_data.length);

                    //$("#tabMod").removeClass("active");
                    //$("#tabNew").removeClass("active");
                    //$("#tabMod").addClass("active");
                    //$("#tabPRNewOrReplace").css("display", "none");
                    //$("#tabPRMod").css("display", "block");
                    //$("#tabPRNewOrReplace").css("display", "none");

                    //$(function () {

                    //    $("#jsGridMod").jsGrid({
                    //        width: "100%",
                    //        inserting: false,
                    //        sorting: true,
                    //        paging: true,
                    //        data: _data,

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

                    //        onRefreshing: function (args) {

                    //            CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
                    //        },

                    //        fields: [
                    //            {
                    //                width: 40, align: "center", title: "No", width: "5%", css: "h6", itemTemplate: function (value) {
                    //                    return CountNo++;
                    //                }
                    //            },

                    //            { name: "JIG_NAME", type: "text", validate: "required", width: "25%", title: "Jig Name", css: "h6" },
                    //            { name: "JIG_CODE", type: "text", width: "15%", title: "Jig Code", css: "h6" },
                    //            { name: "QTY", type: "text", width: "5%", title: "Qty", css: "h6" },
                    //            { name: "FIRST_NAME", type: "text", title: "OrderBy", css: "h6" },
                    //            { name: "MODEL", type: "text", title: "Model", css: "h6" },
                    //            { name: "AMOUNT", type: "text", title: "AMOUNT", css: "h6" },
                    //            { name: "DATEORDER", type: "text", title: "DATEORDER", width: "10%", css: "h6" }



                    //        ]
                    //    });
                    //});

                    var table = $('#tbModify').DataTable({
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
                            {
                                "data": "id",
                                render: function (data, type, row, meta) {
                                    return meta.row + meta.settings._iDisplayStart + 1;
                                }
                            },
                            { "data": "JIG_NAME" },
                            { "data": "JIG_CODE" },
                            { "data": "QTY" },
                            { "data": "MODEL" },
                            { "data": "TYPE" },
                            { "data": "DATEORDER" },
                            { "data": "FIRST_NAME" },
                            //{
                            //    "targets": 0,
                            //    "data": function (row, type, val, meta) {
                            //        return "<button type='button' class='btn btn-primary btn-xs'  onclick='detailOrder(" + '"' + row.ORDER_ID + '"' + ");'><i class='fa fa-check'></i> Approve</button>";
                            //    }
                            //},
                        ],
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

        }
        function bindDataSpare(CountPage, CateOrder) {
            //$('#ddlRowsNumMod').attr('disabled', false);
            //$('#ddlCatOrderMod').attr('disabled', false);
            //$('#prStep1Mod').attr('disabled', false);
            //$('#prStep2Mod').attr('disabled', 'disabled');
            //$("#divStep1Mod").removeClass();
            //$("#divStep2Mod").removeClass();
            //$("#divStep1Mod").addClass("panel panel-default");
            //$("#divStep2Mod").addClass("panel panel-default");
            //$('#prStep2Mod').attr('disabled', 'disabled');
            //$('#prStep3Mod').attr('disabled', 'disabled');
            //$("#tabMod").removeClass("active");
            //$("#tabNew").removeClass("active");
            //$("#tabMod").addClass("active");
            //$("#tabPRNewOrReplace").css("display", "none");
            //$("#tabPRMod").css("display", "block");
            //$("#tabPRNewOrReplace").css("display", "none");

            $.ajax({
                type: "POST",
                url: "LoadJigScedule.aspx/AjaxGetDataWaitIssuePRSpare",
                data: '{RowsNum: "' + $("#ddlRowsNumSpare").val() + '",CateOrder: "' + CateOrder + '"}',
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


                    //$("#lbCountSpare").empty();
                    //$("#lbCountSpare").append(_data.length);

                    //$("#tabMod").removeClass("active");
                    //$("#tabNew").removeClass("active");
                    //$("#tabMod").addClass("active");
                    //$("#tabPRNewOrReplace").css("display", "none");
                    //$("#tabPRMod").css("display", "block");
                    //$("#tabPRNewOrReplace").css("display", "none");

                    //$(function () {

                    //    $("#jsGridSpare").jsGrid({
                    //        width: "100%",
                    //        inserting: false,
                    //        sorting: true,
                    //        paging: true,
                    //        data: _data,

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

                    //        onRefreshing: function (args) {

                    //            CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
                    //        },

                    //        fields: [
                    //            {
                    //                width: 40, align: "center", title: "No", width: "5%", css: "h6", itemTemplate: function (value) {
                    //                    return CountNo++;
                    //                }
                    //            },

                    //            { name: "JIGNAME", type: "text", validate: "required", width: "25%", title: "Jig Name", css: "h6" },
                    //            { name: "JIGCODE", type: "text", width: "15%", title: "Jig Code", css: "h6" },
                    //            { name: "QTY", type: "text", width: "5%", title: "Qty", css: "h6" },
                    //            { name: "FIRST_NAME", type: "text", title: "OrderBy", css: "h6" },
                    //            { name: "MODEL", type: "text", title: "Model", css: "h6" },
                    //            { name: "AMOUNT", type: "text", title: "AMOUNT", css: "h6" },
                    //            { name: "DATEORDER", type: "text", title: "DATEORDER", width: "10%", css: "h6" }



                    //        ]
                    //    });
                    //});

                    var table = $('#tbSparePart').DataTable({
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
                            //{
                            //    "targets": 0,
                            //    "data": function (row, type, val, meta) {
                            //        return "<button type='button' class='btn btn-primary btn-xs'  onclick='detailOrder(" + '"' + row.ORDER_ID + '"' + ");'><i class='fa fa-check'></i> Approve</button>";
                            //    }
                            //},
                        ],
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

        }
        function bindDataSpareZOrder(CountPage, CateOrder) {

            $.ajax({
                type: "POST",
                url: "LoadJigScedule.aspx/AjaxGetDataWaitIssuePRSpareZOrder",
                data: '{RowsNum: "' + $("#ddlRowsNumSpare").val() + '",CateOrder: "' + CateOrder + '"}',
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


                    var table = $('#tbSpareZ').DataTable({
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
                            //{
                            //    "targets": 0,
                            //    "data": function (row, type, val, meta) {
                            //        return "<button type='button' class='btn btn-primary btn-xs'  onclick='detailOrder(" + '"' + row.ORDER_ID + '"' + ");'><i class='fa fa-check'></i> Approve</button>";
                            //    }
                            //},
                        ],
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

        }
        function bindDataSpareAbroad(CountPage, CateOrder) {

            $.ajax({
                type: "POST",
                url: "LoadJigScedule.aspx/AjaxGetDataWaitIssuePRSpare",
                data: '{RowsNum: "' + $("#ddlRowsNumSpare").val() + '",CateOrder: "' + "2" + '"}',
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


                    var table = $('#tbSpareAbroad').DataTable({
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
                            //{
                            //    "targets": 0,
                            //    "data": function (row, type, val, meta) {
                            //        return "<button type='button' class='btn btn-primary btn-xs'  onclick='detailOrder(" + '"' + row.ORDER_ID + '"' + ");'><i class='fa fa-check'></i> Approve</button>";
                            //    }
                            //},
                        ],
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

        }
        $(document).ready(function () {


            if (sessionStorage.Depcode != "5100" && sessionStorage.Brand != "Admin") {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }
            countData();
            bindDataNew("0", $("#ddlCatOrder").val());
            bindDataMod("0", $("#ddlCatOrderMod").val());
            bindDataSpare("1", $("#ddlCatOrderSpare").val());
            var selectedItems = [];
            var selectItem = function (item) {
                selectedItems.push(item);
            };
            var unselectItem = function (item) {
                selectedItems = $.grep(selectedItems, function (i) {
                    return i !== item;
                });
            };

            $('body').on('click', '#prStep1', function () {

                
                $.ajax({
                    type: "POST",
                    url: "LoadJigScedule.aspx/Step1",
                    data: '{RowsNum: "' + $("#ddlRowsNum").val() + '",CateOrder: "' + $("#ddlCatOrder").val() + '",OrderType: "' + $("#ddlOrderType").val() + '"}',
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


                        var _data = response.d;

                        if (_data == "True") {
                            $("#modalMsgLoading").modal('toggle');
                            $('#ddlRowsNum').attr('disabled', 'disabled');
                            $('#ddlCatOrder').attr('disabled', 'disabled');
                            $('#prStep1').attr('disabled', 'disabled');
                            $('#prStep2').prop('disabled', false);
                            $("#divStep1").removeClass();
                            $("#divStep2").removeClass();
                            $("#divStep3").removeClass();
                            $("#divStep4").removeClass();
                            $("#divStep1").addClass("panel panel-info");
                            $("#divStep2").addClass("panel panel-warning");
                            $("#divStep3").addClass("panel panel-default");
                            $("#divStep4").addClass("panel panel-default");

                            window.open("/content/FileTemplete/UploadChamp1.xls");
                            swal.fire({
                                title: "ข้อความแจ้งเตือนจากระบบ",
                                text: "โหลดไฟล์เรียบร้อยแล้ว",
                                icon: "success",
                                dangerMode: true,
                                confirmButtonClass: "btn-success",
                                confirmButtonText: "OK",
                                customClass: {
                                    popup: 'my-custom-popup-class',
                                    title: 'my-custom-title-class',
                                    htmlContainer: 'my-custom-content-class'
                                }
                            });
                        }
                        else {
                            alert(_data);
                        }
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                        alert(textStatus + "," + XMLHttpRequest + "," + errorThrown);
                    }
                });

            });
            $('body').on('click', '#prStep2', function () {
                $('#prStep2').attr('disabled', 'disabled');
                $('#prStep3').prop('disabled', false);
                $.ajax({
                    type: "POST",
                    url: "LoadJigScedule.aspx/Step2",
                    data: '{RowsNum: "' + $("#ddlRowsNum").val() + '",CateOrder: "' + $("#ddlCatOrder").val() + '"}',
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
                        var _data = response.d;

                        if (_data == "True") {
                            $("#modalMsgLoading").modal('toggle');
                            $("#divStep1").removeClass();
                            $("#divStep2").removeClass();
                            $("#divStep3").removeClass();
                            $("#divStep4").removeClass();
                            $("#divStep1").addClass("panel panel-info");
                            $("#divStep2").addClass("panel panel-info");
                            $("#divStep3").addClass("panel panel-warning");
                            $("#divStep4").addClass("panel panel-default");
                            window.open("/content/FileTemplete/UploadChamp2.xls");
                            swal.fire({
                                title: "ข้อความแจ้งเตือนจากระบบ",
                                text: "โหลดไฟล์เรียบร้อยแล้ว",
                                icon: "success",
                                dangerMode: true,
                                confirmButtonClass: "btn-success",
                                confirmButtonText: "OK",
                                customClass: {
                                    popup: 'my-custom-popup-class',
                                    title: 'my-custom-title-class',
                                    htmlContainer: 'my-custom-content-class'
                                }
                            });
                        }
                        else {
                            alert(_data);
                        }
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                        alert(textStatus + "," + XMLHttpRequest + "," + errorThrown);
                    }
                });


            });
            $('body').on('click', '#prStep3', function () {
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
                        $.ajax({
                            type: "POST",
                            url: "LoadJigScedule.aspx/Step3",
                            data: '{RowsNum: "' + $("#ddlRowsNum").val() + '",CateOrder: "' + $("#ddlCatOrder").val() + '"}',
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
                                $('#prStep3').attr('disabled', 'disabled');
                                $('#prStep4').prop('disabled', false);
                                $("#divStep1").removeClass();
                                $("#divStep2").removeClass();
                                $("#divStep3").removeClass();
                                $("#divStep1").addClass("panel panel-info");
                                $("#divStep2").addClass("panel panel-info");
                                $("#divStep3").addClass("panel panel-info");
                                bindDataNew();

                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) {
                                alert(textStatus + "," + XMLHttpRequest);
                            }
                        });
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
               
            });

            $('body').on('click', '#prStep1Mod', function () {
                $.ajax({
                    type: "POST",
                    url: "LoadJigScedule.aspx/Step1Modify",
                    data: '{RowsNum: "' + $("#ddlRowsNumMod").val() + '",CateOrder: "' + $("#ddlCatOrderMod").val() + '"}',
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
                        $('#ddlRowsNumMod').attr('disabled', 'disabled');
                        $('#ddlCatOrderMod').attr('disabled', 'disabled');
                        $('#prStep1Mod').attr('disabled', 'disabled');
                        $("#divStep1Mod").removeClass();
                        $("#divStep1Mod").addClass("panel panel-primary");;
                        $('#prStep2Mod').attr('disabled', false); 
                        window.open("/content/FileTemplete/UploadChamp1.xls");
                        swal.fire({
                            title: "ข้อความแจ้งเตือนจากระบบ",
                            text: "โหลดไฟล์เรียบร้อยแล้ว",
                            icon: "success",
                            dangerMode: true,
                            confirmButtonClass: "btn-success",
                            confirmButtonText: "OK",
                            customClass: {
                                popup: 'my-custom-popup-class',
                                title: 'my-custom-title-class',
                                htmlContainer: 'my-custom-content-class'
                            }
                        });
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                        alert(textStatus + "," + XMLHttpRequest);
                    }
                });



            });
            $('body').on('click', '#prStep2Mod', function () {

                $.ajax({
                    type: "POST",
                    url: "LoadJigScedule.aspx/Step2Modify",
                    data: '{RowsNum: "' + $("#ddlRowsNum").val() + '",CateOrder: "' + $("#ddlCatOrder").val() + '"}',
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
                        $("#divStep2Mod").removeClass();
                        $("#divStep2Mod").addClass("panel panel-primary");
                        $('#divStep2Mod').attr('disabled', 'disabled');
                        $('#prStep2Mod').attr('disabled', 'disabled');
                        $('#prStep3Mod').attr('disabled', false);
                        
                        window.open("/content/FileTemplete/UploadChamp2.xls");
                        swal.fire({
                            title: "ข้อความแจ้งเตือนจากระบบ",
                            text: "โหลดไฟล์เรียบร้อยแล้ว",
                            icon: "success",
                            dangerMode: true,
                            confirmButtonClass: "btn-success",
                            confirmButtonText: "OK",
                            customClass: {
                                popup: 'my-custom-popup-class',
                                title: 'my-custom-title-class',
                                htmlContainer: 'my-custom-content-class'
                            }
                        });
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                        alert(textStatus + "," + XMLHttpRequest);
                    }
                });
            });
            $('body').on('click', '#prStep3Mod', function () {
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
                        $.ajax({
                            type: "POST",
                            url: "LoadJigScedule.aspx/Step3Modify",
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
                                $("#divStep3Mod").removeClass();
                                $("#divStep3Mod").addClass("panel panel-primary");


                                bindDataMod();

                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) {
                                alert(textStatus + "," + XMLHttpRequest);
                            }
                        });
                    }
                    else if (result.dismiss === Swal.DismissReason.cancel) {
                         
                    }
                });
            });

            $('body').on('click', '#prStep1Spare', function () {
                $.ajax({
                    type: "POST",
                    url: "LoadJigScedule.aspx/Step1Spare",
                    data: '{RowsNum: "' + $("#ddlRowsNumSpare").val() + '",CateOrder: "' + $("#ddlCatOrderSpare").val() + '"}',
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
                        $('#ddlRowsNumSpare').attr('disabled', 'disabled');
                        $('#ddlCatOrderSpare').attr('disabled', 'disabled');
                        $('#prStep1Spare').attr('disabled', 'disabled');
                        $("#divStep1Spare").removeClass();
                        $("#divStep1Spare").addClass("panel panel-primary");;
                        $('#prStep2Spare').attr('disabled', false);
                       
                        window.open("/content/FileTemplete/UploadChamp2.xls");
                        swal.fire({
                            title: "ข้อความแจ้งเตือนจากระบบ",
                            text: "โหลดไฟล์เรียบร้อยแล้ว",
                            icon: "success",
                            dangerMode: true,
                            confirmButtonClass: "btn-success",
                            confirmButtonText: "OK",
                            customClass: {
                                popup: 'my-custom-popup-class',
                                title: 'my-custom-title-class',
                                htmlContainer: 'my-custom-content-class'
                            }
                        });


                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                        alert(textStatus + "," + XMLHttpRequest);
                    }
                });



            });
            $('body').on('click', '#prStep2Spare', function () {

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
                        $.ajax({
                            type: "POST",
                            url: "LoadJigScedule.aspx/Step2Spare",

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
                                $("#divStep2Spare").removeClass();
                                $("#divStep2Spare").addClass("panel panel-primary");


                                bindDataSpare();

                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) {
                                alert(textStatus + "," + XMLHttpRequest);
                            }
                        });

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


           
            });

            $('body').on('click', '#prStep1SpareZ', function () {
                $.ajax({
                    type: "POST",
                    url: "LoadJigScedule.aspx/Step1SpareZOrder",
                    data: '{RowsNum: "' + $("#ddlRowsNumSpareZ").val() + '",CateOrder: "' + $("#ddlCatOrderSpareZ").val() + '"}',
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


                        var _data = response.d;

                        if (_data == "True") {
                            $("#modalMsgLoading").modal('toggle');
                            $('#ddlRowsNum').attr('disabled', 'disabled');
                            $('#ddlCatOrder').attr('disabled', 'disabled');
                            $('#prStep1SpareZ').attr('disabled', 'disabled');
                            $('#prStep2SpareZ').prop('disabled', false);
                            window.open("/content/FileTemplete/UploadChamp1.xls");
                            swal.fire({
                                title: "ข้อความแจ้งเตือนจากระบบ",
                                text: "โหลดไฟล์เรียบร้อยแล้ว",
                                icon: "success",
                                dangerMode: true,
                                confirmButtonClass: "btn-success",
                                confirmButtonText: "OK",
                                customClass: {
                                    popup: 'my-custom-popup-class',
                                    title: 'my-custom-title-class',
                                    htmlContainer: 'my-custom-content-class'
                                }
                            });

                           
                        }
                        else {
                            alert(_data);
                        }
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                        alert(textStatus + "," + XMLHttpRequest + "," + errorThrown);
                    }
                });

            });
            $('body').on('click', '#prStep2SpareZ', function () {

                $.ajax({
                    type: "POST",
                    url: "LoadJigScedule.aspx/Step2SpareZOrder",
                    data: '{RowsNum: "' + $("#ddlRowsNumSpareZ").val() + '",CateOrder: "' + $("#ddlCatOrderSpareZ").val() + '"}',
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
                        var _data = response.d;

                        if (_data == "True") {
                            $("#modalMsgLoading").modal('toggle');
                            $('#prStep2SpareZ').attr('disabled', 'disabled');
                            $('#prStep3SpareZ').prop('disabled', false);
                          
                            window.open("/content/FileTemplete/UploadChamp2.xls");
                            swal.fire({
                                title: "ข้อความแจ้งเตือนจากระบบ",
                                text: "โหลดไฟล์เรียบร้อยแล้ว",
                                icon: "success",
                                dangerMode: true,
                                confirmButtonClass: "btn-success",
                                confirmButtonText: "OK",
                                customClass: {
                                    popup: 'my-custom-popup-class',
                                    title: 'my-custom-title-class',
                                    htmlContainer: 'my-custom-content-class'
                                }
                            });
                        }
                        else {
                            alert(_data);
                        }
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                        alert(textStatus + "," + XMLHttpRequest + "," + errorThrown);
                    }
                });


            });
            $('body').on('click', '#prStep3SpareZ', function () {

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
                        $.ajax({
                            type: "POST",
                            url: "LoadJigScedule.aspx/Step3SpareZOrder",
                            // data: '{RowsNum: "' + $("#ddlRowsNumSpareZ").val() + '",CateOrder: "' + $("#ddlCatOrderSpareZ").val() + '"}',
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
                                $('#prStep2SpareZ').attr('disabled', 'disabled');
                                $('#prStep3SpareZ').prop('disabled', false); 
                                bindDataSpareZOrder();
                                   
                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) {
                                alert(textStatus + "," + XMLHttpRequest);
                            }
                        });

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


               
            });

            $('body').on('click', '#prStep1SpareAbroad', function () {


                $.ajax({
                    type: "POST",
                    url: "LoadJigScedule.aspx/Step1SpareAbroad",
                    data: '{RowsNum: "' + $("#ddlRowsNumSpareAbroad").val() + '",CateOrder: "' + $("#ddlCatOrderSpareAbroad").val() + '"}',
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


                        var _data = response.d;

                        if (_data == "True") {
                            $("#modalMsgLoading").modal('toggle');
                            $('#ddlRowsNum').attr('disabled', 'disabled');
                            $('#ddlCatOrder').attr('disabled', 'disabled');
                            $('#prStep1SpareAbroad').attr('disabled', 'disabled');
                            $('#prStep2SpareAbroad').prop('disabled', false);

                          

                            window.open("/content/FileTemplete/UploadChamp1.xls"); 
                            swal.fire({
                                title: "ข้อความแจ้งเตือนจากระบบ",
                                text: "โหลดไฟล์เรียบร้อยแล้ว",
                                icon: "success",
                                dangerMode: true,
                                confirmButtonClass: "btn-success",
                                confirmButtonText: "OK",
                                customClass: {
                                    popup: 'my-custom-popup-class',
                                    title: 'my-custom-title-class',
                                    htmlContainer: 'my-custom-content-class'
                                }
                            });

                        }
                        else {
                            alert(_data);
                        }
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                        alert(textStatus + "," + XMLHttpRequest + "," + errorThrown);
                    }
                });

            });
            $('body').on('click', '#prStep2SpareAbroad', function () {

                $.ajax({
                    type: "POST",
                    url: "LoadJigScedule.aspx/Step2SpareAbroad",
                    //  data: '{RowsNum: "' + $("#ddlRowsNumSpareZ").val() + '",CateOrder: "' + $("#ddlCatOrderSpareZ").val() + '"}',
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
                        var _data = response.d;

                        if (_data == "True") {
                            $("#modalMsgLoading").modal('toggle');
                            $('#prStep2SpareAbroad').attr('disabled', 'disabled');
                            $('#prStep3SpareAbroad').prop('disabled', false); 
                            window.open("/content/FileTemplete/UploadChamp2.xls");
                            swal.fire({
                                title: "ข้อความแจ้งเตือนจากระบบ",
                                text: "โหลดไฟล์เรียบร้อยแล้ว",
                                icon: "success",
                                dangerMode: true,
                                confirmButtonClass: "btn-success",
                                confirmButtonText: "OK",
                                customClass: {
                                    popup: 'my-custom-popup-class',
                                    title: 'my-custom-title-class',
                                    htmlContainer: 'my-custom-content-class'
                                }
                            });
                        }
                        else {
                            alert(_data);
                        }
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {
                        alert(textStatus + "," + XMLHttpRequest + "," + errorThrown);
                    }
                });


            });
            $('body').on('click', '#prStep3SpareAbroad', function () {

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
                        $.ajax({
                            type: "POST",
                            url: "LoadJigScedule.aspx/Step3SpareAbroad",
                            // data: '{RowsNum: "' + $("#ddlRowsNumSpareZ").val() + '",CateOrder: "' + $("#ddlCatOrderSpareZ").val() + '"}',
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
                                $('#prStep2SpareAbroad').attr('disabled', 'disabled');
                                $('#prStep3SpareAbroad').prop('disabled', false);
                                bindDataSpareZOrder();
                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) {
                                alert(textStatus + "," + XMLHttpRequest);
                            }
                        });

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

             
            });


            $("#ddlOrderType").change(function () {
                var table = $('#example').DataTable();
                table.destroy();
                bindDataNew($("#ddlRows").val(), $("#ddlCatOrder").val());
            });


            $("#ddlRowsNum").change(function () {
                var table = $('#example').DataTable();
                table.destroy();
                bindDataNew($("#ddlRows").val(), $("#ddlCatOrder").val());
            });
            $("#ddlCatOrder").change(function () {
                var table = $('#example').DataTable();
                table.destroy();
                bindDataNew($("#ddlRows").val(), $("#ddlCatOrder").val());
            });

            $("#ddlRowsNumMod").change(function () {
                var table = $('#tbModify').DataTable();
                table.destroy();
                bindDataMod($("#ddlRowsNum").val(), $("#ddlCatOrderMod").val());
            });
            $("#ddlCatOrderMod").change(function () {
                var table = $('#tbModify').DataTable();
                table.destroy();
                bindDataMod($("#ddlRowsNumMod").val(), $("#ddlCatOrderMod").val());
            });

            $("#ddlRowsNumSpare").change(function () {
                var table = $('#tbSparePart').DataTable();
                table.destroy();
                bindDataSpare($("#ddlRowsNumSpare").val(), $("#ddlCatOrderSpare").val());
            });
            $("#ddlCatOrderSpare").change(function () {
                var table = $('#tbSparePart').DataTable();
                table.destroy();
                bindDataSpare($("#ddlRowsNumSpare").val(), $("#ddlCatOrderSpare").val());
            });

            $("#ddlCatOrderSpareZ").change(function () {
                var table = $('#tbSpareZ').DataTable();
                table.destroy();
                bindDataSpareZOrder($("#ddlRowsNumSpareZ").val(), $("#ddlCatOrderSpareZ").val());
            });


            $('body').on('click', '#tabNew', function () {
                // countData();
                var table = $('#example').DataTable();
                table.destroy();
                bindDataNew($("#ddlRows").val(), $("#ddlCatOrder").val());

            });
            $('body').on('click', '#tabMod', function () {
                //  countData();
                var table = $('#tbModify').DataTable();
                table.destroy();
                bindDataMod($("#ddlRowsNumMod").val(), $("#ddlCatOrderMod").val());


            });
            $('body').on('click', '#tabSpare', function () {
                //  countData();

                var table = $('#tbSparePart').DataTable();
                table.destroy();
                bindDataSpare($("#ddlRowsNumSpare").val(), $("#ddlCatOrderSpare").val());

            });
            $('body').on('click', '#tabSpareZ', function () {
                //  countData();

                var table = $('#tbSpareZ').DataTable();
                table.destroy();
                bindDataSpareZOrder($("#ddlRowsNumSpareZ").val(), $("#ddlCatOrderSpareZ").val());

            });
            $('body').on('click', '#tabSpareAbroad', function () {
                //  countData();

                var table = $('#tbSpareZ').DataTable();
                table.destroy();
                bindDataSpareAbroad($("#ddlRowsNumSpare").val(), $("#ddlCatOrderSpare").val());

            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Issue PR <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>

    <div id="modalAccess" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-content" style="text-align: center">
                    <br />
                    <img alt="" src="../../images/Accress/block.png" />
                    <br />
                    <p style="font-weight: bold; color: #8b0707">
                        ท่านไม่ได้รับอนุญาติให้เข้าใช้งาน !!!!! ...
                            <button type="button" id="btngotoLogin" class="btn btn-danger" data-toggle="modal"><i class="fa fa-registered"></i>&nbsp;กลับสู่หน้า Login</button>
                    </p>

                </div>
            </div>

        </div>
    </div>
    <div id="modalMsgLoading" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-content" style="text-align: center">
                    <br />
                    <img alt="" src="../../images/loading/load.gif" width="250" height="250" />
                    <br />


                </div>
            </div>

        </div>
    </div>
    <br />
    
    <ul class="nav nav-tabs" role="tablist">
        <li id="tabNew" role="presentation" class="active"><a href="#new" aria-controls="home" id="menuModel" role="tab" data-toggle="tab">NEW  /  Replace <span id="lbCountNew" class="badge" style="background-color: #930606; color: #ffffff">0</span></a></li>
        <li id="tabMod" role="presentation"><a href="#modify" aria-controls="profile" role="tab" id="menuChecker" data-toggle="tab">Modify/Repair <span id="lbCountMod" class="badge" style="background-color: #930606; color: #ffffff">0</span></a></li>

        <li id="tabSpareZ" role="presentation"><a href="#spareZ" aria-controls="profile" role="tab" id="menuSpareZOrder" data-toggle="tab">Spare Z Order <span id="lbCountSpareZOrder" class="badge" style="background-color: #930606; color: #ffffff">0</span></a></li>
        <li id="tabSpareAbroad" role="presentation"><a href="#spareAbroad" aria-controls="profile" role="tab" id="menuSpareAbroad" data-toggle="tab">Spare ต่างประเทศ <span id="lbCountSpareAbroad" class="badge" style="background-color: #930606; color: #ffffff">0</span></a></li>
        <li id="tabSpare" role="presentation"><a href="#spare" aria-controls="profile" role="tab" id="menuChecker1" data-toggle="tab">Spare ในประเทศ <span id="lbCountSpare" class="badge" style="background-color: #930606; color: #ffffff">0</span></a></li>
    </ul>
    <div class="tab-content">

        <div role="tabpanel" class="tab-pane active" id="new">
            <br />
            <div class="col-md-3">
                <button type="button" id="prStep1" class="btn btn-default" data-toggle="modal" style="font-weight: bold; width:95%"> 
                    <div class="panel-heading">
                        <table style="font-weight: bold; font-family: sans-serif;">
                            <tr>
                                <td style="width: 20%"><i class="fa-5x">1.</i></td>
                                <td style="text-align: right">
                                    <div class="huge">
                                        Step1
                                    </div>
                                    <div>โหลดไฟล์ InputChamp!</div> 
                                </td>
                            </tr>
                        </table>

                    </div>


                </button>
                <br />
                <br />
                <button type="button" id="prStep2" disabled="disabled" class="btn btn-default" data-toggle="modal" style="font-weight: bold; width:95%">

                    <div class="panel-heading">
                        <table style="font-weight: bold; font-family: sans-serif;">
                            <tr>
                                <td style="width: 20%"><i class="fa-5x">2.</i></td>
                                <td style="text-align: right">
                                    <div class="huge">
                                        Step2
                                    </div>
                                    <div>โหลดไฟล์รายกาสั่งซื้อ</div>
                                    <%--<div>Input JigControlOnline!</div>--%>
                                    <%--   <div>Input Jig Control Online !</div>--%>
                                </td>
                            </tr>
                        </table>

                    </div>

                </button>
                <br />
                <br />
                <button type="button" id="prStep3" disabled="disabled" class="btn btn-default" data-toggle="modal" style="font-weight: bold; width:95%">
                    <div class="panel-heading">
                        <table style="font-weight: bold; font-family: sans-serif;">
                            <tr>
                                <td style="width: 20%"><i class="fa-5x">3.</i></td>
                                <td style="text-align: right">
                                    <div class="huge">
                                        Step3
                                    </div>

                                    <div>เพื่อยืนยันความถูกต้องของ File ที่ได้รับ</div>

                                </td>
                            </tr>
                        </table>
                    </div>
                </button>

            </div>
            
            <div class="col-md-9">
                 <br />
                Order Type :  
            <select id="ddlOrderType" class="btn btn-default btn-sm" style="width: 10%">
                <option value="NEW">New</option>
                <option value="REP">Rep</option>
            </select>
               
                จำนวนในการ Issue PR :  
            <select id="ddlRowsNum" class="btn btn-default btn-sm" style="width: 10%">
                <option value="0">ทั้งหมด</option>
                <option value="1">1</option>
                <option value="5">5</option>
                <option value="10">10</option>
                <option value="20">20</option>
                <option value="30">30</option>
            </select>

                เลือกประเภทการสั่งซื้อ :
            <select id="ddlCatOrder" class="btn btn-default btn-sm" style="width: 20%">
                <option value="1">ภายในประเทศ</option>
                <option value="2">ต่างประเทศ</option>

            </select>
                <br />
                <div style="color: #8b0707" id="rowsnum"></div>
                <div class="table-responsive">

                    <table id="example" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 11px">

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

                            </tr>
                            <%--  <tr id="tbl_header1">
                                <th></th>
                                <th class="no-sort" style="width: 30%">Jig Name  </th>
                                <th class="no-sort" style="width: 20%">Jig Code </th>
                                <th class="no-sort">Qty  </th>
                                <th class="no-sort">Model  </th>
                                <th class="no-sort">Type  </th>
                                <th style="width: 12%">Date Order</th>
                                <th class="no-sort">Order By  </th>

                            </tr>--%>
                        </thead>


                    </table>
                </div>
            </div>

        </div>
        <div role="tabpanel" class="tab-pane" id="modify">
            <div class="col-md-3">

                <br />

                <button type="button" id="prStep1Mod" class="btn btn-default" data-toggle="modal" style="font-weight: bold; width:95%">
                    <%-- //  <div class="panel panel-default" id="divStep1" >--%>

                    <div class="panel-heading">
                        <table style="font-weight: bold; font-family: sans-serif;">
                            <tr>
                                <td style="width: 20%"><i class="fa-5x">1.</i></td>
                                <td style="text-align: right">
                                    <div class="huge">
                                        Step1
                                    </div>
                                    <div>โหลดไฟล์ InputChamp!</div>
                                    <%--<div>Input JigControlOnline!</div>--%>
                                    <%--   <div>Input Jig Control Online !</div>--%>
                                </td>
                            </tr>
                        </table>

                    </div>


                    <%-- </div>--%>
                </button>
                <br />
                <br />
                <button type="button" id="prStep2Mod" class="btn btn-default" disabled="disabled" data-toggle="modal" style="font-weight: bold; width:95%">
                    <div class="panel-heading">
                        <table style="font-weight: bold; font-family: sans-serif;">
                            <tr>
                                <td style="width: 20%"><i class="fa-5x">2.</i></td>
                                <td style="text-align: right">
                                    <div class="huge">
                                        Step2
                                    </div>
                                    <div>โหลดไฟล์รายกาสั่งซื้อ</div>
                                    <%--<div>Input JigControlOnline!</div>--%>
                                    <%--   <div>Input Jig Control Online !</div>--%>
                                </td>
                            </tr>
                        </table>

                    </div>
                </button>
                <br />
                <br />

                <button type="button" id="prStep3Mod" class="btn btn-default" disabled="disabled" data-toggle="modal" style="font-weight: bold; width:95%">
                    <div class="panel-heading">
                        <table style="font-weight: bold; font-family: sans-serif;">
                            <tr>
                                <td style="width: 20%"><i class="fa-5x">3.</i></td>
                                <td style="text-align: right">
                                    <div class="huge">
                                        Step3
                                    </div>

                                    <div>เพื่อยืนยันความถูกต้องของ File ที่ได้รับ</div>

                                </td>
                            </tr>
                        </table>
                    </div>
                </button>
                <%-- <a href="#" id="">
                    <div class="panel panel-default" id="divStep3Mod">

            


                    </div>
                </a>--%>
            </div>
            <div class="col-md-9">
                <br />
                จำนวนในการ Issue PR :  
            <select id="ddlRowsNumMod" class="btn btn-default btn-sm" style="width: 10%">
                <option value="0">ทั้งหมด</option>
                <option value="5">5</option>
                <option value="10">10</option>
                <option value="20">20</option>
                <option value="30">30</option>
            </select>

                เลือกประเภทการสั่งซื้อ :
            <select id="ddlCatOrderMod" class="btn btn-default btn-sm" style="width: 20%">
                <option value="1">ภายในประเทศ</option>
                <option value="2">ต่างประเทศ</option>

            </select>
                <br />
                <div style="color: #8b0707" id="rowsnumMod"></div>
                <div class="table-responsive">

                    <table id="tbModify" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 11px">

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

                            </tr>
                            <%--  <tr id="tbl_header1">
                                <th></th>
                                <th class="no-sort" style="width: 30%">Jig Name  </th>
                                <th class="no-sort" style="width: 20%">Jig Code </th>
                                <th class="no-sort">Qty  </th>
                                <th class="no-sort">Model  </th>
                                <th class="no-sort">Type  </th>
                                <th style="width: 12%">Date Order</th>
                                <th class="no-sort">Order By  </th>

                            </tr>--%>
                        </thead>


                    </table>
                </div>
            </div>

        </div>

        <div role="tabpanel" class="tab-pane" id="spareZ">
            <div class="col-md-3">

                <br />

                <button type="button" id="prStep1SpareZ" class="btn btn-default" data-toggle="modal" style="font-weight: bold; width: 95%">
                    <%-- //  <div class="panel panel-default" id="divStep1" >--%>

                    <div class="panel-heading">
                        <table style="font-weight: bold; font-family: sans-serif;">
                            <tr>
                                <td style="width: 20%"><i class="fa-5x">1.</i></td>
                                <td style="text-align: right">
                                    <div class="huge">
                                        Step1
                                    </div>
                                    <div>โหลดไฟล์ InputChamp!</div>
                                    <%--<div>Input JigControlOnline!</div>--%>
                                    <%--   <div>Input Jig Control Online !</div>--%>
                                </td>
                            </tr>
                        </table>

                    </div>


                    <%-- </div>--%>
                </button>
                <br />
                <br />
                <button type="button" id="prStep2SpareZ" class="btn btn-default" disabled="disabled" data-toggle="modal" style="font-weight: bold; width: 95%">
                    <div class="panel-heading">
                        <table style="font-weight: bold; font-family: sans-serif;">
                            <tr>
                                <td style="width: 20%"><i class="fa-5x">2.</i></td>
                                <td style="text-align: right">
                                    <div class="huge">
                                        Step2
                                    </div>
                                    <div>โหลดไฟล์รายกาสั่งซื้อ</div>
                                    <%--<div>Input JigControlOnline!</div>--%>
                                    <%--   <div>Input Jig Control Online !</div>--%>
                                </td>
                            </tr>
                        </table>

                    </div>
                </button>
                <br />
                <br />

                <button type="button" id="prStep3SpareZ" class="btn btn-default" disabled="disabled" data-toggle="modal" style="font-weight: bold; width: 95%">
                    <div class="panel-heading">
                        <table style="font-weight: bold; font-family: sans-serif;">
                            <tr>
                                <td style="width: 20%"><i class="fa-5x">3.</i></td>
                                <td style="text-align: right">
                                    <div class="huge">
                                        Step3
                                    </div>

                                    <div>เพื่อยืนยันความถูกต้องของ File ที่ได้รับ</div>

                                </td>
                            </tr>
                        </table>
                    </div>
                </button>

            </div>
            <div class="col-md-9">
                <br />
                จำนวนในการ Issue PR :  
            <select id="ddlRowsNumSpareZ" class="btn btn-default btn-sm" style="width: 10%">
                <option value="0">ทั้งหมด</option>
                <option value="5">5</option>
                <option value="10">10</option>
                <option value="20">20</option>
                <option value="30">30</option>
            </select>

                เลือกประเภทการสั่งซื้อ :
            <select id="ddlCatOrderSpareZ" class="btn btn-default btn-sm" style="width: 20%">
                <option value="1">ภายในประเทศ</option>
                <option value="2">ต่างประเทศ</option>

            </select>
                <br />
                <%--<div style="color: #8b0707" id="rowsnumMod"></div>--%>
                <div class="table-responsive">

                    <table id="tbSpareZ" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 11px">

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

                            </tr>

                        </thead>


                    </table>
                </div>
            </div>

        </div>

        <div role="tabpanel" class="tab-pane" id="spareAbroad">
            <div class="col-md-3">

                <br />

                <button type="button" id="prStep1SpareAbroad" class="btn btn-default" data-toggle="modal" style="font-weight: bold; width: 95%">
                    <%-- //  <div class="panel panel-default" id="divStep1" >--%>

                    <div class="panel-heading">
                        <table style="font-weight: bold; font-family: sans-serif;">
                            <tr>
                                <td style="width: 20%"><i class="fa-5x">1.</i></td>
                                <td style="text-align: right">
                                    <div class="huge">
                                        Step1
                                    </div>
                                    <div>โหลดไฟล์ InputChamp!</div>
                                    <%--<div>Input JigControlOnline!</div>--%>
                                    <%--   <div>Input Jig Control Online !</div>--%>
                                </td>
                            </tr>
                        </table>

                    </div>


                    <%-- </div>--%>
                </button>
                <br />
                <br />
                <button type="button" id="prStep2SpareAbroad" class="btn btn-default" disabled="disabled" data-toggle="modal" style="font-weight: bold; width: 95%">
                    <div class="panel-heading">
                        <table style="font-weight: bold; font-family: sans-serif;">
                            <tr>
                                <td style="width: 20%"><i class="fa-5x">2.</i></td>
                                <td style="text-align: right">
                                    <div class="huge">
                                        Step2
                                    </div>
                                    <div>โหลดไฟล์รายกาสั่งซื้อ</div>
                                    <%--<div>Input JigControlOnline!</div>--%>
                                    <%--   <div>Input Jig Control Online !</div>--%>
                                </td>
                            </tr>
                        </table>

                    </div>
                </button>
                <br />
                <br />

                <button type="button" id="prStep3SpareAbroad" class="btn btn-default" disabled="disabled" data-toggle="modal" style="font-weight: bold; width: 95%">
                    <div class="panel-heading">
                        <table style="font-weight: bold; font-family: sans-serif;">
                            <tr>
                                <td style="width: 20%"><i class="fa-5x">3.</i></td>
                                <td style="text-align: right">
                                    <div class="huge">
                                        Step3
                                    </div>

                                    <div>เพื่อยืนยันความถูกต้องของ File ที่ได้รับ</div>

                                </td>
                            </tr>
                        </table>
                    </div>
                </button>

            </div>
            <div class="col-md-9">
               
                <br />
                จำนวนในการ Issue PR :  
            <select id="ddlRowsNumSpareAbroad" class="btn btn-default btn-sm" style="width: 10%">
                <option value="0">ทั้งหมด</option>
                <option value="5">5</option>
                <option value="10">10</option>
                <option value="20">20</option>
                <option value="30">30</option>
            </select>

                เลือกประเภทการสั่งซื้อ :
            <select id="ddlCatOrderSpareAbroad" class="btn btn-default btn-sm" style="width: 20%">
             <%--   <option value="1">ภายในประเทศ</option>--%>
                <option value="2">ต่างประเทศ</option>

            </select>
                <br />
                <%--<div style="color: #8b0707" id="rowsnumMod"></div>--%>
                <div class="table-responsive">

                    <table id="tbSpareAbroad" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 11px">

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

                            </tr>

                        </thead>


                    </table>
                </div>
            </div>

        </div>

        <div role="tabpanel" class="tab-pane" id="spare">
            <div class="col-md-3 ">

                <br />
                <button type="button" id="prStep1Spare" class="btn btn-default" data-toggle="modal" style="font-weight: bold; width:95%">

                    <div class="panel-heading">
                        <table style="font-weight: bold; font-family: sans-serif;">
                            <tr>
                                <td style="width: 20%"><i class="fa-5x">1.</i></td>
                                <td style="text-align: right">
                                    <div class="huge">
                                        Step1
                                    </div>
                                    <div>โหลดไฟล์รายกาสั่งซื้อ</div>
                                    <%--<div>Input JigControlOnline!</div>--%>
                                    <%--   <div>Input Jig Control Online !</div>--%>
                                </td>
                            </tr>
                        </table>

                    </div>
                </button>
                <br />
                <br />
                <%-- <a href="#" id="">
                    <div class="panel panel-default" id="divStep1Spare">

               


                    </div>
                </a>--%>
                <button type="button" id="prStep2Spare" disabled="disabled" class="btn btn-default" data-toggle="modal" style="font-weight: bold; width:95%">
                    <div class="panel-heading">
                        <table style="font-weight: bold; font-family: sans-serif;">
                            <tr>
                                <td style="width: 20%"><i class="fa-5x">2.</i></td>
                                <td style="text-align: right">
                                    <div class="huge">
                                        Step2
                                    </div>

                                    <div>เพื่อยืนยันความถูกต้องของ File ที่ได้รับ</div>

                                </td>
                            </tr>
                        </table>
                    </div>
                </button>




                <%--  <a href="#" id="">
                    <div class="panel panel-default" id="divStep2Spare">

             


                    </div>
                </a>--%>
            </div>
            <div class="col-md-9 ">
                <br />
                จำนวนในการ Issue PR :  
            <select id="ddlRowsNumSpare" class="btn btn-default btn-sm" style="width: 10%">
                <option value="0">ทั้งหมด</option>
                <option value="5">5</option>
                <option value="10">10</option>
                <option value="20">20</option>
                <option value="30">30</option>
            </select>

                เลือกประเภทการสั่งซื้อ :
            <select id="ddlCatOrderSpare" class="btn btn-default btn-sm" style="width: 20%">
                <option value="1">ภายในประเทศ</option>
                <%--   <option value="2">ต่างประเทศ</option>--%>
            </select>
                <br />
                <div style="color: #8b0707" id="rowsnumSpare"></div>
                <div>

                    <table id="tbSparePart" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 11px">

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

                            </tr>

                        </thead>


                    </table>
                </div>
            </div>


        </div>

    </div>
</asp:Content>
