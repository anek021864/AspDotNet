<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="Receive.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Incomming.Receive" %>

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

    <script src="../../vendor/Datables/DataTables-1.10.18/js/jquery.dataTables.min.js"></script>
    <script src="../bower_components/Datables/DataTables-1.10.18/js/dataTables.bootstrap.min.js"></script>
    <script src="../bower_components/bootstrap-toggle-master/js/bootstrap-toggle.min.js"></script>

    <link href="../../vendor/bootstrap/css/bootstrap-datetimepicker.css" rel="stylesheet" />
    <script src="../../Scripts/moment-with-locales.min.js"></script>
    <script src="../../vendor/bootstrap/js/bootstrap-datetimepicker.min.js"></script>

    <script src="../../vendor/Datables/Buttons-1.5.2/js/buttons.html5.min.js"></script>
    <script src="../../vendor/Datables/Buttons-1.5.2/js/buttons.print.min.js"></script>
    <script src="../../vendor/Datables/Buttons-1.5.2/js/dataTables.buttons.min.js"></script>
    <script src=".../../vendor/Datables/Buttons-1.5.2/js/buttons.flash.min.js"></script>
    <script src="../../vendor/Datables/Buttons-1.5.2/js/jszip.min.js"></script>
    <link href="../../vendor/Datables/DataTables-1.10.18/css/dataTables.bootstrap.min.css" rel="stylesheet" />
    <link href="../../vendor/Datables/Buttons-1.5.2/css/buttons.dataTables.min.css" rel="stylesheet" />
    <link href="../../vendor/Datables/Buttons-1.5.2/css/buttons.jqueryui.min.css" rel="stylesheet" />


    <script type="text/javascript" charset="utf-8">
        function inputdateJudment(rows) {
            $("#rowsID").empty();
            $("#rowsID").html(rows);
            $("#modalInputDate").modal(
                {
                    backdrop: 'static',
                    keyboard: false
                }
                );
        }
        $(document).ready(function () {
            $(function () {
                $("#txtDateJudment").datetimepicker({ format: 'MM/DD/YYYY' });
            });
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
                            url: "Receive.aspx/AjaxGetDataStock",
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
                                    result += "<td>" + _data[0]["REV_INSTOCK"] + "</td>";
                                    result += "<td>" + _data[0]["REV"] + "</td>";
                                    result += "<td>" + _data[0]["JIGRANK"] + "</td>";
                                    //result += "<td>" + "" + "</td>";
                                    //result += "<td>" + " <button type='button' id='btnAttachRegister' class='btn btn-info btn-sm ' onclick='inputdateJudment(" + '"' + table.rows.length + '"' + "   )' data-toggle='modal' ><i class='fa fa-history'></i>&nbsp;Judment Plan</button>" + "</td>";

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
                }


            });
            $('body').on('click', '#btnShowData', function () {
                $.ajax({
                    type: "POST",
                    url: "Receive.aspx/AjaxGetDataStock",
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
                                    { "data": "STATUS_STOCK" },
                                    { "data": "STATUS" },
                                    { "data": "STATUSLABEL" },
                                    { "data": "MODEL" },
                                    { "data": "USERORDER" },
                                    { "data": "PROMISED_DATE" },
                                ]
                            });

                            $('#modalShowData').modal();
                            //$("#modalRes").modal('toggle');
                            //$("#countScan").empty();
                            //$("#countScan").append(table.rows.length);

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
            });


            $('body').on('click', '#btnSave', function () {
                $("#modalInputDate").modal('toggle');
                $("#txtSearch").focus();
                var table = document.getElementById('tbbeforeRegister');
                table.rows[parseInt($("#rowsID").html())].cells[6].innerHTML = $("#txtDateJudment").val();
            });
            $('body').on('click', '#btnReceive', function () {

                if (confirm("Are you sure !!")) {

                    var listData = [];
                    var table = document.getElementById('tbbeforeRegister');
                    if (table.rows.length > 0) {
                        for (var r = 0, n = table.rows.length; r < n; r++) {
                             
                            var tempData = {};

                            $.extend(tempData, {
                                STOCK_ID: (table.rows[r].cells[1].innerHTML),
                                MEMBER_RECEIVE: (sessionStorage.Empno),
                                DATE_RECEIVE: (""),
                                //JUDGEMENT_PLAN: (table.rows[r].cells[6].innerHTML), request cancle by mr.somyos date 15-02-2022
                                JUDGEMENT_PLAN: "",
                                STATUS: ("Received"),
                            });
                            listData.push(tempData)
                        }

                        $.ajax({
                            type: "POST",
                            url: "Receive.aspx/AjaxSetReceive",
                            data: "{Receive: " + JSON.stringify(listData) + "}",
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
                                    
                                    swal.fire({
                                        title: "System notification message",
                                        text: "Jig/Tool recevied successfully",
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
                                            window.location = "../../View/Incomming/Receive.aspx";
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

            $('body').on('click', '#btnCancel', function () {

                window.location = "../../View/Incomming/Receive.aspx";
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <br />
    <h2><b class="fa fa-qrcode"></b><b> ระบบรับ Jig/Tool (Production Engineering Jig) </b></h2>


    <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">
                <input type="text" class="form-control" id="txtSearch" placeholder="Scan Barcode......" style="width: 600px;">
                &nbsp;&nbsp;
&nbsp;           

                <button type="button" id="btnShowData" class="btn btn-danger" data-toggle="modal"><i class="fa fa-table"></i>&nbsp;Show Data Wait Receive)</button>

              
            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>
    <div id="modalInputDate" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <span id="rowsID"></span>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>

                <div class="modal-body">
                    <input id="txtDateJudment" type="text" class="form-control" />
                    <br />
                    <button type="button" id="btnSave" class="btn btn-success" data-toggle="modal"><i class="fa fa-check-square"></i>&nbsp;Input</button>
                </div>
            </div>

        </div>
    </div>

    <div class="row">

        <h2><b>รายการ Jig ที่ต้องการรับ : <span class="badge" style="background-color: #ae1414; color: #ffffff" id="countScan">0</span>  รายการ </b></h2>
        <button type="button" id="btnReceive" class="btn btn-primary" data-toggle="modal"><i class="fa fa-check-square"></i>&nbsp;รับเข้าระบบ(Receive)</button>
        <button type="button" id="btnCancel" class="btn btn-default" data-toggle="modal"><i class="fa fa-times-circle"></i>&nbsp;ยกเลิก(Cancel)</button>
        <!-- /.col-lg-12 -->
        <br />
        <br />
        <table class="table table-bordered" style="font-size: 12px">
            <thead>
                <tr>
                    <th style="width: 5%"></th>
                    <th>ID</th>
                    <th>JigName</th>
                    <th>JigCode</th>
                    <th>Old Rev</th>
                    <th>New Rev</th>
                    <th>Rank</th>
                    <%--<th>JUDGMENT</th>
                    <th></th>--%>

                </tr>
            </thead>
            <tbody id="tbbeforeRegister">
            </tbody>
        </table>
    </div>


    <div id="modalShowData" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" style="width: 95%">
            <div class="modal-content">
                <div class="modal-header " style="font-weight: bold; font-size: x-large">
                    <span id="infor1"></span><span id="infor2"></span>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                    <div style="display:none">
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
                                    <th>Receive Date</th>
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
