<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ReceiveTranfer.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Tranfer.ReceiveTranfer" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <meta charset="utf-8">
    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />

    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/jsgrid.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/theme.css" rel="stylesheet" />
    <script src="../../Scripts/jquery-3.3.1.min.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/external/qunit/qunit-1.10.0.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.min.js"></script>
    <script src="../../Scripts/toastr.min.js"></script>
    <script src="../../Scripts/toastr.js"></script>
    <script src="../../Scripts/numeral.min.js"></script>
    <script src="../../Scripts/sweetalert.js"></script>
    <link href="../../css/sweetalert.css" rel="stylesheet" />
    <script type="text/javascript" charset="utf-8">


        var CountNo = 0;



        function bindData() {

            $.ajax({
                type: "POST",
                url: "ReceiveTranfer.aspx/AjaxGetWaitReceive",
                data: '{Column: "' + "STOCK_ID" + '",Keyword: "' + $("#txtSearch").val() + '",WC: "' + sessionStorage.WC + '",Dept: "' + sessionStorage.Depcode + '"}',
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
                    $("#rowsnum").empty();
                    $("#rowsnum").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");
                    $("#lbCountListTranfer").empty();
                    $("#lbCountListTranfer").append(_data.length);
                    $(function () {

                        $("#jsGrid").jsGrid({
                            width: "100%",
                            inserting: false,
                            sorting: true,
                            paging: true,
                            data: _data,

                            pageSize: 15,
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
                                    width: 40, align: "center", title: "No", width: "3%", css: "h6", itemTemplate: function (value) {
                                        return CountNo++;
                                    }
                                },
                                { name: "STOCK_ID", type: "text", validate: "required", title: "ID", width: "15%", css: "h6" },
                                { name: "JIG_NAME", type: "text", validate: "required", width: "25%", title: "Jig Name", css: "h6" },
                                { name: "JIG_CODE", type: "text", width: "15%", title: "Jig Code", css: "h6" },
                                { name: "REV_INSTOCK", type: "text", width: "5%", title: "Rev.", css: "h6" },
                                { name: "JIGRANK", type: "text", width: "5%", title: "Rank", css: "h6" },
                                { name: "STATUS_STOCK", type: "text", title: "Status", width: "10%", css: "h6" },
                                { name: "STATUSLABEL", type: "text", title: "Label", width: "10%", css: "h6" },
                                { name: "WC_INSTOCK", type: "text", title: "WC", width: "5%", css: "h6" },
                                { name: "DEPT_ABB_NAME", type: "text", title: "Dep.", width: "10%", css: "h6" },



                            ]
                        });
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }

        $(document).ready(function () {

            bindData();
            $('body').on('click', '#btnListTranfer', function () {

                $("#modalDetailStatus").modal();
            });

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
                        $.ajax({
                            type: "POST",
                            url: "ReceiveTranfer.aspx/AjaxGetWaitReceive",
                            data: '{Column: "' + "STOCK_ID" + '",Keyword: "' + $("#txtSearch").val() + '",WC: "' + sessionStorage.WC + '",Dept: "' + sessionStorage.Depcode + '"}',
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
                                $("#countrows").empty();
                                $("#countrows").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");



                                if (_data.length > 0) {

                                    if (_data[0]["STATUS_STOCK"] == "Tranfer") {
                                        result += "<tr style='font-weight:100'>";
                                        result += "<td>" + parseInt(table.rows.length + 1) + "</td>";
                                        result += "<td>" + _data[0]["STOCK_ID"] + "</td>";
                                        result += "<td>" + _data[0]["JIG_NAME"] + "</td>";
                                        result += "<td>" + _data[0]["JIG_CODE"] + "</td>";
                                        result += "<td>" + _data[0]["REV_INSTOCK"] + "</td>";
                                        result += "<td>" + _data[0]["STATUS_STOCK"] + "</td>";
                                        result += "<td>" + _data[0]["WC_CODE"] + "</td>";
                                        result += "<td>" + _data[0]["DEPT_CODE"] + "</td>";
                                        result += "<td>" + _data[0]["WC_INSTOCK"] + "</td>";
                                        result += "<td>" + _data[0]["DEP_INSTOCK"] + "</td>";
                                        result += "<td>" + _data[0]["TRANFER_DATE"] + "</td>";



                                        result += "</tr>";
                                        $("#tbbeforeRegister").append(result);
                                    }
                                    else {
                                        toastr.error(" Status Jig = " + _data[0]["STATUS_STOCK"] + "!!! จึงไม่สามารถ Tranfer ได้", "ข้อความแจ้งเตือนจากระบบ", {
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
                                else {
                                    toastr.error("ไม่พบข้อมูล กรุณาตรวจสอบสถานของ Jig/Tool!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                    $("#txtSearch").val("");
                }

                return true;
            });

            $('body').on('click', '#btnReceiveJig', function () {



                var listData = [];
                var table = document.getElementById('tbbeforeRegister');
                if (table.rows.length > 0) {
                    for (var r = 0, n = table.rows.length; r < n; r++) {

                        var tempData = {};

                        $.extend(tempData, {
                            STOCK_ID: (table.rows[r].cells[1].innerHTML),
                            RECEIVE_TRANFER_BY: (sessionStorage.Empno),
                            REMARK: "",
                            WC_CODE: (table.rows[r].cells[6].innerHTML),
                            DEPT_CODE: (table.rows[r].cells[7].innerHTML),
                            TRANFER_DATE: (table.rows[r].cells[10].innerHTML)
                            // MODEL_INSTOCK: $("#ddlModel").val(),
                            //  CELL_INSTOCK: $("#ddlCell").val()
                        });
                        listData.push(tempData)
                    }

                    $.ajax({
                        type: "POST",
                        url: "ReceiveTranfer.aspx/setReceiveTranferJig",
                        data: "{Tranfer: " + JSON.stringify(listData) + "}",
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


                            if (_data == "true") {
                                //toastr.success("Receive Jig/Tool เรียบร้อยแล้วครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
                                //    "closeButton": false,
                                //    "debug": false,
                                //    "newestOnTop": false,
                                //    "progressBar": true,
                                //    "positionClass": "toast-bottom-left",
                                //    "preventDuplicates": false,
                                //    "onclick": null,
                                //    "showDuration": "300",
                                //    "hideDuration": "1000",
                                //    "timeOut": "5000",
                                //    "extendedTimeOut": "1000",
                                //    "showEasing": "swing",
                                //    "hideEasing": "linear",
                                //    "showMethod": "fadeIn",
                                //    "hideMethod": "fadeOut"

                                //});
                                //$("#tbbeforeRegister").empty();

                                swal.fire({
                                    title: "System notification message",
                                    text: "Transfer received successfully",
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
                                        window.location = "../../View/Tranfer/ReceiveTranfer.aspx";
                                    }
                                });

                            }
                            else {
                                toastr.error(_data + " หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <div   style="width:100%; font-weight:bold;font-size:20px;vertical-align:middle;vertical-align:central"><i class="glyphicon glyphicon-send"></i> System : ตอบรับการ Tranfer Jig/Tool <i class="glyphicon glyphicon-send"></i></div>
    <div   style="width:100%; height:5px;background-color:#337ab7"></div>
    <div id="modalMsgLoading" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-content" style="text-align: center">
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

                <div class="input-group custom-search-form">
                    <input type="text" class="form-control" id="txtSearch" placeholder="enter key......" style="width: 300px">
                    <span class="input-group-btn">

                        <button class="btn btn-default" type="button" id="btnExport">
                            <i class="fa fa-file"></i>&nbsp;&nbsp;Excel
                        </button>
                    </span>

                </div>
                <button class="btn btn-default" type="button" id="btnListTranfer">
                    <i class="fa fa-exchange"></i>&nbsp;&nbsp;ตรวจสอลข้อมูลการ Tranfer
                    &nbsp;<span class="badge" style="background-color: #930606; color: #ffffff"><span id="lbCountListTranfer">0</span></span>
                </button>
            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>

    <button class="btn btn-primary" type="button" id="btnReceiveJig">
        <i class="fa fa-check-circle"></i>&nbsp;&nbsp;รับ Jig/Tool ทั้งหมด 
    </button>
    <span style="color: #8b0707" id="countrows"></span>
    <table class="table table-bordered table-hover" style="font-size: 12px">
        <thead style="background-color: #f9f9f9; font-size: 12px">
            <tr>
                <th style="width: 3%"></th>
                <th>ID</th>
                <th>JigName</th>
                <th>JigCode</th>
                <th>Rev</th>
                <th>Status</th>
                <th>WC</th>
                <th>Dept</th>
                 <th>WC OLD</th>
                <th>Dept OLD</th>
                <th>Date</th>
              
            </tr>
        </thead>
        <tbody id="tbbeforeRegister">
        </tbody>
    </table>
    <div id="modalDetailStatus" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" style="width: 80%">
            <div class="modal-content">
                <div class="modal-header">

                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>
                <div class="modal-body">
                    <div style="color: #8b0707" id="rowsnum"></div>
                    <div id="jsGrid"></div>
                </div>
            </div>
        </div>
    </div>


</asp:Content>
