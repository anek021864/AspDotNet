<%@ Page Title="Prepare Jig/Tool" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="PrepareJig.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Design.PrepareJig" %>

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
    <script type="text/javascript" charset="utf-8">


        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode != 46 && charCode > 31
              && (charCode < 48 || charCode > 57))
                return false;

            return true;
        }
        function setWC() {
            $("#ddlDep").empty();
            $("#ddlWC").empty();
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetWC",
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
                    $("#ddlWC").val(sessionStorage.WC);
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setDep(WC) {

            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetDepartment",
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
        function setRevision() {
            $("#ddlRev").empty();
            $("#ddlRev").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            for (var i = 0; i < 100; i++) {
                $("#ddlRev").append('<option value=' + numeral(i).format('00') + '>' + numeral(i).format('00') + '</option>');
            }

        }
        function setRank() {
            $("#ddlRank").empty();
            $("#ddlRank").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            $("#ddlRank").append('<option value=' + "A" + '>' + "A" + '</option>');
            $("#ddlRank").append('<option value=' + "B1" + '>' + "B1" + '</option>');
            $("#ddlRank").append('<option value=' + "B2" + '>' + "B2" + '</option>');
            $("#ddlRank").append('<option value=' + "C" + '>' + "C" + '</option>');


        }
        function setDesigner() {
            var dep = sessionStorage.WC;
            var _data;
            $("#ddlDesigner").empty();
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetDesigner",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlDesigner").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlDesigner").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setSendingCheck() {

            var dep = sessionStorage.WC;
            var _data;
            $("#ddlSendingCheck").empty();
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetCheckRegister",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlSendingCheck").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlSendingCheck").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function getDataJiglist() {
            var _data;
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetDataJiglist",
                data: '{Table: "' + "T_STJIG_JIGLIST" + '",JigCode: "' + $("#txtSearch").val() + '"}',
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
                    $("#modalMsgLoading").modal('toggle');
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    if (_data.length > 0) {
                        $("#detail_jig").css("display", "block");
                        $("#txtJigCode").val(_data[0]["JIG_CODE"]);
                        $("#txtJigName").val(_data[0]["JIG_NAME"]);
                        $("#txtRank").val(_data[0]["JIGRANK"]);
                        $("#txtRev").val(_data[0]["REV"]);

                    }
                    else {
                        $('#terms').focus();
                        toastr.error("ไม่พบข้อมูล Jig/Tool ใน Jiglist !!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                        $("#detail_jig").css("display", "none");
                    }

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });


        }
        function getDataRegisterJig() {
            var _data;
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetDataRegisterSuccess",
                data: '{JigCode: "' + $("#txtSearch").val() + '"}',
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
                    $("#modalMsgLoading").modal('toggle');

                    _data = response.d;
                    _data = $.parseJSON(_data);

                    if (_data.length > 0) {
                        toastr.success("Jig ตัวนี้ลงทะเบียนแล้วครับ !!!", "ข้อความแจ้งเตือนจากระบบ", {
                            "closeButton": false,
                            "debug": false,
                            "newestOnTop": false,
                            "progressBar": true,
                            "positionClass": "toast-top-left",
                            "preventDuplicates": false,
                            "onclick": null,
                            "showDuration": "300",
                            "hideDuration": "1000",
                            "timeOut": "5000",
                            "extendedTimeOut": "1000",
                            "showEasing": "swing",
                            "hideEasing": "linear",
                            "showMethod": "fadeIn",
                            "hideMethod": "fadeOut"

                        });
                    }
                    else {
                        getDataJiglist();
                        $("#btnRegiter").css("display", "block");
                        $("#btnEditRegiter").css("display", "none");
                    }
                    //if (_data.length > 0) {
                    //    $("#detail_jig").css("display", "block");
                    //    $("#txtJigCode").val(_data[0]["JIG_CODE"]);
                    //    $("#txtJigName").val(_data[0]["JIG_NAME"]);

                    //    $("#ddlRank").val(_data[0]["JIGRANK"]);

                    //    $("#ddlRev").val(_data[0]["REV"]);
                    //    $("#txtCatMain").val(_data[0]["CATGORY"]);
                    //    $("#txtCatSub").val(_data[0]["SUB_CATGORY"]);

                    //}
                    //else {
                    //    $('#terms').focus();

                    //    $("#detail_jig").css("display", "none");
                    //}

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });


        }
        function CheckInput() {

            if ($("#txtJigName").val() == "") {
                $("#txtJigName").focus();
                toastr.error("กรุณาป้อน JigName!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            if ($("#txtRank").val() == "") {
                $("#txtRank").focus();
                toastr.error("กรุณาป้อน Rank!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtRev").val() == "") {
                $("#txtRev").focus();
                toastr.error("กรุณาป้อน Revision!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtRev").val().length != 3) {
                $("#txtRev").focus();
                toastr.error("กรุณาป้อน Revision เท่ากับ 3 หลักเท่านั้!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlDesigner").val() == "0") {
                $("#ddlDesigner").focus();
                toastr.error("กรุณาป้อน Designer!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlMAINSUB").val() == "0") {
                $("#ddlMAINSUB").focus();
                toastr.error("กรุณาป้อน MAIN/SUB!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlJigType").val() == "0") {
                $("#ddlJigType").focus();
                toastr.error("กรุณาป้อน Jig Type!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlMain").val() == "0") {
                $("#ddlMain").focus();
                toastr.error("กรุณาป้อน Main/Sub!!!", "ข้อความแจ้งเตือนจากระบบ", {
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



        $(document).ready(function () {

            var wc = '<%=ConfigurationManager.ConnectionStrings["CHT"].ToString() %>'
            if (sessionStorage.Depcode != wc) {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }
            $('body').on('click', '#btnRolback', function () {
                window.location.replace('../../View/Index.aspx');
            });
            $('body').on('click', '#btnSearch', function () {

                setRevision();
                setDesigner();
                setWC();
                setDep($("#ddlWC").val());
                setSendingCheck();
                setRank();

                // getDataJiglist();
                getDataRegisterJig();




                // alert(jiglist);

            });
            $('body').on('click', '#btnRegiter', function () {


                if (!CheckInput()) {
                    return false;
                }

                if ($('#terms').is(':checked')) {
                    var listData = [];
                    var tempData = {};
                    $.extend(tempData, {
                        JIG_NAME: ($("#txtJigName").val()),
                        JIG_CODE: ($("#txtJigCode").val()),
                        REV: ($("#txtRev").val()),
                        JIGRANK: ($("#txtRank").val()),
                        JIGTYPE: ("PDE_JIG"),
                        MAINSUB: (""),
                        DESIGNER: ($("#ddlDesigner").val()),
                        CHECKED: ($("#ddlSendingCheck").val()),
                        DEPCODE: ($("#ddlDep").val()),
                        WCCODE: ($("#ddlWC").val()),
                        PREPARED: sessionStorage.Empno,
                        STATUS: ("Prepared"),
                        CATGORY: (""),
                        SUBCATGORY: ("")
                    });
                    listData.push(tempData)
                    $.ajax({
                        type: "POST",
                        url: "PrepareJig.aspx/AjaxSetRegister",
                        data: "{RegisterJig: " + JSON.stringify(listData) + "}",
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
                            $("#modalMsgLoading").modal('toggle');
                            var _data = response.d;
                            _data = $.parseJSON(_data);

                            if (_data == true) {

                                swal({
                                    title: "ข้อความแจ้งเตือนจากระบบ",
                                    text: "ลงทะเบียนเรียบร้อยแล้วครับ!!!",
                                    type: "success",
                                    dangerMode: true,
                                    confirmButtonClass: "btn-success",
                                    confirmButtonText: "OK"
                                },

                                 function () {

                                     window.location = "../../View/Design/PrepareJig.aspx";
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
                    $("#detail_jig").css("display", "none");
                }
                else {
                    $('#terms').focus();
                    $('#terms').wrap("<span></span>").parent().css({ border: "3px red solid" });
                    toastr.error("กรุณากดปุ่มยอมรับเงือนไข ก่อนลงทะเบียน !!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            $('body').on('click', '#btnEditRegiter', function () {

                if (!CheckInput()) {
                    return false;
                }
                var listData = [];
                if ($('#terms').is(':checked')) {
                    var tempData = {};
                    $.extend(tempData, {
                        JIG_NAME: ($("#txtJigName").val()),
                        JIG_CODE: ($("#txtJigCode").val()),
                        REV: ($("#ddlRev").val()),
                        JIGRANK: ($("#ddlRank").val()),
                        JIGTYPE: ("PDE_JIG"),
                        MAINSUB: ($("#ddlMAINSUB").val()),
                        DESIGNER: ($("#ddlDesigner").val()),
                        CHECKED: ($("#ddlSendingCheck").val()),
                        DEPCODE: ($("#ddlDep").val()),
                        WCCODE: ($("#ddlWC").val()),
                        PREPARED: sessionStorage.Empno,
                        STATUS: ("Prepared"),
                        CATGORY: ($("#txtCatMain").val()),
                        SUBCATGORY: ($("#txtCatSub").val())
                    });

                    $.ajax({
                        type: "POST",
                        url: "PrepareJig.aspx/AjaxUpdateRegister",
                        data: "{RegisterJig: " + JSON.stringify(tempData) + "}",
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
                                swal({
                                    title: "ข้อความแจ้งเตือนจากระบบ",
                                    text: "ลงทะเบียนเรียบร้อยแล้วครับ!!!",
                                    type: "success",
                                    dangerMode: true,
                                    confirmButtonClass: "btn-success",
                                    confirmButtonText: "OK"
                                },

                                function () {

                                    window.location = "../../View/Design/PrepareJig.aspx";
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

                        }

                    });
                    $("#detail_jig").css("display", "none");
                }
                else {
                    $('#terms').focus();
                    toastr.error("กรุณากดยอมรับเงือนไข ก่อนลงทะเบียน!!!", "ข้อความแจ้งเตือนจากระบบ", {
                        "closeButton": false,
                        "debug": false,
                        "newestOnTop": false,
                        "progressBar": true,
                        "positionClass": "toast-bottom-left",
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
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : ลงทะเบียน Jig/Tool จาก Jiglist <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />
    <div id="modalMsgLoading" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-content" style="text-align: center">
                    <br />
                    <img alt="" src="../../images/loading/load.gif" width="250" height="250" />
                    <br />


                </div>
            </div>

        </div>
    </div>
    <div id="modalMsgAccess" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-content" style="text-align: center">
                    <br />
                    <img alt="" src="../../images/Accress/block.png" />
                    <br />
                    <p style="font-weight: bold; color: #8b0707">
                        คุณไม่ได้รับสิทธิ์ เข้าใช้งาน ...
                            <button type="button" id="btnRolback" class="btn btn-danger" data-toggle="modal"><i class="fa fa-registered"></i>&nbsp;กลับสู่หน้าหลัก</button>
                    </p>

                </div>
            </div>

        </div>
    </div>
    <div class="navbar-form navbar-left" role="search">
        <div class="form-group">
            <i class="fa fa-search"></i>
            <input type="text" id="txtSearch" class="form-control" placeholder="Search by Jig Code" style="width: 300px">
        </div>
        <button type="button" id="btnSearch" class="btn btn-primary" data-toggle="modal"><i class="fa fa-search"></i>&nbsp;ค้นหาจาก Jig List Click</button>
    </div>

    <div class="row">
        <div class="col-lg-12">
            <h1 class="page-header"></h1>
        </div>
        <!-- /.col-lg-12 -->
    </div>





    <div class="well form-horizontal " style="display: none" id="detail_jig">
        <fieldset>

            <!-- Form Name -->
            <legend>Detail !!!</legend>

            <!-- Text input-->

            <div class="form-group">
                <label class="col-md-4 control-label">Jig Code</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>

                        <input id="txtJigCode" placeholder="E31 PANEL PCB ASSY JIG" class="form-control" type="text" readonly="readonly">
                    </div>
                </div>
            </div>

            <!-- Text input-->

            <div class="form-group">
                <label class="col-md-4 control-label">Jig Name</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <input id="txtJigName" name="first_name" placeholder="QM4-5163-A01" class="form-control has-error" type="text">
                    </div>
                </div>
            </div>

            <!-- Text input-->
            <div class="form-group">
                <label class="col-md-4 control-label">Rank</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                        <input id="txtRank" placeholder="" class="form-control" type="text">
                    </div>
                </div>
            </div>

            <!-- Text input-->

            <div class="form-group">
                <label class="col-md-4 control-label">Drawing Revision</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                        <input id="txtRev" placeholder="" class="form-control" type="text" onkeypress="return isNumberKey(event)" maxlength="3">
                    </div>
                </div>
            </div>

            <!-- Text input-->

            <div class="form-group">
                <label class="col-md-4 control-label">Designer</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-user"></i></span>

                        <select name="state" class="form-control selectpicker" id="ddlDesigner">
                        </select>

                    </div>
                </div>
            </div>

            <!-- Text input-->

            <div class="form-group">
                <label class="col-md-4 control-label">Regiter By</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="glyphicon glyphicon-home"></i></span>
                        <select name="state" class="form-control selectpicker" id="ddlWC" disabled="disabled">
                        </select>
                        <select name="state" class="form-control selectpicker" id="ddlDep" disabled="disabled">
                        </select>
                    </div>
                </div>
            </div>

            <!-- Select Basic -->

            <div class="form-group">
                <label class="col-md-4 control-label">Sending Check</label>
                <div class="col-md-4 selectContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="glyphicon glyphicon-list"></i></span>
                        <select name="state" id="ddlSendingCheck" class="form-control selectpicker">
                        </select>
                    </div>
                </div>
            </div>



            <!-- radio checks -->
            <div class="form-group">
                <label class="col-md-4 control-label">Do you accept ?</label>
                <div class="col-md-4">
                    <div class="radio">
                        <label>
                            <input type="checkbox" name="hosting" value="yes" id="terms" />
                            ยอมรับเงือนไข และยืนยันข้อมูลการลงทะเบียน
                        </label>

                    </div>

                </div>
            </div>



            <!-- Success message -->
            <div class="alert alert-success" role="alert" id="success_message">Success <i class="glyphicon glyphicon-thumbs-up"></i>Thank you for registering,</div>

            <!-- Button -->
            <div class="form-group">
                <label class="col-md-4 control-label"></label>
                <div class="col-md-6">
                    <button type="button" id="btnRegiter" class="btn btn-primary">ลงทะเบียน <span class="glyphicon glyphicon-send"></span></button>
                </div>

            </div>

        </fieldset>
    </div>






</asp:Content>
