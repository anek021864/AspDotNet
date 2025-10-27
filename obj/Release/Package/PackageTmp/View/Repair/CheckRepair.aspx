<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="CheckRepair.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Repair.CheckRepair" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/jsgrid.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/theme.css" rel="stylesheet" />
    <script src="../../Scripts/jquery-3.2.1.min.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.min.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/external/qunit/qunit-1.10.0.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.js"></script>

    <script src="../../Scripts/toastr.min.js"></script>
    <script src="../../Scripts/toastr.js"></script>
    <script src="../../Scripts/numeral.min.js"></script>
    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />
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
        var tempPic = "0";
        var tempPDF = "0";

        function setCause() {
            $("#ddlCause").empty();

            var _data;
            $.ajax({
                type: "POST",
                url: "RepairInput.aspx/AjaxGetDataRepairCategory",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlCause").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlCause").append('<option value=' + value.CATEGORY_ID + '>' + value.CATEGORY_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function binDataEdit(STOCK_ID, DATE_REPAIR) {
            $.ajax({
                type: "POST",
                url: "RepairInput.aspx/AjaxGetSeemorDataStock",
                data: '{STOCK_ID: "' + STOCK_ID + '",DATE_REPAIR: "' + DATE_REPAIR + '"}',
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
                        setCause();
                        $("#infor1").empty();
                        $("#infor1").append(_data[0]["FIRST_NAME"] + " Date :");
                        $("#infor2").empty();
                        $("#infor2").append(_data[0]["DATE_REPAIR"]);
                        $("#btnLoadPDF1").empty();
                        $("#btnLoadPDF1").append(_data[0]["PDF"]);
                        $("#btnLoadIMG1").empty();
                        $("#btnLoadIMG1").append(_data[0]["IMG"]);
                        $("#txtBarcode").val(_data[0]["STOCK_ID"]);
                        $("#txtJigCode").val(_data[0]["JIG_CODE"]);
                        $("#txtJigName").val(_data[0]["JIG_NAME"]);
                        $("#txtJigRank").val(_data[0]["JIGRANK"]);
                        $("#txtTime").val(_data[0]["WORKTIME"]);
                        $("#txtCooperate").val(_data[0]["COOPERATED"]);
                        $("#TextAreaTrouble").val(_data[0]["TROUBLE"]);
                        $("#TextAreaCase").val(_data[0]["CASE"]);
                        $("#TextAreaAction").val(_data[0]["ACTION"]);


                        $("#txtSchedule").val(_data[0]["SCHEDULE"]),
                        $("#ddlCause").val(_data[0]["CATEGORY_ID"])

                        $("#TextAreaCase").val(_data[0]["CASE"]);
                        $("#TextAreaAction").val(_data[0]["ACTION"]);

                        $("#modalMsgLoading").modal('toggle');
                        $('#modalRepair').modal({
                            backdrop: 'static',
                            keyboard: false
                        });

                    }
                    else {
                        $("#modalMsgLoading").modal('toggle');
                        toastr.error("ไม่พบข้อมูลในระบบ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

        }
        function binDataHistory() {
            $.ajax({
                type: "POST",
                url: "CheckRepair.aspx/AjaxGetDataRepair",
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
                    var table = $('#example').DataTable({

                        deferRender: true,
                        destroy: true,

                        data: _data,
                        columns: [

                            { "data": "STOCK_ID" },
                            { "data": "JIG_NAME" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return row.FIRST_NAME + "(" + row.DATE_REPAIR + ")";
                                }
                            },

                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    var result;
                                    if (row.JIGRANK == "A" || row.JIGRANK == "B1") {
                                        if (row.PDF == null) {
                                            result = "<p style='color:#cf0505'>" + row.TROUBLE + "</p>";
                                        }
                                        else {
                                            result = row.TROUBLE;
                                        }
                                    }
                                    else {
                                        result = row.TROUBLE;
                                    }
                                    // 'sort', 'type' and undefined all just use the integer
                                    return result;
                                }
                            },
                            {
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' onclick = 'binDataSeemore(" + '"' + row.STOCK_ID + '"' + "," + '"' + row.DATE_REPAIR + '"' + ")' class='btn btn-primary btn-xs'><i class='fa fa-info'></i> See more...</button>"
                                }
                            }
                            ,
                            {
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' onclick = 'binDataEdit(" + '"' + row.STOCK_ID + '"' + "," + '"' + row.DATE_REPAIR + '"' + ")' class='btn btn-danger btn-xs'><i class='fa fa-edit'></i> Edit</button>"
                                }
                            }


                        ]
                    });
                    $("#modalMsgLoading").modal('toggle');


                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                }
            });
        }
        function binDataSeemore(STOCK_ID, DATE_REPAIR) {
            $.ajax({
                type: "POST",
                url: "RepairInput.aspx/AjaxGetSeemorDataStock",
                data: '{STOCK_ID: "' + STOCK_ID + '",DATE_REPAIR: "' + DATE_REPAIR + '"}',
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
                        $("#lbRepairBy").empty();
                        $("#lbRepairBy").append(_data[0]["FIRST_NAME"] + "(" + _data[0]["DATE_REPAIR"] + ")");
                        $("#btnLoadPDF").empty();
                        $("#btnLoadPDF").append(_data[0]["PDF"]);
                        $("#btnLoadIMG").empty();
                        $("#btnLoadIMG").append(_data[0]["IMG"]);
                        $("#txtBarcodeDetail").val(_data[0]["STOCK_ID"]);
                        $("#txtJigCodeDetail").val(_data[0]["JIG_CODE"]);
                        $("#txtJigNameDetail").val(_data[0]["JIG_NAME"]);
                        $("#txtJigRankDetail").val(_data[0]["JIGRANK"]);
                        $("#txtTimeDetail").val(_data[0]["WORKTIME"]);
                        $("#txtCooperateDetail").val(_data[0]["COOPERATED"]);
                        $("#TextAreaTroubleDetail").val(_data[0]["TROUBLE"]);
                        $("#TextAreaCaseDetail").val(_data[0]["CASE"]);
                        $("#TextAreaActionDetail").val(_data[0]["ACTION"]);

                        $("#txtDetailSchedule").val(_data[0]["SCHEDULE"]);
                        $("#txtCategoryDetail").val(_data[0]["CATEGORY_NAME"]);

                        $("#modalMsgLoading").modal('toggle');
                        $('#modalSeemoreRepair').modal();

                    }
                    else {
                        $("#modalMsgLoading").modal('toggle');
                        toastr.error("ไม่พบข้อมูลในระบบ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        }
        function CheckInput() {

            if ($("#TextAreaTrouble").val() == "") {
                $("#TextAreaTrouble").focus();
                toastr.error("กรุณาป้อน Trouble!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#TextAreaCase").val() == "") {
                $("#TextAreaCase").focus();
                toastr.error("กรุณาป้อน Case!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#TextAreaAction").val() == "") {
                $("#TextAreaAction").focus();
                toastr.error("กรุณาป้อน Action!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtTime").val() == "") {
                $("#txtTime").focus();
                toastr.error("กรุณาระบุเวลาในการทำงานด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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


            $(function () {
                $("#txtSchedule").datetimepicker({ format: 'YYYY-MM-DD' });

            });

            $("#modalRepair").on("hidden.bs.modal", function () {
                binDataHistory();
            });

            binDataHistory();
            $('body').on('click', '#btnLoadPDF', function () {
                var Path = "../../content/RepairHistory/PDF/" + $("#btnLoadPDF").html() + "";
                window.open(Path);
            });

            $('body').on('click', '#btnLoadIMG', function () {
                var Path = "../../content/RepairHistory/IMG/" + $("#btnLoadIMG").html() + "";
                window.open(Path);
            });

            $('body').on('click', '#btnLoadPDF1', function () {
                var Path = "../../content/RepairHistory/PDF/" + $("#btnLoadPDF1").html() + "";
                window.open(Path);
            });

            $('body').on('click', '#btnLoadIMG1', function () {
                var Path = "../../content/RepairHistory/IMG/" + $("#btnLoadIMG1").html() + "";
                window.open(Path);
            });


            $("#txtSearch").on('keydown', function postinput() {


                var key = event.keyCode;
                if (key == 13) {

                    $.ajax({
                        type: "POST",
                        url: "RepairInput.aspx/AjaxGetDataStock",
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
                                $("#txtBarcode").val(_data[0]["STOCK_ID"]);
                                $("#txtJigCode").val(_data[0]["JIG_CODE"]);
                                $("#txtJigName").val(_data[0]["JIG_NAME"]);

                                $("#modalMsgLoading").modal('toggle');

                                binDataHistory();
                            }
                            else {
                                $("#modalMsgLoading").modal('toggle');
                                toastr.error("ไม่พบข้อมูลในระบบ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

                }
            });

            $('body').on('click', '#btnSave', function () {
                if (CheckInput()) {
                    var filetypeImg = getFileExtension2($("#filePicture").val());
                    var filetypePdf = getFileExtension2($("#filePDF").val());
                    var tempData = {};
                    $.extend(tempData, {
                        STOCK_ID: ($("#txtBarcode").val()),
                        ACTION: ($("#TextAreaAction").val()),
                        CASE: ($("#TextAreaCase").val()),
                        TROUBLE: ($("#TextAreaTrouble").val()),
                        REPAIR_BY: sessionStorage.Empno,
                        DATE_REPAIR: ($("#infor2").html()),
                        IMGFILE: (tempPic),
                        PDFFILE: (tempPDF),
                        TYPEIMG: (filetypeImg),
                        TYPEPDF: (filetypePdf),
                        WORKTIME: ($("#txtTime").val()),
                        COOPERATED: ($("#txtCooperate").val()),
                        SCHEDULE: ($("#txtSchedule").val()),
                        CATEGORY_ID: ($("#ddlCause").val())
                    });
                    $.ajax({
                        type: "POST",
                        url: "CheckRepair.aspx/UpdateHistory",
                        data: "{RepairHistory: " + JSON.stringify(tempData) + "}",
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
                            $("#modalMsgLoading").modal('toggle');
                            if (_data == "true") {
                                $("#modalAddModel").modal('toggle');
                                swal({
                                    title: "ข้อความแจ้งเตือนจากระบบ",
                                    text: "เรียบร้อยแล้วครับ",
                                    type: "success",
                                    dangerMode: true,
                                    confirmButtonClass: "btn-success",
                                    confirmButtonText: "OK"
                                },
                                       function () {
                                           $("#modalRepair").modal('toggle');
                                           binDataHistory();
                                       });
                            }
                            else {
                                toastr.error(_data + "กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                            alert(errorThrown);
                        }
                    });
                }

            });
        });

        function getFileExtension2(filename) {
            return filename.split('.').pop();
        }

        var ImageProcess = {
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
                        //   img.src = reader.result;
                        tempPic = reader.result;
                        $(':loading').loading('stop');
                    }
                    reader.onerror = function () { Defer.resolve(null); };
                    reader.readAsDataURL(element.files[0]);
                    return Defer.promise();
                } else {
                    alert('เลือกได้เฉพาะ .jpg, .jpeg');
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
        function ImageLoad(myFileImage, imgObjId) {
            $('#modalRepair').loading({
                theme: 'dark',
                message: 'กรุณาสักกระเดี๋ยวใจ',
                start: true
            });
            $.when(ImageProcess.encodeImageFileAsURL(myFileImage)).then(
                function (Data) {
                    var newDataUri = ImageProcess.imageToDataUri(Data, ImageProcess.reduceResolution(Data.width), ImageProcess.reduceResolution(Data.height));
                    //Display('imgQuiz', newDataUri);
                    //  tempPic = newDataUri;
                });
        }

        // Drawing Base64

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
                    reader.onloadend = function (event) {

                        // img.src = reader.result;
                        tempPDF = event.target.result;
                        $(':loading').loading('stop');
                    }
                    reader.onerror = function () {
                        var _this = this; // _this won't change
                        alert(_this.reader.error);
                        Defer.resolve(null);
                    };
                    reader.readAsDataURL(element.files[0]);
                    return Defer.promise();
                } else {
                    alert('เลือกได้เฉพาะ .PDF');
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
            $('#modalRepair').loading({
                theme: 'dark',
                message: 'กรุณาสักกระเดี๋ยวใจ',
                start: true
            });

            $.when(PDFProcess.encodeImageFileAsURL(myFileImage)).then(
                function (Data) {
                    var newDataUri = PDFProcess.imageToDataUri(Data, PDFProcess.reduceResolution(Data.width), PDFProcess.reduceResolution(Data.height));
                    //Display('imgQuiz', newDataUri);
                    //  tempPic = newDataUri;
                });
        }
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Check History Repair <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>

    <div id="modalMsgLoading" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">

            <div class="modal-content" style="text-align: center">
                <br />
                <img alt="" src="../../images/loading/load.gif" width="250" height="250" />
                <br />


            </div>
        </div>

    </div>
    <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">
                <input type="text" class="form-control" id="txtSearch" placeholder="Scan Barcode......" style="width: 600px;">
            </div>

        </div>

        <!-- /.col-lg-12 -->


    </div>
    <asp:LinkButton ID="lbtnExport" OnClick="lbtnExport_Click" CssClass="btn btn-primary" runat="server"> <i class="fa fa-file-excel-o"></i> Excel</asp:LinkButton>
    <table id="example" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
        <thead>
            <tr>
                <th>ID</th>
                <th>JigName</th>
                <th>Repair By</th>
                <th>Trouble</th>
                <th></th>
                <th></th>
            </tr>
        </thead>


    </table>

    <div id="modalRepair" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header " style="font-weight: bold; font-size: x-large">
                    <span id="infor1"></span><span id="infor2"></span>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <div id="loading-always" class="loading-div">

                        <div class="form-horizontal ">
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">ID :</label>
                                <div class="col-sm-10">
                                    <input id="txtBarcode" type="text" class="form-control" readonly="readonly" />

                                </div>
                            </div>

                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">JigCode :</label>
                                <div class="col-sm-10">
                                    <input id="txtJigCode" type="text" class="form-control" readonly="readonly" />

                                </div>
                            </div>

                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">JigName :</label>
                                <div class="col-sm-10">
                                    <input id="txtJigName" type="text" class="form-control" readonly="readonly" />

                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Rank :</label>
                                <div class="col-sm-10">
                                    <input id="txtJigRank" type="text" class="form-control" readonly="readonly" style="width: 40%" />
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Trouble :</label>
                                <div class="col-sm-10">
                                    <textarea id="TextAreaTrouble" cols="20" rows="2" style="width: 100%" class="form-control" placeholder="ไม่เกิน 200 ตัวอักษร"></textarea>

                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Cause :</label>
                                <div class="col-sm-10">
                                    <select id="ddlCause" style="width: 50%" class="form-control">
                                    </select>

                                    <textarea id="TextAreaCase" cols="20" rows="5" style="width: 100%" class="form-control" placeholder="Detail Causeไม่เกิน 4,000 ตัวอักษร"></textarea>
                                </div>
                                <div class="col-sm-10">
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Action  :</label>
                                <div class="col-sm-10">
                                    <textarea id="TextAreaAction" cols="20" rows="5" style="width: 100%" class="form-control" placeholder="ไม่เกิน 4,000 ตัวอักษร"></textarea>
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">ใช้เวลา  :</label>

                                <div class="col-sm-4">


                                    <div class="input-group">

                                        <input type="text" class="form-control" id="txtTime" onkeypress="return isNumberKey(event)">
                                        <div class="input-group-addon"><i>นาที</i></div>
                                    </div>
                                </div>

                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Schedule  :</label>
                                <div class="col-sm-4">


                                    <div class="input-group">

                                        <input type="text" class="form-control" id="txtSchedule">
                                        <div class="input-group-addon"><i class="fa fa-calendar"></i></div>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Cooperate By  :</label>
                                <div class="col-sm-10">
                                    <input id="txtCooperate" type="text" style="width: 100%" class="form-control" />
                                </div>

                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">PDF File :</label>
                                <div class="col-sm-10">
                                    <input id="filePDF" type="file" class="form-control" accept=".pdf" onchange="PDFLoad(this,'img');" style="width: 100%" />
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Image File  :</label>
                                <div class="col-sm-10">
                                    <input id="filePicture" type="file" class="form-control" accept=".jpg, .jpeg" onchange="ImageLoad(this,'img');" style="width: 100%" />
                                </div>
                            </div>

                        </div>


                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" id="btnclose" class="btn btn-secondary" data-dismiss="modal">ยกเลิก</button>
                    <button type="button" id="btnSave" class="btn btn-primary">บันทึกข้อมูล</button>
                </div>
            </div>


        </div>
    </div>

    <div id="modalSeemoreRepair" class="modal fade bd-example-modal-lg" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">

                <div class="modal-content">
                    <div class="modal-header " style="font-weight: bold;">
                        <span id="infor"></span>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">


                        <div class="form-horizontal ">
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">ID :</label>
                                <div class="col-sm-10">
                                    <input id="txtBarcodeDetail" type="text" class="form-control" readonly="readonly" />

                                </div>
                            </div>

                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">JigCode :</label>
                                <div class="col-sm-10">
                                    <input id="txtJigCodeDetail" type="text" class="form-control" readonly="readonly" />

                                </div>
                            </div>

                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">JigName :</label>
                                <div class="col-sm-10">
                                    <input id="txtJigNameDetail" type="text" class="form-control" readonly="readonly" />

                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">JigRank :</label>
                                <div class="col-sm-10">
                                    <input id="txtJigRankDetail" type="text" class="form-control" readonly="readonly" />

                                </div>
                            </div>


                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Trouble :</label>
                                <div class="col-sm-10">
                                    <textarea id="TextAreaTroubleDetail" cols="20" rows="2" style="width: 100%; background-color: #f1f29b" class="form-control" placeholder="ไม่เกิน 200 ตัวอักษร"></textarea>

                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Cause :</label>
                                <div class="col-sm-10">
                                </div>

                                <div class="col-sm-10">

                                    <input id="txtCategoryDetail" type="text" class="form-control" readonly="readonly" />
                                    <textarea id="TextAreaCaseDetail" cols="20" rows="5" style="width: 100%" class="form-control" placeholder="Detail Causeไม่เกิน 4,000 ตัวอักษร"></textarea>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Action  :</label>
                                <div class="col-sm-10">
                                    <textarea id="TextAreaActionDetail" cols="20" rows="8" style="width: 100%; background-color: #f1f29b" class="form-control" placeholder="ไม่เกิน 4,000 ตัวอักษร"></textarea>
                                </div>
                            </div>


                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">ใช้เวลา  :</label>

                                <div class="col-sm-4">


                                    <div class="input-group">

                                        <input type="text" class="form-control" id="txtTimeDetail" onkeypress="return isNumberKey(event)">
                                        <div class="input-group-addon"><i>นาที</i></div>
                                    </div>
                                </div>

                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Schedule  :</label>
                                <div class="col-sm-4">


                                    <div class="input-group">

                                        <input type="text" class="form-control" id="txtDetailSchedule">
                                        <div class="input-group-addon"><i class="fa fa-calendar"></i></div>
                                    </div>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Cooperated  :</label>
                                <div class="col-sm-6">
                                    <input id="txtCooperateDetail" type="text" style="width: 100%" class="form-control" readonly="readonly" />
                                </div>

                            </div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">PDE  :</label>
                                <div class="col-sm-10">
                                    <a id="btnLoadPDF" href="#" class="btn btn-default btn-sm" style="font-weight: bold"><i class="fa fa-download">load pdf click</i></a>
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">IMG  :</label>
                                <div class="col-sm-10">
                                    <a id="btnLoadIMG" href="#" class="btn btn-default btn-sm" style="font-weight: bold"><i class="fa fa-download">load image click</i></a>
                                </div>
                            </div>

                        </div>
                    </div>
                    <div class="modal-footer">
                        <%--<button type="button" id="btnclose" class="btn btn-secondary" data-dismiss="modal">ยกเลิก</button>
                        <button type="button" id="btnSave" class="btn btn-primary">บันทึกข้อมูล</button>--%>
                    </div>
                </div>
            </div>

        </div>
    </div>

    <asp:GridView ID="GridView1" runat="server" >
       
    </asp:GridView>
</asp:Content>
