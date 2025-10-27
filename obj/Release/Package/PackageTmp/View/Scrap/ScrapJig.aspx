<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ScrapJig.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Scrap.ScrapJig" %>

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
                            url: "ScrapJig.aspx/AjaxGetDataScrap",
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
                                _data = $.parseJSON(_data);
                                if (_data.length > 0) {
                                    result += "<tr style='font-weight:100'>";
                                    result += "<td>" + parseInt(table.rows.length + 1) + "</td>";
                                    result += "<td>" + _data[0]["STOCK_ID"] + "</td>";
                                    result += "<td>" + _data[0]["JIG_NAME"] + "</td>";
                                    result += "<td>" + _data[0]["JIG_CODE"] + "</td>";
                                    result += "<td>" + _data[0]["REV_INSTOCK"] + "</td>";
                                    result += "<td>" + _data[0]["WC_INSTOCK"] + "</td>";
                                    result += "<td>" + _data[0]["DEPT_ABB_NAME"] + "</td>";
                                    result += "<td>" + _data[0]["MODEL_INSTOCK"] + "</td>";
                                    result += "<td>" + _data[0]["CELL_INSTOCK"] + "</td>";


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
            $('body').on('click', '#btnScrap', function () {
                if ($("#txtReason").val() != " ") {
                    var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
                    if (r == true) {
                        var listData = [];
                        var table = document.getElementById('tbbeforeRegister');
                        if (table.rows.length > 0) {
                            for (var r = 0, n = table.rows.length; r < n; r++) {

                                var tempData = {};

                                $.extend(tempData, {
                                    STOCK_ID: (table.rows[r].cells[1].innerHTML),
                                    STATUS_STOCK: ("WaitScrap"),
                                    MEMBER_SCRAP: (sessionStorage.Empno),
                                    DATESCRAP: (""),
                                    REMARK: $("#txtReason").val(),
                                });
                                listData.push(tempData)
                            }

                            $.ajax({
                                type: "POST",
                                url: "ScrapJig.aspx/ScrapStep1",
                                data: "{Scrap: " + JSON.stringify(listData) + "}",
                                contentType: "application/json; charset=utf-8",
                                dataType: "json",
                                beforeSend: function () {
                                    $("#modalMsgLoading").modal({
                                        backdrop: 'static',
                                        keyboard: false
                                    });
                                },
                                success: function (response) {

                                    $("#modalMsgLoading").modal('toggle');
                                    var _data = response.d;
                                    _data = $.parseJSON(_data);
                                    if (_data == true) {
                                        swal.fire({
                                            title: "System notification message",
                                            text: "Scrap Jig/Tool successfully",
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
                                                window.location = "../../View/Scrap/ScrapJig.aspx";
                                            }
                                        });
                                      
                                    }
                                    else {
                                        toastr.error("Error กรุณาลองใหม่อีกครั้ง!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                        else {
                            toastr.error("ไม่มีข้อมูล!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                }
                else {
                    alert("Please input reason !!!!!");
                    $("#txtReason").focus();
                }

            });
            $('body').on('click', '#btnCancel', function () {
                window.location = "../../View/Scrap/ScrapJig.aspx";
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : ทิ้ง Jig/Tool <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">
                <input type="text" class="form-control" id="txtSearch" placeholder="Scan Barcode......" style="width: 600px;">
            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>
    <div class="row">
        <div style="border-width: 1px; border-style: dotted; padding-left: 15px">
            <h3><i>จำนวน  : <span class="badge" style="background-color: #ae1414; color: #ffffff" id="countScan">0</span>  รายการ </i></h3>
            <button type="button" id="btnScrap" class="btn btn-danger " data-toggle="modal"><i class="fa fa-trash"></i>&nbsp;ทิ้ง (Scrap)</button>
            <button type="button" id="btnCancel" class="btn btn-default" data-toggle="modal"><i class="fa fa-times-circle"></i>&nbsp;ยกเลิก(Cancel)</button>
            <!-- /.col-lg-12 -->
            <br />
            Reason :
            <textarea id="txtReason" class="form-control" rows="4" style ="width:40%" > </textarea>

            <br />
        </div>

        <br />
        <table class="table table-bordered table-hover" style="font-size: 14px">
            <thead style="background-color: #f9f9f9">
                <tr>
                    <th style="width: 3%"></th>
                    <th>ID</th>
                    <th>JigName</th>
                    <th>JigCode</th>
                    <th>Rev</th>
                    <th>WC</th>
                    <th>Dep</th>
                    <th>Model</th>
                    <th>Cell</th>  
                </tr>
            </thead>
            <tbody id="tbbeforeRegister">
            </tbody>
        </table>
    </div>
</asp:Content>
