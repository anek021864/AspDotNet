<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="CompleteStopUse.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.StopUse.CompleteStopUse" %>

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
        $(document).ready(function () {
            $("#txtSearch").focus();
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
                            url: "CompleteStopUse.aspx/AjaxGetCompletedStopUse",
                            data: '{stockID: "' + $("#txtSearch").val() + '"}',
                            contentType: "application/json; charset=utf-8",
                            sync: false,
                            dataType: "json",
                            pageSize: 10,
                            beforeSend: function () {
                                $("#modalMsgLoading").modal({
                                    backdrop: 'static',
                                    keyboard: false
                                });
                                //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                            },
                            success: function (response) {
                                var CountNo = 1;
                                _data = response.d;
                                var ret = _data;


                                if (ret == "On process Stop Use") {
                                    alert(ret)
                                    return false;
                                }
                                _data = $.parseJSON(_data);
                                if (_data.length > 0) {
                                    result += "<tr style='font-weight:100'>";
                                    result += "<td>" + parseInt(table.rows.length + 1) + "</td>";
                                    result += "<td>" + _data[0]["STOCK_ID"] + "</td>";
                                    result += "<td>" + _data[0]["TIMES"] + "</td>";
                                    result += "<td>" + _data[0]["JIG_NAME"] + "</td>";
                                    result += "<td>" + _data[0]["JIG_CODE"] + "</td>";
                                    result += "<td>" + _data[0]["REV_INSTOCK"] + "</td>";
                                    result += "<td>" + _data[0]["JIGRANK"] + "</td>";
                                    result += "<td>" + _data[0]["DEPT_ABB_NAME"] + "</td>";


                                    result += "</tr>";
                                    $("#tbbeforeRegister").append(result);
                                    $("#modalRes").modal('toggle');
                                    $("#countScan").empty();
                                    $("#countScan").append(table.rows.length);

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
                                $("#modalMsgLoading").modal('toggle');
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
                    return false;
                }


            });
            $('body').on('click', '#btnConfirm', function () {

                if (confirm("Are you sure ?")) {
                    var listData = [];
                    var table = document.getElementById('tbbeforeRegister');
                    if (table.rows.length > 0) {
                        for (var r = 0, n = table.rows.length; r < n; r++) {

                            var tempData = {};
                            $.extend(tempData, {
                                STOCK_ID: (table.rows[r].cells[1].innerHTML),
                                TIMES: (table.rows[r].cells[2].innerHTML),
                                STATUS_STOPUSE: ("5"),
                            });
                            listData.push(tempData)
                        }

                        $.ajax({
                            type: "POST",
                            url: "CompleteStopUse.aspx/AjaxSetCompletedStopUse",
                            data: "{StopUse: " + JSON.stringify(listData) + "}",
                            contentType: "application/json; charset=utf-8",
                            dataType: "json",
                            beforeSend: function () {
                                $("#modalMsgLoading").modal({
                                    backdrop: 'static',
                                    keyboard: false
                                });

                            },
                            success: function (response) {
                                var _data = response.d;
                                $("#modalMsgLoading").modal('toggle');
                                if (_data == "true") {
                                    alert("Completed process !!!");

                                    $("#tbbeforeRegister").empty();
                                }
                                else {
                                    alert("error : " + _data);
                                }

                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                                alert(errorThrown);
                            }
                        });

                    }
                    else {
                        toastr.error("Not found data  !!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            });
            $('body').on('click', '#btnCancel', function () {
                window.location = "../../View/Scrap/ScrapJig.aspx";
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2><b class="fa fa-qrcode"></b><b>ระบบยืนยันการ Stop Use</b></h2>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />
    <div class="row">
        <%--<div class="navbar-form navbar-left" role="search">
            <div class="form-group">
                <input type="text" class="form-control" id="txtSearch" placeholder="Scan Barcode......" style="width: 600px;">
            </div>--%>

        <div class="col-md-3" style="text-align: left; font-weight: bold; font-size: 29px">SCAN BARCODE : <span class="badge" style="background-color: #ae1414; color: #ffffff; font-size: 20px" id="countScan">0</span> </div>
        <div class="col-md-6">
            <input id="txtSearch" type="text" class="form-control" />
        </div>

        <%--</div>--%>
        <!-- /.col-lg-12 -->
    </div>
    <br />
    <div class="row">
        <div class="col-md-12">
            <label class="alert alert-danger" style="font-size: 20px; font-weight: bold">กรุณาตรวจสอบ Label Stop Use ว่าติดเรียบร้อยหรือยัง ก่อน Comfirm</label>
        </div>
    </div>
    <div class="row">
        <%-- <div class="col-md-4">
            <textarea id="txtReason" class="form-control" placeholder="Please input reason for stop use. [more than 400 character]"></textarea>
        </div>--%>
        <div class="col-md-8">
            <div class="form-group">
                <label>Scan barcode แล้วกดปุ่ม Confirm Stop Use </label>
                <br />
                <button id="btnConfirm" style="width: 200px" type="button" class="btn btn-primary form-control"><i class="fa fa-check-square"></i>Confirm Stop Use</button>
                <button id="btnCancel" style="width: 150px" class="btn btn-default form-control"><i class="fa fa-times-circle"></i>Cancel</button>
            </div>

        </div>

    </div>
    <div class="row">


        <br />
        <table class="table table-bordered table-hover" style="font-size: 14px">
            <thead style="background-color: #f9f9f9">
                <tr>
                    <th style="width: 3%"></th>
                    <th>Label ID</th>
                    <th>Times</th>
                    <th>JigName</th>
                    <th>JigCode</th>
                    <th>Rev</th>
                    <th>Rank</th>
                    <th>Dep</th>

                </tr>
            </thead>
            <tbody id="tbbeforeRegister">
            </tbody>
        </table>
    </div>
</asp:Content>
