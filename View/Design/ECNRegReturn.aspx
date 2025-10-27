<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ECNRegReturn.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Design.ECNRegReturn" %>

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

    <script src="../../dist/pdf-lib/pdf-lib.min.js"></script>
    <script src="../../dist/pdf-lib/pdf.min.js"></script>
    <script src="../../dist/pdf-lib/pdf.worker.min.js"></script>

    <style>
        .fixed-header {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            background-color: #fff; /* Adjust styles as needed */
            z-index: 10; /* Ensure header stays on top */
        }
    </style>
    <script>

        function setModel() {
            $("#ddlModel").empty();
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "ModifyRegister.aspx/AjaxGetModel",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlModel").append('<option value=' + "0" + '>' + "-- Select --" + '</option>');
                    $.each(_data, function (_data, value) {

                        $("#ddlModel").append('<option value=' + value.MODEL_NAME + '>' + value.MODEL_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                }
            });
        }
        function SetDelay() {

            $.ajax({
                type: "POST",
                url: "ModifyRegister.aspx/AjaxGetDataApproveTime",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    if (parseInt($("#txtDesignTime").val()) == 0) {
                        $("#txt3D").val(0);
                        $("#txt2D").val(0);
                    }
                    else {
                        var AllTime = parseInt($("#txtDesignTime").val()) + parseInt(_data[0]["APPROVE_TIME"]);
                        $("#txt3D").val((AllTime * 70) / 100);
                        $("#txt2D").val((AllTime * 30) / 100);
                    }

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
                url: "PrepareJig.aspx/AjaxGetWC",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlWC").append('<option value=' + "0" + '>' + " Please select " + '</option>');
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
                sync: false,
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
            $("#ddlRev").append('<option value=' + "0" + '>' + "Please select " + '</option>');
            for (var i = 0; i < 100; i++) {
                $("#ddlRev").append('<option value=' + numeral(i).format('00') + '>' + numeral(i).format('00') + '</option>');
            }

        }
        function setRank() {
            $("#ddlRank").empty();
            $("#ddlRank").append('<option value=' + "0" + '>' + "Please select " + '</option>');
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
                sync: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlDesigner").append('<option value=' + "0" + '>' + "Please select " + '</option>');
                    $.each(_data, function (_data, value) {
                        //  $("#ddlDesigner").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');
                        $("#ddlDesigner").append('<option value=' + value.EMPNO + '>' + value.SALUTATION + "  " + value.FIRST_NAME + "  " + value.LAST_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setModifyBy() {
            var dep = sessionStorage.WC;
            var _data;
            $("#ddlDesigner").empty();
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetDesigner",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlModifyBy").append('<option value=' + "0" + '>' + "Please select " + '</option>');
                    $.each(_data, function (_data, value) {
                        // $("#ddlModifyBy").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');

                        $("#ddlModifyBy").append('<option value=' + value.EMPNO + '>' + value.SALUTATION + "  " + value.FIRST_NAME + "  " + value.LAST_NAME + '</option>');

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
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlSendingCheck").append('<option value=' + "0" + '>' + "Please select " + '</option>');
                    $.each(_data, function (_data, value) {
                        //  $("#ddlSendingCheck").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');
                        $("#ddlSendingCheck").append('<option value=' + value.EMPNO + '>' + value.SALUTATION + "  " + value.FIRST_NAME + "  " + value.LAST_NAME + '</option>');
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
        function getDataRegisterJig(JigCode) {



            $.ajax({
                type: "POST",
                url: "ModifyRegister.aspx/AjaxGetDataRegisterSuccess",
                data: '{JigCode: "' + JigCode + '"}',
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

                    _data = response.d;
                    _data = $.parseJSON(_data);


                    if (_data.length > 0) {

                      

                        $("#detail_jig").css("display", "block");
                        $("#txtJigCode").val(_data[0]["JIG_CODE"]);
                        $("#txtJigName").val(_data[0]["JIG_NAME"]);
                        $("#txtRank").val(_data[0]["JIGRANK"]);
                        $("#hdRev").val(_data[0]["REV"]);

                        $("#txtRev").val(_data[0]["REV"]);
                        $("#ddlModel").val(_data[0]["MODEL"]);
                        $("#ddlDesigner").val(_data[0]["CODE_DESIGNER"]);
                        $("#ddlModifyBy").val(_data[0]["MODIFIER"]);
                        $("#ddlSendingCheck").val(_data[0]["CHECK_BY"]);
                        $("#txtComment").val(_data[0]["REMARKCENTER"]);
                        $("#txtComment").val(_data[0]["REMARKCENTER"]);
                        $("#txtEcnDesignCost").val(_data[0]["ECN_DESIGN_COST"]);
                        
                    }
                    else {
                        $('#terms').focus();
                        toastr.error("ไม่พบข้อมูล การลงทะเบียน !!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                    $("#jsGrid").css("display", "none");
                    $("#modalMsgLoading").modal('toggle');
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
                toastr.error("กรุณาป้อน Revision เท่ากับ 3 หลักเท่านั้น!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlModifyBy").val() == "0") {
                $("#ddlModifyBy").focus();
                toastr.error("กรุณาป้อน Modify!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            if ($("#ddlECNCatgory").val() == "0") {
                $("#ddlECNCatgory").focus();
                toastr.error("กรุณาป้อน ECNCatgory!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            //if ($("#txtEcnDesignTime").val() == "") {
            //    $("#txtEcnDesignTime").focus();
            //    toastr.error("กรุณาป้อน DesignTime!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtEcnDesignCost").val() == "") {
                $("#txtEcnDesignCost").focus();
                toastr.error("กรุณาป้อน Cost Making!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlTypeOfAttach").val() == "2") {
                if ($("#ddlTypeOfAttachSubType").val() == "0") {
                    $("#ddlTypeOfAttachSubType").focus();
                    toastr.error("กรุณาป้อน  Sub Type Of Attach!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            }
           
            if ($("#lbStatusPDE063").text() != "[ OK ]") {
                toastr.error("Please select drawing file!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#lbStatusPDE065").text() != "[ OK ]") {
                toastr.error("Please select design review file!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#lbStatusPDE055").text() != "[ OK ]") {
                toastr.error("Please select estimate cost file!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#lbStatusPDE054").text() != "[ OK ]") {
                toastr.error("Please select inspect standrad file!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            if ($("#lbStatusPDE036").text() != "[ OK ]") {
                toastr.error("Please select jig request & specifacation sheet file!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if (!confirm("Are you sure !!!!")) {
                return false;
            }
            return true;

        }
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode != 46 && charCode > 31
                && (charCode < 48 || charCode > 57))
                return false;

            return true;
        }
        function setModel22() {
            $("#ddlModel").empty();
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "ModifyRegister.aspx/AjaxGetModel",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlModel").append('<option value=' + "0" + '>' + "Please select " + '</option>');
                    $.each(_data, function (_data, value) {

                        $("#ddlModel").append('<option value=' + value.MODEL + '>' + value.MODEL + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }

        function setSendingCheckAll() {

            var dep = sessionStorage.Depcode;
            var _data;
            $("#ddlSendingCheck").empty();
            $.ajax({
                type: "POST",
                url: "ModifyRegister.aspx/AjaxGetCheckRegisterAll",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlSendingCheck").append('<option value=' + "0" + '>' + "-- Select --" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlSendingCheck").append('<option value=' + value.EMPNO + '>' + value.POSITION_ID + " " + value.SALUTATION + "  " + value.FIRST_NAME + "  " + value.LAST_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }


        function bindData() {
            setModel();
            setRevision();
            setDesigner();
            setModifyBy();
            setWC();
            setDep($("#ddlWC").val());
            setSendingCheck();
            setRank();
            $.ajax({
                type: "POST",
                url: "ECNRegReturn.aspx/AjaxGetDataReturnRegister",
                data: '{Prepare: "' + sessionStorage.Empno + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $(function () {

                        $("#jsGrid").jsGrid({
                            width: "100%",
                            inserting: false,
                            sorting: true,
                            paging: true,
                            data: _data,
                            pageSize: 10,
                            pageButtonCount: 10,
                            fields: [
                                { name: "JIG_NAME", type: "text", validate: "required", width: "auto", title: "Jig Name" },
                                { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code" },
                                { name: "TYPE_REGISTER", type: "text", width: "auto", title: "Type" },
                                {

                                    itemTemplate: function (value, item) {
                                        var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                                        var $customButton = $(" <button type='button'  onclick='getDataRegisterJig(" + '"' + item.JIG_CODE + '"' + "," + '"' + item.TYPE_REGISTER + '"' + ")' class='btn btn-success btn-sm ' data-toggle='modal' ><i class='fa fa-edit'></i>&nbsp;Edit</button>")
                                            .text(item.Name)


                                        return $result.add($customButton);
                                    }
                                }


                            ]
                        });
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(XMLHttpRequest);
                }
            });
            $("#jsGrid").css("display", "block");
        }


        $(document).ready(function () {
            bindData();
            if (sessionStorage.WC == "N560" || sessionStorage.WC == "5600") {
                $("#lbFileName").text("COVER SHEET FOR  DRAWING DESIGN PDE-063");
                $("#lbStatusPDE065").text("[ NG ]");
                $("#lbStatusPDE065").css("color", "#8b0707");
                $("#lbStatusPDE055").text("[ NG ]");
                $("#lbStatusPDE055").css("color", "#8b0707");
                $("#lbStatusPDE054").text("[ NG ]");
                $("#lbStatusPDE054").css("color", "#8b0707");
                $("#lbStatusPDE036").text("[ NG ]");
                $("#lbStatusPDE036").css("color", "#8b0707");
                $("#lbStatusPDE063").text("[ NG ]");
                $("#lbStatusPDE063").css("color", "#8b0707");

                $("#pde-065").css("display", "block");
                $("#pde-055").css("display", "block");
                $("#pde-054").css("display", "block");
                $("#pde-036").css("display", "block");
            }
            else {
                $("#lbFileName").text(" JIG / MACHINE REGISTER & RANK JUDGEMENT SHEET PDE-041");
                $("#lbStatusPDE065").text("[ OK ]");
                $("#lbStatusPDE065").css("color", "#8b0707");
                $("#lbStatusPDE055").text("[ NG ]");
                $("#lbStatusPDE055").css("color", "#8b0707");
                $("#lbStatusPDE054").text("[ OK ]");
                $("#lbStatusPDE054").css("color", "#07dc18");
                $("#lbStatusPDE036").text("[ OK ]");
                $("#lbStatusPDE036").css("color", "#07dc18");
                $("#lbStatusPDE063").text("[ NG ]");
                $("#lbStatusPDE063").css("color", "#8b0707");
                $("#pde-065").css("display", "none");
                $("#pde-055").css("display", "block");
                $("#pde-054").css("display", "none");
                $("#pde-036").css("display", "none");
            }

            $('body').on('click', '#btnRegiter', function () {

                if (!CheckInput()) {
                    return false;
                }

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
                    SUBCATGORY: (""),
                    MODIFIER: ($("#ddlModifyBy").val()),
                    ECN_CATGORY: ($("#ddlECNCatgory").val()),
                    REASON_ECN: ($("#txtReason").val()),
                    TYPE_REGISTER: "ECN",
                    TYPE_ATTACH: ($("#ddlTypeOfAttach").val()),
                    ECN_DESIGN_TIME: ($("#txtEcnDesignTime").val()),
                    ECN_DESIGN_COST: ($("#txtEcnDesignCost").val()),
                    MODEL: $("#ddlModel").val(),
                    COST3D: $("#txt3D").val(),
                    COST2D: $("#txt2D").val(),
                    DrawingFile: base64Drawing,
                    DesignReviewFile: base64DesignReview,
                    EstimateCostFile: base64EstimateCost,
                    InspectionStandardFile: base64InspectionStandard,
                    RequestSpecSheetFile: base64RequsetSpectSheet
                });

                $.ajax({
                    type: "POST",
                    url: "ModifyRegister.aspx/AjaxUpdateRegister",
                    data: "{RegisterJig: " + JSON.stringify(tempData) + "}",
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
                        if (_data == "true") {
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
                                    window.location = "../../View/Design/ECNRegReturn.aspx";
                                }
                            });
                        }
                        else {
                            toastr.error(_data + "ไม่สามารถ ECN กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            $('body').on('change', '#ddlTypeOfAttach', function () {
                if ($("#ddlTypeOfAttach").val() == "1") {
                    $("#divSubDisignBy").css("display", "none");
                    setSendingCheck();
                    if (sessionStorage.WC == "N560" || sessionStorage.WC == "5600") {
                        $("#lbFileName").text("COVER SHEET FOR  DRAWING DESIGN PDE-063");
                        $("#lbEstimateCostName").text("JIG & TOOL - MACHINE MAKING ESTIMATE COST PDE-055");

                        $("#lbStatusPDE065").text("[ NG ]");
                        $("#lbStatusPDE065").css("color", "#8b0707");
                        $("#lbStatusPDE055").text("[ NG ]");
                        $("#lbStatusPDE055").css("color", "#8b0707");
                        $("#lbStatusPDE054").text("[ NG ]");
                        $("#lbStatusPDE054").css("color", "#8b0707");
                        $("#lbStatusPDE036").text("[ NG ]");
                        $("#lbStatusPDE036").css("color", "#8b0707");
                        $("#lbStatusPDE063").text("[ NG ]");
                        $("#lbStatusPDE063").css("color", "#8b0707");

                        $("#pde-065").css("display", "block");
                        $("#pde-055").css("display", "block");
                        $("#pde-054").css("display", "block");
                        $("#pde-036").css("display", "block");
                    }
                    else {
                        $("#lbFileName").text(" JIG / MACHINE REGISTER & RANK JUDGEMENT SHEET PDE-041");
                        $("#lbEstimateCostName").text("การประเมินราคา USER JIG PDE-059");
                        $("#lbStatusPDE065").text("[ OK ]");
                        $("#lbStatusPDE065").css("color", "#8b0707");
                        $("#lbStatusPDE055").text("[ NG ]");
                        $("#lbStatusPDE055").css("color", "#8b0707");
                        $("#lbStatusPDE054").text("[ OK ]");
                        $("#lbStatusPDE054").css("color", "#07dc18");
                        $("#lbStatusPDE036").text("[ OK ]");
                        $("#lbStatusPDE036").css("color", "#07dc18");
                        $("#lbStatusPDE063").text("[ NG ]");
                        $("#lbStatusPDE063").css("color", "#8b0707");
                        $("#pde-065").css("display", "none");
                        $("#pde-055").css("display", "block");
                        $("#pde-054").css("display", "none");
                        $("#pde-036").css("display", "none");
                    }
                }
                else if ($("#ddlTypeOfAttach").val() == "2") {
                    setSendingCheck();
                    if (sessionStorage.WC == "N560" || sessionStorage.WC == "5600") {
                        $("#lbFileName").text("เอกสารอ้างอิงที่ได้รับจากต่างประเทศ");
                        $("#lbStatusPDE054").text("[ OK ]");
                        $("#lbStatusPDE054").css("color", "#07dc18");
                        $("#lbStatusPDE036").text("[ OK ]");
                        $("#lbStatusPDE036").css("color", "#07dc18");
                        $("#lbStatusPDE065").text("[ OK ]");
                        $("#lbStatusPDE065").css("color", "#07dc18");

                        $("#pde-065").css("display", "none");
                        $("#pde-054").css("display", "none");
                        $("#pde-036").css("display", "none");
                        $("#pde-055").css("display", "block");
                        $("#divSubDisignBy").css("display", "block");
                    }
                    else {
                        $("#pde-065").css("display", "none");
                        $("#pde-055").css("display", "none");
                        $("#pde-054").css("display", "none");
                        $("#pde-036").css("display", "none");
                        $("#divSubDisignBy").css("display", "none");
                    }
                }
                else if ($("#ddlTypeOfAttach").val() == "3") {
                    $("#divSubDisignBy").css("display", "none");
                    setSendingCheckAll();
                    if (sessionStorage.WC == "N560" || sessionStorage.WC == "5600") {
                        $("#lbFileName").text("JIG & TOOL DESIGN SPECIFICATION SHEET PDE-037");
                        $("#lbStatusPDE065").text("[ OK ]");
                        $("#lbStatusPDE065").css("color", "#07dc18");
                        $("#lbStatusPDE055").text("[ NG ]");
                        $("#lbStatusPDE055").css("color", "#8b0707");
                        $("#lbStatusPDE054").text("[ NG ]");
                        $("#lbStatusPDE054").css("color", "#8b0707");
                        $("#lbStatusPDE036").text("[ OK ]");
                        $("#lbStatusPDE036").css("color", "#07dc18");
                        $("#lbStatusPDE063").text("[ NG ]");
                        $("#lbStatusPDE063").css("color", "#8b0707");

                        $("#pde-065").css("display", "none");
                        $("#pde-054").css("display", "block");
                        $("#pde-036").css("display", "none");
                        $("#pde-055").css("display", "block");
                    }
                    else {
                        $("#pde-065").css("display", "none");
                        $("#pde-055").css("display", "none");
                        $("#pde-054").css("display", "none");
                        $("#pde-036").css("display", "none");
                    }
                }
            });

            $('body').on('change', '#ddlTypeOfAttachSubType', function () {
                if ($("#ddlTypeOfAttachSubType").val() == "2") {
                    $("#lbStatusPDE054").text("[ NG ]");
                    $("#lbStatusPDE054").css("color", "#8b0707");
                    $("#pde-054").css("display", "block");

                    $("#lbFileName").text(" DRAWING FROM JAPAN");
                }
                else {
                    $("#lbStatusPDE054").text("[ OK ]");
                    $("#lbStatusPDE054").css("color", "#07dc18");
                    $("#pde-054").css("display", "none");

                    $("#lbFileName").text("PO APPLICATION REQUEST ");
                }

            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System :Return Register Jig/Tool<i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />
    <div id="jsGrid"></div>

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
 
   
    <div class="well form-horizontal " style="display: none" id="detail_jig">
        <fieldset>
            <!-- Form Name -->
            <legend>Please enter correct data.  !!!</legend>
            <!-- Text input-->
            <div class="row">
                <div class="col-md-12">

                    <div class="form-group">

                        <label class="col-md-12">Comment</label>
                        <div class="col-md-12 selectContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-left"></i></span>
                                <textarea class="form-control" id="txtComment" readonly></textarea>
                            </div>
                        </div>
                    </div>


                </div>
                <div class="col-md-5">
                    <div class="form-group">
                        <label class="col-md-12">MODEL</label>
                        <div class="col-md-12 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                                <select id="ddlModel" class="form-control" style="width: 100%">
                                </select>

                            </div>
                        </div>
                    </div>
                    <!-- Text input-->
                    <!-- Text input-->

                    <div class="form-group">
                        <label class="col-md-12">JIG CODE</label>
                        <div class="col-md-12 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>

                                <input id="txtJigCode" placeholder="E31 PANEL PCB ASSY JIG" class="form-control" type="text" readonly="readonly">
                            </div>
                        </div>
                    </div>

                    <!-- Text input-->

                    <div class="form-group">
                        <label class="col-md-12">JIG NAME</label>
                        <div class="col-md-12 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                <input id="txtJigName" name="first_name" placeholder="QM4-5163-A01" class="form-control has-error" type="text">
                            </div>
                        </div>
                    </div>

                    <!-- Text input-->
                    <div class="form-group">
                        <label class="col-md-12">RANK</label>
                        <div class="col-md-6 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-left"></i></span>
                                <input id="txtRank" placeholder="" class="form-control" type="text">
                                <input type="hidden" id="hdRev" />
                            </div>
                        </div>
                    </div>

                    <!-- Text input-->

                    <div class="form-group">
                        <label class="col-md-12">DRAWING REVISION</label>
                        <div class="col-md-6 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                                <input id="txtRev" placeholder="" class="form-control" type="text" onkeypress="return isNumberKey(event)" maxlength="3">
                            </div>
                        </div>
                    </div>

                    <!-- Text input-->

                    <div class="form-group">
                        <label class="col-md-12">DESIGNER</label>
                        <div class="col-md-8 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-user"></i></span>

                                <select name="state" class="form-control selectpicker" id="ddlDesigner">
                                </select>

                            </div>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="col-md-12">MODIFY BY</label>
                        <div class="col-md-12 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-user"></i></span>

                                <select name="state" class="form-control selectpicker" id="ddlModifyBy">
                                </select>

                            </div>
                        </div>
                    </div>

                    <!-- Text input-->
                    <div class="form-group" style="display: none">
                        <label class="col-md-12">Register By</label>
                        <div class="col-md-6 inputGroupContainer">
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
                        <label class="col-md-12">ECN CATEGORY</label>
                        <div class="col-md-6 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-user"></i></span>

                                <select name="state" class="form-control" id="ddlECNCatgory">
                                    <option value="0">Please select </option>
                                    <option value="PDE_DESIGN_MISS">PDE_DESIGN_MISS</option>
                                    <option value="MP_DRAWING_ECN">MP_DRAWING_ECN</option>
                                    <option value="USER_REQUEST">USER_REQUEST</option>
                                </select>

                            </div>
                        </div>
                    </div>
                    <div class="form-group" style="display: none">
                        <label class="col-md-4 control-label">Design Time(Mins)</label>
                        <div class="col-md-4 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                                <input id="txtEcnDesignTime" placeholder="" class="form-control" type="text" onkeypress="return isNumberKey(event)" onkeyup="SetDelay(event);">
                                <span class="input-group-addon"><i>3D</i></span>
                                <input id="txt3D" class="form-control" style="width: 100%" readonly />
                                <span class="input-group-addon"><i>2D</i></span>
                                <input id="txt2D" class="form-control" style="width: 100%" readonly />

                            </div>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-md-12">ESTIMATE COST MAKING(KB)</label>
                        <div class="col-md-8 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                                <input id="txtEcnDesignCost" placeholder="" class="form-control" type="text" onkeypress="return isNumberKey(event)">
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-md-7">

                    <div class="form-group">
                        <label class="col-md-12">DESIGN BY</label>
                        <div class="col-md-12 selectContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                <select id="ddlTypeOfAttach" class="form-control" style="width: 50%">
                                    <option selected value="0">-- Select --</option>
                                    <option value="1">Drawing By CHT</option>
                                    <option value="2">Drawing By Oversea</option>
                                    <option value="3">Drawing By Supplier</option>
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="form-group" id="divSubDisignBy" style="display: none">
                        <label class="col-md-12">SUB DESIGN BY</label>
                        <div class="col-md-6 selectContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                <select id="ddlTypeOfAttachSubType" class="form-control">
                                    <option value="0">-- Select --</option>
                                    <option value="1">KD</option>
                                    <option value="2">LPS</option>
                                </select>
                            </div>


                        </div>

                    </div>
                    <div class="form-group" style="display: none">
                        <label class="col-md-4 control-label">Reason of ECN</label>
                        <div class="col-md-6 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                <textarea id="txtReason" class="form-control"></textarea>
                            </div>
                        </div>
                    </div>
                    <div class="form-group" id="pde-063">
                        &nbsp;&nbsp;&nbsp;<label id="lbFileName">COVER SHEET FOR  DRAWING DESIGN PDE-063 </label>
                        <i class="fa fa-check-circle" id="lbStatusPDE063" style="color: #8b0707">[ NG ] </i>
                        <div class="col-md-12 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                <input id="filePDE-063" type="file" class="form-control" accept=".pdf" />

                            </div>


                        </div>
                    </div>
                    <div class="form-group" id="pde-065">
                        <label class="col-md-12">DESIGN REVIEW SHEET PDE-065 <i class="fa fa-check-circle" id="lbStatusPDE065" style="color: #8b0707">[ NG ]</i></label>
                        <div class="col-md-12 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                <input style="width: 100%" id="filePDE-065" type="file" class="form-control" accept=".pdf" />
                            </div>
                        </div>
                    </div>
                    <div class="form-group" id="pde-055">
                        <label class="col-md-12">JIG & TOOL - MACHINE MAKING ESTIMATE COST PDE-055 <i class="fa fa-check-circle" id="lbStatusPDE055" style="color: #8b0707">[ NG ] </i></label>
                        <div class="col-md-12 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                <input style="width: 100%" id="filePDE-055" type="file" class="form-control" accept=".pdf" />
                            </div>
                        </div>
                    </div>
                    <div class="form-group" id="pde-054">
                        <label class="col-md-12">INSPECTION STANDARD PDE-054 <i class="fa fa-check-circle" id="lbStatusPDE054" style="color: #8b0707">[ NG ] </i></label>
                        <div class="col-md-12 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                <input style="width: 100%" id="file-pde-054" type="file" class="form-control" accept=".pdf" />
                            </div>
                        </div>
                    </div>
                    <div class="form-group" id="pde-036">
                        <label class="col-md-12">JIG REQUEST & SPECIFICATION SHEET PDE-036 <i class="fa fa-check-circle" id="lbStatusPDE036" style="color: #8b0707">[ NG ] </i></label>
                        <div class="col-md-12 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                <input style="width: 100%" id="file-pde-036" type="file" class="form-control" accept=".pdf" onchange="PDFLoad(this,'img');" />
                            </div>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-md-12">SEND TO CHECK</label>
                        <div class="col-md-8 selectContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="glyphicon glyphicon-list"></i></span>
                                <select name="state" id="ddlSendingCheck" class="form-control selectpicker">
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-md-12">..</label>
                        <button type="button" id="btnRegiter" class="btn btn-primary"><i class="fa fa-save"></i>ENGINEERING CHANGE NOTICE (ECN)</button>
                        <button type="button" id="btnCancel" class="btn btn-default"><i class="fa fa-ban"></i>CANCEL </button>

                    </div>

                </div>
            </div>
            <!-- Success message -->
            <div class="alert alert-success" role="alert" id="success_message">---> <i class="glyphicon glyphicon-thumbs-up"></i>Please check data before click button Engineering Change Notice</div>
        </fieldset>
    </div>

    <div class="modal fade" id="modalPDE-063" data-backdrop="static" data-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" style="width: 90%;">
            <div class="modal-content" style="height: 900px; overflow-y: auto">
                <div class="modal-header fixed-header">
                    <%-- <h5 class="modal-title" id="staticBackdropLabel">Modal title</h5>--%>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>

                    <div class="col-12">
                        <div style="display: inline-block;">
                            <button id="first" type="button" class="col-2 btn btn-default"><i class="fa fa-angle-left">1</i></button>
                            <button id="prev" type="button" class="col-2 btn btn-default"><i class="fa fa-angle-double-left"></i></button>
                            <button id="next" type="button" class="col-2 btn btn-default"><i class="fa fa-angle-double-right"></i></button>

                            &nbsp; &nbsp;
    <span>Page: <span id="page_num"></span>/ <span id="page_count"></span></span>

                            <select id="selZoom" class="btn btn-default">
                                <option value="1">50%</option>
                                <option selected value="1.5">100%</option>
                                <option value="2">125%</option>
                                <option value="3">150%</option>
                            </select>
                            <select id="selMode" class="btn btn-warning">
                                <option value="0">Signature</option>
                                <option value="1">Comment</option>

                            </select>
                            <button id="btnExport" type="button" class="btn btn-default" onclick="ExportPDF();"><i class="fa fa-file-pdf-o"></i>Export</button>



                            <img style="cursor: pointer" id="im-sm" src="../../content/FilePicture/original-stamp.png" width="40" height="40" alt="Click me!" onclick="imSmall()" />
                            <img style="cursor: pointer" id="im-md" src="../../content/FilePicture/original-stamp.png" width="60" height="60" alt="Click me!" onclick="imMid()" />
                            <img style="cursor: pointer" id="im-big" src="../../content/FilePicture/original-stamp.png" width="100" height="100" alt="Click me!" onclick="imBig()" />


                        </div>
                    </div>


                    <div class="form-group">
                        <label for="favcolor">Select your favorite color:</label>
                        <input type="color" onchange="printColor(event)" value="#000000">

                        <label>Font size:</label>
                        <select id="selFontSize" class="btn btn-default">
                            <option value="7">7</option>
                            <option value="10">10</option>
                            <option value="12">12</option>
                            <option value="14">13</option>
                            <option value="16">16</option>
                        </select>
                    </div>



                    <textarea type="text" id="txtCommentFile" class="form-control" style="width: 40%" placeholder="Comment"></textarea>

                </div>
                <div class="modal-body" style="margin-top: 250px">
                    <canvas id="myCanvas" style="border: solid; border-block-color: #000000; cursor: crosshair"></canvas>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                    <button id="save" type="button" class="btn btn-primary"><i class="fa fa-save"></i>Save</button>
                </div>
            </div>
        </div>
    </div>

    <script src="../../js/register/register.js"></script>
</asp:Content>
