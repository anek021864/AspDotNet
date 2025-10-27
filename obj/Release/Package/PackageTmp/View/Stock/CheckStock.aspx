<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="CheckStock.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Stock.CheckStock" %>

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
    <style>
        body {
            /*font-family: "Segoe UI", 'sans-serif';*/
        }

        .avg {
            font-size: 77px;
            padding-top: 20px;
            color: #5CB85C;
        }

        .details {
            min-height: 355px;
            display: inline-block;
        }

        .rating {
            padding-left: 0px;
        }

        .skillLine {
            display: inline-block;
            width: 100%;
            padding: 3px 4px;
        }

        .skills {
            text-decoration: underline;
        }

        div.skill {
            background: #F58723;
            border-radius: 3px;
            color: white;
            font-weight: bold;
            padding: 3px 4px;
            width: 160px;
        }

        .skills1 {
            text-decoration: underline;
        }

        div.skill1 {
            background: #eee7e7;
            border-radius: 3px;
            color: black;
            font-weight: bold;
            padding: 3px 4px;
            width: auto;
        }
    </style>
    <script type="text/javascript" charset="utf-8">
        var jsonExport;
        var image;
        $("#btnSearch").focus();
        function Readmore(StockID) {
            $.ajax({
                type: "POST",
                url: "CheckStock.aspx/AjaxGetDataStockReadmore",
                data: '{Column: "' + "STOCK_ID" + '",Keyword: "' + StockID + '"}',
                contentType: "application/json; charset=utf-8",
                sync: false,
                filtering: true,
                dataType: "json",
                pageSize: 10,
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    var CountNo = 1;
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $.each(_data, function (_data, item) {
                        if (item.IMAGE != null) {
                            image = "../../content/FilePicture/" + item.IMAGE + "";
                        }
                        else {
                            image = "../../content/FilePicture/no_image.png";
                        }
                        $("#imgJig").attr("src", image)

                        $("#detailRank").empty();
                        if (item.JIGRANK == "A") {
                            $("#detailRank").css("color", "#8b0707").html(item.JIGRANK);
                        }
                        else if (item.JIGRANK == "B1") {
                            $("#detailRank").css("color", "#5CB85C").html(item.JIGRANK);
                        }
                        else if (item.JIGRANK == "B2") {
                            $("#detailRank").css("color", "#ffd800").html(item.JIGRANK);
                        }
                        else {
                            $("#detailRank").css("color", "#808080").html(item.JIGRANK);
                        }

                        $("#detailRev").empty();
                        $("#detailRev").html(item.REV_INSTOCK);
                        $("#detailID").empty();
                        $("#detailID").html(item.STOCK_ID);

                        $("#detailJigCode").empty();
                        $("#detailJigCode").html(item.JIG_CODE);

                        $("#detailJigName").empty();
                        $("#detailJigName").html(item.JIG_NAME);

                        $("#detailDepControl").empty();
                        $("#detailDepControl").html(item.WC_INSTOCK + "/" + item.DEPT_ABB_NAME);


                        $("#detailLocation").empty();
                        $("#detailLocation").html(item.MODEL_INSTOCK + "/" + item.CELL_INSTOCK);

                        $("#detailOrderBy").empty();
                        $("#detailOrderBy").html(item.USERORDER + " (" + formatDate(item.DATEORDER) + ")");

                        $("#detailReceiveBy").empty();
                        $("#detailReceiveBy").html(item.N_RECEIVE + "(" + formatDate(item.DATE_RECEIVE) + ")");

                        $("#detailDebugBy").empty();
                        $("#detailDebugBy").html(item.N_DEBUG + "(" + formatDate(item.DATE_DEBUGING) + ")");

                        $("#detailSendingBy").empty();
                        $("#detailSendingBy").html(item.N_SENDING + "(" + formatDate(item.DATE_SENDING) + ")");

                        $("#detailUserReceive").empty();
                        $("#detailUserReceive").html(item.N_USER_RECEIVE + "(" + formatDate(item.DATE_USERRECEIVE) + ")");

                        $("#detailCtrl").empty();
                        $("#detailCtrl").html(item.N_UPDATE_LOCAT + "(" + formatDate(item.DATE_USERINLINE) + ")");
                    });
                    $("#modalReject").modal();
                    $(':loading').loading('stop');
                }
            });



        }
        function updateBy() {

            $("#ddlUpdateBy").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "CheckStock.aspx/AjaxGetDataUpdateBy",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlUpdateBy").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {

                        $("#ddlUpdateBy").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + " " + value.LAST_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }

        function binData() {
            //Pageload
            var search;
            if ($("#ddlColumn").val() == "N_UPDATE_LOCAT") {
                search = $("#txtSearch").val().toUpperCase();
            }
            else {
                search = $("#txtSearch").val();
            }
            $.ajax({
                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "CheckStock.aspx/AjaxGetDataStock",

                data: '{Column: "' + "STOCK_ID" + '",Keyword: "' + search + '"}',
                sync: false,
                // filtering: true,
                dataType: "json",
                // pageSize: 10,
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    var CountNo = 1;
                    _data = response.d;
                    _data = $.parseJSON(_data);


                    $("#example").css("display", "block");


                    var table = $('#example').DataTable({
                        responsive: true,
                        processing: true,
                        deferRender: true,
                        dom: "<'row'<'col-sm-6'Bl><'col-sm-6'f>>" + "<'row'<'col-sm-12'tr>>" + "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                        "orderable": false,
                        serverSide: false,
                        buttons: [{
                            extend: 'excelHtml5',
                            text: '<i class="fa fa-file-excel-o"></i> Excel',
                            title: 'List_SoftwareControl',
                            action: function (e, dt, button, config) {
                                $('body ').loading({
                                    theme: 'dark',
                                    message: 'Wait a moment while your download generates...',
                                    start: true
                                });
                                setTimeout(function () {
                                    $.ajax({
                                        type: "POST",
                                        url: "CheckStock.aspx/AjaxTest",
                                        data: '{STOCK_ID: "' + $("#ID").val() + '",FIXASSET_OFFICIAL: "' + $("#FixOfficila").val() + '",FIXASSET_TEMP: "' + $("#FixTemp").val() + '",JIG_NAME: "' + $("#JigName").val() + '",JIG_CODE: "' + $("#JigCode").val() + '",REV_INSTOCK: "' + $("#Rev").val() + '",JIGRANK: "' + $("#Rank").val() + '",STATUS_STOCK: "' + $("#Status").val() + '",STATUSLABEL: "' + $("#Label").val() + '",MODEL_INSTOCK: "' + $("#Model").val() + '",CELL_INSTOCK: "' + $("#Cell").val() + '",WCCODE: "' + $("#RegisBy").val() + '"}',
                                        contentType: "application/json; charset=utf-8",
                                        sync: false,
                                        dataType: "json",
                                        beforeSend: function () {

                                        },
                                        success: function (response) {
                                            document.getElementById('<%=LinkButtonExcel.ClientID %>').click();
                                            $(':loading').loading('stop');

                                        },
                                        error: function (XMLHttpRequest, textStatus, errorThrown) {

                                        }

                                    });


                                }, 1000);
                            }

                        }],
                        data: _data,
                        "columnDefs": [{
                            "targets": 'no-sort',
                            "order": []
                        }

                        ],
                        columns: [
                            { "data": "STOCK_ID" },
                            { "data": "FIXASSET_OFFICIAL" },
                            { "data": "FIXASSET_TEMP" },
                            { "data": "JIG_NAME" },
                            { "data": "JIG_CODE" },
                            { "data": "REV_INSTOCK" },
                            { "data": "JIGRANK" },
                            { "data": "STATUS_STOCK" },
                            { "data": "STATUSLABEL" },
                            { "data": "LOCATION" },
                            { "data": "MODEL_INSTOCK" },
                            { "data": "CELL_INSTOCK" },
                            { "data": "MODIFYJIG" },

                            { "data": "WCCODE" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' class='btn btn-primary btn-xs'  onclick='Readmore(" + '"' + row.STOCK_ID + '"' + ");'   >Read More</button>";
                                }
                            },
                            //{ "data": "PHASE", "visible": false },
                            //{ "data": "ORDER_ID", "visible": false },
                            //{ "data": "CLASSIFIER", "visible": false },
                            //{ "data": "PRICE", "visible": false },
                            //{ "data": "ACTUC_PRICE", "visible": false },
                            //{ "data": "SUBLEDGER", "visible": false },
                            //{ "data": "BUDGET", "visible": false },
                            //{ "data": "CURRENCY", "visible": false },
                            //{ "data": "SENDINGCHECK", "visible": false },
                            //{ "data": "REQ", "visible": false },
                            //{ "data": "USE", "visible": false },
                            //{ "data": "PAY", "visible": false },
                            //{ "data": "DELDATE", "visible": false },
                            //{ "data": "PROMISED_DATE", "visible": false },
                            //{ "data": "REMARK", "visible": false },
                            //{ "data": "DATEORDER", "visible": false },
                            //{ "data": "CHECKORDERDATE", "visible": false },
                            //{ "data": "SUP_NAME1", "visible": false },
                            //{ "data": "SUP_NAME2", "visible": false },
                            //{ "data": "SUP_NAME3", "visible": false },
                            //{ "data": "ACTUC_SUPP_NAME", "visible": false },
                        ],
                    });

                    $(':loading').loading('stop');
                    $('#example thead tr:eq(0) th').each(function (i) {
                        var title = $(this).text();
                        $(this).html('<div><input type="text" id="' + title + '" placeholder="' + title + '" style="width:100%" class="form-control input-sm" /></div>');

                        $('input', this).on('keyup change', function () {
                            if (table.column(i).search() !== this.value) {
                                table
                                    .column(i)
                                    .search(this.value)
                                    .draw();
                            }
                        });
                    });
                    //$("#jsGrid").jsGrid({
                    //    width: "100%",
                    //    filtering: true,
                    //    sorting: true,
                    //    paging: true,
                    //    autoload: true,
                    //    controller: {
                    //        loadData: function (filter) {

                    //            return _data;


                    //        }
                    //    },


                    //    pageSize: 50,
                    //    pageButtonCount: 5,

                    //    pagerFormat: "หน้าปัจุบัน: {pageIndex} &nbsp;&nbsp; {first} {prev} {pages} {next} {last} &nbsp;&nbsp; จำนวนหน้าทั้งหมด: {pageCount}",
                    //    pagePrevText: "ก่อนหน้า",
                    //    pageNextText: "ถัดไป",
                    //    pageFirstText: "หน้าแรก",
                    //    pageLastText: "หน้าสุดท้าย",
                    //    pageNavigatorNextText: "&#8230;",
                    //    pageNavigatorPrevText: "&#8230;",

                    //    onRefreshing: function (args) {

                    //        CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
                    //    },

                    //    fields: [
                    //        {
                    //            width: 40, align: "center", title: "No", css: "h6", itemTemplate: function (value) {
                    //                return CountNo++;
                    //            }
                    //        },
                    //        { name: "STOCK_ID", type: "text", title: "ID", width: "15%", css: "h6", },
                    //        { name: "JIG_NAME", type: "text", width: "25%", title: "Jig Name", css: "h6" },
                    //        { name: "JIG_CODE", type: "text", width: "15%", title: "Jig Code", css: "h6" },
                    //        { name: "REV_INSTOCK", type: "text", width: "3%", title: "Rev.", css: "h6" },
                    //        { name: "JIGRANK", type: "text", width: "4%", title: "Rank", css: "h6" },
                    //        { name: "STATUS_STOCK", type: "text", title: "Status", width: "5%", css: "h6" },
                    //        { name: "STATUSLABEL", type: "text", title: "Label", width: "5%", css: "h6" },
                    //        { name: "WC_INSTOCK", type: "text", title: "WC", width: "5%", css: "h6" },
                    //        { name: "DEPT_ABB_NAME", type: "text", title: "Dep.", width: "10%", css: "h6" },
                    //        { name: "N_UPDATE_LOCAT", type: "text", title: "UpdateBy", width: "10%", css: "h6" },
                    //        { name: "DATE_USERINLINE", type: "text", title: "Date", width: "10%", css: "h6" },
                    //        {

                    //            css: "h6", width: "7%", itemTemplate: function (value, item) {
                    //                var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                    //                var $customButton = $(" <button type='button' id='btnAttachRegister' class='btn btn-primary btn-xs' data-toggle='modal' ><i class='fa fa-info'></i>&nbsp;เพิ่มเติม...</button>")
                    //                    .text(item.Name)
                    //                    .click(function (e) {

                    //                        if (item.IMAGE != null) {
                    //                            image = "../../content/FilePicture/" + item.IMAGE + "";
                    //                        }
                    //                        else {
                    //                            image = "../../content/FilePicture/no_image.png";
                    //                        }
                    //                        $("#imgJig").attr("src", image)

                    //                        $("#detailRank").empty();
                    //                        if (item.JIGRANK == "A") {
                    //                            $("#detailRank").css("color", "#8b0707").html(item.JIGRANK);
                    //                        }
                    //                        else if (item.JIGRANK == "B1") {
                    //                            $("#detailRank").css("color", "#5CB85C").html(item.JIGRANK);
                    //                        }
                    //                        else if (item.JIGRANK == "B2") {
                    //                            $("#detailRank").css("color", "#ffd800").html(item.JIGRANK);
                    //                        }
                    //                        else {
                    //                            $("#detailRank").css("color", "#808080").html(item.JIGRANK);
                    //                        }


                    //                        $("#detailRev").empty();
                    //                        $("#detailRev").html(item.REV_INSTOCK);
                    //                        $("#detailID").empty();
                    //                        $("#detailID").html(item.STOCK_ID);

                    //                        $("#detailJigCode").empty();
                    //                        $("#detailJigCode").html(item.JIG_CODE);

                    //                        $("#detailJigName").empty();
                    //                        $("#detailJigName").html(item.JIG_NAME);

                    //                        $("#detailDepControl").empty();
                    //                        $("#detailDepControl").html(item.WC_INSTOCK + "/" + item.DEPT_ABB_NAME);


                    //                        $("#detailLocation").empty();
                    //                        $("#detailLocation").html(item.MODEL_INSTOCK + "/" + item.CELL_INSTOCK);

                    //                        $("#detailOrderBy").empty();
                    //                        $("#detailOrderBy").html(item.USERORDER + " (" + item.DATEORDER + ")");

                    //                        $("#detailReceiveBy").empty();
                    //                        $("#detailReceiveBy").html(item.N_RECEIVE + "(" + item.DATE_RECEIVE + ")");

                    //                        $("#detailDebugBy").empty();
                    //                        $("#detailDebugBy").html(item.N_DEBUG + "(" + item.DATE_DEBUGING + ")");

                    //                        $("#detailSendingBy").empty();
                    //                        $("#detailSendingBy").html(item.N_SENDING + "(" + item.DATE_SENDING + ")");

                    //                        $("#detailUserReceive").empty();
                    //                        $("#detailUserReceive").html(item.N_USER_RECEIVE + "(" + item.DATE_USERRECEIVE + ")");

                    //                        $("#detailCtrl").empty();
                    //                        $("#detailCtrl").html(item.N_UPDATE_LOCAT + "(" + item.DATE_USERINLINE + ")");

                    //                        $("#modalReject").modal();
                    //                        e.stopPropagation();
                    //                    });

                    //                return $result.add($customButton);
                    //            }
                    //        }

                    //    ]
                    //});


                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                }
            });






        }

        $(document).ready(function () {



            document.getElementById('<%=LinkButtonExcel.ClientID %>').style.display = "none";
            binData();
            // updateBy();
            $("#txtSearch").on('keydown', function postinput() {
                var key = event.keyCode;
                if (key == 13) {
                    var table = $('#example').DataTable();
                    table.destroy();
                    binData();
                    $("#txtSearch").val("");
                    $("#txtSearch").focus();

                }
            });

            $('body').on('click', '#btnExport', function () {
                //var result_json = JSON.stringify($("#jsGrid").jsGrid("option", "data"));

                //JSONToCSVConvertor(result_json, "Excel", true);


            });

        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : สืบค้นข้อมูล Stock Jig/Tool <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <div id="modalMsgLoading" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">

            <div class="modal-content" style="text-align: center">
                <br />
                <img alt="" src="../../images/loading/load.gif" width="250" height="250" />
                <br />


            </div>
        </div>

    </div>
    <div id="modalReject" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>

                <div class="modal-body">

                    <div class="row">

                        <div class="well details">



                            <table style="width: 100%">
                                <tr>
                                    <td style="text-align: left">
                                        <h2 style="text-decoration: underline;"><span id="detailID">QC54601A05-01</span> </h2>
                                        <img alt="" id="imgJig" class="card-img-top border border-success" src="../../content/FilePicture/BZ99_QC2_7987_2T_REV01.jpg" width="300" height="200" />
                                    </td>
                                    <td>
                                        <p class="text-left skills"><strong>Revision</strong></p>
                                        <span class="avg" id="detailRev">01</span>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="width: 90%">
                                        <br />
                                        <p>
                                            <strong>JigCode: </strong><span class="text-danger" id="detailJigCode">QC5-4601-A05 </span>
                                            <p><strong>JigName: </strong><span class="text-danger" id="detailJigName">E65 PF SEPARATION SHEET ASSY JIG</span> </p>
                                        <p><strong>Department Control: </strong><span class="text-danger" id="detailDepControl">N560/PDE-J RA </span></p>
                                        <p><strong>Loction: </strong><span class="text-danger" id="detailLocation">E65/C2-1 </span></p>
                                        <p class="text-left skills"><strong>Time Line</strong></p>
                                        <div class="skillLine">
                                            <div class="skill pull-left"><i class="fa fa-user"></i>Order By</div>
                                            <div class="skill1 pull-left "><i></i>&nbsp;&nbsp;&nbsp;<span id="detailOrderBy">Anek Kansanthia (2018-03-21)</span> </div>

                                        </div>
                                        <div class="skillLine">
                                            <div class="skill pull-left"><i class="fa fa-user"></i>Receive By</div>
                                            <div class="skill1 pull-left"><i></i>&nbsp;&nbsp;&nbsp;<span id="detailReceiveBy">Anek Kansanthia (2018-03-21)</span></div>
                                        </div>
                                        <div class="skillLine">
                                            <div class="skill pull-left"><i class="fa fa-user"></i>Debug By</div>
                                            <div class="skill1 pull-left"><i></i>&nbsp;&nbsp;&nbsp;<span id="detailDebugBy">Anek Kansanthia (2018-03-21)</span></div>
                                        </div>
                                        <div class="skillLine">
                                            <div class="skill pull-left"><i class="fa fa-user"></i>Sending By</div>
                                            <div class="skill1 pull-left"><i></i>&nbsp;&nbsp;&nbsp;<span id="detailSendingBy">Anek Kansanthia (2018-03-21)</span></div>
                                        </div>
                                        <div class="skillLine">
                                            <div class="skill pull-left"><i class="fa fa-user"></i>User Receive By</div>
                                            <div class="skill1 pull-left"><i></i>&nbsp;&nbsp;&nbsp;<span id="detailUserReceive">Anek Kansanthia (2018-03-21)</span></div>
                                        </div>
                                        <div class="skillLine">
                                            <div class="skill pull-left"><i class="fa fa-user"></i>Ctrl Location</div>
                                            <div class="skill1 pull-left"><i></i>&nbsp;&nbsp;&nbsp;<span id="detailCtrl">Anek Kansanthia (2018-03-21)</span></div>
                                        </div>

                                    </td>
                                    <td style="vertical-align: top">
                                        <figure>
                                            <div id="qrcode"></div>

                                            <br />
                                            <p class="text-left skills"><strong>Rank</strong></p>
                                            <span class="avg" style="color: #8b0707" id="detailRank">A</span>
                                        </figure>
                                    </td>
                                </tr>
                                <%--     <tr>
                                    <td colspan="2">
                                        <p class="text-left skills"><strong>Problem Database History</strong></p>
                                        <table class="table table-responsive" style="font-size: 12px">
                                            <tr>
                                                <td style="width: 5%">#</td>
                                                <td>Problem</td>
                                                <td style="width: 5%">Detail</td>

                                            </tr>
                                            <tr>
                                                <td>1</td>
                                                <td>Hall PCB 1,2 Over Spec Cal 0 NG</td>
                                                <td>Click</td>

                                            </tr>
                                            <tr>
                                                <td>2</td>
                                                <td>Hall PCB 1,2 Over Spec Cal 0 NG</td>
                                                <td>Click</td>

                                            </tr>
                                        </table>
                                    </td>

                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <p class="text-left skills"><strong>Repair History</strong></p>
                                        <table class="table table-responsive" style="font-size: 12px">
                                            <tr>
                                                <td style="width: 5%">#</td>
                                                <td>Repair</td>
                                                <td style="width: 5%">Detail</td>

                                            </tr>
                                            <tr>
                                                <td>1</td>
                                                <td>8 Fail</td>
                                                <td>Click</td>

                                            </tr>
                                            <tr>
                                                <td>2</td>
                                                <td>Limit switch NG</td>
                                                <td>Click</td>

                                            </tr>
                                        </table>
                                    </td>

                                </tr>
                                <tr>
                                    <td colspan="2">
                                        <p class="text-left skills"><strong>PM Check Sheet History</strong></p>
                                    </td>

                                </tr>--%>
                            </table>
                        </div>

                    </div>

                </div>
            </div>

        </div>
    </div>



    <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">
                <%-- <select id="ddlColumn" class="btn btn-default">
                    <option value="0">กรุณาเลือก</option>
                    <option value="STOCK_ID">Barcode Scan</option>
                    <option value="JIG_CODE">JigCode</option>
                    <option value="JIG_NAME">JigName</option>
                    <option value="MODEL_INSTOCK">Model</option>
                    <option value="JIGRANK">Rank</option>
                    <option value="WCCODE">Register By WC</option>
                    <option value="WC_INSTOCK">Loction WC</option>
                    <option value="DEPT_ABB_NAME">Location Dept</option>
                    <option value="N_UPDATE_LOCAT">Update Location By</option>


                </select>--%>

                <input type="text" class="form-control" id="txtSearch" placeholder="Scan Barcode" style="width: 300px; display: none">

                <asp:LinkButton CssClass="btn btn-success" ID="LinkButtonExcel" OnClick="LinkButtonExcel_Click" runat="server"><i class="fa fa-file-excel-o"></i>&nbsp;&nbsp;Excel Click</asp:LinkButton>





            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>

    <div style="color: #8b0707" id="countCheckStock"></div>
    <div id="jsGrid"></div>
    <div class="table-responsive">
        <table id="example" class="table table-striped table-bordered table-hover table-responsive" style="width: 100%; font-size: 12px; display: none">
            <thead>
                <tr>
                    <th style="width: 12%">ID</th>
                    <th style="width: 12%">FixOfficila</th>
                    <th style="width: 12%">FixTemp</th>
                    <th style="width: 20%">JigName</th>
                    <th style="width: 12%">JigCode</th>
                    <th>Rev</th>
                    <th>Rank</th>
                    <th>Status</th>
                    <th>Label</th>
                    <th>Usign</th>
                    <th>Model</th>
                    <th>Cell</th>

                    <th>Modify</th>
                    <th>RegisBy</th>
                    <th></th>

                    <%-- <th >Phase</th>
                    <th >OrderID</th>
                    <th >Classifier</th>
                    <th >Price</th>
                    <th >ActucePrice</th>
                    <th >Subledger</th>
                    <th >Budget</th>
                    <th >Currency</th>
                    <th >CheckBy</th>
                    <th >Req</th>
                    <th >Use</th>
                    <th >Pay</th>
                    <th >DelviryDate</th>
                    <th >PromidedDate</th>
                    <th >Renark</th>
                    <th >OrderDate</th>
                    <th >CheckDate</th>
                    <th >Sup1</th>
                    <th >Sup2</th>
                    <th >Sup3</th>
                    <th >ActuceSup</th>--%>
                </tr>
                <tr id="tbl_header1">

                    <th class="no-sort">ID</th>
                    <th style="width: 12%">FixOfficila</th>
                    <th style="width: 12%">FixTemp</th>
                    <th class="no-sort">JigName</th>
                    <th class="no-sort">JigCode</th>
                    <th class="no-sort">Rev</th>
                    <th class="no-sort">Rank</th>
                    <th class="no-sort">Status</th>

                    <th class="no-sort">Label</th>
                    <th class="no-sort">Usign</th>
                    <th class="no-sort">Model</th>
                    <th class="no-sort">Cell</th>
                    <th class="no-sort">Modify</th>
                    <th class="no-sort">RegisBy</th>
                    <th></th>

                    <%--<th class="no-sort">Phase</th>
                    <th class="no-sort">OrderID</th>
                    <th class="no-sort">Classifier</th>
                    <th class="no-sort">Price</th>
                    <th class="no-sort">ActucePrice</th>
                    <th class="no-sort">Subledger</th>
                    <th class="no-sort">Budget</th>
                    <th class="no-sort">Currency</th>
                    <th class="no-sort">CheckBy</th>
                    <th class="no-sort">Req</th>
                    <th class="no-sort">Use</th>
                    <th class="no-sort">Pay</th>
                    <th class="no-sort">DelviryDate</th>
                    <th class="no-sort">PromidedDate</th>
                    <th class="no-sort">Renark</th>
                    <th class="no-sort">OrderDate</th>
                    <th class="no-sort">CheckDate</th>
                    <th class="no-sort">Sup1</th>
                    <th class="no-sort">Sup2</th>
                    <th class="no-sort">Sup3</th>
                    <th class="no-sort">ActuceSup</th>--%>
                </tr>

            </thead>


        </table>
    </div>

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="false">
        <HeaderStyle ForeColor="#ffffff" BackColor="#1e1e1e" />
        <Columns>
            <asp:TemplateField>
                <ItemTemplate>
                    <%# Container.DataItemIndex+1 %>
                </ItemTemplate>
                <ItemStyle Width="30px" HorizontalAlign="Center" />
            </asp:TemplateField>
            <asp:BoundField DataField="STOCK_ID" HeaderText="ID" />
            <asp:BoundField DataField="FIXASSET_OFFICIAL" HeaderText="F/A Official" />
            <asp:BoundField DataField="FIXASSET_TEMP" HeaderText="F/A Temp" />
            <asp:BoundField DataField="ORDER_ID" HeaderText="ORDER_ID" />
            <asp:BoundField DataField="JIG_NAME" HeaderText="Jig Name" />
            <asp:BoundField DataField="JIG_CODE" HeaderText="Jig Code" />
            <asp:BoundField DataField="JIGRANK" HeaderText="Rank" />
            <asp:BoundField DataField="REV" HeaderText="Rev. Register" />
            <asp:BoundField DataField="REV_INSTOCK" HeaderText="Rev. Stock" />

            <asp:BoundField DataField="STATUS" HeaderText="Order" />
            <asp:BoundField DataField="USE" HeaderText="USE WC" />

            <asp:BoundField DataField="STATUS_STOCK" HeaderText="Status" />
            <asp:BoundField DataField="STATUSLABEL" HeaderText="Label" />
            <asp:BoundField DataField="UPBARCODE" HeaderText="Jig Type" />

            <asp:BoundField DataField="USERORDER" HeaderText="Order By" />
            <asp:BoundField DataField="N_RECEIVE" HeaderText="Receive By" />
            <asp:BoundField DataField="DATE_RECEIVE" HeaderText="Receive Date" />

            <asp:BoundField DataField="N_DEBUG" HeaderText="Debug By" />
            <asp:BoundField DataField="DATE_DEBUGING" HeaderText="Debug Date" />

            <asp:BoundField DataField="N_SENDING" HeaderText="Sending By" />
            <asp:BoundField DataField="DATE_SENDING" HeaderText="Sending Date" />

            <asp:BoundField DataField="WCCODE" HeaderText="Register BY" />
            <asp:BoundField DataField="DATE_USERRECEIVE" HeaderText="User Receive Date" />
            <asp:BoundField DataField="N_UPDATE_LOCAT" HeaderText="User Update Location By" />
            <asp:BoundField DataField="DATE_USERINLINE" HeaderText="User Update Location Date" />
            <asp:BoundField DataField="MODEL_INSTOCK" HeaderText="Model" />
            <asp:BoundField DataField="CELL_INSTOCK" HeaderText="Cell" ReadOnly="true" />
            <asp:BoundField DataField="DEP_INSTOCK" HeaderText="DeptCode" />
            <asp:BoundField DataField="DEPT_ABB_NAME" HeaderText="DeptName" />
            <asp:BoundField DataField="WC_INSTOCK" HeaderText="WCCode" />
            <asp:BoundField DataField="MENU" HeaderText="Menu" />
            <asp:BoundField DataField="MODIFYJIG" HeaderText="Modify" />
            <asp:BoundField DataField="COMPUTER_NAME" HeaderText="Using By" />
            <asp:BoundField DataField="DOCUMENT" HeaderText="Using Date" />
            <asp:BoundField DataField="LOCATION" HeaderText="Using Status" />
            <asp:BoundField DataField="ACTUC_PRICE" HeaderText="Actual Price" />
            <asp:BoundField DataField="CURRENCY_ACTUAL" HeaderText="Currency" />


        </Columns>
    </asp:GridView>
</asp:Content>
