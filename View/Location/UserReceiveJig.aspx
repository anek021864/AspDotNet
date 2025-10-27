<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="UserReceiveJig.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Location.UserReceiveJig" %>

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
            setWC();
            $("#ddlWC").val(sessionStorage.WC);
            setDep($("#ddlWC").val());



            // $("#SpanName").empty();
            //$("#SpanName").append(sessionStorage.Welcome+" /");

            $("#txtSearch").focus();
            $('body').on('change', '#ddlWC', function () {
                $("#ddlDep").empty();
                setDep($("#ddlWC").val());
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
                            url: "UserReceiveJig.aspx/AjaxGetDataStock",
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
                                    result += "<tr>";
                                    result += "<td>" + parseInt(table.rows.length + 1) + "</td>";
                                    result += "<td>" + _data[0]["STOCK_ID"] + "</td>";
                                    result += "<td>" + _data[0]["JIG_NAME"] + "</td>";
                                    result += "<td>" + _data[0]["JIG_CODE"] + "</td>";
                                    result += "<td>" + _data[0]["STATUS_STOCK"] + "</td>";
                                    result += "<td>" + _data[0]["REV"] + "</td>";
                                    result += "<td>" + _data[0]["REV_INSTOCK"] + "</td>";
                                    result += "<td>" + _data[0]["MODIFYJIG"] + "</td>";
                                    result += "<td>" + _data[0]["JIGRANK"] + "</td>";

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
            $('body').on('click', '#btnShowData', function () {
                $.ajax({
                    type: "POST",
                    url: "UserReceiveJig.aspx/AjaxGetDataStock",
                    data: '{Column: "' + "0" + '",Keyword: "' + $("#txtSearch").val() + '"}',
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
                            var table = $('#example').DataTable({
                                dom: 'Blfrtip',
                                buttons: [
                                    {
                                        extend: 'excelHtml5',
                                        title: 'DataQueuePrintBarcode'
                                    },

                                ],
                                deferRender: true,
                                destroy: true,

                                data: _data,
                                columns: [

                                    { "data": "STOCK_ID" },
                                    { "data": "JIG_NAME" },
                                    { "data": "JIG_CODE" },
                                    { "data": "REV" },
                                    {
                                        "targets": 0,
                                        "data": function (row, type, val, meta) {
                                            return row.STATUS_STOCK + "(" + row.DATE_DEBUGING + ")";
                                        }
                                    },
                                    { "data": "STATUS" },
                                    { "data": "STATUSLABEL" },
                                    { "data": "MODEL" },
                                    { "data": "USERORDER" },
                                ]
                            });

                            $('#modalShowData').modal();
                         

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
                        alert(errorThrown);
                    }
                });
            });
            $('body').on('click', '#btnUserReceive', function () {
                var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
                if (r == true) {
                    var listData = [];
                    var table = document.getElementById('tbbeforeRegister');
                    if (table.rows.length > 0) {
                        for (var r = 0, n = table.rows.length; r < n; r++) {

                            var tempData = {};

                            $.extend(tempData, {
                                STOCK_ID: (table.rows[r].cells[1].innerHTML),
                                USERRECEIVE: (sessionStorage.Empno),
                                DATE_USERRECEIVE: (""),
                                STATUS_STOCK: ("InLine"),
                                WC_INSTOCK: ($("#ddlWC").val()),
                                DEP_INSTOCK: $("#ddlDep").val(),
                                REV_LASTEST: table.rows[r].cells[5].innerHTML,
                                MODIFY_JIG: table.rows[r].cells[7].innerHTML
                            });
                            listData.push(tempData)
                        }

                        $.ajax({
                            type: "POST",
                            url: "UserReceiveJig.aspx/AjaxSetUserReceive",
                            data: "{UserReceive: " + JSON.stringify(listData) + "}",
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
                                        text: "Receive successfully",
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
                                            window.location = "../../View/Location/UserReceiveJig.aspx";
                                        }
                                    });

                                }
                                else {
                                    toastr.error("Debug Fail กรุณาลองใหม่อีกครั้ง!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            $('body').on('click', '#btnCancel', function () {

                window.location = "../../View/Location/UserReceiveJig.aspx";
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <br />
    <h2><b class="fa fa-qrcode"></b><b>ระบบ ผู้ใช้งานรับ Jig/Tool จาก PDE </b></h2>
    <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">
                <input type="text" class="form-control" id="txtSearch" placeholder="Scan Barcode......" style="width: 600px;">
                   &nbsp;&nbsp;
&nbsp;        

                <button type="button" id="btnShowData" class="btn btn-danger" data-toggle="modal"><i class="fa fa-table"></i>&nbsp;Show Data Wait Receive</button>

            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>




    <h2><b>รายการ Jig  : <span class="badge" style="background-color: #ae1414; color: #ffffff" id="countScan">0</span>  รายการ </b></h2>

    <div class="form-inline" style="text-align: left; width: 100%">
        <div class="form-group" style="width: 100%">
            <div class="w3-panel w3-blue-gray w3-card-4 w3-round-medium" style="padding: 4px; margin: 4px; text-align: left;">


                <asp:Label runat="server" ID="lbChangeLoc" Text="ต้องการรับไปที่" Font-Bold="true"></asp:Label><span class="glyphicon glyphicon-triangle-right"></span>
                <span id="SpanName" style="width: 200px"></span><span style="font-weight: bold; font-size: 15px">WC: </span>
                <select id="ddlWC" class="btn btn-default" style="width: 200px">
                </select>
                &nbsp;<span style="width: 200px">Dep:</span>
                <select id="ddlDep" class="btn btn-default" style="width: 200px">
                </select>


                <button type="button" id="btnUserReceive" class="btn btn-primary" data-toggle="modal"><i class="fa fa-check-square"></i>&nbsp;ยันยันการรับ</button>
                <button type="button" id="btnCancel" class="btn btn-default" data-toggle="modal"><i class="fa fa-times-circle"></i>&nbsp;ยกเลิก(Cancel)</button>
            </div>
        </div>
    </div>

    <!-- /.col-lg-12 -->
    <table class="table table-bordered" style="font-size: 12px">
        <thead>
            <tr>
                <th style="width: 2%"></th>
                <th>ID</th>
                <th>JigName</th>
                <th>JigCode</th>
                <th>Status</th>
                <th>Rev latest</th>
                <th>Rev currenct</th>
                <th>Modify</th>

                <th>Rank</th>
            </tr>
        </thead>
        <tbody id="tbbeforeRegister">
        </tbody>
    </table>
       <div id="modalShowData" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" style="width: 95%">
            <div class="modal-content">
                <div class="modal-header " style="font-weight: bold; font-size: x-large">
                    <span id="infor1"></span><span id="infor2"></span>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                    <div style="display: none">
                        <asp:LinkButton ID="lbtnExport" OnClick="lbtnExport_Click" CssClass="btn btn-primary" runat="server"> <i class="fa fa-file-excel-o"></i> Excel</asp:LinkButton>
                    </div>
                </div>
                <div class="modal-body">
                    <div id="loading-always" class="loading-div">
                        <table id="example" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
                            <thead>
                                <tr>
                                    <th>StockID</th>
                                    <th>JigName</th>
                                    <th>JigCode</th>
                                    <th>Rev</th>
                                    <th>Status</th>
                                    <th>Order</th>
                                    <th>Label</th>
                                    <th>Model</th>
                                    <th>OrderBy</th>
                                </tr>
                            </thead>
                        </table>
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
                                <asp:BoundField DataField="JIG_NAME" HeaderText="Jig Name" />
                                <asp:BoundField DataField="JIG_CODE" HeaderText="Jig Code" />
                                <asp:BoundField DataField="JIGRANK" HeaderText="Rank" />
                                <asp:BoundField DataField="REV" HeaderText="Rev. Register" /> 
                                <asp:BoundField DataField="STATUS" HeaderText="Order" />
                                <asp:BoundField DataField="STATUS_STOCK" HeaderText="Status" />
                                <asp:BoundField DataField="STATUSLABEL" HeaderText="Label" />
                                <asp:BoundField DataField="MODEL" HeaderText="Model" />
                                <asp:BoundField DataField="USERORDER" HeaderText="OrderBy" /> 
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
                <div class="modal-footer">
                </div>
            </div>


        </div>
    </div>
</asp:Content>
