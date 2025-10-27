<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="SendingRoute.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.PRIssue.SendingRoute" %>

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
    <script src="../../dist/Scaner/jquery.scannerdetection.js"></script>
    <link href="../../css/sweetalert.css" rel="stylesheet" />
    <script>
        function bindData() {

            $.ajax({
                type: "POST",
                url: "SendingRoute.aspx/AjaxViewSendingRoute",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);


                    var table = $('#tbSendingRoute').DataTable({
                        destroy: true,
                        deferRender: true,
                        dom:
                            "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'Sending Number Control',

                        }],
                        data: _data,
                        "columnDefs": [{
                            "targets": 'no-sort',
                            "order": []
                        }],
                        data: _data,
                        columns: [
                            {
                                "data": "id",
                                render: function (data, type, row, meta) {
                                    return meta.row + meta.settings._iDisplayStart + 1;
                                }
                            },
                            { "data": "JIG_CODE" },
                            { "data": "JIG_NAME" },
                            { "data": "MODEL_ID" },
                            { "data": "TYPE" },
                            { "data": "QTY" },
                            { "data": "USERORDER" },
                            { "data": "PRNUMBER" },
                            { "data": "UPDRAWING" },
                            { "data": "SENDING_NUMBER" },
                            { "data": "PRINT_BY" },
                            { "data": "PRINT_DATE" },
                            { "data": "SEND1_BY" },
                            { "data": "SEND1_DATE" },
                            { "data": "MEMBER_RECEIVE1_BY" },
                            { "data": "MEMBER_RECEIVE1_DATE" },
                            { "data": "ADMIN_RECEIVE1_BY" },
                            { "data": "ADMIN_RECEIVE1_DATE" },
                            { "data": "REQUEST_FAM_BY" },
                            { "data": "REQUEST_FAM_DATE" },
                            { "data": "RECEIVE_FAM_BY" },
                            { "data": "RECEIVE_FAM_DATE" },
                            { "data": "SEND2_BY" },
                            { "data": "SEND2_DATE" },
                            { "data": "RECEIVE2_BY" },
                            { "data": "RECEIVE2_DATE" },
                            { "data": "COMPLETED_BY" },
                            { "data": "COMPLETED_DATE" },
                            { "data": "ROUTE_STATUS_NAME" },



                        ]
                    });

                    $('#tbSendingRoute thead tr:eq(0) th').each(function (i) {
                        var title = $(this).text();
                        $(this).html('<div><input type="text" placeholder="' + title + '" style="width:100%" class="form-control input-sm" /></div>');

                        $('input', this).on('keyup change', function () {
                            if (table.column(i).search() !== this.value) {
                                table
                                    .column(i)
                                    .search(this.value)
                                    .draw();
                            }
                        });
                    });
                    $(':loading').loading('stop');

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                    $(':loading').loading('stop');
                }
            });
        }
        function process(pro) {

            //if (pro == 3) {
            //    $("#hiddenProcess").val(pro + 1);
            //}
            //else {
            //    $("#hiddenProcess").val(pro);
            //}


            $("#hiddenProcess").val(pro);

            $("#tbbeforeRegister").empty();
            $("input:text").val("");
            $("#countScan").empty();
            $("#countScan").append("0");
            if (pro == 1) {
                $("#divResp").css("display", "block");
                $("#step1").attr('class', "col-md-2 active")
                $("#step2").attr('class', "col-md-2 inactive")
                $("#step3").attr('class', "col-md-2 inactive")
                $("#step4").attr('class', "col-md-2 inactive")
                $("#step5").attr('class', "col-md-2 inactive")
                $("#step6").attr('class', "col-md-2 inactive")
            } else if (pro == 2) {
                $("#divResp").css("display", "none");
                $("#step1").attr('class', "col-md-2 inactive")
                $("#step2").attr('class', "col-md-2 active")
                $("#step3").attr('class', "col-md-2 inactive")
                $("#step4").attr('class', "col-md-2 inactive")
                $("#step5").attr('class', "col-md-2 inactive")
                $("#step6").attr('class', "col-md-2 inactive")
            } else if (pro == 3) {
                $("#divResp").css("display", "none");
                $("#step1").attr('class', "col-md-2 inactive")
                $("#step2").attr('class', "col-md-2 inactive")
                $("#step3").attr('class', "col-md-2 active")
                $("#step4").attr('class', "col-md-2 inactive")
                $("#step5").attr('class', "col-md-2 inactive")
                $("#step6").attr('class', "col-md-2 inactive")
            } else if (pro == 4) {
                $("#divResp").css("display", "block");
                $("#step1").attr('class', "col-md-2 inactive")
                $("#step2").attr('class', "col-md-2 inactive")
                $("#step3").attr('class', "col-md-2 inactive")
                $("#step4").attr('class', "col-md-2 active")
                $("#step5").attr('class', "col-md-2 inactive")
                $("#step6").attr('class', "col-md-2 inactive")
            } else if (pro == 5) {
                $("#divResp").css("display", "none");
                $("#step1").attr('class', "col-md-2 inactive")
                $("#step2").attr('class', "col-md-2 inactive")
                $("#step3").attr('class', "col-md-2 inactive")
                $("#step4").attr('class', "col-md-2 inactive")
                $("#step5").attr('class', "col-md-2 active")
                $("#step6").attr('class', "col-md-2 inactive")
            } else if (pro == 6) {
                $("#step1").attr('class', "col-md-2 inactive")
                $("#step2").attr('class', "col-md-2 inactive")
                $("#step3").attr('class', "col-md-2 inactive")
                $("#step4").attr('class', "col-md-2 inactive")
                $("#step5").attr('class', "col-md-2 inactive")
                $("#step6").attr('class', "col-md-2 active")
            }

            if (pro == 2) {
                $("#divReqFAM").css("display", "block");
            }
            else {
                $("#divReqFAM").css("display", "none");
            }
        }

        $(document).scannerDetection({
            timeBeforeScanTest: 200, // wait for the next character for upto 200ms
            startChar: [120], // Prefix character for the cabled scanner (OPL6845R)
            endChar: [13], // be sure the scan is complete if key 13 (enter) is detected
            avgTimeByChar: 40, // it's not a barcode if a character takes longer than 40ms
            onComplete: function (barcode, qty) {


                var length = barcode.length
                if (length <= 6) {
                    setEmpNo(barcode);
                }
                else {
                    setSending(barcode);
                }

            } // main callback function
        });
        function setSending(barcode) {

            if ($("#hiddenProcess").val() == "") {
                alert("กรุณาเลือก Step Process !!!");
                return false;
            }  
            $("#txtBarcodeScan").val(barcode);
            var result = "";
            var table = document.getElementById('tbbeforeRegister');
            var CheckReplete = false;
            for (var r = 0, n = table.rows.length; r < n; r++) {

                if (table.rows[r].cells[1].innerHTML == $('#txtBarcodeScan').val()) {
                    CheckReplete = true;
                }

            }



            if (!CheckReplete) {
                $.ajax({
                    type: "POST",
                    url: "SendingRoute.aspx/AjaxGetSendingRoute",
                    data: '{Sending: "' + barcode + '",Status: "' + $("#hiddenProcess").val() + '"}',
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

                        var data = response.d;
                        data = $.parseJSON(data);

                        if (data.length > 0) {



                            if ($("#hiddenProcess").val() == "5") {


                                $.ajax({
                                    type: "POST",
                                    url: "SendingRoute.aspx/AjaxCheckTempFAM",
                                    data: '{PR: "' + data[0]["PR_NUMBER"] + '"}',
                                    contentType: "application/json; charset=utf-8",
                                    dataType: "json",
                                    async: false,
                                    beforeSend: function () {
                                        $("#modalMsgLoading").modal({
                                            backdrop: 'static',
                                            keyboard: false
                                        });
                                        //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                                    },
                                    success: function (response) {

                                        var data1 = response.d;
                                        if (data1 == "true") {
                                            alert("กรุณาป้อน temp FAM ก่อนครับ !!!")
                                            return false;
                                        }
                                        else {
                                            result += "<tr>";
                                            result += "<td>" + parseInt(table.rows.length + 1) + "</td>";
                                            result += "<td>" + data[0]["SENDING_NUMBER"] + "</td>";
                                            result += "<td>" + data[0]["PR_NUMBER"];
                                            result += "<td>" + data[0]["JIG_CODE"];
                                            result += "<td>" + data[0]["JIG_NAME"];
                                            result += "<td>" + data[0]["MODEL_ID"];
                                            //result += "<td>" + "" + "</td>";
                                            //result += "<td>" + " <button type='button' id='btnAttachRegister' class='btn btn-info btn-sm ' onclick='inputdateJudment(" + '"' + table.rows.length + '"' + "   )' data-toggle='modal' ><i class='fa fa-history'></i>&nbsp;Judment Plan</button>" + "</td>";

                                            result += "</tr>";
                                            $("#tbbeforeRegister").append(result);
                                            $("#countScan").empty();
                                            $("#countScan").append(table.rows.length);
                                        }



                                    },
                                    error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                                        alert(errorThrown);
                                    }

                                });


                            }
                            else {
                                result += "<tr>";
                                result += "<td>" + parseInt(table.rows.length + 1) + "</td>";
                                result += "<td>" + data[0]["SENDING_NUMBER"] + "</td>";
                                result += "<td>" + data[0]["PR_NUMBER"];
                                result += "<td>" + data[0]["JIG_CODE"];
                                result += "<td>" + data[0]["JIG_NAME"];
                                result += "<td>" + data[0]["MODEL_ID"];
                                //result += "<td>" + "" + "</td>";
                                //result += "<td>" + " <button type='button' id='btnAttachRegister' class='btn btn-info btn-sm ' onclick='inputdateJudment(" + '"' + table.rows.length + '"' + "   )' data-toggle='modal' ><i class='fa fa-history'></i>&nbsp;Judment Plan</button>" + "</td>";

                                result += "</tr>";
                                $("#tbbeforeRegister").append(result);
                                $("#countScan").empty();
                                $("#countScan").append(table.rows.length);
                            }
                          
                        }
                        else {
                          
                            toastr.error("ไม่พบข้อมูล ในระบบ กรุณาตรวจสอบสถานะ Sending !!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                        alert(errorThrown);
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





        }
        function setEmpNo(barcode) {
            if ($("#hiddenProcess").val() == "") {
                alert("กรุณาเลือก Step Process !!!");
                return false;
            }
            $.ajax({
                type: "POST",
                url: "SendingRoute.aspx/AjaxCheckLogin",
                data: '{Empno: "' + barcode + '"}',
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

                    var login = response.d;
                    login = $.parseJSON(login);

                    if (login.length > 0) {
                        $("#txtEmpNo").val(barcode);
                        $("#txtFirstName").val(login[0]["FIRST_NAME"]);
                        $("#txtLastName").val(login[0]["LAST_NAME"]);
                        $("#txtProsition").val(login[0]["POSITION"]);
                        $("#imgPic").attr("src", "../../images/Member/" + login[0]["PICTURE"]);


                    }
                    else {
                        alert("ไม่พบข้อมูล member ในระบบ !!!");
                    }

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                    alert(errorThrown);
                }

            });
        }

        $(document).ready(function () {

          

            $("#txtBarcodeScan1").on('keydown', function postinput() {
                var key = event.keyCode;
                if (key == 13) {


                }


            });
            var tempBarcode = "";
            $("#txtEmpNo1").on('keydown', function postinput() {
                var key = event.keyCode;
                if (key == 13) {

                }
            });

            $('body').on('click', '#btnConfirm', function () {

                if ($("#hiddenProcess").val() == "") {
                    alert("กรุณาเลือก Step Process !!!");
                    return false;
                }

                if ($("#hiddenProcess").val() == "1" || $("#hiddenProcess").val() == "4") {
                    if ($("#txtEmpNo").val() == "") {
                        alert("กรุณาเลือก ผู้รับผิดชอบ !!!");
                        return false;
                    }
                }

                if ($("#hiddenProcess").val() == "2") {
                    if ($("#slFAMReq").val() == "0") {
                        $("#slFAMReq").focus();
                        alert("Please select FAM Request");
                        return false;

                    }
                }

                if (confirm("Are you sure !!")) {
                    var listData = [];
                    var table = document.getElementById('tbbeforeRegister');
                    if (table.rows.length > 0) {
                        for (var r = 0, n = table.rows.length; r < n; r++) {

                            var tempData = {};
                            $.extend(tempData, {
                                SENDING_NUMBER: (table.rows[r].cells[1].innerHTML),
                                SEND1_BY: sessionStorage.Empno,
                                SEND1_DATE: (""),
                                RECEIVE1_BY: $("#txtEmpNo").val(),
                                RECEIVE1_DATE: (""),
                                REQUEST_FAM_BY: sessionStorage.Empno,
                                REQUEST_FAM_DATE: (""),
                                RECEIVE_FAM_BY: sessionStorage.Empno,
                                RECEIVE_FAM_DATE: (""),
                                SEND2_BY: sessionStorage.Empno,
                                SEND2_DATE: (""),
                                RECEIVE2_BY: $("#txtEmpNo").val(),
                                RECEIVE2_DATE: (""),
                                COMPLETED_BY: sessionStorage.Empno,
                                COMPLETED_DATE: (""),
                                ROUTE_STATUS: (parseInt($("#hiddenProcess").val()) + 1),
                                FAM_REQ: $("#slFAMReq").val(),
                                ADMIN_RECEIVE1_BY: sessionStorage.Empno,
                                ADMIN_RECEIVE1_DATE: $("#slFAMReq").val()
                            });
                            listData.push(tempData)
                        }
                        $.ajax({
                            type: "POST",
                            url: "SendingRoute.aspx/AjaxSetSendingRoute",
                            data: "{SendingRoute: " + JSON.stringify(listData) + ",Process: " + (parseInt($("#hiddenProcess").val()) + 1) + "}",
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
                        toastr.error("ไม่พบข้อมูล Sending!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            $('body').on('click', '#tabView', function () {
                
                bindData();

            });

            $(".process-step").click(function () {
                var theClass = $(this).attr("class").match(/(^|\s)step-\S+/g);
                var bute = $.trim(theClass);
                switch (bute) {
                    case "step-1":
                        $(".process-wrap").addClass("active-step1")
                        break;
                    case 'step-2':
                        $(".process-wrap").attr('class', 'process-wrap');
                        $(this).parents(".process-wrap").addClass("active-step2")
                        break;
                    case 'step-3':
                        $(".process-wrap").attr('class', 'process-wrap');
                        $(this).parents(".process-wrap").addClass("active-step3")
                        break;
                    case 'step-4':
                        $(".process-wrap").attr('class', 'process-wrap');
                        $(this).parents(".process-wrap").addClass("active-step4 ")
                        break;
                    default:
                        $(".process-wrap").attr('class', 'process-wrap');
                }
            })

            $(".process-dots").click(function () {
                if ($(this).hasClass("ship-process-dot-1")) {
                    $(".process-wrap").attr('class', 'process-wrap active-step1')
                    $(this).parents().find(".process-wrap").addClass("active-step1")

                }
                if ($(this).hasClass("ship-process-dot-2")) {
                    $(".process-wrap").attr('class', 'process-wrap active-step1')
                    $(this).parents().find(".process-wrap").addClass("active-step1-mini2")

                }
                if ($(this).hasClass("ship-process-dot-3")) {
                    $(".process-wrap").attr('class', 'process-wrap active-step1')
                    $(this).parents().find(".process-wrap").addClass("active-step1-mini3")

                }
                if ($(this).hasClass("ship-process-dot-4")) {
                    $(".process-wrap").attr('class', 'process-wrap active-step1')
                    $(this).parents().find(".process-wrap").addClass("active-step1-mini4")
                }
            });

        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <ul class="nav nav-tabs" role="tablist" >
        <li id="tabProcess" role="presentation" class="active"><a href="#process" aria-controls="home" id="menuModel" role="tab" data-toggle="tab">Sending Route Process</a></li>
        <li id="tabView" role="presentation"><a href="#view" aria-controls="profile" role="tab" id="menuChecker" data-toggle="tab">Sending Route View </a></li>
    </ul>
    <div class="tab-content">
        <div role="tabpanel" class="tab-pane active" id="process">
            <div class="row" style="margin-top: 25px">

                <input type="hidden" id="hiddenProcess" />
                <ol class="show-grid col-md-12 col-md-offset-2">
                    <li id="step1" class="col-md-2 inactive" style="cursor: pointer" onclick="process(1);">
                        <div class="media">
                            <div class="pull-left" href="#">
                                <span class="glyphicon glyphicon-user"></span>
                            </div>
                            <div class="media-body">
                                <h5 class="media-heading"><strong>Step 1:</strong></h5>
                                ส่ง Sending ให้ผู้รับผิดชอบ[1]
           
                            </div>
                        </div>
                    </li>
                    <li id="step2" class="col-md-2 inactive" style="cursor: pointer" onclick="process(2);">
                        <div class="media">
                            <div class="pull-left" href="#">
                                <span class="glyphicon glyphicon-user"></span>
                            </div>
                            <div class="media-body">
                                <h5 class="media-heading"><strong>Step 2:</strong></h5>
                                รับ Sending จากผู้รับผิดชอบ[1]
           
                            </div>
                        </div>
                    </li>
                    <li id="step3" class="col-md-2 inactive" style="cursor: pointer" onclick="process(3);">
                        <div class="media">
                            <div class="pull-left" href="#">
                                <span class="glyphicon glyphicon-user"></span>
                            </div>
                            <div class="media-body">
                                <h5 class="media-heading"><strong>Step 3:</strong></h5>
                                รับ Sending จาก FAM
           
                            </div>
                        </div>
                    </li>
                    <li id="step4" class="col-md-2 inactive" style="cursor: pointer" onclick="process(4);">
                        <div class="media">
                            <div class="pull-left" href="#">
                                <span class="glyphicon glyphicon-user"></span>
                            </div>
                            <div class="media-body">
                                <h5 class="media-heading"><strong>Step 4:</strong></h5>
                                ส่ง Sending ให้ผู้รับผิดชอบ [2]
           
                            </div>
                        </div>
                    </li>
                    <li id="step5" class="col-md-2 inactive" style="cursor: pointer" onclick="process(5);">
                        <div class="media">
                            <div class="pull-left" href="#">
                                <span class="glyphicon glyphicon-user"></span>
                            </div>
                            <div class="media-body">
                                <h5 class="media-heading"><strong>Step 5:</strong></h5>
                                Completed Process.
           
                            </div>
                        </div>
                    </li>
                    <%--<li id="step6" class="col-md-2 inactive" style="cursor: pointer" onclick="process(6);">
                <div class="media">
                    <div class="pull-left" href="#">
                        <span class="glyphicon glyphicon-user"></span>
                    </div>
                    <div class="media-body">
                        <h5 class="media-heading"><strong>Step 6:</strong></h5>
                        Completed Process.
           
                    </div>
                </div>
            </li>--%>
                </ol>
            </div>
            <div class="row" id="divResp" style="display: block">
                <div class="col-lg-2">
                    <div class="form-group">
                        <label>ผู้รับผิดชอบ</label>
                        <input type="text" id="txtEmpNo" readonly class="form-control">
                    </div>
                </div>
                <div class="col-lg-3">
                    <div class="form-group">
                        <label>ชื่อ</label>
                        <input type="text" id="txtFirstName" readonly class="form-control">
                    </div>
                </div>
                <div class="col-lg-3">
                    <div class="form-group">
                        <label>นามสกุล</label>
                        <input type="text" id="txtLastName" readonly class="form-control">
                    </div>
                </div>
                <div class="col-lg-2">
                    <div class="form-group">
                        <label>ตำแหน่ง</label>
                        <input type="text" id="txtProsition" readonly class="form-control">
                    </div>
                </div>
                <div class="col-lg-2">
                    <div class="form-group">

                        <img id="imgPic" class="img-responsive" src="../../images/Member/001417 Mana.jpg" width="100" height="50" />
                    </div>
                </div>
            </div>
            <div class="row" id="divReqFAM" style="display: none">
                <div class="col-md-4">
                    <div class="form-group">
                        <label>Request FAM</label>
                        <select id="slFAMReq" class="form-control">
                            <option value="0">--- Please select ---</option>
                            <option value="1">Confirm Return</option>
                            <option value="2">Confirm Return & Send FAM</option>
                        </select>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-md-3" style="text-align: left; font-weight: bold; font-size: 29px">SENDING NUMBER : <span class="badge" style="background-color: #ae1414; color: #ffffff; font-size: 20px" id="countScan">0</span> </div>
                <div class="col-md-6" style="display: none">
                    <input id="txtBarcodeScan" readonly type="text" class="form-control" />
                </div>
                <div class="col-md-3">
                    <button type="button" id="btnConfirm" class="btn btn-primary" style="font-weight: bold"><i class="fa fa-check-circle-o"></i>Confirm Process</button>
                </div>
            </div>

            <div class="row">
                <div class="col-md-12">
                    <table class="table table-striped table-bordered table-hover" style="font-size: 12px">
                        <thead>
                            <tr>
                                <th style="width: 3%"></th>
                                <th>Sending NO</th>
                                <th>PR NO</th>
                                <th>JigCode</th>
                                <th>JigName</th>
                                <th>Model</th>

                                <%--<th>JUDGMENT</th>
                    <th></th>--%>
                            </tr>
                        </thead>
                        <tbody id="tbbeforeRegister">
                        </tbody>
                    </table>

                </div>
            </div> 

        </div>
        <div role="tabpanel" class="tab-pane" id="view">
            <table id="tbSendingRoute" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 11px">
                <thead>
                    <tr>
                        <th style="width: 3%"></th>
                        <th>Tool Name</th>
                        <th>Tool Code</th>
                        <th>Model</th>
                        <th>Type</th>
                        <th>Qty</th>
                        <th>Order By</th>
                        <th>PR</th>
                        <th>PO</th>
                        <th>ControlNo</th>
                        <th>Print By</th>
                        <th>Print Date</th>
                        <th>Send Sending1 By</th>
                        <th>Send Sending1 Date</th>
                        <th>Member Receive By</th>
                        <th>Member Receive Date</th>
                        <th>Admin Receive Sending Return By</th>
                        <th>Admin Receive Sending Return Date</th>
                        <th>Req FAM By</th>
                        <th>Req FAM Date</th>
                        <th>Receive FAM By</th>
                        <th>Receive FAM Date</th>
                        <th>Send Sending2 By</th>
                        <th>Send Sending2 Date</th>
                        <th>Member Receive2 By</th>
                        <th>Member Receive2 Date</th>
                        <th>Completed By</th>
                        <th>Completed Date</th>
                        <th>Status</th>
                    </tr>
                    <tr id="tbl_header1">
                        <th style="width: 3%"></th>
                        <th>Tool Name</th>
                        <th>Tool Code</th>
                        <th>Model</th>
                        <th>Type</th>
                        <th>Qty</th>
                        <th>Order By</th>
                        <th>PR</th>
                        <th>PO</th>
                        <th>ControlNo</th>
                        <th>Print By</th>
                        <th>Print Date</th>
                        <th>Send Sending1 By</th>
                        <th>Send Sending1 Date</th>
                        <th>Member Receive By</th>
                        <th>Member Receive Date</th>
                        <th>Admin Receive Sending Return By</th>
                        <th>Admin Receive Sending Return Date</th>
                        <th>Req FAM By</th>
                        <th>Req FAM Date</th>
                        <th>Receive FAM By</th>
                        <th>Receive FAM Date</th>
                        <th>Send Sending2 By</th>
                        <th>Send Sending2 Date</th>
                        <th>Member Receive2 By</th>
                        <th>Member Receive2 Date</th>
                        <th>Completed By</th>
                        <th>Completed Date</th>
                        <th>Status</th>
                    </tr>
                </thead>


            </table>
        </div>
    </div>


    <style>
        .show-grid [class^=col-] {
            padding-top: 10px;
            padding-bottom: 10px;
            border: 1px solid #ddd;
            border: 1px solid rgba(86,61,124,.2);
            list-style: none;
        }

        .glyphicon {
            margin-top: 5px;
            margin-bottom: 10px;
            font-size: 35px;
        }

        .inactive {
            color: #ccc;
            background-color: #fafafa;
        }

        .active {
            color: #337ab7;
            font-weight: bold;
        }
    </style>



</asp:Content>
