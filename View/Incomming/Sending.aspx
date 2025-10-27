<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="Sending.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Incomming.Sending" %>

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
                        //bindData($("#txtSearch").val());

                        var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                       // URLAPI = "http://localhost:5246/";
                        fetch(URLAPI + 'Incoming/GetDataWaitSendToUser', {
                            method: 'POST', // ระบุ Method เป็น POST
                            headers: {
                                'Content-Type': 'application/json', // ระบุ Content-Type ว่าข้อมูลที่เราส่งไปเป็น JSON
                            },
                            body: JSON.stringify($("#txtSearch").val()), // แปลง JavaScript object เป็น JSON string
                        })
                            .then(response => {
                                if (!response.ok) {
                                    throw new Error(`HTTP error! status: ${response.status}`);
                                }
                                return response.json();
                            })
                            .then(dataJson => {
                                result += "<tr>";
                                result += "<td>" + parseInt(table.rows.length + 1) + "</td>";
                                result += "<td>" + dataJson[0].stockId + "</td>";
                                result += "<td>" + dataJson[0].jigName + "</td>";
                                result += "<td>" + dataJson[0].jigCode + "</td>";
                                result += "<td>" + dataJson[0].revInStock + "</td>";
                                result += "<td>" + dataJson[0].rev + "</td>";
                                result += "<td>" + dataJson[0].jigRank + "</td>";

                                result += "</tr>";
                                $("#tbbeforeRegister").append(result);

                                $("#countScan").empty();
                                $("#countScan").append(table.rows.length);

                                console.log('GetDataWaitSendToUser:', dataJson);
                            })
                            .catch(error => {
                                console.error('GetDataWaitSendToUser:', error);
                            });





                        //$.ajax({
                        //    type: "POST",
                        //    url: "Sending.aspx/AjaxGetDataStock",
                        //    data: '{Column: "' + "STOCK_ID" + '",Keyword: "' + $("#txtSearch").val() + '"}',
                        //    contentType: "application/json; charset=utf-8",
                        //    dataType: "json",
                        //    beforeSend: function () {
                        //        $("#modalMsgLoading").modal({
                        //            backdrop: 'static',
                        //            keyboard: false
                        //        });
                        //        //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                        //    },
                        //    success: function (response) {
                        //        var CountNo = 1;
                        //        _data = response.d;
                        //        _data = $.parseJSON(_data);
                        //        if (_data.length > 0) {
                        //            result += "<tr>";
                        //            result += "<td>" + parseInt(table.rows.length + 1) + "</td>";
                        //            result += "<td>" + _data[0]["STOCK_ID"] + "</td>";
                        //            result += "<td>" + _data[0]["JIG_NAME"] + "</td>";
                        //            result += "<td>" + _data[0]["JIG_CODE"] + "</td>";
                        //            result += "<td>" + _data[0]["REV_INSTOCK"] + "</td>";
                        //            result += "<td>" + _data[0]["REV"] + "</td>";
                        //            result += "<td>" + _data[0]["JIGRANK"] + "</td>";

                        //            result += "</tr>";
                        //            $("#tbbeforeRegister").append(result);

                        //            $("#countScan").empty();
                        //            $("#countScan").append(table.rows.length);

                        //        }
                        //        else {
                        //            toastr.error("ไม่พบข้อมูล กรุณาตรวจสอบสถานของ Jig/Tool!!!", "ข้อความแจ้งเตือนจากระบบ", {
                        //                "closeButton": false,
                        //                "debug": false,
                        //                "newestOnTop": false,
                        //                "progressBar": true,
                        //                "positionClass": "toast-top-left",
                        //                "preventDuplicates": false,
                        //                "onclick": null,
                        //                "showDuration": "300",
                        //                "hideDuration": "1000",
                        //                "timeOut": "3000",
                        //                "extendedTimeOut": "1000",
                        //                "showEasing": "swing",
                        //                "hideEasing": "linear",
                        //                "showMethod": "fadeIn",
                        //                "hideMethod": "fadeOut"

                        //            });

                        //        }
                        //        $("#modalMsgLoading").modal('toggle');
                        //    },
                        //    error: function (XMLHttpRequest, textStatus, errorThrown) {

                        //    }

                        //});
                    } else {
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
                var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
                //URLAPI = "http://localhost:5246/";
                fetch(URLAPI + 'Incoming/GetDataWaitSendToUser', {
                    method: 'POST', // ระบุ Method เป็น POST
                    headers: {
                        'Content-Type': 'application/json', // ระบุ Content-Type ว่าข้อมูลที่เราส่งไปเป็น JSON
                    },
                    body: JSON.stringify(""), // แปลง JavaScript object เป็น JSON string
                })
                    .then(response => {
                        if (!response.ok) {
                            throw new Error(`HTTP error! status: ${response.status}`);
                        }
                        return response.json();
                    })
                    .then(dataJson => {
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

                            data: dataJson,
                            columns: [

                                { "data": "stockId" },
                                { "data": "jigName" },
                                { "data": "jigCode" },
                                { "data": "rev" },
                                { "data": "rank" },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return row.status + "(" + row.debugDate + ")";
                                    }
                                },
                                //{ "data": "status" },
                                //{ "data": "orderStatus" },
                               // { "data": "STATUSLABEL" },
                                { "data": "model" },
                                { "data": "userOrder" },
                                { "data": "promisedDate" },
                            ]
                        });
                        $('#modalShowData').modal();
                       // console.log('GetDataWaitSendToUser:', dataJson);
                    })
                    .catch(error => {
                        console.error('GetDataWaitSendToUser:', error);
                    });


                //$.ajax({
                //    type: "POST",
                //    url: "Sending.aspx/AjaxGetDataStock",
                //    data: '{Column: "' + "0" + '",Keyword: "' + $("#txtSearch").val() + '"}',
                //    contentType: "application/json; charset=utf-8",
                //    sync: false,
                //    dataType: "json",
                //    pageSize: 10,
                //    beforeSend: function () {
                //        $("#modalMsgLoading").modal({
                //            backdrop: 'static',
                //            keyboard: false
                //        });
                //        //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                //    },
                //    success: function (response) {
                //        var CountNo = 1;
                //        _data = response.d;
                //        _data = $.parseJSON(_data);
                //        if (_data.length > 0) {
                //            var table = $('#example').DataTable({
                //                dom: 'Blfrtip',
                //                buttons: [
                //                    {
                //                        extend: 'excelHtml5',
                //                        title: 'DataQueuePrintBarcode'
                //                    },

                //                ],
                //                deferRender: true,
                //                destroy: true,

                //                data: _data,
                //                columns: [

                //                    { "data": "STOCK_ID" },
                //                    { "data": "JIG_NAME" },
                //                    { "data": "JIG_CODE" },
                //                    { "data": "REV" },
                //                    {
                //                      "targets": 0,
                //                      "data": function (row, type, val, meta) {
                //                          return row.STATUS_STOCK + "(" + row.DATE_DEBUGING + ")";
                //                    }
                //                    },
                //                    { "data": "STATUS" },
                //                    { "data": "STATUSLABEL" },
                //                    { "data": "MODEL" },
                //                    { "data": "USERORDER" },
                //                    { "data": "PROMISED_DATE" },
                //                ]
                //            });

                //            $('#modalShowData').modal();
                //            //$("#modalRes").modal('toggle');
                //            //$("#countScan").empty();
                //            //$("#countScan").append(table.rows.length);

                //        }
                //        else {
                //            toastr.error("ไม่พบข้อมูล กรุณาตรวจสอบสถานของ Jig/Tool!!!", "ข้อความแจ้งเตือนจากระบบ", {
                //                "closeButton": false,
                //                "debug": false,
                //                "newestOnTop": false,
                //                "progressBar": true,
                //                "positionClass": "toast-top-left",
                //                "preventDuplicates": false,
                //                "onclick": null,
                //                "showDuration": "300",
                //                "hideDuration": "1000",
                //                "timeOut": "3000",
                //                "extendedTimeOut": "1000",
                //                "showEasing": "swing",
                //                "hideEasing": "linear",
                //                "showMethod": "fadeIn",
                //                "hideMethod": "fadeOut"

                //            });
                //        }
                //        $("#modalMsgLoading").modal('toggle');
                //    },
                //    error: function (XMLHttpRequest, textStatus, errorThrown) {

                //    }
                //});
            });
            $('body').on('click', '#btnSending', function () {
                if (confirm("Are you sure !!!")) {
                    var listData = [];
                    var table = document.getElementById('tbbeforeRegister');
                    if (table.rows.length > 0) {
                        for (var r = 0, n = table.rows.length; r < n; r++) {

                            var tempData = {};
                            $.extend(tempData, {
                                STOCK_ID: (table.rows[r].cells[1].innerHTML),
                                MEMBER_SENDING: (sessionStorage.Empno),
                                DATE_SENDING: (""),
                                STATUS: ("Sending"),
                            });
                            listData.push(tempData)
                        }

                        if (listData.length > 0) {
                            $.ajax({
                                type: "POST",
                                url: "Sending.aspx/AjaxSetSending",
                                data: "{Sending: " + JSON.stringify(listData) + "}",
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
                                            text: "Send Jig/Tool successfully",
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
                                                window.location = "../../View/Incomming/Sending.aspx";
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
                }
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <br />
    <h2><b class="fa fa-qrcode"></b><b> ระบบ Seding Jig/Tool (Production Engineering Jig) </b></h2>
    <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">
                <input type="text" class="form-control" id="txtSearch" placeholder="Scan Barcode......" style="width: 600px;">
             
                &nbsp;&nbsp;
&nbsp;        

                <button type="button" id="btnShowData" class="btn btn-danger" data-toggle="modal"><i class="fa fa-table"></i>&nbsp;Show Data Wait Sending</button>

              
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

        <h2><b>รายการ Jig  : <span class="badge" style="background-color: #ae1414; color: #ffffff" id="countScan">0</span>  รายการ </b></h2>
        <button type="button" id="btnSending" class="btn btn-primary" data-toggle="modal"><i class="fa fa-share-square"></i>&nbsp;ส่ง Jig ที่อยู่ในรายการทั้งหมด</button>
        <button type="button" id="btnCancel" class="btn btn-default" data-toggle="modal"><i class="fa fa-times-circle"></i>&nbsp;ยกเลิก(Cancel)</button>
        <!-- /.col-lg-12 -->
        <br />
        <br />
        <table class="table table-bordered" style="font-size: 12px">
            <thead style="">
                <tr>
                    <th style="width: 2%"></th>
                    <th>ID</th>
                    <th>JigName</th>
                    <th>JigCode</th>
                    <th>Old Rev</th>
                    <th>New Rev</th>
                    <th>Rank</th>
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
                                    <th>Jig Rank</th>
                                    <th>Status</th>

                                    <%--    <th>Label</th>--%>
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
