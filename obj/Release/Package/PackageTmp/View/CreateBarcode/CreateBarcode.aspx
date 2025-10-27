<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="CreateBarcode.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.CreateBarcode.CreateBarcode" %>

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
        $(function () {
            $("#txtOrderDate").datetimepicker({ format: 'YYYY-MM-DD' });
            $("#txtSendingDate").datetimepicker({ format: 'YYYY-MM-DD' });
        });
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if ((charCode < 48 || charCode > 57))
                return false;

            return true;
        }
        function setModel() {
            var _data;
            $("#ddlModel").empty();
            $.ajax({
                type: "POST",
                url: "CreateBarcode.aspx/AjaxGetModel",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlModel").append('<option value=' + "0" + '>' + "Please select" + '</option>');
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
                url: "CreateBarcode.aspx/AjaxGetCell",
                data: '{Model: "' + Model + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlCell").append('<option value=' + "0" + '>' + "Please select" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlCell").append("<option value=" + '"' + value.CELL + '"' + ">" + value.CELL + "</option>");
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
                url: "CreateBarcode.aspx/AjaxGetWC",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlWC").append('<option value=' + "0" + '>' + "Please select" + '</option>');
                    $("#ddlDep").append('<option value=' + "0" + '>' + "Please select" + '</option>');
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
                url: "CreateBarcode.aspx/AjaxGetDepartment",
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
        function setSendingCheck() {

            var dep = "N560";
            var _data;
            $("#ddlSendingCheck").empty();
            $.ajax({
                type: "POST",
                url: "Register.aspx/AjaxGetCheckRegister",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlSendingCheck").append('<option value=' + "0" + '>' + "Please select" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlSendingCheck").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function CheckInput() {

            if ($("#txtJigCode").val() == "") {
                $("#txtJigCode").focus();
                toastr.error("กรุณาป้อน JigCode!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtQty").val() == "") {
                $("#txtQty").focus();
                toastr.error("กรุณาป้อน Qty!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            if ($("#ddlSendingCheck").val() == "0") {
                $("#ddlSendingCheck").focus();
                toastr.error("กรุณาป้อน Sending Check!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        function getDataJigApprove() {
            var cc = true;;
            $.ajax({
                type: "POST",
                url: "CreateBarcode.aspx/AjaxRegisterFinish",
                data: '{JIG_CODE: "' + $("#txtJigCode").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    if (_data.length > 0) {
                        cc = false;
                        $("#txtJigCode").focus();
                        toastr.error("Jig ตัวนี้ถูกลงทะเบียนแล้ว !!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            return cc;

        }
        $(document).ready(function () {


            
            setWC();
            $('body').on('change', '#ddlWC', function () {
                $("#ddlDep").empty();
                setDep($("#ddlWC").val());
            });

            $('body').on('change', '#ddlModel', function () {
                $("#ddlCell").empty();
                setCell($("#ddlModel").val());
            });
            $('body').on('click', '#btnShowmodel', function () {

                //  setRevision();
                //  setDesigner();
                setModel();
                setCell();
                setWC();
                setDep($("#ddlWC").val());
                setSendingCheck();
                $('#modalRes').modal();
            });
            $('body').on('click', '#btnSaveBarcode', function () {
                $.ajax({
                    type: "POST",
                    url: "CreateBarcode.aspx/setBarcode",
                    data: "{Barcode: " + JSON.stringify(listData) + "}",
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

                        if (_data == "True") {

                            swal.fire({
                                title: "System notification message",
                                text: "Barcode created successfully",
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
                                    window.location = "../../View/CreateBarcode/CreateBarcode.aspx";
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

            });
            var listData = [];
            $('body').on('click', '#btnRegister', function () {
                if (!CheckInput()) {
                    return false;
                }


                var CheckReplete = false;
                for (var r = 0; r < listData.length; r++) {

                    if (listData[r]["JIG_CODE"] == $('#txtJigCode').val()) {
                        CheckReplete = true;
                    }

                }

                if (!CheckReplete) {
                    $.ajax({
                        type: "POST",
                        url: "CreateBarcode.aspx/AjaxRegisterFinish",
                        data: '{JigCode: "' + $("#txtJigCode").val() + '"}',
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        async: false,
                        success: function (response) {
                            _data = response.d;
                            _data = $.parseJSON(_data);

                            if (_data.length > 0) {
                                var result = "";


                                var tempData = {};
                                $.extend(tempData, {
                                    ORDER_ID: (sessionStorage.Empno + "-" + moment().format('YYYYMMDDhhmmss')),
                                    CENTER_ID: (_data[0]["CENTER_ID"]),
                                    JIG_CODE: (_data[0]["JIG_CODE"]),
                                    JIG_NAME: (_data[0]["JIG_NAME"]),
                                    JIGRANK: (_data[0]["JIGRANK"]),
                                    REV: (_data[0]["REV"]),
                                    QTY: ($("#txtQty").val()),
                                    STATUS: ("completed_receiving_acceptance"),
                                    REQUESTBY: (sessionStorage.Empno),
                                    WC_INSTOCK: ($('#ddlWC').val()),
                                    DEP_INSTOCK: ($('#ddlWC').val()),
                                    MODEL_INSTOCK: ($('#ddlModel').val()),
                                    CELL_INSTOCK: ($('#ddlCell').val()),
                                    ORDERDATE: ($("#txtOrderDate").val()),
                                    SENDINGDATE: ($("#txtSendingDate").val()),
                                    BUDGET: ("Current"),
                                });
                                listData.push(tempData)

                                var binddata = JSON.stringify(listData)
                                binddata = JSON.stringify(binddata)
                                $("#modalRes").modal('toggle');

                                $("#tbbeforeRegister").append(result);

                                $(function () {
                                    $("#jsGrid").jsGrid({
                                        width: "100%",

                                        inserting: false,
                                        sorting: false,
                                        paging: true,
                                        data: listData,
                                        paging: true,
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
                                                  css: "h6", width: 40, align: "center", title: "No", itemTemplate: function (value) {
                                                      return CountNo++;
                                                  }
                                              },
                                            { name: "JIG_CODE", type: "text", width: "20%", title: "JigCode", css: "h6" },
                                             { name: "JIG_NAME", type: "text", width: "30%", title: "JigName", css: "h6" },
                                              { name: "QTY", type: "text", width: "5%", title: "Qty.", css: "h6" },
                                           { name: "REV", type: "text", width: "5%", title: "Rev.", css: "h6" },
                                           { name: "JIGRANK", type: "text", width: "5%", title: "Rank", css: "h6" },
                                            { name: "WC_INSTOCK", type: "text", title: "WC", css: "h6" },
                                                { name: "DEP_INSTOCK", type: "text", title: "DEP", css: "h6" },
                                                    { name: "MODEL_INSTOCK", type: "text", title: "Model", css: "h6" },
                                                     { name: "CELL_INSTOCK", type: "text", title: "Cell", css: "h6" },


                                        ]
                                    });
                                });
                            }
                            else {
                                toastr.error("ไม่สามารถเพิมข้อมูลได้ กรุณาตรวจสอบสถานะขอบ Jig!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

                } else {
                    $("#txtJigCode").focus();
                    toastr.error("ไม่สามารถเพิ่มข้อมูลได้ เนื่องจาก JigCode นี้ไม่อยู่แล้ว!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            });


        });



    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div   style="width:100%; font-weight:bold;font-size:20px;vertical-align:middle;vertical-align:central"><i class="glyphicon glyphicon-send"></i> System :Create barcode for jig not order in system<i class="glyphicon glyphicon-send"></i></div>
    <div   style="width:100%; height:5px;background-color:#337ab7"></div>
    <br />

    <span class="animated bounceInLeft">Want Barcode  Click&nbsp;&nbsp;<span class="fa fa-angle-double-right"></span>&nbsp;&nbsp;&nbsp;<span class="fa fa-angle-double-right"></span></span>
    <button type="button" id="btnShowmodel" class="btn btn-primary" data-toggle="modal"><i class="fa fa-barcode"></i>&nbsp;Barcode Click</button>
    <br />    <br />
    <div   style="width:100%; height:5px;background-color:#337ab7"></div>
    
    <div id="modalMsg" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog" style="width: 320px">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <h4 class="modal-title"></h4>
                </div>
                <div class="modal-content" style="text-align: center">

                    <img alt="" src="../../images/loading/success.gif" width="300" height="200" />


                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
                </div>
            </div>

        </div>
    </div>

    <div id="modalRes" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">

                <div class="modal-content">
                    <div class="modal-header " style="font-weight: bold; font-size: x-large">
                       Please enter correct data !!!
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">


                        <div class="form-horizontal ">
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">JigCode :</label>
                                <div class="col-sm-10">
                                    <input id="txtJigCode" type="text" class="form-control" placeholder="Enter JigCode" style="width: 500px" />

                                </div>
                            </div>

                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">จำนวน :</label>
                                <div class="col-sm-10">
                                    <input id="txtQty" type="text" class="form-control" placeholder="Qty" style="width: 100px" onkeypress="return isNumberKey(event)" maxlength="4" />

                                </div>
                            </div>

                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Order Date :</label>
                                <div class="col-sm-10">
                                    <input id="txtOrderDate" type="text" class="form-control" placeholder="if have  click" style="width: 300px" />


                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Sending Date :</label>
                                <div class="col-sm-10">
                                    <input id="txtSendingDate" type="text" class="form-control" placeholder="if have  click"" style="width: 300px" />

                                </div>
                            </div>

                            <span style="font-weight: bold"> Location Jig/Tool </span>
                            <div style="border-width: 1px; border-style: dotted">
                                <br />
                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">WC :</label>
                                    <div class="col-sm-10">
                                        <select id="ddlWC" class="form-control btn btn-default" style="width: 30%">
                                        </select>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Dept :</label>
                                    <div class="col-sm-10">
                                        <select id="ddlDep" class="form-control btn btn-default" style="width: 30%">
                                        </select>
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Model :</label>
                                    <div class="col-sm-10">

                                        <select id="ddlModel" class="form-control btn btn-default" style="width: 40%">
                                        </select>
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-2 control-label">Cell :</label>
                                    <div class="col-sm-10">
                                        <select id="ddlCell" class="form-control btn btn-default" style="width: 40%">
                                        </select>

                                    </div>
                                </div>
                            </div>

                        </div>



                    </div>
                    <div class="modal-footer">
                        <button type="button" id="btnclose" class="btn btn-secondary" data-dismiss="modal">ยกเลิก</button>
                        <button type="button" id="btnRegister" class="btn btn-primary">เพิ่มข้อมูล</button>
                    </div>
                </div>
            </div>

        </div>
    </div>

   

    <div class="row alert alert-warning" style="font-weight: bold">
        <i class="fa fa-bell"></i>Please check data before ---> click  
        <button type="button" id="btnSaveBarcode" class="btn btn-success" data-toggle="modal"><i class="fa fa-check-square"></i>&nbsp;Request Barcode</button>
    </div>
    <div id="jsGrid"></div>

</asp:Content>
