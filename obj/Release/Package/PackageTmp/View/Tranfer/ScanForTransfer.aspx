<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ScanForTransfer.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Tranfer.ScanForTransfer" %>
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
        function setWC() {
            $("#ddlDep").empty();
            $("#ddlWC").empty();
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "ScanForTransfer.aspx/AjaxGetWC",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlWC").append('<option value=' + "0" + '>' + "--- กรุณาเลือก ---" + '</option>');
                    $("#ddlDep").append('<option value=' + "0" + '>' + "--- กรุณาเลือก ---" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlWC").append('<option value=' + value.WC_CODE + '>' + value.WC_CODE + '</option>');

                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setDep(WC) {

            $.ajax({
                type: "POST",
                url: "ScanForTransfer.aspx/AjaxGetDepartment",
                data: '{Department: "' + WC + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $.each(_data, function (_data, value) {
                        $("#ddlDep").append('<option value=' + value.DEPT_CODE + '>' + value.DEPT_ABB_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        $(document).ready(function () {
            setWC();
            $("#txtSearch").focus();
            $("#txtSearch333").on('keydown', function postinput() {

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
                            url: "ScanForTransfer.aspx/AjaxGetDataStcok",
                            data: '{StockID: "' + $("#txtSearch").val() + '"}',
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
                                if (ret == "OnProcess") {
                                    alert("On Process Transfer.")
                                    return false;
                                }
                                _data = $.parseJSON(_data);
                                if (_data.length > 0) {
                                    result += "<tr style='font-weight:100'>";
                                    result += "<td>" + parseInt(table.rows.length + 1) + "</td>";
                                    result += "<td>" + _data[0]["STOCK_ID"] + "</td>";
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
                                    toastr.error("ไม่พบข้อมูล หรือ ไม่ใช้ทรัพย์สินของแผนกท่าน กรุณาตรวจสอบสถานของ Jig/Tool!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

                        var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                        const data = {
                            StockId: $("#txtSearch").val(),
                            DepInstock: sessionStorage.DivCls
                        };

                        var token_new = null;

                        $.ajax({
                            type: "POST", // ส่ง request แบบ POST
                            url: URLAPI + "Transfer/GetDataStockJigID", // URL ของ API endpoint ที่ต้องการเรียกใช้
                            data: JSON.stringify(data), // ส่งข้อมูลแบบ JSON
                            contentType: "application/json; charset=utf-8", // ระบุ content type
                            async: false,
                            success: function (res) { // ถ้า request สำเร็จ ให้ทำงานในฟังก์ชันนี้

                                if (res == "OnProcess") {
                                    toastr.error("อยู่ระหว่าง Process Transfer !!!", "ข้อความแจ้งเตือนจากระบบ", {
                                        "closeButton": false,
                                        "debug": false,
                                        "newestOnTop": false,
                                        "progressBar": true,
                                        "positionClass": "toast-top-left",
                                        "preventDuplicates": false,
                                        "onclick": null,
                                        "showDuration": "300",
                                        "hideDuration": "1000",
                                        "timeOut": "8000",
                                        "extendedTimeOut": "8000",
                                        "showEasing": "swing",
                                        "hideEasing": "linear",
                                        "showMethod": "fadeIn",
                                        "hideMethod": "fadeOut"

                                    });
                                }
                                else {
                                    if (res.length > 0) {


                                        result += "<tr style='font-weight:100'>";
                                        result += "<td>" + parseInt(table.rows.length + 1) + "</td>";
                                        result += "<td>" + res[0].s.stockId + "</td>";
                                        result += "<td>" + res[0].s.jigName + "</td>";
                                        result += "<td>" + res[0].s.jigCode + "</td>";
                                        result += "<td>" + res[0].s.revInstock + "</td>";
                                        result += "<td>" + res[0].s.jigrank + "</td>";
                                        result += "<td>" + res[0].f.divAbbName + "</td>";
                                        result += "</tr>";
                                        $("#tbbeforeRegister").append(result);
                                        $("#modalRes").modal('toggle');
                                        $("#countScan").empty();
                                        $("#countScan").append(table.rows.length);

                                    }
                                    else {
                                        toastr.error("ไม่พบข้อมูล หรือ ไม่ใช้ทรัพย์สินของแผนกท่าน กรุณาตรวจสอบสถานของ Jig/Tool!!!", "ข้อความแจ้งเตือนจากระบบ", {
                                            "closeButton": false,
                                            "debug": false,
                                            "newestOnTop": false,
                                            "progressBar": true,
                                            "positionClass": "toast-top-left",
                                            "preventDuplicates": false,
                                            "onclick": null,
                                            "showDuration": "300",
                                            "hideDuration": "1000",
                                            "timeOut": "8000",
                                            "extendedTimeOut": "8000",
                                            "showEasing": "swing",
                                            "hideEasing": "linear",
                                            "showMethod": "fadeIn",
                                            "hideMethod": "fadeOut"

                                        });
                                    }
                                }
                            },
                            error: function (error, t, u) { // ถ้าเกิด error ในการส่ง request ให้ทำงานในฟังก์ชันนี้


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
                if ($("#ddlWC").val() == "0") {
                    $("#ddlWC").focus();
                    toastr.error("กรุณาป้อน Work Center!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                if ($("#ddlDep").val() == "0") {
                    $("#ddlDep").focus();
                    toastr.error("กรุณาป้อน Depratment!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

                if ($("#txtReason").val() == "") {
                    $("#txtReason").focus();
                    alert("Please input reason.");
                    return false;
                }
                if (confirm("Are you sure ?")) {
                    var listData = [];
                    var table = document.getElementById('tbbeforeRegister');
                    if (table.rows.length > 0) {
                        for (var r = 0, n = table.rows.length; r < n; r++) {

                            var tempData = {};
                            $.extend(tempData, {
                                STOCK_ID: (table.rows[r].cells[1].innerHTML),
                                REASON: ($("#txtReason").val()),
                                STATUS_TRANSFER: ("1"),
                                TO_DEPT: $("#ddlDep").val(),
                                TO_WC: $("#ddlWC").val()

                            });
                            listData.push(tempData)
                        }

                        $.ajax({
                            type: "POST",
                            url: "ScanForTransfer.aspx/AjaxSetRequestTransfer",
                            data: "{Tranfer: " + JSON.stringify(listData) + "}",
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
                window.location = "../../View/Tranfer/ScanForTransfer.aspx";
            });
            $('body').on('change', '#ddlWC', function () {
                $("#ddlDep").empty();
                setDep($("#ddlWC").val());
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2><b class="fa fa-qrcode"></b><b>ระบบ Transfer Jig/Tool</b></h2>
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
    <div class ="row">
        <div class="col-md-2">
            <div class="form-group">
                <label>Transfer to Work Center</label>
               <select id="ddlWC" class="btn-default form-control"></select>
            </div>
        </div>
          <div class="col-md-4">
            <div class="form-group">
                <label>Transfer to Department</label>
               <select id="ddlDep" class="btn-default form-control"></select>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-md-4">
            <textarea id="txtReason" class="form-control" placeholder="Please input reason for transfer. [more than 400 character]"></textarea>
        </div>
        <div class="col-md-4">
            <button id="btnConfirm" type="button" class="btn btn-primary"><i class="fa fa-check-square"></i> Confirm Transfer</button>
            <button id="btnCancel" class="btn btn-default"><i class="fa fa-times-circle"></i>Cancel</button>
        </div>

    </div>
    <div class="row">


        <br />
        <table class="table table-bordered table-hover" style="font-size: 14px">
            <thead style="background-color: #f9f9f9">
                <tr>
                    <th style="width: 3%"></th>
                    <th>ID</th>
                    <th>JigName</th>
                    <th>JigCode</th>
                    <th>Rev</th>
                    <th>Rank</th>
                    <th>Division</th>

                </tr>
            </thead>
            <tbody id="tbbeforeRegister">
            </tbody>
        </table>
    </div>
</asp:Content>

