<%@ Page Title="ลงทะเบียน" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.RegisterJig.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="../../Scripts/jquery-3.2.1.min.js"></script>
    <script src="../../Scripts/toastr.min.js"></script>
    <script src="../../Scripts/toastr.js"></script>
    <script src="../../Scripts/numeral.min.js"></script>

    <script src="../../dist/pdf-lib/pdf-lib.min.js"></script>
    <script src="../../dist/pdf-lib/pdf.min.js"></script>
    <script src="../../dist/pdf-lib/pdf.worker.min.js"></script>

    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />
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
    <script type="text/javascript">

        /* const { degrees, PDFDocument, rgb, StandardFonts } = PDFLib*/


        function getFileExtension2(filename) {
            return filename.split('.').pop();
        }
        // Drawing Base64 
        var filetype;
        var tempPDF = "0";
        var PDFProcess = {
            reduceResolutionPercent: 100,
            reduceResolution: function (val) { return ((val * this.reduceResolutionPercent) / 100); },
            checkFileExtension: function (element) {
                try {
                    var temp = element.value.split('.');
                    if (temp.length > 0)
                        if (element.accept.toUpperCase().indexOf(temp[temp.length - 1].toUpperCase()) !== -1)
                            return true;
                        else
                            return false;

                    else return false;
                } catch (ex) { return false; }
            },
            encodeImageFileAsURL: function (element) {
                if (this.checkFileExtension(element)) {
                    var Defer = $.Deferred();
                    var reader = new FileReader(); // load file
                    reader.onloadend = function () {
                        var img = new Image;
                        img.onload = function () {
                            Defer.resolve(this);
                        };
                        // img.src = reader.result;
                        tempPDF = reader.result;
                        $("#modalMsgLoading").modal('toggle');
                        $("#modalReject").modal();
                    }
                    reader.onerror = function () { Defer.resolve(null); };
                    reader.readAsDataURL(element.files[0]);
                    return Defer.promise();
                } else {
                    alert('เลือกได้เฉพาะ .PDF');

                    $("#modalMsgLoading").modal('toggle');
                    $("#modalReject").modal();
                }

            },
            imageToDataUri: function (img, width, height) {
                var canvas = document.createElement('canvas'), ctx = canvas.getContext('2d');
                canvas.width = width;
                canvas.height = height;
                ctx.drawImage(img, 0, 0, width, height);
                return canvas.toDataURL();
            }
        }
        function PDFLoad_(myFileImage, imgObjId) {

            $("#modalMsgLoading").modal({
                backdrop: 'static',
                keyboard: false
            });
            $.when(PDFProcess.encodeImageFileAsURL(myFileImage)).then(
                function (Data) {
                    var newDataUri = PDFProcess.imageToDataUri(Data, PDFProcess.reduceResolution(Data.width), PDFProcess.reduceResolution(Data.height));
                    //Display('imgQuiz', newDataUri);
                    //  tempPic = newDataUri;
                });
        }
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode != 46 && charCode > 31
                && (charCode < 48 || charCode > 57))
                return false;

            return true;
        }
        function setInvenGroup() {
            $("#ddlInvenCatg").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "Register.aspx/AjaxGetDataGroupJigControl",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlInvenCatg").append('<option value=' + "0" + '>' + "-- Select --" + '</option>');
                    $.each(_data, function (_data, value) {

                        $("#ddlInvenCatg").append('<option value=' + value.INVEN_GROUP_ID + '>' + value.INVEN_GROUP_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                }
            });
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
                        $("#ddlModel").append('<option value=' + value.MODEL_NAME + '>' + value.MODEL_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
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
            var dep = sessionStorage.Depcode;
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
                        $("#ddlDesigner").append('<option value=' + value.EMPNO + '>' + value.SALUTATION + "  " + value.FIRST_NAME + "  " + value.LAST_NAME + '</option>');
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

            var dep = sessionStorage.Depcode;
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
                        $("#ddlSendingCheck").append('<option value=' + value.EMPNO + '>' + value.POSITION_ID +" "+ value.SALUTATION + "  " + value.FIRST_NAME + "  " + value.LAST_NAME + '</option>');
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
                url: "Register.aspx/AjaxGetCheckRegisterAll",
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
            if (parseInt($("#txtRev").val()) == 0) {
                $("#txtRev").focus();
                toastr.error("กรุณาป้อน Revision เริ่มต้นที่ 001!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            if ($("#ddlInvenCatg").val() == "0") {
                $("#ddlInvenCatg").focus();
                toastr.error("กรุณาเลือก Jig/Tool controt category!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            ////if (filetype.toLocaleLowerCase() != "pdf") {
            //    toastr.error("กรุณาเลือกไฟล์ Est. Cost หรือ ชนิดไฟล์ไม่ถูกต้อง กรุณาเลือกไฟล์นาสกุล .pdf เท่านั้น  !!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlLabelSize").val() == "0") {
                $("#ddlLabelSize").focus();
                toastr.error("กรุณาป้อน  Label Size!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlLabelAttach").val() == "0") {
                $("#ddlLabelAttach").focus();
                toastr.error("กรุณาป้อน  Label Attach!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            //$.ajax({
            //    type: "POST",
            //    url: "Register.aspx/AjaxGetDataApproveTime",
            //    contentType: "application/json; charset=utf-8",
            //    dataType: "json",
            //    async: false,
            //    success: function (response) {
            //        _data = response.d;
            //        _data = $.parseJSON(_data);


            //    },
            //    error: function (XMLHttpRequest, textStatus, errorThrown) {

            //    }
            //});
            if (parseInt($("#txtDesignTime").val()) == 0) {
                $("#txt3D").val(0);
                $("#txt2D").val(0);
            }
            else {
                var Approve = parseInt($("#txtDesignTime").val()) * 0.1;

                var AllTime = parseInt($("#txtDesignTime").val()) + Approve;
                $("#txt3D").val((AllTime * 70) / 100);
                $("#txt2D").val((AllTime * 30) / 100);
            }



        }
        $(document).ready(function () {
            //alert(sessionStorage.WC);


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
            setModel();
            setDesigner();
            setWC();
            setDep($("#ddlWC").val());
            setSendingCheck();
            setInvenGroup();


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

                if ($("#ddlTypeOfAttach").val() == "1") {
                    setSendingCheck();
                    $("#divSubDisignBy").css("display", "none");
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
                        $("#lbFileName").text("PO APPLICATION REQUEST / DRAWING FROM JAPAN");

                        $("#lbStatusPDE054").text("[ OK ]");
                        $("#lbStatusPDE054").css("color", "#07dc18");
                        $("#lbStatusPDE036").text("[ OK ]");
                        $("#lbStatusPDE036").css("color", "#07dc18");
                        $("#lbStatusPDE065").text("[ OK ]");
                        $("#lbStatusPDE065").css("color", "#07dc18");

                        $("#divSubDisignBy").css("display", "block");
                        $("#pde-065").css("display", "none");
                        $("#pde-054").css("display", "none");
                        $("#pde-036").css("display", "none");
                        $("#pde-055").css("display", "block");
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
                    setSendingCheckAll();
                    $("#divSubDisignBy").css("display", "none");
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
                setInvenGroup();
                $("#txtJigCode").val("");
                $("#txtJigName").val("");
                $("#txtRev").val("");


                $('#modalRes').modal();
            });
            $('body').on('click', '#btnHelp', function () {
                $("#modalHelp").modal();
            });
            $('body').on('click', '#btnSaveRegis', function () {
                //filetype = getFileExtension2($("#fileDrawing").val());
                if (!CheckInput()) {
                    return false;
                }

                //  var listData = [];
                // for (var r = 0; r < 1; r++) {
                var tempData = {};
                $.extend(tempData, {
                    JIG_NAME: $("#txtJigName").val(),
                    JIG_CODE: $("#txtJigCode").val(),
                    REV: $("#txtRev").val(),
                    JIGRANK: $("#ddlRank").val(),
                    DEPCODE: sessionStorage.Depcode,
                    JIGTYPE: $("#ddlJigType").val(),
                    MAINSUB: $("#ddlMain").val(),
                    DESIGNER: $("#ddlDesigner").val(),
                    CHECKED: $("#ddlSendingCheck").val(),
                    WCCODE: sessionStorage.WC,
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
                    COST3D: "",
                    COST2D: "",
                    LABEL_SIZE: $("#ddlLabelSize").val(),
                    LABEL_ATTACH: $("#ddlLabelAttach").val(),
                    ESTCOSTFILE: "",
                    ESTCOSTFILE_TYPE: "",
                    INVEN_CATG: $("#ddlInvenCatg").val(),
                    DrawingFile: base64Drawing,
                    DesignReviewFile: base64DesignReview,
                    EstimateCostFile: base64EstimateCost,
                    InspectionStandardFile: base64InspectionStandard,
                    RequestSpecSheetFile: base64RequsetSpectSheet,
                    DT_J3CHECK: "",
                    DT_J4CHECK: "",
                    DT_M1CHECK: ""
                });
                // listData.push(tempData)
                // }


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

    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central">New registration  </div>
    <div style="width: 100%; height: 5px; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(51,122,183,1) 44%, rgba(0,212,255,0) 100%);"></div>
    <br />
    <%-- <span class="animated bounceInLeft">หากต้องการลงทะเบียน  กรุณา Click&nbsp;&nbsp;<span class="fa fa-angle-double-right"></span>&nbsp;&nbsp;&nbsp;<span class="fa fa-angle-double-right"></span></span>
    <button type="button" id="btnShowmodel" class="btn btn-primary" data-toggle="modal"><i class="fa fa-registered"></i>&nbspRegister Click</button>
    <br />
    <br />
    <div style="width: 100%; height: 5px; background: linear-gradient(90deg, rgba(2,0,36,1) 0%, rgba(51,122,183,1) 44%, rgba(0,212,255,0) 100%);"></div>--%>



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

            <div class="row">
                <div class="col-md-5">
                    <!-- Text input-->
                    <div class="form-group">

                        <label class="col-md-12">MODEL</label>
                        <div class="col-md-12 selectContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-left"></i></span>
                                <select id="ddlModel" class="form-control">
                                </select>
                            </div>
                        </div>
                    </div>
                    <!-- Text input-->

                    <div class="form-group">
                        <label class="col-md-12">JIG CODE</label>
                        <div class="col-md-12 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                <input id="txtJigCode" type="text" class="form-control" placeholder="Input JigCode" />
                            </div>
                        </div>
                    </div>

                    <!-- Text input-->

                    <div class="form-group">
                        <label class="col-md-12">JIG NAME</label>
                        <div class="col-md-12 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                <input id="txtJigName" type="text" class="form-control" placeholder="Input JigName" />
                            </div>
                        </div>
                    </div>

                    <!-- Text input-->
                    <div class="form-group">
                        <label class="col-md-12">REVISION</label>
                        <div class="col-md-12 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                                <input id="txtRev" type="text" class="form-control" onkeypress="return isNumberKey(event)" placeholder="001" maxlength="3" />

                            </div>
                        </div>
                    </div>


                    <!-- Text input-->
                    <div class="form-group">
                        <label class="col-md-12">DESIGNER</label>
                        <div class="col-md-12 selectContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                                <select id="ddlDesigner" class="form-control">
                                </select>

                            </div>
                        </div>
                    </div>

                    <!-- Text input-->

                    <div class="form-group">
                        <label class="col-md-12">RANK</label>
                        <div class="col-md-12 selectContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                                <select id="ddlRank" class="form-control">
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
                        <label class="col-md-4">REGISTER BY</label>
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
                        <label class="col-md-12">TYPE OF JIG</label>
                        <div class="col-md-12 selectContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-user"></i></span>
                                <select id="ddlJigType" class="form-control">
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
                                    <option value="HEAD_INSPECTION">HEAD_INSPECTION</option>
                                </select>

                            </div>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-md-12">JIG COMBO M, E </label>
                        <div class="col-md-12 selectContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-pencil"></i></span>

                                <select id="ddlMain" class="form-control">
                                    <option value="0">-- Select --</option>
                                    <option value="M">M</option>
                                    <option value="E">E</option>
                                </select>

                            </div>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-md-12">
                            GROUP JIG/TOOL CONTROL    
                            <label id="btnHelp" type="button" class="label label-primary" style="cursor: pointer"><i class="fa fa-question"><span>Help Click</span></i></label></label>
                        <div class="col-md-12 selectContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-pencil"></i></span>

                                <select id="ddlInvenCatg" class="form-control">
                                    <option value="0">-- Select --</option>

                                </select>


                            </div>

                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-md-12">TYPE OF PRODUCT</label>
                        <div class="col-md-12 selectContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                                <select id="ddlTypeOfProduct" class="form-control">
                                    <option value="0">-- Select --</option>
                                    <option value="New_Model">New_Model</option>
                                    <option value="Minor_Change">Minor_Change</option>
                                    <option value="Current_Model">Current_Model</option>
                                </select>


                            </div>
                        </div>
                    </div>


                </div>
                <div class="col-md-7">





                    <div class="form-group">
                        <label class="col-md-12">REQUEST LABEL SIZE</label>
                        <div class="col-md-12 selectContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                <select id="ddlLabelSize" class="form-control" style="width: 50%">
                                    <option selected value="0">-- Select --</option>
                                    <option value="Small">Small</option>
                                    <option value="Big">Big</option>

                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-md-12">LABEL ATTACHED </label>
                        <div class="col-md-12 selectContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                <select id="ddlLabelAttach" class="form-control" style="width: 50%">
                                    <option selected value="0">-- Select --</option>
                                    <option value="Yes">Yes</option>
                                    <option value="No">No</option>

                                </select>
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
                        <label class="col-md-12">DESIGN BY</label>
                        <div class="col-md-6 selectContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                <select id="ddlTypeOfAttach" class="form-control">
                                    <option value="0">-- Select --</option>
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
                    <div class="form-group">
                        <label class="col-md-12">DESIGN TIME(Mins)</label>
                        <div class="col-md-12 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon">Designer</span>
                                <input id="txtDesignTime" type="number" class="form-control" placeholder="100" style="width: 100%" />
                                <span class="input-group-addon">J3</span>
                                <input id="txtJ3" class="form-control" style="width: 100%" readonly />
                                <span class="input-group-addon">J4</span>
                                <input id="txtJ4" class="form-control" style="width: 100%" readonly />
                                <span class="input-group-addon">M1</span>
                                <input id="txtM1" class="form-control" style="width: 100%" readonly />
                            </div>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="col-md-12">ESTIMATE COST MAKING(KB)</label>
                        <div class="col-md-12 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                <input id="txtESTCost" type="text" class="form-control" onkeypress="return isNumberKey(event)" placeholder="100" style="width: 20%" />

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
                        <label class="col-md-12">DESIGN REVIEW SHEE PDE-065 <i class="fa fa-check-circle" id="lbStatusPDE065" style="color: #8b0707">[ NG ]</i></label>
                        <div class="col-md-12 inputGroupContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                <input style="width: 100%" id="filePDE-065" type="file" class="form-control" accept=".pdf" />
                            </div>
                        </div>
                    </div>
                    <div class="form-group" id="pde-055">
                        <%--<label class="col-md-12">JIG & TOOL - MACHINE MAKING ESTIMATE COST PDE-055 <i class="fa fa-check-circle" id="lbStatusPDE055" style="color: #8b0707">[ NG ] </i></label>--%>
                        
                         &nbsp;&nbsp;&nbsp;<label id="lbEstimateCostName">JIG & TOOL - MACHINE MAKING ESTIMATE COST PDE-055 </label>
                        <i class="fa fa-check-circle" id="lbStatusPDE055" style="color: #8b0707">[ NG ] </i>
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
                        <label class="col-md-12">SEND TO J3 CHECK</label>
                        <div class="col-md-12 selectContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="glyphicon glyphicon-list"></i></span>
                                <select name="state" id="ddlSendingCheck" class="form-control selectpicker">
                                </select>
                            </div>
                        </div>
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


    <div id="modalHelp" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>



                </div>

                <div class="modal-body" style="font-size: 20px">

                    <div class="row">
                        <div class="col-md-12">
                            Butsuryu : การขนถ่าย
                        </div>

                    </div>
                    <div class="row">
                        <div class="col-md-12">
                            Consumable Tool : เครื่องมือสิ้นเปลือง
                        </div>

                    </div>
                    <div class="row">
                        <div class="col-md-12">
                            Facility Tool : เครื่องมืออำนวยความสะดวก
                        </div>

                    </div>
                    <div class="row">
                        <div class="col-md-12">
                            Jig/tool, Machine : เครื่องมือหรือเครื่องจักร
                        </div>

                    </div>
                    <div class="row">
                        <div class="col-md-12">
                            Standard tool : เครื่องมือมาตรฐาน
                        </div>

                    </div>
                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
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
    <script src="../../js/register/register.js"></script>
</asp:Content>

