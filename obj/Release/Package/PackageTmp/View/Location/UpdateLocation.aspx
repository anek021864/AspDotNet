<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="UpdateLocation.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Location.UpdateLocation" %>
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
        function CheckInput() { 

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
            if ($("#ddlModel").val() == "0") {
                $("#ddlModel").focus();
                toastr.error("กรุณาเลือก Model!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlCell").val() == "0") {
                $("#ddlCell").focus();
                toastr.error("กรุณาเลือก Cell !!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        function setModel() {
            var _data;
            $("#ddlModel").empty();
            $.ajax({
                type: "POST",
                url: "MoveLocation.aspx/AjaxGetModel",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlModel").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlModel").append("<option value=" + '"' + value.MODEL + '"' + ">" + value.MODEL + "</option>");
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

        }
        function setCell(Model) {
            var dep = sessionStorage.WC;
            var _data;
            $("#ddlCell").empty();
            $.ajax({
                type: "POST",
                url: "MoveLocation.aspx/AjaxGetCell",
                data: '{Model: "' + Model + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlCell").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlCell").append('<option value=' + value.CELL + '>' + value.CELL + '</option>');
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setWC() {
            $("#ddlDep").empty();
            $("#ddlWC").empty();
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "MoveLocation.aspx/AjaxGetWC",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlWC").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $("#ddlDep").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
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
                url: "MoveLocation.aspx/AjaxGetDepartment",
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
            $('#txtSearch').focus();
           // setWC();
            setModel();
            setCell();
           // setDep($("#ddlWC").val());

            $('body').on('click', '#btnUpdateLocation', function () {

                if (CheckInput()) {

                    var listData = [];
                    var table = document.getElementById('tbbeforeRegister');
                    if (table.rows.length > 0) {
                        for (var r = 0, n = table.rows.length; r < n; r++) {

                            var tempData = {};

                            $.extend(tempData, {
                                STOCK_ID: (table.rows[r].cells[1].innerHTML),
                                USERINLINE: (sessionStorage.Empno),
                               // WC_INSTOCK: $("#ddlWC").val(),
                               // DEP_INSTOCK: $("#ddlDep").val(),
                                MODEL_INSTOCK: $("#ddlModel").val(),
                                CELL_INSTOCK: $("#ddlCell").val()
                            });
                            listData.push(tempData)
                        }

                        $.ajax({
                            type: "POST",
                            url: "MoveLocation.aspx/setUpdateLocation",
                            data: "{Location: " + JSON.stringify(listData) + "}",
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
                                _data = $.parseJSON(_data);

                                if (_data == true) {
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
                                        text: "Update location successfully",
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
                                            window.location = "../../View/Location/UpdateLocation.aspx";
                                        }
                                    });
                                }
                                else {
                                    toastr.error("ไม่สามารถลงทะเบียนได้ กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                            url: "MoveLocation.aspx/AjaxGetDataStock",
                            data: '{Column: "' + "STOCK_ID" + '",Keyword: "' + $("#txtSearch").val() + '"}',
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

                                    if (_data[0]["STATUS_STOCK"] == "UserReceive" || _data[0]["STATUS_STOCK"] == "InLine") {
                                        result += "<tr style='font-weight:100'>";
                                        result += "<td>" + parseInt(table.rows.length + 1) + "</td>";
                                        result += "<td>" + _data[0]["STOCK_ID"] + "</td>";
                                        result += "<td>" + _data[0]["JIG_NAME"] + "</td>";
                                        result += "<td>" + _data[0]["JIG_CODE"] + "</td>";
                                        result += "<td>" + _data[0]["REV_INSTOCK"] + "</td>";
                                        result += "<td>" + _data[0]["STATUS_STOCK"] + "</td>";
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
                                        toastr.error(" Status Jig = " + _data[0]["STATUS_STOCK"] + "!!! จึงไม่สามารถ Update Location ได้", "ข้อความแจ้งเตือนจากระบบ", {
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

            $('body').on('change', '#ddlWC', function () {
                $("#ddlDep").empty();
                setDep($("#ddlWC").val());
            });

            $('body').on('change', '#ddlModel', function () {
                $("#ddlCell").empty();
                setCell($("#ddlModel").val());
            });
        });

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <br />
      <h2><b class="fa fa-qrcode"></b> <b> ระบบรับ Update Location Jig/Tool (Production Engineering Jig) </b></h2>
      <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group"> 
                    <input type="text" class="form-control" id="txtSearch" placeholder="Scan Barcode......" style="width: 600px;"> 
            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>
     <div class="row">
         <div style="border-width:1px;border-style:dotted;padding-left:15px"> 
        <h2><b>จำนวน  : <span class="badge" style="background-color: #ae1414; color: #ffffff" id="countScan">0</span>  รายการ </b></h2>

                <div class="form-inline" style="text-align: left; width: 100%">
                    <div class="form-group" style="width: 100%">
                        <div class="w3-panel w3-blue-gray w3-card-4 w3-round-medium" style="padding: 4px; margin: 4px; text-align: left;">


                            <asp:Label runat="server" ID="lbChangeLoc" Text="ต้องการเคลื่อนย้ายไปที่" Font-Bold="true"></asp:Label><span class="glyphicon glyphicon-triangle-right"></span>
                            

                            Model:
                            <select id="ddlModel" class="btn btn-default" style="width:200px">
                            </select>
                            &nbsp;Cell:
                            <select id="ddlCell" class="btn btn-default" style="width:200px">
                            </select>

                                  <button type="button" id="btnUpdateLocation" class="btn btn-primary" data-toggle="modal"><i class="fa fa-map-marker"></i>&nbsp;Update Location</button>

                                
                        </div>
                    </div>
                </div> 
    
             </div>
       </div>
          <br />
        <table class="table table-bordered table-hover" style="font-size:12px">
            <thead style="background-color:#f9f9f9;font-size:12px"> 
                <tr>
                    <th style="width: 3%"></th>
                    <th>ID</th>
                    <th>JigName</th>
                    <th>JigCode</th>
                    <th>Rev</th>
                    <th>Status</th>
                     <th>WC</th>
                     <th>Dept</th>
                     <th>Model</th>
                     <th>Cell</th> 
                </tr>
            </thead>
            <tbody id="tbbeforeRegister">
            </tbody>
        </table>
</asp:Content>