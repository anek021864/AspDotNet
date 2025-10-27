<%@ Page Title="รายการตีกลับการลงทะเบียน" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ReturnRegister.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Design.ReturnRegister" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />

    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/jsgrid.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/theme.css" rel="stylesheet" />
    <script src="../../Scripts/jquery-3.3.1.min.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/external/qunit/qunit-1.10.0.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.min.js"></script>
    <script src="../../Scripts/toastr.min.js"></script>
    <script src="../../Scripts/toastr.js"></script>
    <script src="../../Scripts/numeral.min.js"></script>
    <script src="../../dist/pdf-lib/pdf-lib.min.js"></script>
    <script src="../../dist/pdf-lib/pdf.min.js"></script>
    <script src="../../dist/pdf-lib/pdf.worker.min.js"></script>
    <script src="../../Scripts/sweetalert.js"></script>
    <link href="../../css/sweetalert.css" rel="stylesheet" />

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
    <script type="text/javascript" charset="utf-8">

        /// function getFileExtension2(filename) {
        //    return filename.split('.').pop();
        //}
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
        function PDFLoad(myFileImage, imgObjId) {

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
        function SetDelay() {

            //$.ajax({
            //    type: "POST",
            //    url: "ModifyRegister.aspx/AjaxGetDataApproveTime",
            //    contentType: "application/json; charset=utf-8",
            //    dataType: "json",
            //    async: false,
            //    success: function (response) {
            //        _data = response.d;
            //        _data = $.parseJSON(_data);

            //        if (parseInt($("#txtDesignTime").val()) == 0) {
            //            $("#txt3D").val(0);
            //            $("#txt2D").val(0);
            //        }
            //        else {
            //            var AllTime = parseInt($("#txtDesignTime").val()) + parseInt(_data[0]["APPROVE_TIME"]);
            //            $("#txt3D").val((AllTime * 70) / 100);
            //            $("#txt2D").val((AllTime * 30) / 100);
            //        }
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
                    $("#ddlModel").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {

                        $("#ddlModel").append('<option value=' + value.MODEL_NAME + '>' + value.MODEL_NAME + '</option>');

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
        function setDesigner(EmpNo) {
            //var dep = sessionStorage.WC;
            var dep = sessionStorage.Depcode;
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
                        $("#ddlDesigner").append('<option value=' + value.EMPNO + '>' + value.SALUTATION + " " + value.FIRST_NAME + " " + value.LAST_NAME + '</option>');
                    });
                    $("#ddlDesigner").val(EmpNo);
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setSendingCheck11() {
            //var dep = sessionStorage.WC;
            var dep = sessionStorage.Depcode;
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
                        //$("#ddlSendingCheck").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');
                        $("#ddlSendingCheck").append('<option value=' + value.EMPNO + '>' + value.SALUTATION + "  " + value.FIRST_NAME + "  " + value.LAST_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setInvenGroup() {
            $("#ddlInvenCatg").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "ReturnRegister.aspx/AjaxGetDataGroupJigControl",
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
        function setSendingCheck() {

            var dep = sessionStorage.Depcode;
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
                    $("#ddlSendingCheck").append('<option value=' + "0" + '>' + "-- Select --" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlSendingCheck").append('<option value=' + value.EMPNO + '>' + value.SALUTATION + "  " + value.FIRST_NAME + "  " + value.LAST_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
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
        function Confirm(Msg) {
            if (confirm(Msg) == false) {
                return false;
            }
        }
        function bindData() {
            $.ajax({
                type: "POST",
                url: "ReturnRegister.aspx/AjaxGetDataReturnRegister",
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

                                        var $customButton = $(" <button type='button'  onclick='EditRegister(" + '"' + item.JIG_CODE + '"' + "," + '"' + item.TYPE_REGISTER + '"' + ")' class='btn btn-success btn-sm ' data-toggle='modal' ><i class='fa fa-edit'></i>&nbsp;Edit</button>")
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
        function getDataRegisterJig(JigCode) {
            var _data;
            $.ajax({
                type: "POST",
                url: "ReturnRegister.aspx/AjaxGetDataRegisterSuccess",
                data: '{JigCode: "' + JigCode + '"}',
                contentType: "application/json; charset=utf-8",
                async: false,
                dataType: "json",
                success: function (response) {

                    _data = response.d;
                    _data = $.parseJSON(_data);
                    //  alert("Comment จาก J3UP -->" + _data[0]["REMARKCENTER"]);

                    swal.fire({
                        title: "Comment",
                        text: _data[0]["REMARKCENTER"],
                        icon: "warning",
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
                            if (_data.length > 0) {

                                $("#detail_jig").css("display", "block");
                                $("#txtJigCode").val(_data[0]["JIG_CODE"]);
                                $("#txtJigName").val(_data[0]["JIG_NAME"]);
                                $("#txtRank").val(_data[0]["JIGRANK"]);
                                $("#txtRev").val(_data[0]["REV"]);
                                $("#ddlDesigner").val(_data[0]["CODE_DESIGNER"]);


                            }
                            else {
                                $('#terms').focus();
                                $("#detail_jig").css("display", "none");
                            }
                        }
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });


        }
        function EditRegister(JigCode, RegisterType) {
            var DataJig;
            $.ajax({
                type: "POST",
                url: "ReturnRegister.aspx/AjaxGetDataRegisterSuccess",
                data: '{JigCode: "' + JigCode + '"}',
                contentType: "application/json; charset=utf-8",
                async: false,
                dataType: "json",
                success: function (response) {

                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $("#hiddenType").val(RegisterType);
                    if (RegisterType == "ECN") {

                        setModelECN();
                        $("#ddlModelECN").val(_data[0]["MODEL"]);
                        $("#txtJigCodeECN").val(_data[0]["JIG_CODE"]);
                        $("#txtJigNameECN").val(_data[0]["JIG_NAME"]);
                        $("#txtRankECN").val(_data[0]["JIGRANK"]);
                        $("#txtRevECN").val(_data[0]["REV"]);
                        setDesignerECN(_data[0]["CODE_DESIGNER"]);

                       
                        setModifierECN();
                        setWCECN();
                        setDepECN($("#ddlWCECN").val());
                        $("#ddlECNCatgory").val(_data[0]["ECN_CATGORY"]);
                        $("#txtEcnDesignTime").val(_data[0]["ECN_DESIGN_TIME"]);
                        $("#txt3DECN").val(_data[0]["COST3D"]);
                        $("#txt2DECN").val(_data[0]["COST2D"]);
                        $("#txtEcnDesignCost").val(_data[0]["ECN_DESIGN_COST"]);
                        $("#txtReasonECN").val(_data[0]["REASON_ECN"]);
                        setSendingCheckECN("");
                        $("#txtCommentECN").val(_data[0]["REMARKCENTER"]);
                        $("#detail_jig_ECN").css("display", "block");
                        $("#jsGrid").css("display", "none");
                    }
                    else if (RegisterType == "NewDesign") {
                        setModel();
                        setRevision();
                        setDesigner(_data[0]["CODE_DESIGNER"]);
                        setWC();
                        setDep($("#ddlWC").val());
                        setSendingCheck();
                        setAttachFile();
                        setInvenGroup();
                        $("#ddlModel").val(_data[0]["MODEL"]);
                        $("#txtJigCode").val(_data[0]["JIG_CODE"]);
                        $("#txtJigName").val(_data[0]["JIG_NAME"]);
                        $("#txtRev").val(_data[0]["REV"]);
                        $("#ddlInvenCatg").val(_data[0]["INVEN_CATG"]);




                        $("#ddlDesigner").val(_data[0]["REV"]);

                        $("#ddlRank").val(_data[0]["JIGRANK"]);
                        $("#ddlJigType").val(_data[0]["JIGTYPE"]);
                        $("#ddlMain").val(_data[0]["JIG_COMBO"]);
                        $("#ddlTypeOfProduct").val(_data[0]["TYPE_PRODUCT"]);
                       // $("#ddlTypeOfAttach").val(_data[0]["TYPE_ATTACH"]);
                        $("#txtDesignTime").val(_data[0]["DESIGN_TIME"]);
                        $("#txt3D").val(_data[0]["COST3D"]);
                        $("#txt2D").val(_data[0]["COST2D"]);
                        $("#txtESTCost").val(_data[0]["DESIGN_COST"]);
                        $("#ddlPhaseRequest").val(_data[0]["PHASE_REQUEST"]);
                        $("#txtReason").val(_data[0]["REASON_REQUEST"]);
                        $("#txtComment").val(_data[0]["REMARKCENTER"]);


                        $("#detail_jig").css("display", "block");
                        $("#jsGrid").css("display", "none");
                    }
                    else {

                    }
                    setAttachFile();


                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });




        }

        function CheckInputECN() {
            if ($("#ddlModelECN").val() == "0") {
                $("#ddlModelECN").focus();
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
            if ($("#txtJigNameECN").val() == "") {
                $("#txtJigNameECN").focus();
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

            if ($("#txtJigCodeECN").val() == "") {
                $("#txtJigCodeECN").focus();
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

            if ($("#txtRankECN").val() == "") {
                $("#txtRankECN").focus();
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
            if ($("#txtRevECN").val() == "") {
                $("#txtRevECN").focus();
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

            if ($("#ddlDesignerECN").val() == "0") {
                $("#ddlDesignerECN").focus();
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
            if ($("#ddlModifyByECN").val() == "0") {
                $("#ddlModifyByECN").focus();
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

            if ($("#ddlWCECN").val() == "0") {
                $("#ddlWCECN").focus();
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
            if ($("#ddlDepECN").val() == "0") {
                $("#ddlDepECN").focus();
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
            //if ($("#txtEcnDesignTime").val() == "") {
            //    $("#txtEcnDesignTime").focus();
            //    toastr.error("กรุณาป้อน DesignTime!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                toastr.error("กรุณาป้อน DesignCost!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            //if (filetype.toLocaleLowerCase() != "pdf") {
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
            //if ($("#txtReasonECN").val() == "") {
            //    $("#txtReasonECN").focus();
            //    toastr.error("กรุณาป้อน Reason!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            if ($("#lbStatusPDE063ECN").text() != "[ OK ]") {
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
            if ($("#lbStatusPDE065ECN").text() != "[ OK ]") {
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
            if ($("#lbStatusPDE055ECN").text() != "[ OK ]") {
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
            if ($("#lbStatusPDE054ECN").text() != "[ OK ]") {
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
            if ($("#lbStatusPDE036ECN").text() != "[ OK ]") {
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

            if ($("#ddlSendingCheckECN").val() == "0") {
                $("#ddlSendingCheckECN").focus();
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

            if (!confirm("Are you sure !!!!!")) {
                return false;
            }
            return true;

        }
        function SetDelayECN() {

            $.ajax({
                type: "POST",
                url: "ModifyRegister.aspx/AjaxGetDataApproveTime",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    if (parseInt($("#txtEcnDesignTime").val()) == 0) {
                        $("#txt3DECN").val(0);
                        $("#txt2DECN").val(0);
                    }
                    else {
                        var AllTime = parseInt($("#txtEcnDesignTime").val()) + parseInt(_data[0]["APPROVE_TIME"]);
                        $("#txt3DECN").val((AllTime * 70) / 100);
                        $("#txt2DECN").val((AllTime * 30) / 100);
                    }
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });


        }
        function setModelECN() {
            $("#ddlModelECN").empty();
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
                    $("#ddlModelECN").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {

                        $("#ddlModelECN").append('<option value=' + value.MODEL_NAME + '>' + value.MODEL_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setSendingCheckECN11() {
            var dep = sessionStorage.Depcode;
            var _data;
            $("#ddlSendingCheckECN").empty();
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetCheckRegister",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlSendingCheckECN").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlSendingCheckECN").append('<option value=' + value.EMPNO + '>' + value.SALUTATION + "  " + value.FIRST_NAME + "  " + value.LAST_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setDesignerECN(EmpNo) {
            var dep = sessionStorage.WC;
            var _data;
            $("#ddlDesignerECN").empty();
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetDesigner",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlDesignerECN").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlDesignerECN").append('<option value=' + value.EMPNO + '>' + value.SALUTATION + "  " + value.FIRST_NAME + "  " + value.LAST_NAME + '</option>');
                    });

                    $("#ddlDesignerECN").val(EmpNo);
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setModifierECN() {
            var dep = sessionStorage.WC;
            var _data;
            $("#ddlModifyByECN").empty();
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetDesigner",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlModifyByECN").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlModifyByECN").append('<option value=' + value.EMPNO + '>' + value.SALUTATION + " " + value.FIRST_NAME + " " + value.LAST_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setWCECN() {
            $("#ddlDepECN").empty();
            $("#ddlWCECN").empty();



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
                    $("#ddlWCECN").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlWCECN").append('<option value=' + value.WC_CODE + '>' + value.WC_CODE + '</option>');

                    });
                    $("#ddlWCECN").val(sessionStorage.WC);
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setDepECN(WC) {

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
                        $("#ddlDepECN").append('<option value=' + value.DEPT_CODE + '>' + value.DEPT_ABB_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setSendingCheckECN(EmpNo) {
            var dep = sessionStorage.Depcode;
            var _data;
            $("#ddlSendingCheckECN").empty();
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetCheckRegister",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlSendingCheckECN").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlSendingCheckECN").append('<option value=' + value.EMPNO + '>' + value.SALUTATION + "  " + value.FIRST_NAME + "  " + value.LAST_NAME + '</option>');
                    });


                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setAttachFile() {
            if ($("#ddlTypeOfAttach").val() == "1") {
               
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
                }
                else {
                   
                    $("#pde-065").css("display", "none");
                    $("#pde-055").css("display", "none");
                    $("#pde-054").css("display", "none");
                    $("#pde-036").css("display", "none");
                }
            }
            else if ($("#ddlTypeOfAttach").val() == "3") {
               
                if (sessionStorage.WC == "N560" || sessionStorage.WC == "5600") {
                    $("#lbFileName").text("JIG & TOOL DESIGN SPECIFICATION SHEET PDE-037");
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
                    $("#pde-054").css("display", "block");
                    $("#pde-036").css("display", "block");
                    $("#pde-055").css("display", "block");
                }
                else {
                    $("#pde-065").css("display", "none");
                    $("#pde-055").css("display", "none");
                    $("#pde-054").css("display", "none");
                    $("#pde-036").css("display", "none");
                }
            }
        }
        function setSendingCheckAll() {

            var dep = sessionStorage.Depcode;
            var _data;
            $("#ddlSendingCheck").empty();
            $.ajax({
                type: "POST",
                url: "ReturnRegister.aspx/AjaxGetCheckRegisterAll",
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
        function setSendingCheck() {

            var dep = sessionStorage.Depcode;
            var _data;
            $("#ddlSendingCheck").empty();
            $.ajax({
                type: "POST",
                url: "ReturnRegister.aspx/AjaxGetCheckRegister",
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
        $(document).ready(function () {
            bindData();

            $('body').on('click', '#btnSaveRegis', function () {
                if (!CheckInput()) {
                    return false;
                }


                var listData = [];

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
                    COST3D: $("#txt3D").val(),
                    COST2D: $("#txt2D").val(),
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

                $.ajax({
                    type: "POST",
                    url: "ReturnRegister.aspx/AjaxUpdateRegister",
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
                        if (_data == "true") {

                            swal.fire({
                                title: "System notification message",
                                text: "Register successfully",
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
                                    window.location = "../../View/Design/ReturnRegister.aspx";
                                }
                            });



                        }
                        else {
                            toastr.error(_data + "  ไม่สามารถลงทะเบียนได้ กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                $("#detail_jig").css("display", "none");



            });

            $('body').on('click', '#btnEditECN', function () {
                //filetype = getFileExtension2($("#ECNfileDrawing").val());
                if (!CheckInputECN()) {
                    return false;
                }

                var tempData = {};
                $.extend(tempData, {
                    JIG_NAME: ($("#txtJigNameECN").val()),
                    JIG_CODE: ($("#txtJigCodeECN").val()),
                    REV: ($("#txtRevECN").val()),
                    JIGRANK: ($("#txtRankECN").val()),
                    JIGTYPE: ("PDE_JIG"),
                    MAINSUB: (""),
                    DESIGNER: ($("#ddlDesignerECN").val()),
                    CHECKED: ($("#ddlSendingCheckECN").val()),
                    DEPCODE: sessionStorage.Depcode,
                    WCCODE: sessionStorage.WC,
                    PREPARED: sessionStorage.Empno,
                    STATUS: ("Prepared"),
                    CATGORY: (""),
                    SUBCATGORY: (""),
                    MODIFIER: ($("#ddlModifyByECN").val()),
                    ECN_CATGORY: ($("#ddlECNCatgory").val()),
                    REASON_ECN: ($("#txtReasonECN").val()),
                    TYPE_REGISTER: "ECN",
                    ECN_DESIGN_TIME: ($("#txtEcnDesignTime").val()),
                    ECN_DESIGN_COST: ($("#txtEcnDesignCost").val()),
                    MODEL: $("#ddlModelECN").val(),
                    COST3D: $("#txt3DECN").val(),
                    COST2D: $("#txt2DECN").val(),
                    ESTCOSTFILE: (""),
                    ESTCOSTFILE_TYPE: "",
                    DrawingFile: base64Drawing,
                    DesignReviewFile: base64DesignReview,
                    EstimateCostFile: base64EstimateCost,
                    InspectionStandardFile: base64InspectionStandard,
                    RequestSpecSheetFile: base64RequsetSpectSheet,

                });

                $.ajax({
                    type: "POST",
                    url: "ReturnRegister.aspx/AjaxUpdateECNRegister",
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


                        if (_data == "true") {

                            swal.fire({
                                title: "System notification message",
                                text: "Register successfully",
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
                                    window.location = "../../View/Design/ReturnRegister.aspx";
                                }
                            }); 


                        }
                        else {
                            toastr.error(_data + "  ไม่สามารถลงทะเบียนได้ กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                $("#detail_jig").css("display", "none");


            });
           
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
                        $("#divSubDisignBy").css("display", "block");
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
        });



    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System :Return Register Jig/Tool<i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />
    <div id="jsGrid"></div>
    <input type="hidden" id="hiddenType" />
    <%--    <div  class="well form-horizontal " style="display: none" id="detail_jig">
        <fieldset>

            <!-- Form Name -->
            <legend>Detail !!!</legend>

            <!-- Text input-->

            <div class="form-group" >
                <label class="col-md-4 control-label">Jig Code</label>
                <div class="col-md-4 inputGroupContainer">
                    <div class="input-group" >
                        <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                       
                         <input id="txtJigCode" placeholder="E31 PANEL PCB ASSY JIG" class="form-control" type="text" readonly="readonly">
                    </div>
                </div>
            </div>

            <!-- Text input-->

            <div class="form-group">
                <label class="col-md-4 control-label">Jig Name</label>
                <div class="col-md-6 inputGroupContainer">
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

                        <select name="state" class="form-control selectpicker" id="ddlDesigner" >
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
                    <button type="button" id="btnRegiter" class="btn btn-primary">แก้ไข ลงทะเบียน <span class="glyphicon glyphicon-send"></span></button> 
                </div>
                
            </div>

        </fieldset>
    </div>--%>


    <div class="well form-horizontal " style="display: none" id="detail_jig">
        <fieldset>
            <legend>กรอกข้อมูลให้ครบถ้วน ก่อนนะครับ !!!</legend>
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
                                <input id="txtJigCode" type="text" class="form-control" placeholder="Input JigCode" readonly/>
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
                        <div class="col-md-12 selectContainer">
                            <div class="input-group">
                                <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                                <select id="ddlTypeOfAttach" class="form-control" style="width: 50%">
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
    <div class="well form-horizontal " style="display: none" id="detail_jig_ECN">
        <fieldset>
            <legend>กรอกข้อมูลให้ครบถ้วน ก่อนนะครับ !!!</legend>
           <div class="row">
     <div class="col-md-5">
         <div class="form-group">
             <label class="col-md-12">MODEL</label>
             <div class="col-md-12 inputGroupContainer">
                 <div class="input-group">
                     <span class="input-group-addon"><i class="fa fa-align-left"></i></span>

                     <select id="ddlModelECN" class="form-control" style="width: 100%">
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

                     <input id="txtJigCodeECN" placeholder="E31 PANEL PCB ASSY JIG" class="form-control" type="text" readonly="readonly">
                 </div>
             </div>
         </div>

         <!-- Text input-->

         <div class="form-group">
             <label class="col-md-12">JIG NAME</label>
             <div class="col-md-12 inputGroupContainer">
                 <div class="input-group">
                     <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                     <input id="txtJigNameECN" name="first_name" placeholder="QM4-5163-A01" class="form-control has-error" type="text">
                 </div>
             </div>
         </div>

         <!-- Text input-->
         <div class="form-group">
             <label class="col-md-12">RANK</label>
             <div class="col-md-6 inputGroupContainer">

                 <div class="input-group">
                     <span class="input-group-addon"><i class="fa fa-pencil"></i></span>

                     <select id="ddlRankECN" class="form-control">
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

         <div class="form-group">
             <label class="col-md-12">DRAWING REVISION</label>
             <div class="col-md-6 inputGroupContainer">
                 <div class="input-group">
                     <span class="input-group-addon"><i class="fa fa-pencil"></i></span>
                     <input id="txtRevECN" placeholder="" class="form-control" type="text" onkeypress="return isNumberKey(event)" maxlength="3">
                 </div>
             </div>
         </div>

         <!-- Text input-->

         <div class="form-group">
             <label class="col-md-12">DESIGNER</label>
             <div class="col-md-8 inputGroupContainer">
                 <div class="input-group">
                     <span class="input-group-addon"><i class="fa fa-user"></i></span>

                     <select name="state" class="form-control selectpicker" id="ddlDesignerECN">
                     </select>

                 </div>
             </div>
         </div>

         <div class="form-group">
             <label class="col-md-12">MODIFY BY</label>
             <div class="col-md-12 inputGroupContainer">
                 <div class="input-group">
                     <span class="input-group-addon"><i class="fa fa-user"></i></span>

                     <select name="state" class="form-control selectpicker" id="ddlModifyByECN">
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
                     <select name="state" class="form-control selectpicker" id="ddlWCECN" disabled="disabled">
                     </select>
                     <select name="state" class="form-control selectpicker" id="ddlDepECN" disabled="disabled">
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
                     <input id="txt3DECN" class="form-control" style="width: 100%" readonly />
                     <span class="input-group-addon"><i>2D</i></span>
                     <input id="txt2DECN" class="form-control" style="width: 100%" readonly />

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
                     <select id="ddlTypeOfAttachECN" class="form-control" style="width: 50%">
                         <option selected value="0">-- Select --</option>
                         <option value="1">Drawing By CHT</option>
                         <option value="2">Drawing By Oversea</option>
                         <option value="3">Drawing By Supplier</option>
                     </select>
                 </div>
             </div>
         </div>
         <div class="form-group" style="display: none">
             <label class="col-md-4 control-label">Reason of ECN</label>
             <div class="col-md-6 inputGroupContainer">
                 <div class="input-group">
                     <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                     <textarea id="txtReasonECN" class="form-control"></textarea>
                 </div>
             </div>
         </div>
         <div class="form-group" id="pde-063ECN">
             &nbsp;&nbsp;&nbsp;<label id="lbFileNameECN">COVER SHEET FOR  DRAWING DESIGN PDE-063 </label>
             <i class="fa fa-check-circle" id="lbStatusPDE063ECN" style="color: #8b0707">[ NG ] </i>
             <div class="col-md-12 inputGroupContainer">
                 <div class="input-group">
                     <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                     <input id="filePDE-063ECN" type="file" class="form-control" accept=".pdf" />

                 </div>


             </div>
         </div>
         <div class="form-group" id="pde-065ECN">
             <label class="col-md-12">DESIGN REVIEW SHEET PDE-065 <i class="fa fa-check-circle" id="lbStatusPDE065ECN" style="color: #8b0707">[ NG ]</i></label>
             <div class="col-md-12 inputGroupContainer">
                 <div class="input-group">
                     <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                     <input style="width: 100%" id="filePDE-065ECN" type="file" class="form-control" accept=".pdf" />
                 </div>
             </div>
         </div>
         <div class="form-group" id="pde-055ECN">
             <label class="col-md-12">JIG & TOOL - MACHINE MAKING ESTIMATE COST PDE-055 <i class="fa fa-check-circle" id="lbStatusPDE055ECN" style="color: #8b0707">[ NG ] </i></label>
             <div class="col-md-12 inputGroupContainer">
                 <div class="input-group">
                     <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                     <input style="width: 100%" id="filePDE-055ECN" type="file" class="form-control" accept=".pdf" />
                 </div>
             </div>
         </div>
         <div class="form-group" id="pde-054ECN">
             <label class="col-md-12">INSPECTION STANDARD PDE-054 <i class="fa fa-check-circle" id="lbStatusPDE054ECN" style="color: #8b0707">[ NG ] </i></label>
             <div class="col-md-12 inputGroupContainer">
                 <div class="input-group">
                     <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                     <input style="width: 100%" id="file-pde-054ECN" type="file" class="form-control" accept=".pdf" />
                 </div>
             </div>
         </div>
         <div class="form-group" id="pde-036ECN">
             <label class="col-md-12">JIG REQUEST & SPECIFICATION SHEET PDE-036 <i class="fa fa-check-circle" id="lbStatusPDE036ECN" style="color: #8b0707">[ NG ] </i></label>
             <div class="col-md-12 inputGroupContainer">
                 <div class="input-group">
                     <span class="input-group-addon"><i class="fa fa-align-justify"></i></span>
                     <input style="width: 100%" id="file-pde-036ECN" type="file" class="form-control" accept=".pdf" onchange="PDFLoad(this,'img');" />
                 </div>
             </div>
         </div>
         <div class="form-group">
             <label class="col-md-12">SEND TO CHECK</label>
             <div class="col-md-8 selectContainer">
                 <div class="input-group">
                     <span class="input-group-addon"><i class="glyphicon glyphicon-list"></i></span>
                     <select name="state" id="ddlSendingCheckECN" class="form-control selectpicker">
                     </select>
                 </div>
             </div>
         </div>
         <div class="form-group">
             <label class="col-md-12">..</label>
             <button type="button" id="btnEditECN" class="btn btn-primary"><i class="fa fa-save"></i>ENGINEERING CHANGE NOTICE (ECN)</button>
             <button type="button" id="btnCancel" class="btn btn-default"><i class="fa fa-ban"></i>CANCEL </button>

         </div>

     </div>
 </div>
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
                            <button id="btnExport" class="btn btn-default" onclick="ExportPDF();"><i class="fa fa-file-pdf-o"></i>Export</button>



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
    <%--<script src="../../js/register/register-return.js"></script>--%>
    <script src="../../js/register/register.js"></script>
</asp:Content>
