<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ReportViewer.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Sumary.ReportViewer" %>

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
        var calander = "1";
        var tabselect = "1";
        $(document).ready(function () {

            var result = "";

            $('body').on('click', '#tabDesign', function () {
                tabselect = "1";
                $("#jsGrid").empty();
                $("#countRows").empty();
                $("#tabDesign").removeClass("active");
                $("#tabReceive").removeClass("active");
                $("#tabOrder").removeClass("active");
                $("#tabSending").removeClass("active");
                $("#tabDesign").addClass("active");
                $("#Daly").removeClass("active");
                $("#Weekly").removeClass("active");
                $("#Mounty").removeClass("active");

                //$("#containDesign").css("display", "block");
                //$("#containOrder").css("display", "none");
                //$("#containReceive").css("display", "none");
                //$("#containSending").css("display", "none");
            });
            $('body').on('click', '#tabOrder', function () {
                tabselect = "2";
                $("#jsGrid").empty();
                $("#countRows").empty();
                $("#tabDesign").removeClass("active");
                $("#tabReceive").removeClass("active");
                $("#tabOrder").removeClass("active");
                $("#tabSending").removeClass("active");
                $("#tabOrder").addClass("active");
                $("#Daly").removeClass("active");
                $("#Weekly").removeClass("active");
                $("#Mounty").removeClass("active");
                //$("#containDesign").css("display", "none");
                //$("#containOrder").css("display", "block");
                //$("#containReceive").css("display", "none");
                //$("#containSending").css("display", "none");

            });
            $('body').on('click', '#tabReceive', function () {
                tabselect = "3";
                $("#jsGrid").empty();
                $("#countRows").empty();
                $("#tabDesign").removeClass("active");
                $("#tabReceive").removeClass("active");
                $("#tabOrder").removeClass("active");
                $("#tabSending").removeClass("active");
                $("#tabReceive").addClass("active");
                $("#Daly").removeClass("active");
                $("#Weekly").removeClass("active");
                $("#Mounty").removeClass("active");
                //$("#containDesign").css("display", "none");
                //$("#containOrder").css("display", "none");
                //$("#containReceive").css("display", "block");
                //$("#containSending").css("display", "none");

            });
            $('body').on('click', '#tabSending', function () {
                tabselect = "4";
                $("#jsGrid").empty();
                $("#countRows").empty();
                $("#tabDesign").removeClass("active");
                $("#tabReceive").removeClass("active");
                $("#tabOrder").removeClass("active");
                $("#tabSending").removeClass("active");
                $("#tabSending").addClass("active");
                $("#Daly").removeClass("active");
                $("#Weekly").removeClass("active");
                $("#Mounty").removeClass("active");
                //$("#containDesign").css("display", "none");
                //$("#containOrder").css("display", "none");
                //$("#containReceive").css("display", "none");
                //$("#containSending").css("display", "block");

            });


            $('body').on('click', '#Daly', function () {
                calander = "1";
                $("#Daly").removeClass("active");
                $("#Weekly").removeClass("active");
                $("#Mounty").removeClass("active");
                $("#Daly").addClass("active");
                if (tabselect == "1") {

                    $.ajax({
                        type: "POST",
                        url: "ReportViewer.aspx/AjaxGetToday",
                        contentType: "application/json; charset=utf-8",
                        sync: false,
                        dataType: "json",
                        pageSize: 50,
                        beforeSend: function () {
                            //$("#modalMsgLoading").modal({
                            //    backdrop: 'static',
                            //    keyboard: false
                            //});
                        },
                        success: function (response) {
                            //$("#modalMsgLoading").toggle();
                            var CountNo = 1;
                            _data = response.d;
                            _data = $.parseJSON(_data);
                            $("#countRows").empty();
                            $("#countRows").append("จำนวนทั้งหมด : " + _data.length + " รายการ" + "   ข้อมูลล่าสุด: " + Date());
                            $(function () {
                                $("#jsGrid").jsGrid({
                                    width: "100%",

                                    inserting: false,
                                    sorting: true,
                                    paging: true,
                                    data: _data,
                                    paging: true,
                                    pageIndex: 1,
                                    pageSize: 50,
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
                                             width: 40, align: "center", title: "No", css: "h5", width: "5%", itemTemplate: function (value) {
                                                 return CountNo++;
                                             }
                                         },

                                         { name: "JIG_NAME", type: "text", validate: "required", width: "30%", title: "Jig Name", css: "h5" },
                                         { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code", css: "h5" },
                                           { name: "REV", type: "text", width: "auto", title: "Rev.", css: "h5" },
                                             { name: "JIGRANK", type: "text", width: "auto", title: "Rank", css: "h5" },
                                               { name: "DATEPREPARED", type: "text", width: "auto", title: "Date", css: "h5" },
                                       { name: "PREPARED", type: "text", title: "Prepared", width: "auto", css: "h5" },



                                    ]
                                });
                            });


                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {

                        }
                    });





                }
                else if (tabselect == "2") {

                    $.ajax({
                        type: "POST",
                        url: "ReportViewer.aspx/AjaxGetTodayOrder",
                        contentType: "application/json; charset=utf-8",
                        sync: false,
                        dataType: "json",
                        pageSize: 50,
                        beforeSend: function () {

                        },
                        success: function (response) {
                            var CountNo = 1;
                            _data = response.d;
                            _data = $.parseJSON(_data);
                            $("#countRows").empty();


                            $("#countRows").append("จำนวนทั้งหมด : " + _data.length + " รายการ" + "   ข้อมูลล่าสุด: " + Date());
                            $(function () {
                                $("#jsGrid").jsGrid({
                                    width: "100%",

                                    inserting: false,
                                    sorting: true,
                                    paging: true,
                                    data: _data,
                                    paging: true,
                                    pageIndex: 1,
                                    pageSize: 50,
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
                                             width: 40, align: "center", title: "No", css: "h6", width: "5%", itemTemplate: function (value) {
                                                 return CountNo++;
                                             }
                                         },

                                         { name: "JIG_NAME", type: "text", validate: "required", width: "30%", title: "Jig Name", css: "h6" },
                                         { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code", css: "h6" },
                                           { name: "QTY", type: "text", width: "auto", title: "QTY", css: "h6" },
                                             { name: "DATEORDER", type: "text", width: "auto", title: "Date", css: "h6" },
                                               { name: "USERORDER", type: "text", width: "auto", title: "Order by", css: "h6" },
                                       { name: "STATUS", type: "text", title: "Status", width: "auto", css: "h6" },



                                    ]
                                });
                            });



                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {

                        }
                    });
                }
                else if (tabselect == "3") {
                    $.ajax({
                        type: "POST",
                        url: "ReportViewer.aspx/AjaxGetTodayReceive",
                        contentType: "application/json; charset=utf-8",
                        sync: false,
                        dataType: "json",
                        pageSize: 10,
                        beforeSend: function () {

                        },
                        success: function (response) {
                            var CountNo = 1;
                            _data = response.d;
                            _data = $.parseJSON(_data);
                            $("#countRows").empty();


                            $("#countRows").append("จำนวนทั้งหมด : " + _data.length + " รายการ" + "   ข้อมูลล่าสุด: " + Date());
                            $(function () {
                                $("#jsGrid").jsGrid({
                                    width: "100%",

                                    inserting: false,
                                    sorting: true,
                                    paging: true,
                                    data: _data,
                                    paging: true,
                                    pageIndex: 1,
                                    pageSize: 50,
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
                                             width: 40, align: "center", title: "No", css: "h5", width: "5%", itemTemplate: function (value) {
                                                 return CountNo++;
                                             }
                                         },

                                         { name: "JIG_NAME", type: "text", validate: "required", width: "30%", title: "Jig Name", css: "h5" },
                                         { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code", css: "h5" },
                                           { name: "REV_INSTOCK", type: "text", width: "auto", title: "Rev.", css: "h5" },
                                             { name: "JIGRANK", type: "text", width: "auto", title: "Rank", css: "h5" },
                                               { name: "N_RECEIVE", type: "text", width: "auto", title: "Receive By", css: "h5" },
                                       { name: "DATE_RECEIVE", type: "text", title: "Date", width: "auto", css: "h5" },
                                        { name: "STATUS_STOCK", type: "text", title: "Status", width: "auto", css: "h5" },



                                    ]
                                });
                            });


                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {
                        }
                    });
                }
                else if (tabselect == "4") {
                    $.ajax({
                        type: "POST",
                        url: "ReportViewer.aspx/AjaxGetTodaySending",
                        contentType: "application/json; charset=utf-8",
                        sync: false,
                        dataType: "json",
                        pageSize: 10,
                        beforeSend: function () {

                        },
                        success: function (response) {
                            var CountNo = 1;
                            _data = response.d;
                            _data = $.parseJSON(_data);
                            $("#countRows").empty();


                            $("#countRows").append("จำนวนทั้งหมด : " + _data.length + " รายการ" + "   ข้อมูลล่าสุด: " + Date());
                            $(function () {
                                $("#jsGrid").jsGrid({
                                    width: "100%",

                                    inserting: false,
                                    sorting: true,
                                    paging: true,
                                    data: _data,
                                    paging: true,
                                    pageIndex: 1,
                                    pageSize: 50,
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
                                             width: 40, align: "center", title: "No", css: "h5", width: "5%", itemTemplate: function (value) {
                                                 return CountNo++;
                                             }
                                         },

                                         { name: "JIG_NAME", type: "text", validate: "required", width: "30%", title: "Jig Name", css: "h5" },
                                         { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code", css: "h5" },
                                           { name: "REV_INSTOCK", type: "text", width: "auto", title: "Rev.", css: "h5" },
                                             { name: "JIGRANK", type: "text", width: "auto", title: "Rank", css: "h5" },
                                               { name: "N_SENDING", type: "text", width: "auto", title: "Sending By", css: "h5" },
                                       { name: "DATE_SENDING", type: "text", title: "Date", width: "auto", css: "h5" },
                                        { name: "STATUS_STOCK", type: "text", title: "Status", width: "auto", css: "h5" },



                                    ]
                                });
                            });


                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {
                        }
                    });
                }
            });
            $('body').on('click', '#Weekly', function () {
                calander = "2";
                $("#Daly").removeClass("active");
                $("#Weekly").removeClass("active");
                $("#Mounty").removeClass("active");
                $("#Weekly").addClass("active");
                if (tabselect == "1") {
                    $.ajax({
                        type: "POST",
                        url: "ReportViewer.aspx/AjaxGetWeek",
                        contentType: "application/json; charset=utf-8",
                        sync: false,
                        dataType: "json",
                        pageSize: 10,
                        beforeSend: function () {

                        },
                        success: function (response) {
                            var CountNo = 1;
                            _data = response.d;
                            _data = $.parseJSON(_data);
                            $("#countRows").empty();


                            $("#countRows").append("จำนวนทั้งหมด : " + _data.length + " รายการ" + "   ข้อมูลล่าสุด: " + Date());
                            $(function () {
                                $("#jsGrid").jsGrid({
                                    width: "100%",

                                    inserting: false,
                                    sorting: true,
                                    paging: true,
                                    data: _data,
                                    paging: true,
                                    pageIndex: 1,
                                    pageSize: 50,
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
                                             width: 40, align: "center", title: "No", css: "h5", width: "5%", itemTemplate: function (value) {
                                                 return CountNo++;
                                             }
                                         },

                                         { name: "JIG_NAME", type: "text", validate: "required", width: "30%", title: "Jig Name", css: "h5" },
                                         { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code", css: "h5" },
                                           { name: "REV", type: "text", width: "auto", title: "Rev.", css: "h5" },
                                             { name: "JIGRANK", type: "text", width: "auto", title: "Rank", css: "h5" },
                                               { name: "DATEPREPARED", type: "text", width: "auto", title: "Date", css: "h5" },
                                       { name: "PREPARED", type: "text", title: "Prepared", width: "auto", css: "h5" },



                                    ]
                                });
                            });

                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {
                        }
                    });
                }
                else if (tabselect == "2") {
                    $.ajax({
                        type: "POST",
                        url: "ReportViewer.aspx/AjaxGetWeekOrder",
                        contentType: "application/json; charset=utf-8",
                        sync: false,
                        dataType: "json",
                        pageSize: 50,
                        beforeSend: function () {

                        },
                        success: function (response) {
                            var CountNo = 1;
                            _data = response.d;
                            _data = $.parseJSON(_data);
                            $("#countRows").empty();


                            $("#countRows").append("จำนวนทั้งหมด : " + _data.length + " รายการ" + "   ข้อมูลล่าสุด: " + Date());
                            $(function () {
                                $("#jsGrid").jsGrid({
                                    width: "100%",
                                    autoload:true,
                                    inserting: false,
                                    sorting: true,
                                    paging: true,
                                    data: _data,
                                    paging: true,
                                    pageIndex: 1,
                                    pageSize: 50,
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
                                             width: 40, align: "center", title: "No", css: "h6", width: "5%", itemTemplate: function (value) {
                                                 return CountNo++;
                                             }
                                         },

                                         { name: "JIG_NAME", type: "text", validate: "required", width: "30%", title: "Jig Name", css: "h6" },
                                         { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code", css: "h6" },
                                           { name: "QTY", type: "text", width: "auto", title: "QTY", css: "h6" },
                                             { name: "DATEORDER", type: "text", width: "auto", title: "Date", css: "h6" },
                                               { name: "USERORDER", type: "text", width: "auto", title: "Order by", css: "h6" },
                                       { name: "STATUS", type: "text", title: "Status", width: "auto", css: "h6" },



                                    ]
                                });
                            });


                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {

                        }
                    });
                }
                else if (tabselect == "3") {
                    $.ajax({
                        type: "POST",
                        url: "ReportViewer.aspx/AjaxGetWeekReceive",
                        contentType: "application/json; charset=utf-8",
                        sync: false,
                        dataType: "json",
                        pageSize: 10,
                        beforeSend: function () {

                        },
                        success: function (response) {
                            var CountNo = 1;
                            _data = response.d;
                            _data = $.parseJSON(_data);
                            $("#countRows").empty();


                            $("#countRows").append("จำนวนทั้งหมด : " + _data.length + " รายการ" + "   ข้อมูลล่าสุด: " + Date());
                            $(function () {
                                $("#jsGrid").jsGrid({
                                    width: "100%",

                                    inserting: false,
                                    sorting: true,
                                    paging: true,
                                    data: _data,
                                    paging: true,
                                    pageIndex: 1,
                                    pageSize: 50,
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
                                             width: 40, align: "center", title: "No", css: "h5", width: "5%", itemTemplate: function (value) {
                                                 return CountNo++;
                                             }
                                         },

                                         { name: "JIG_NAME", type: "text", validate: "required", width: "30%", title: "Jig Name", css: "h5" },
                                         { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code", css: "h5" },
                                           { name: "REV_INSTOCK", type: "text", width: "auto", title: "Rev.", css: "h5" },
                                             { name: "JIGRANK", type: "text", width: "auto", title: "Rank", css: "h5" },
                                               { name: "N_RECEIVE", type: "text", width: "auto", title: "Receive By", css: "h5" },
                                       { name: "DATE_RECEIVE", type: "text", title: "Date", width: "auto", css: "h5" },
                                        { name: "STATUS_STOCK", type: "text", title: "Status", width: "auto", css: "h5" },



                                    ]
                                });
                            });


                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {
                        }
                    });
                }
                else if (tabselect == "4") {
                    $.ajax({
                        type: "POST",
                        url: "ReportViewer.aspx/AjaxGetWeekSending",
                        contentType: "application/json; charset=utf-8",
                        sync: false,
                        dataType: "json",
                        pageSize: 10,
                        beforeSend: function () {

                        },
                        success: function (response) {
                            var CountNo = 1;
                            _data = response.d;
                            _data = $.parseJSON(_data);
                            $("#countRows").empty();


                            $("#countRows").append("จำนวนทั้งหมด : " + _data.length + " รายการ" + "   ข้อมูลล่าสุด: " + Date());
                            $(function () {
                                $("#jsGrid").jsGrid({
                                    width: "100%",

                                    inserting: false,
                                    sorting: true,
                                    paging: true,
                                    data: _data,
                                    paging: true,
                                    pageIndex: 1,
                                    pageSize: 50,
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
                                             width: 40, align: "center", title: "No", css: "h5", width: "5%", itemTemplate: function (value) {
                                                 return CountNo++;
                                             }
                                         },

                                         { name: "JIG_NAME", type: "text", validate: "required", width: "30%", title: "Jig Name", css: "h5" },
                                         { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code", css: "h5" },
                                           { name: "REV_INSTOCK", type: "text", width: "auto", title: "Rev.", css: "h5" },
                                             { name: "JIGRANK", type: "text", width: "auto", title: "Rank", css: "h5" },
                                               { name: "N_SENDING", type: "text", width: "auto", title: "Sending By", css: "h5" },
                                       { name: "DATE_SENDING", type: "text", title: "Date", width: "auto", css: "h5" },
                                        { name: "STATUS_STOCK", type: "text", title: "Status", width: "auto", css: "h5" },



                                    ]
                                });
                            });


                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {
                        }
                    });
                }

            });
            $('body').on('click', '#Mounty', function () {
                calander = "3";
                $("#Daly").removeClass("active");
                $("#Weekly").removeClass("active");
                $("#Mounty").removeClass("active");
                $("#Mounty").addClass("active");
                if (tabselect == "1") {

                    $.ajax({
                        type: "POST",
                        url: "ReportViewer.aspx/AjaxGetMount",
                        contentType: "application/json; charset=utf-8",
                        sync: false,
                        dataType: "json",
                        pageSize: 50,
                        beforeSend: function () {

                        },
                        success: function (response) {
                            var CountNo = 1;
                            _data = response.d;
                            _data = $.parseJSON(_data);
                            $("#countRows").empty();


                            $("#countRows").append("จำนวนทั้งหมด : " + _data.length + " รายการ" + "   ข้อมูลล่าสุด: " + Date());
                            $(function () {
                                $("#jsGrid").jsGrid({
                                    width: "100%",

                                    inserting: false,
                                    sorting: true,
                                    paging: true,
                                    data: _data,
                                    paging: true,
                                    pageIndex: 1,
                                    pageSize: 50,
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
                                             width: 40, align: "center", title: "No", css: "h5", width: "5%", itemTemplate: function (value) {
                                                 return CountNo++;
                                             }
                                         },

                                         { name: "JIG_NAME", type: "text", validate: "required", width: "30%", title: "Jig Name", css: "h5" },
                                         { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code", css: "h5" },
                                           { name: "REV", type: "text", width: "auto", title: "Rev.", css: "h5" },
                                             { name: "JIGRANK", type: "text", width: "auto", title: "Rank", css: "h5" },
                                               { name: "DATEPREPARED", type: "text", width: "auto", title: "Date", css: "h5" },
                                       { name: "PREPARED", type: "text", title: "Prepared", width: "auto", css: "h5" },



                                    ]
                                });
                            });


                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {

                        }
                    });

                }
                else if (tabselect == "2") {

                    $.ajax({
                        type: "POST",
                        url: "ReportViewer.aspx/AjaxGetMountOrder",
                        contentType: "application/json; charset=utf-8",
                        sync: false,
                        dataType: "json",
                        pageSize: 50,
                        beforeSend: function () {

                        },
                        success: function (response) {
                            var CountNo = 1;
                            _data = response.d;
                            _data = $.parseJSON(_data);
                            $("#countRows").empty();


                            $("#countRows").append("จำนวนทั้งหมด : " + _data.length + " รายการ" + "   ข้อมูลล่าสุด: " + Date());
                            $(function () {
                                $("#jsGrid").jsGrid({
                                    width: "100%",

                                    inserting: false,
                                    sorting: true,
                                    paging: true,
                                    data: _data,
                                    paging: true,
                                    pageIndex: 1,
                                    pageSize: 50,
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
                                             width: 40, align: "center", title: "No", css: "h6", width: "5%", itemTemplate: function (value) {
                                                 return CountNo++;
                                             }
                                         },

                                         { name: "JIG_NAME", type: "text", validate: "required", width: "30%", title: "Jig Name", css: "h6" },
                                         { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code", css: "h6" },
                                           { name: "QTY", type: "text", width: "auto", title: "QTY", css: "h6" },
                                             { name: "DATEORDER", type: "text", width: "auto", title: "Date", css: "h6" },
                                               { name: "USERORDER", type: "text", width: "auto", title: "Order by", css: "h6" },
                                       { name: "STATUS", type: "text", title: "Status", width: "auto", css: "h6" },



                                    ]
                                });
                            });



                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {

                        }
                    });
                }
                else if (tabselect == "3") {
                    $.ajax({
                        type: "POST",
                        url: "ReportViewer.aspx/AjaxGetMountReceive",
                        contentType: "application/json; charset=utf-8",
                        sync: false,
                        dataType: "json",
                        pageSize: 10,
                        beforeSend: function () {

                        },
                        success: function (response) {
                            var CountNo = 1;
                            _data = response.d;
                            _data = $.parseJSON(_data);
                            $("#countRows").empty();


                            $("#countRows").append("จำนวนทั้งหมด : " + _data.length + " รายการ" + "   ข้อมูลล่าสุด: " + Date());
                            $(function () {
                                $("#jsGrid").jsGrid({
                                    width: "100%",

                                    inserting: false,
                                    sorting: true,
                                    paging: true,
                                    data: _data,
                                    paging: true,
                                    pageIndex: 1,
                                    pageSize: 50,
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
                                             width: 40, align: "center", title: "No", css: "h5", width: "5%", itemTemplate: function (value) {
                                                 return CountNo++;
                                             }
                                         },

                                         { name: "JIG_NAME", type: "text", validate: "required", width: "30%", title: "Jig Name", css: "h5" },
                                         { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code", css: "h5" },
                                           { name: "REV_INSTOCK", type: "text", width: "auto", title: "Rev.", css: "h5" },
                                             { name: "JIGRANK", type: "text", width: "auto", title: "Rank", css: "h5" },
                                               { name: "N_RECEIVE", type: "text", width: "auto", title: "Receive By", css: "h5" },
                                       { name: "DATE_RECEIVE", type: "text", title: "Date", width: "auto", css: "h5" },
                                        { name: "STATUS_STOCK", type: "text", title: "Status", width: "auto", css: "h5" },



                                    ]
                                });
                            });

                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {
                        }
                    });
                }
                else if (tabselect == "4") {
                    $.ajax({
                        type: "POST",
                        url: "ReportViewer.aspx/AjaxGetMountSending",
                        contentType: "application/json; charset=utf-8",
                        sync: false,
                        dataType: "json",
                        pageSize: 10,
                        beforeSend: function () {

                        },
                        success: function (response) {
                            var CountNo = 1;
                            _data = response.d;
                            _data = $.parseJSON(_data);
                            $("#countRows").empty();


                            $("#countRows").append("จำนวนทั้งหมด : " + _data.length + " รายการ" + "   ข้อมูลล่าสุด: " + Date());
                            $(function () {
                                $("#jsGrid").jsGrid({
                                    width: "100%",

                                    inserting: false,
                                    sorting: true,
                                    paging: true,
                                    data: _data,
                                    paging: true,
                                    pageIndex: 1,
                                    pageSize: 50,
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
                                             width: 40, align: "center", title: "No", css: "h5", width: "5%", itemTemplate: function (value) {
                                                 return CountNo++;
                                             }
                                         },

                                         { name: "JIG_NAME", type: "text", validate: "required", width: "30%", title: "Jig Name", css: "h5" },
                                         { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code", css: "h5" },
                                           { name: "REV_INSTOCK", type: "text", width: "auto", title: "Rev.", css: "h5" },
                                             { name: "JIGRANK", type: "text", width: "auto", title: "Rank", css: "h5" },
                                               { name: "N_SENDING", type: "text", width: "auto", title: "Sending By", css: "h5" },
                                       { name: "DATE_SENDING", type: "text", title: "Date", width: "auto", css: "h5" },
                                        { name: "STATUS_STOCK", type: "text", title: "Status", width: "auto", css: "h5" },



                                    ]
                                });
                            });


                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {
                        }
                    });
                }

            });





        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div   style="width:100%; font-weight:bold;font-size:20px;vertical-align:middle;vertical-align:central"><i class="glyphicon glyphicon-send"></i> System : ภาพรวม ของระบบ <i class="glyphicon glyphicon-send"></i></div>
    <div   style="width:100%; height:5px;background-color:#337ab7"></div>
    <div id="modalMsgLoading" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal">
            <div class="modal-content">

                <div class="modal-content" style="text-align: center">
                    <br />
                    <img alt="" src="../Images/loading/pageloader.gif" width="50" height="50" />
                    <br />
                    <p style="font-weight: bold; color: #8b0707">กรุณารอ...</p>

                </div>
            </div>

        </div>
    </div>
    <br />
    <div class="container" style="text-align: left">

        <ul class="nav nav-tabs">
            <li id="tabDesign" class="active"><a href="#">Design</a></li>
            <li id="tabOrder"><a href="#">Order</a></li>
            <li id="tabReceive"><a href="#">Receive</a></li>
            <li id="tabSending"><a href="#">Sending</a></li>
        </ul>
        <div id="containDesign" style="">
            <br />
            <nav class="navbar navbar-default">
                <div class="container">
                    <ul class="nav navbar-nav " id="menu">
                        <li id="Daly">
                            <a href="#"><i class="fa fa-calendar"></i>&nbsp;Daly
                             
                            
                            </a>

                        </li>
                        <li id="Weekly">
                            <a href="#"><i class="fa fa-calendar"></i>&nbsp;Weekly
                              
                               
                            </a>
                        </li>
                        <li id="Mounty">
                            <a href="#"><i class="fa fa-calendar"></i>&nbsp;Mounty
                               
                                
                            </a>
                        </li>

                    </ul>
                </div>
            </nav>

        </div>

        <span id="countRows"></span>
        <div id="jsGrid"></div>

        <table class="table table-bordered" id="tbbeDesign" style="display: none">
            <thead>
                <tr>
                    <th style="width: 5%"></th>
                    <th>JigName</th>
                    <th>JigCode</th>
                    <th>Date Prepare</th>
                    <th>Prepare By</th>
                </tr>
            </thead>
            <tbody id="tbbeDesignDetail">
            </tbody>
        </table>
        <table class="table table-bordered" id="tbbeOrder" style="display: none">
            <thead>
                <tr>
                    <th style="width: 5%"></th>
                    <th>JigName</th>
                    <th>JigCode</th>
                    <th>Rev</th>

                </tr>
            </thead>
            <tbody>
            </tbody>
        </table>
        <table class="table table-bordered" id="tbbeReceive" style="display: none">
            <thead>
                <tr>
                    <th style="width: 5%"></th>
                    <th>JigName</th>
                    <th>JigCode</th>
                    <th>Rev</th>

                </tr>
            </thead>
            <tbody>
            </tbody>
        </table>
        <table class="table table-bordered" id="tbbeSending" style="display: none">
            <thead>
                <tr>
                    <th style="width: 5%"></th>
                    <th>JigName</th>
                    <th>JigCode</th>
                    <th>Rev</th>

                </tr>
            </thead>
            <tbody>
            </tbody>
        </table>

    </div>
</asp:Content>
