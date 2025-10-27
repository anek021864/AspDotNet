<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="UserRegister.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.UserRegister.UserRegister" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="../../Scripts/jquery-3.2.1.min.js"></script>
    <script src="../../Scripts/toastr.min.js"></script>
    <script src="../../Scripts/toastr.js"></script>
    <script src="../../Scripts/numeral.min.js"></script>
    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />
    <script type="text/javascript" charset="utf-8">
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode != 46 && charCode > 31
              && (charCode < 48 || charCode > 57))
                return false;

            return true;
        }
        function setModel() {
            $("#ddlModel").empty();
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "Register.aspx/AjaxGetModel",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlModel").append('<option value=' + "0" + '>' + "-- Select --" + '</option>');
                    $.each(_data, function (_data, value) {

                        $("#ddlModel").append('<option value=' + value.MODEL + '>' + value.MODEL + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setRevision() {
            $("#ddlRev").empty();
            $("#ddlRev").append('<option value=' + "0" + '>' + "-- Select --" + '</option>');
            for (var i = 0; i < 100; i++) {
                $("#ddlRev").append('<option value=' + numeral(i).format('00') + '>' + numeral(i).format('00') + '</option>');
            }

        }
        function setDesigner() {
            var dep = sessionStorage.WC;
            var _data;
            $("#ddlDesigner").empty();
            $.ajax({
                type: "POST",
                url: "Register.aspx/AjaxGetDesigner",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlDesigner").append('<option value=' + "0" + '>' + "-- Select --" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlDesigner").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');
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
                url: "Register.aspx/AjaxGetWC",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlWC").append('<option value=' + "0" + '>' + "-- Select --" + '</option>');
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
                url: "Register.aspx/AjaxGetDepartment",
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

            var dep = sessionStorage.WC;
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
                    $("#ddlSendingCheck").append('<option value=' + "0" + '>' + "-- Select --" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlSendingCheck").append('<option value=' + value.EMPNO + '>' + value.SALUTATION + "  " + value.FIRST_NAME + "  " +value.LAST_NAME+ '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function CheckInput() {
            if ($("#ddlModel").val() == "0") {
                $("#ddlModel").focus();
                toastr.error("กรุณาป้อน Model!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtJigCode").val().indexOf(" ") > -1) {
                $("#txtJigCode").focus();
                toastr.error("JigCode ห้ามมีช่องว่าง!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtJigCode").val().length > 20) {
                $("#txtJigCode").focus();
                toastr.error("ความยาว JigCode ต้องไม่เกิน 20 ตัวอักษร!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlRank").val() == "0") {
                $("#ddlRank").focus();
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
                toastr.error("กรุณาป้อน Jig Compo!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlTypeOfProduct").val() == "0") {
                $("#ddlTypeOfProduct").focus();
                toastr.error("กรุณาป้อน Type Of Product!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtDesignTime").val() == "") {
                $("#txtDesignTime").focus();
                toastr.error("กรุณาป้อน  DesignTime!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtESTCost").val() == "") {
                $("#txtESTCost").focus();
                toastr.error("กรุณาป้อน  ESTCost!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlTypeOfAttach").val() == "0") {
                $("#ddlTypeOfAttach").focus();
                toastr.error("กรุณาป้อน  Type Of Attach!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            //if ($("#ddlPhaseRequest").val() == "0") {
            //    $("#ddlPhaseRequest").focus();
            //    toastr.error("กรุณาป้อน   Phase Request!!", "ข้อความแจ้งเตือนจากระบบ", {
            //        "closeButton": false,
            //        "debug": false,
            //        "newestOnTop": false,
            //        "progressBar": true,
            //        "positionClass": "toast-top-left",
            //        "preventDuplicates": false,
            //        "onclick": null,
            //        "showDuration": "300",
            //        "hideDuration": "1000",
            //        "timeOut": "3000",
            //        "extendedTimeOut": "1000",
            //        "showEasing": "swing",
            //        "hideEasing": "linear",
            //        "showMethod": "fadeIn",
            //        "hideMethod": "fadeOut"

            //    });
            //    return false;
            //}
            //if ($("#txtReason").val() == "") {
            //    $("#txtReason").focus();
            //    toastr.error("กรุณาป้อน  Reason!!!", "ข้อความแจ้งเตือนจากระบบ", {
            //        "closeButton": false,
            //        "debug": false,
            //        "newestOnTop": false,
            //        "progressBar": true,
            //        "positionClass": "toast-top-left",
            //        "preventDuplicates": false,
            //        "onclick": null,
            //        "showDuration": "300",
            //        "hideDuration": "1000",
            //        "timeOut": "3000",
            //        "extendedTimeOut": "1000",
            //        "showEasing": "swing",
            //        "hideEasing": "linear",
            //        "showMethod": "fadeIn",
            //        "hideMethod": "fadeOut"

            //    });
            //    return false;
            //}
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

            if (!confirm("Are you sure !!!!")) {
                return false;
            }

            //if ($('#terms').is(':checked')==false) {
            //    $('#terms').focus();
            //    $('#terms').wrap("<span></span>").parent().css({ border: "3px red solid" });
            //    toastr.error("กรุณากดปุ่มยอมรับเงือนไข ก่อนลงทะเบียน !!!", "ข้อความแจ้งเตือนจากระบบ", {
            //        "closeButton": false,
            //        "debug": false,
            //        "newestOnTop": false,
            //        "progressBar": true,
            //        "positionClass": "toast-top-left",
            //        "preventDuplicates": false,
            //        "onclick": null,
            //        "showDuration": "300",
            //        "hideDuration": "1000",
            //        "timeOut": "3000",
            //        "extendedTimeOut": "1000",
            //        "showEasing": "swing",
            //        "hideEasing": "linear",
            //        "showMethod": "fadeIn",
            //        "hideMethod": "fadeOut"

            //    });
            //    return false;
            //}
            return true;

        }
        function CheckRegisterReplete() {
            var cc = true;;
            $.ajax({
                type: "POST",
                url: "Register.aspx/AjaxGetCheckRepleteRegister",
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
        function SetDelay() {

            $.ajax({
                type: "POST",
                url: "Register.aspx/AjaxGetDataApproveTime",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    var AllTime = parseInt($("#txtDesignTime").val()) + parseInt(_data[0]["APPROVE_TIME"]);
                    $("#txt3D").val((AllTime * 70) / 100);
                    $("#txt2D").val((AllTime * 30) / 100);
                    
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

           
        }
        $(document).ready(function () {
            setModel();
            setDesigner();
            setWC();
            setDep($("#ddlWC").val());
            setSendingCheck();
            $("#txtJigCode").val("");
            $("#txtJigName").val("");
            $("#txtRev").val("");

            $('body').on('change', '#ddlTypeOfAttach', function () {
                if ($("#ddlTypeOfAttach").val() == "1") {
                   // $("#txtESTCost").prop('disabled', false);
                    $("#txtDesignTime").prop('disabled', false);
                }
                else {
                    $("#txt3D").val("0");
                    $("#txt2D").val("0");
                    //$("#txtESTCost").prop('disabled', true);
                    //$("#txtESTCost").val("0");
                    $("#txtDesignTime").prop('disabled', true);
                    $("#txtDesignTime").val("0");
                   
                }
            });

            $('body').on('change', '#ddlWC', function () {
                $("#ddlDep").empty();
                $("#ddlDep").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                setDep($("#ddlWC").val());
            });
            $('body').on('click', '#btnShowmodel', function () {

                //    setRevision();
                setDesigner();
                setWC();
                setDep($("#ddlWC").val());
                setSendingCheck();

                $("#txtJigCode").val("");
                $("#txtJigName").val("");
                $("#txtRev").val("");


                $('#modalRes').modal();
            });
            $('body').on('click', '#btnSaveRegis', function () {
                if (!CheckInput()) {
                    return false;
                }
                var listData = [];
                for (var r = 0; r < 1; r++) {
                    var tempData = {};
                    $.extend(tempData, {
                        JIG_NAME: $("#txtJigName").val(),
                        JIG_CODE: $("#txtJigCode").val(),
                        REV: $("#txtRev").val(),
                        JIGRANK: $("#ddlRank").val(),
                        DEPCODE: $("#ddlDep").val(),
                        JIGTYPE: $("#ddlJigType").val(),
                        MAINSUB: $("#ddlMain").val(),
                        DESIGNER: $("#ddlDesigner").val(),
                        CHECKED: $("#ddlSendingCheck").val(),
                        WCCODE: $("#ddlWC").val(),
                        PREPARED: sessionStorage.Empno,
                        STATUS: ("Prepared"),
                        CATGORY: ("Current"),
                        SUBCATGORY: ("Current"),
                        JIG_COMBO: $("#ddlMain").val(),
                        TYPE_PRODUCT: $("#ddlTypeOfProduct").val(),
                        DESIGN_TIME: $("#txtDesignTime").val(),
                        DESIGN_COST: $("#txtESTCost").val(),
                        TYPE_ATTACH: $("#ddlTypeOfAttach").val(),
                        PHASE_REQUEST: $("#ddlPhaseRequest").val(),
                        REASON_REQUEST: $("#txtReason").val(),
                        ECN_CATGORY: "",
                        REASON_ECN: "",
                        TYPE_REGISTER: "NewDesign",
                        ECN_DESIGN_TIME: "",
                        ECN_DESIGN_COST: "",
                        MODEL: $("#ddlModel").val(),
                        COST3D: $("#txt3D").val(),
                        COST2D: $("#txt2D").val()
                    });
                    listData.push(tempData)
                }


                $.ajax({
                    type: "POST",
                    url: "Register.aspx/AjaxGetCheckRepleteRegister",
                    data: '{JIG_CODE: "' + $("#txtJigCode").val() + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    async: false,
                    success: function (response) {
                        _data = response.d;
                        _data = $.parseJSON(_data);

                        if (_data.length > 0) {
                            cc = false;
                            alert("Jig ตัวนี้ลงทะเบียนแล้วครับ !!!");
                            $("#txtJigCode").focus(); 
                   

                        }
                        else {
                            $.ajax({
                                type: "POST",
                                url: "Register.aspx/AjaxSetRegister",
                                data: "{RegisterJig: " + JSON.stringify(listData) + "}",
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
                                    // _data = $.parseJSON(_data);

                                    if (_data == "OK") {
                                        alert("Register Success !!!!");
                                        window.location = "../../View/RegisterJig/Register.aspx";
                                    }
                                    else {
                                        alert(_data);
                                    }
                                },
                                error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                                    alert(errorThrown);
                                }
                            });
                        }

                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });


              

            });
            $('body').on('click', '#btnRegister', function () {
                var test = CheckRegisterReplete();

                if (!test) {
                    return false;
                }
                if (!CheckInput()) {
                    return false;
                }

                var listData = [];
                var table = document.getElementById('tbbeforeRegister');
                var CheckReplete = false;
                for (var r = 0, n = table.rows.length; r < n; r++) {

                    if (table.rows[r].cells[1].innerHTML == $('#txtJigCode').val()) {
                        CheckReplete = true;
                    }

                }


                if (!CheckReplete) {
                    var result = "";

                    result += "<tr>";
                    result += "<td></td>";
                    result += "<td>" + $('#txtJigCode').val().trim() + "</td>";
                    result += "<td>" + $('#txtJigName').val().trim() + "</td>";
                    result += "<td>" + $('#txtRev').val() + "</td>";
                    result += "<td>" + $('#ddlRank').val() + "</td>";
                    result += "<td>" + $('#ddlWC').val() + "</td>";
                    result += "<td>" + $('#ddlDep').val() + "</td>";
                    result += "<td>" + $('#ddlJigType').val() + "</td>";
                    result += "<td>" + $('#ddlMain').val() + "</td>";
                    result += "<td>" + $('#ddlDesigner').val() + "</td>";
                    result += "<td>" + $('#ddlSendingCheck').val() + "</td>";
                    result += "</tr>";

                    $("#modalRes").modal('toggle');

                    $("#tbbeforeRegister").append(result);
                }
                else {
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






                //$.ajax({
                //    type: "POST",
                //    url: "Register.aspx/AjaxSearchDatePageStock",
                //    data: "{RegisterJig: " + JSON.stringify(RegisterJig) + "}",
                //    contentType: "application/json; charset=utf-8",
                //    dataType: "json",
                //    success: function (response) {
                //        $("#modalRes").modal('toggle');

                //        $("#modalMsg").modal();
                //    },
                //    error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                //        if (XMLHttpRequest.responseJSON == undefined) {
                //            if (XMLHttpRequest.statusText == 'timeout') {
                //                result = [false, 'มีการโหลดข้อมูลที่ใช้เวลานาน \r\n' + url + ' \r\n' + XMLHttpRequest.statusText + ' ( Status : ' + XMLHttpRequest.status + ' )'];
                //            } else if (XMLHttpRequest.statusText == 'NetworkError') {
                //                result = [false, 'NetworkError'];
                //            } else {
                //                result = [false, url + ' \r\n' + XMLHttpRequest.statusText + ' ( Status : ' + XMLHttpRequest.status + ' )'];
                //            }
                //        } else if (XMLHttpRequest.responseJSON.Message != undefined)
                //            result = [false, url + ' \r\n' + XMLHttpRequest.responseJSON.Message];
                //    }

                //});


            });
        });

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Register (New Design) <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(51,122,183,1) 44%, rgba(0,212,255,0) 100%);"></div>
    <br />
    <%-- <span class="animated bounceInLeft">หากต้องการลงทะเบียน  กรุณา Click&nbsp;&nbsp;<span class="fa fa-angle-double-right"></span>&nbsp;&nbsp;&nbsp;<span class="fa fa-angle-double-right"></span></span>
    <button type="button" id="btnShowmodel" class="btn btn-primary" data-toggle="modal"><i class="fa fa-registered"></i>&nbspRegister Click</button>
    <br />
    <br />
    <div style="width: 100%; height: 5px; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(51,122,183,1) 44%, rgba(0,212,255,0) 100%);"></div>--%>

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

    <div id="modalMsgLoading" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-content" style="text-align: center">
                    <br />
                    <img alt="" src="../../images/loading/Preloader_1.gif" width="50" height="50" />
                    <br />
                    <p style="font-weight: bold; color: #8b0707">กรุณารอ...</p>

                </div>
            </div>

        </div>
    </div>

    <div id="modalRes" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <%--<div class="modal-dialog modal-lg">
            <div class="modal-content">

                <div class="modal-content">
                    <div class="modal-header " style="font-weight: bold; font-size: x-large">
                        กรุณากรอกข้อมูลให้ถูกต้อง และครบถ้วน !!!
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">


                        <div class="form-horizontal ">
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-3 control-label">JigCode :</label>
                                <div class="col-sm-9">
                                    <input id="txtJigCode" type="text" class="form-control" placeholder="กรอก JigCode" />

                                </div>
                            </div>

                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-3 control-label">JigName :</label>
                                <div class="col-sm-9">
                                    <input id="txtJigName" type="text" class="form-control" placeholder="กรอก JigName" />

                                </div>
                            </div>

                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-3 control-label">Revision :</label>
                                <div class="col-sm-9">

                                    <input id="txtRev" type="text" class="form-control" onkeypress="return isNumberKey(event)" placeholder="XXX" style="width: 30%" maxlength="3" />
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-3 control-label">Designer :</label>
                                <div class="col-sm-9">
                                    <select id="ddlDesigner" class="form-control btn btn-default" style="width: 30%">
                                    </select>

                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-3 control-label">Rank :</label>
                                <div class="col-sm-9">
                                    <select id="ddlRank" class="form-control btn btn-default" style="width: 20%">
                                        <option value="0">กรุณาเลือก</option>
                                        <option>A</option>
                                        <option>B1</option>
                                        <option>B2</option>
                                        <option>C</option>
                                    </select>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-3 control-label">WC :</label>
                                <div class="col-sm-9">
                                    <select id="ddlWC" class="form-control btn btn-default" style="width: 30%" disabled="disabled">
                                    </select>
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-3 control-label">Dept :</label>
                                <div class="col-sm-9">
                                    <select id="ddlDep" class="form-control btn btn-default" style="width: 30%" disabled="disabled">
                                    </select>

                                </div>
                            </div>

                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-3 control-label">Type Of Jig :</label>
                                <div class="col-sm-9">
                                    <select id="ddlJigType" class="form-control btn btn-default" style="width: 40%">
                                        <option value="0">กรุณาเลือก</option>
                                        <option>INS_JIG</option>
                                        <option>CAMERA</option>
                                        <option>FA_MACHINE</option>
                                        <option>INS_JIG</option>
                                        <option>LINE_JIG</option>
                                        <option>MOLD_JIG</option>
                                        <option>PCB_JIG</option>
                                        <option>PWB_JIG</option>
                                    </select>

                                </div>
                            </div>

                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-3 control-label">Jig Compo M, E, S :</label>
                                <div class="col-sm-9">
                                    <select id="ddlMain" class="form-control btn btn-default" style="width: 20%">
                                        <option value="0">กรุณาเลือก</option>
                                        <option>M</option>
                                        <option>E</option>
                                        <option>S</option>
                                    </select>

                                </div>
                            </div>
                             <div class="form-group">
                                <label for="inputEmail3" class="col-sm-3 control-label">Type of Product :</label>
                                <div class="col-sm-9">
                                    <select id="ddlTypeOfProduct" class="form-control btn btn-default" style="width: 20%">
                                        <option value="0">กรุณาเลือก</option>
                                        <option>New_Model</option>
                                        <option>Minor_Change</option>
                                        <option>Current_Model</option>
                                    </select>

                                </div>
                            </div>
                             <div class="form-group">
                                <label for="inputEmail3" class="col-sm-3 control-label">Design Time(Mins) :</label>
                                <div class="col-sm-9">

                                    <input id="txtDesignTime" type="text" class="form-control" onkeypress="return isNumberKey(event)" placeholder="100" style="width: 30%"   />
                                </div>
                            </div>
                              <div class="form-group">
                                <label for="inputEmail3" class="col-sm-3 control-label">EST.Cost Design(KB) :</label>
                                <div class="col-sm-9">

                                    <input id="txtESTCost" type="text" class="form-control" onkeypress="return isNumberKey(event)" placeholder="100" style="width: 30%"   />
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-3 control-label">Type Attach :</label>
                                <div class="col-sm-9">
                                    <select id="ddlTypeOfAttach" class="form-control btn btn-default" style="width: 20%">
                                        <option value="0">กรุณาเลือก</option>
                                        <option value="1">Drawing CHT</option>
                                        <option value="2">Drawing Japan/CVN</option>
                                        <option value="3">Spec Sheet</option>
                                    </select>

                                </div>
                            </div>
                              <div class="form-group">
                                <label for="inputEmail3" class="col-sm-3 control-label">Phase Request:</label>
                                <div class="col-sm-9">
                                    <select id="ddlPhaseRequest" class="form-control btn btn-default" style="width: 20%">
                                        <option value="0">กรุณาเลือก</option>
                                        <option>Try'0</option>
                                        <option>MT-1</option>
                                        <option>MT-2</option>
                                        <option>MP</option>
                                    </select>

                                </div>
                            </div>
                             <div class="form-group">
                                <label for="inputEmail3" class="col-sm-3 control-label">Reason of Request :</label>
                                <div class="col-sm-9">
                                    <textarea id="txtReason"  class="form-control" ></textarea>
                                    
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-3 control-label">Sending Check :</label>
                                <div class="col-sm-9">
                                    <select id="ddlSendingCheck" class="form-control btn btn-default" style="width: 40%">
                                    </select>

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

        </div>--%>
    </div>

    <div class="well form-horizontal " id="detail_jig">
        <fieldset>

            <!-- Form Name -->
            <legend>Please enter correct data.  !!!</legend>


            <!-- Text input-->
            <div class="form-group">
                <label class="col-md-4 control-label">Model</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                        <select id="ddlModel" class="form-control btn btn-default" style="width: 100%">
                        </select>

                    </div>
                </div>
            </div>
            <!-- Text input-->

            <div class="form-group">
                <label class="col-md-4 control-label">Jig Code</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <input id="txtJigCode" type="text" class="form-control" placeholder="Input JigCode" />
                    </div>
                </div>
            </div>

            <!-- Text input-->

            <div class="form-group">
                <label class="col-md-4 control-label">Jig Name</label>
                <div class="col-md-6 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <input id="txtJigName" type="text" class="form-control" placeholder="Input JigName" />
                    </div>
                </div>
            </div>

            <!-- Text input-->
            <div class="form-group">
                <label class="col-md-4 control-label">Revision</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                        <input id="txtRev" type="text" class="form-control" onkeypress="return isNumberKey(event)" placeholder="001" style="width: 30%" maxlength="3" />

                    </div>
                </div>
            </div>


            <!-- Text input-->
            <div class="form-group">
                <label class="col-md-4 control-label">Designer</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                        <select id="ddlDesigner" class="form-control btn btn-default" style="width: 50%">
                        </select>

                    </div>
                </div>
            </div>

            <!-- Text input-->

            <div class="form-group">
                <label class="col-md-4 control-label">Rank</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                        <select id="ddlRank" class="form-control btn btn-default" style="width: 40%">
                            <option value="0">-- Select --</option>
                            <option>A</option>
                            <option>B1</option>
                            <option>B2</option>
                            <option>C</option>
                        </select>

                    </div>
                </div>
            </div>

            <!-- Text input-->
            <div class="form-group" style="display: none">
                <label class="col-md-4 control-label">Register By</label>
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

            <div class="form-group">
                <label class="col-md-4 control-label">Type Of Jig</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-user"></i></span>

                        <select id="ddlJigType" class="form-control btn btn-default" style="width: 40%">
                            <option value="0">-- Select --</option>
                            <option value="INS_JIG">INS_JIG</option>
                            <option value="CAMERA">CAMERA</option>
                            <option value="FA_MACHINE">FA_MACHINE</option>
                            <option value="LINE_JIG">LINE_JIG</option>
                            <option value="MOLD_JIG">MOLD_JIG</option>
                            <option value="PCB_JIG">PCB_JIG</option>
                            <option value="PWB_JIG">PWB_JIG</option>
                            <option value="AGV">AGV</option>
                            <option value="SECOND_PROCESS">SECOND_PROCESS</option>
                        </select>

                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">Jig Combo M, E </label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-pencil"></i></span>

                        <select id="ddlMain" class="form-control btn btn-default" style="width: 40%">
                            <option value="0">-- Select --</option>
                            <option value="M">M</option>
                            <option value="E">E</option>
                        </select>

                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">Type of Product</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                        <select id="ddlTypeOfProduct" class="form-control btn btn-default" style="width: 50%">
                            <option value="0">-- Select --</option>
                            <option value="New_Model">New_Model</option>
                            <option value="Minor_Change">Minor_Change</option>
                            <option value="Current_Model">Current_Model</option>
                        </select>


                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">Design By</label>
                <div class="col-md-6 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <select id="ddlTypeOfAttach" class="form-control btn btn-default" style="width: 50%">
                            <option value="0">-- Select --</option>
                            <option value="1">Drawing_CHT</option>
                            <option value="2">Drawing_Japan_CVN</option>
                            <option value="3">Spec_Sheet [Supplier Design ]</option>
                        </select>
                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">Design Time(Mins)</label>
                <div class="col-md-6 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <input id="txtDesignTime" type="text" class="form-control" onkeypress="return isNumberKey(event)" onkeyup="SetDelay(event);" placeholder="100" style="width: 100%" />
                        <span class="input-group-addon"><i>3D</i></span>
                        <input id="txt3D" class="form-control" style="width: 100%" readonly />
                        <span class="input-group-addon"><i>2D</i></span>
                        <input id="txt2D" class="form-control" style="width: 100%" readonly />
                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">EST.Cost Making(KB)</label>
                <div class="col-md-6 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <input id="txtESTCost" type="text" class="form-control" onkeypress="return isNumberKey(event)" placeholder="100" style="width: 20%" />

                    </div>
                </div>
            </div>

            <div class="form-group" style="display: none">
                <label class="col-md-4 control-label">Phase Request</label>
                <div class="col-md-6 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <select id="ddlPhaseRequest" class="form-control btn btn-default" style="width: 50%">
                            <option selected value="0">กรุณาเลือก</option>
                            <option>Try0</option>
                            <option>MT1</option>
                            <option>MT2</option>
                            <option>MP</option>
                        </select>
                    </div>
                </div>
            </div>
            <div class="form-group" style="display: none">
                <label class="col-md-4 control-label">Reason of Request</label>
                <div class="col-md-6 inputGroupContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                        <textarea id="txtReason" class="form-control">-</textarea>
                    </div>
                </div>
            </div>
            <div class="form-group">
                <label class="col-md-4 control-label">Send to J3Up check</label>
                <div class="col-md-6 selectContainer">
                    <div class="input-group">
                        <span class="input-group-addon"><i class="glyphicon glyphicon-list"></i></span>
                        <select name="state" id="ddlSendingCheck" class="form-control selectpicker">
                        </select>
                    </div>
                </div>
            </div>



            <!-- radio checks -->
            <div class="form-group" style="display: none">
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
            <div class="alert alert-success" role="alert" id="success_message">---> <i class="glyphicon glyphicon-thumbs-up"></i>Please check data before click button Register</div>

            <!-- Button -->
            <div class="form-group">
                <label class="col-md-4 control-label"></label>
                <div class="col-md-6">
                    <button type="button" id="btnSaveRegis" class="btn btn-primary">Register <span class="glyphicon glyphicon-send"></span></button>
                </div>

            </div>

        </fieldset>
    </div>

</asp:Content>
