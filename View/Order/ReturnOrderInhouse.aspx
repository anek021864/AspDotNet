<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="ReturnOrderInhouse.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Order.ReturnOrderInhouse" %>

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
        var estimateCostFile = "0";
        var drawingFile = "0";
        var inspectionFile = "0";
        var otherAttachFile = "0";
        var rneFile = "0";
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
                        drawingFile = event.target.result;
                        // tempPDF = reader.result;

                        //Open loading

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
            // Close loading



            $.when(PDFProcess.encodeImageFileAsURL(myFileImage)).then(
                function (Data) {
                    var newDataUri = PDFProcess.imageToDataUri(Data, PDFProcess.reduceResolution(Data.width), PDFProcess.reduceResolution(Data.height));
                    //Display('imgQuiz', newDataUri);
                    //  tempPic = newDataUri;
                });
        }
        var PDFProcess2 = {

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
                        inspectionFile = event.target.result;
                        // tempPDF = reader.result;

                        //Open loading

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
        function PDFLoad2(myFileImage, imgObjId) {
            // Close loading



            $.when(PDFProcess2.encodeImageFileAsURL(myFileImage)).then(
                function (Data) {
                    var newDataUri = PDFProcess2.imageToDataUri(Data, PDFProcess2.reduceResolution(Data.width), PDFProcess2.reduceResolution(Data.height));
                    //Display('imgQuiz', newDataUri);
                    //  tempPic = newDataUri;
                });
        }
        var PDFProcess3 = {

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
                        estimateCostFile = event.target.result;
                        // tempPDF = reader.result;

                        //Open loading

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
        function PDFLoad3(myFileImage, imgObjId) {
            // Close loading



            $.when(PDFProcess3.encodeImageFileAsURL(myFileImage)).then(
                function (Data) {
                    var newDataUri = PDFProcess3.imageToDataUri(Data, PDFProcess3.reduceResolution(Data.width), PDFProcess3.reduceResolution(Data.height));
                    //Display('imgQuiz', newDataUri);
                    //  tempPic = newDataUri;
                });
        }
        var PDFProcess4 = {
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
                        otherAttachFile = event.target.result;
                        // tempPDF = reader.result;

                        //Open loading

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
        function PDFLoad4(myFileImage, imgObjId) {
            // Close loading
            $.when(PDFProcess4.encodeImageFileAsURL(myFileImage)).then(
                function (Data) {
                    var newDataUri = PDFProcess4.imageToDataUri(Data, PDFProcess4.reduceResolution(Data.width), PDFProcess4.reduceResolution(Data.height));
                    //Display('imgQuiz', newDataUri);
                    //tempPic = newDataUri;
                });
        }
        var PDFProcess5 = {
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
                        rneFile = event.target.result;
                        // tempPDF = reader.result;

                        //Open loading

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
        function PDFLoad5(myFileImage, imgObjId) {
            // Close loading
            $.when(PDFProcess5.encodeImageFileAsURL(myFileImage)).then(
                function (Data) {
                    var newDataUri = PDFProcess5.imageToDataUri(Data, PDFProcess5.reduceResolution(Data.width), PDFProcess5.reduceResolution(Data.height));
                    //Display('imgQuiz', newDataUri);
                    //tempPic = newDataUri;
                });
        }

        function setTDMStep(functionID) {
            $("#ddlStepProduct").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "InhouseTDM_PDEI.aspx/AjaxGetTDMStep",
                data: '{functionID: "' + functionID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlStepProduct").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlStepProduct").append('<option value=' + value.STEP_ID + '>' + value.STEP_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setTDMFunction(detailID) {
            $("#ddlFuntionProduct").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "InhouseTDM_PDEI.aspx/AjaxGetTDMFunction",
                data: '{detailID: "' + detailID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlFuntionProduct").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlFuntionProduct").append('<option value=' + value.FUNCTION_ID + '>' + value.FUNCTION_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setTDMDetail(categoryID) {
            $("#ddlDetailProduct").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "InhouseTDM_PDEI.aspx/AjaxGetTDMDetail",
                data: '{categoryID: "' + categoryID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlDetailProduct").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlDetailProduct").append('<option value=' + value.DETAIL_ID + '>' + value.DETAIL_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setTDMCategory() {
            $("#ddlCategoryProduct").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "InhouseTDM_PDEI.aspx/AjaxGetTDMCategory",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlCategoryProduct").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlCategoryProduct").append('<option value=' + value.CATEGORY_ID + '>' + value.CATEGORY_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setTDMTypeJig() {
            $("#DDLTypeJig").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "InhouseTDM_PDEI.aspx/AjaxGetTDMTypeJig",

                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLTypeJig").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#DDLTypeJig").append('<option value=' + value.TDM_TYPE_ID + '>' + value.TDM_TYPE_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function downloadDrawing(Path) {
            if (Path != "null") {
                window.open(Path);

            }
            else {
                toastr.error("ยังไม่มี Drawing ครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        function DeleteOrder(OrderID) {
            if (confirm("Are you sure delete ?") == false) {
                return false;
            }
            else {
                $.ajax({
                    type: "POST",
                    url: "ReturnOrder.aspx/DeleteOrder",
                    data: '{OrderID: "' + OrderID + '"}',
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
                        var _data = response.d;


                        if (_data == "true") {

                            alert("Delete Order Success");
                            bindDataNoRefresh();
                        }
                        else {
                            toastr.error(_data, "ข้อความแจ้งเตือนจากระบบ", {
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
        }
        function EditOrder(tempData) {
            $.ajax({
                type: "POST",
                url: "ReturnOrder.aspx/AjaxEditOrder",
                // data: "{NewOrder: " + JSON.stringify(tempData) + "}",
                data: "{NewOrder: " + JSON.stringify(tempData) + ",Modify: " + JSON.stringify(listData) + "}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                beforeSend: function () {
                    $("#modalReject").modal('toggle');
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    var _data = response.d;
                    // _data = $.parseJSON(_data);

                    if (_data == "true") {
                        $("#modalReject").modal('toggle');
                        $("#modalOrder").modal("toggle");

                        swal.fire({
                            title: "System notification message",
                            text: "Order edited successfully",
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
                                window.location = "../../View/Order/ReturnOrderInhouse.aspx";
                            }
                        });
                    }
                    else {
                        $("#modalReject").modal();
                        toastr.error(_data + " หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        function calandar() {
            $(function () {
                $("#txtDelDate").datetimepicker({ format: 'YYYY-MM-DD' });
                $("#txtDebugDate").datetimepicker({ format: 'YYYY-MM-DD' });
                $("#txtSendingDate").datetimepicker({ format: 'YYYY-MM-DD' });
            });
        }
        function clearOrder() {
            $("#centerID").html("");
            $("#detailOrderID").empty();
            $("#detailJigCode").empty();
            $("#detailJigName").empty();
            $("#detailRev").empty();
            $("#centerID").empty();
            $("#detailModel").empty();
            $("#detailBudget").empty();
            $("#detailPHASE").empty();
            $("#detailType").empty();
            $("#detailQty").empty();
            $("#detailClassifier").empty();
            $("#detailPrice").empty();
            $("#detailCurrency").empty();

            $("#detailAmount").empty();
            $("#detailDelDate").empty();
            $("#detailDebugDate").empty();
            $("#detailSendingDate").empty();
            $("#detailT").empty();
            $("#detailT1").empty();
            $("#detailT2").empty();
            $("#detailSupplier").empty();
            $("#detailReq").empty();
            $("#detailUse").empty();
            $("#detailPay").empty();
            $("#detailSubledger").empty();
            $("#detailCountry").empty();
            $("#detailFixAsset").empty();
            $("#detailRemark").empty();

            $("#lbRequest").empty();
            $("#lbDate").empty();
            $("#lbChecked").empty();
            $("#lbDateChecked").empty();
            $("#txtFixAsset").val("");
        }
        function SetDelay() {
            //$("#DDLCurrency").val("0");
            var num = (parseFloat($("#txtPrice").val()) + parseFloat($("#txtDesignCost").val())) * parseInt($("#txtQty").val());
            $("#txtAmount").val(num);
            //$('input[type=radio][name=gender]').each(function () { $(this).prop('checked', false); });
            $("#txtFixAsset").val("");

        }
        function keyupTxtPrice() {
            $("#DDLCurrency").val("0");
        }
        function isNumberKey(evt) {
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode != 46 && charCode > 31
                && (charCode < 48 || charCode > 57))
                return false;

            return true;
        }
        function setSupplier() {
            $("#DDLT").empty();
            $("#ddlSupplier").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetSupplier",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlSupplier").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {

                        $("#ddlSupplier").append('<option value=' + value.SUP_ID + '>' + value.SUP_NAME_SUB + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setSupplier1(T) {
            $("#DDLT1").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetSupplier1",
                data: '{T: "' + T + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLT1").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#DDLT1").append('<option value=' + value.SUP_ID + '>' + value.SUP_NAME_SUB + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setSupplier2(T, T1) {
            $("#DDLT2").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetSupplier2",
                data: '{T: "' + T + '",T1: "' + T1 + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLT2").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#DDLT2").append('<option value=' + value.SUP_ID + '>' + value.SUP_NAME_SUB + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setSendingCheck() {

            var dep = sessionStorage.Depcode;
            var _data;
            $("#DDLJ3UP").empty();
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetCheckRegister",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLJ3UP").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#DDLJ3UP").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setCurrency() {

            $("#DDLCurrency").empty();
            var EXCHANGE_RATE;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetCurrency",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLCurrency").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#DDLCurrency").append('<option value=' + value.CURRENCY + '>' + value.CURRENCY_NAME + '</option>');
                        EXCHANGE_RATE = value.EXCHANGE_RATE;
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
            return EXCHANGE_RATE;
        }
        function setBG(Model) {

            $("#ddlBudget").empty();
            var _data;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetBudget",
                data: '{_Model: "' + Model + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlBudget").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlBudget").append('<option value=' + value.BG + '>' + value.BG + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setModel() {
            $("#DDLModel").empty();
            $("#ddlBudget").empty();
            $("#ddlBudget").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetModel",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLModel").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#DDLModel").append('<option value=' + value.MODEL + '>' + value.MODEL + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setModelName() {

            $("#DDLModelName").empty();

            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetModelNew",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLModelName").append('<option value=' + "0" + '>' + "Please select" + '</option>');
                    $.each(_data, function (_data, value) {

                        $("#DDLModelName").append('<option value=' + value.MODEL_ID + '>' + value.MODEL_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setRequest() {
            $("#ddlReq").empty();
            //$("#ddlReq").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            //$("#ddlReq").append('<option value=' + sessionStorage.WC + '>' + sessionStorage.WC + '</option>');

            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetRequest",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlReq").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlReq").append('<option value=' + value.REQUEST_WC + '>' + value.REQUEST_WC + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

        }
        function setUse() {

            $("#ddlUse").empty();
            var WC = sessionStorage.WC;
            var _data;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetUse",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlUse").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlUse").append('<option value=' + value.USE_WC + '>' + value.USE_WC + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function setPay() {

            $("#ddlPay").empty();
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetPay",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlPay").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlPay").append('<option value=' + value.PAY_ID + '>' + value.PAY_ID + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });



            //$("#ddlPay").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            //$("#ddlPay").append('<option value=' + "5600" + '>' + "5600" + '</option>');
            //$("#ddlPay").append('<option value=' + "N560" + '>' + "N560" + '</option>');
            //$("#ddlPay").append('<option value=' + "5100" + '>' + "5100" + '</option>');
        }
        function setClassifier() {

            $("#ddlClassifier").empty();
            $("#ddlClassifier").append('<option value=' + "PCS" + '>' + "PCS" + '</option>');
            //$.ajax({
            //    type: "POST",
            //    url: "NewOrder.aspx/AjaxGetClassifier",
            //    contentType: "application/json; charset=utf-8",
            //    dataType: "json",
            //    async: false,
            //    success: function (response) {
            //        _data = response.d;
            //        _data = $.parseJSON(_data);
            //        $("#ddlClassifier").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            //        $.each(_data, function (_data, value) {
            //            $("#ddlClassifier").append('<option value=' + value.CLASSIFIER_NAME + '>' + value.CLASSIFIER_NAME + '</option>');

            //        });
            //    },
            //    error: function (XMLHttpRequest, textStatus, errorThrown) {

            //    }
            //});



            //$("#ddlPay").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            //$("#ddlPay").append('<option value=' + "5600" + '>' + "5600" + '</option>');
            //$("#ddlPay").append('<option value=' + "N560" + '>' + "N560" + '</option>');
            //$("#ddlPay").append('<option value=' + "5100" + '>' + "5100" + '</option>');
        }
        function setPhase() {

            $("#DDLPHASE").empty();
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetPhase",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#DDLPHASE").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#DDLPHASE").append('<option value=' + value.PHASE_NAME + '>' + value.PHASE_NAME + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });



            //$("#ddlPay").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            //$("#ddlPay").append('<option value=' + "5600" + '>' + "5600" + '</option>');
            //$("#ddlPay").append('<option value=' + "N560" + '>' + "N560" + '</option>');
            //$("#ddlPay").append('<option value=' + "5100" + '>' + "5100" + '</option>');
        }
        function setOrderSlip(Order_ID) {
            $('input[type=radio][name=gender]').each(function () { $(this).prop('checked', false); });
            var _data;
            $.ajax({
                type: "POST",
                url: "ReturnOrder.aspx/AjaxGetDetailOrder",
                data: '{Order_ID: "' + Order_ID + '"}',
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
                    $("#modalOrder").modal();
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $.each(_data, function (_data, value) {
                        var user = value;
                        if (user.IMAGE != null) {
                            image = "../../content/FilePicture/" + user.IMAGE + "";
                        }
                        else {
                            image = "../../content/FilePicture/no_image.png";
                        }
                        $("#Image1").attr("src", image)
                        $("#txtOrderID").empty();
                        $("#txtJigCode").empty();
                        $("#txtJigName").empty();
                        $("#txtRev").empty();
                        $("#txtOrderID").append(value.ORDER_ID);
                        $("#txtJigCode").append(value.JIG_CODE);
                        $("#centerID").html("");
                        $("#centerID").append(value.CENTER_ID);
                        $("#txtJigName").append(value.JIG_NAME);
                        $("#txtRev").append(value.REV);
                        $("#txtQty").empty;
                        $("#txtQty").val(value.QTY);
                        $("#txtPrice").empty;
                        $("#txtPrice").val(value.PRICE);
                        $("#txtAmount").empty;
                        $("#txtAmount").val(value.AMOUNT);

                        $("#txtDelDate").empty;
                        $("#txtDelDate").val(value.DELDATE);
                        $("#txtDebugDate").empty;
                        $("#txtDebugDate").val(value.DEBUGDATE);
                        $("#txtSendingDate").empty;
                        $("#txtSendingDate").val(value.SENDINGDATE);
                        $("#DDLT1").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                        $("#DDLT2").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');

                        setTDMCategory();
                        setTDMTypeJig();
                        setClassifier();
                        setPhase();
                        setModel();
                        setModelName();
                        $("#DDLModel").val(value.MODEL);
                        setBG($("#DDLModel").val());
                        $("#ddlBudget").val(value.BUDGET);
                        $("#DDLPHASE").val(value.PHASE);
                        $("#ddlType").val(value.TYPE);
                        $("#ddlClassifier").val(value.CLASSIFIER);
                        setCurrency("");
                        setSendingCheck();
                        setSupplier();
                        setRequest();
                        setUse();
                        setPay();

                        $("#spnComment").empty();
                        $("#spnComment").append("Comment : " + value.REV_ORDER);

                        $("#txtListPart").val(value.PARTLIST_MODIFY);
                        $("#txtRemark").val(value.REMARK);
                        $("#txtComment").val(value.CHT);
                        $("#divRNE").hide();

                        listData = [];
                        $("#lbIDSelect").empty();
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(XMLHttpRequest);
                }
            });


        }
        function getDataRegisterJig() {
            var _data;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetDataRegisterSuccess",
                data: '{Keyword: "' + $("#txtSearch").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,

                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#countAttachPicture").empty();
                    $("#countAttachPicture").append("จำนวนทั้งหมด: " + _data.length + " รายการ");
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

            return _data;
        }
        function ValidFrom() {
            if ($("input[name='urgent']:checked").val() == "Y") {
                if ($("#urgentReason").val() == "") {
                    document.getElementById("urgentReason").focus();
                    toastr.error("Input Urgent Reason ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("input[name='instrument']:checked").val() == "Y") {
                if (rneFile == "0") {
                    toastr.error("Please attach file RNE", "ข้อความแจ้งเตือนจากระบบ", {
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

            if (document.getElementById("DDLModelName").value == "0") {
                document.getElementById("DDLModelName").focus();
                toastr.error("Please Select Model !!!", "Message from system", {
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
            if (document.getElementById("DDLModel").value == "0") {
                document.getElementById("DDLModel").focus();
                toastr.error("Please select budget name!!!", "ข้อความแจ้งเตือนจากระบบ", {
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



            if (document.getElementById("DDLPHASE").value == "0") {
                document.getElementById("DDLPHASE").focus();
                toastr.error("ป้อน BG ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if (document.getElementById("ddlType").value == "0") {
                document.getElementById("ddlType").focus();
                toastr.error("Select Type ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("input[name='gender']:checked").val() == undefined) {

                toastr.error("Input Type Order  ด้วยครับ", "ข้อความแจ้งเตือนจากระบบ", {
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


            if (document.getElementById("txtQty").value == "") {
                document.getElementById("txtQty").focus();
                toastr.error("Input Qty ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            if (document.getElementById("ddlClassifier").value == "0") {
                document.getElementById("ddlClassifier").focus();
                toastr.error("Select Classifier ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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


            if (document.getElementById("txtDelDate").value == "") {
                document.getElementById("txtDelDate").focus();
                toastr.error("Input delDate ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if (document.getElementById("txtDebugDate").value == "") {
                document.getElementById("txtDebugDate").focus();
                toastr.error("Input debugDate ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if (document.getElementById("txtSendingDate").value == "") {
                document.getElementById("txtSendingDate").focus();
                toastr.error("Input SendingDate ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            var text = sessionStorage.WC;
            if (text.includes("N")) {

                if (document.getElementById("ddlCategoryProduct").value == "0") {
                    document.getElementById("ddlCategoryProduct").focus();
                    toastr.error("กรุณาเลือก TDM product category ", "ข้อความแจ้งเตือนจากระบบ", {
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

                if (document.getElementById("ddlDetailProduct").value == "0") {
                    document.getElementById("ddlDetailProduct").focus();
                    toastr.error("กรุณาเลือก TDM detail product ", "ข้อความแจ้งเตือนจากระบบ", {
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

                if (document.getElementById("ddlFuntionProduct").value == "0") {
                    document.getElementById("ddlFuntionProduct").focus();
                    toastr.error("กรุณาเลือก TDM function product ", "ข้อความแจ้งเตือนจากระบบ", {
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

                if (document.getElementById("ddlStepProduct").value == "0") {
                    document.getElementById("ddlStepProduct").focus();
                    toastr.error("กรุณาเลือก TDM step product ", "ข้อความแจ้งเตือนจากระบบ", {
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

            if (document.getElementById("ddlReq").value == "0") {
                document.getElementById("ddlReq").focus();
                toastr.error("Select Request WC ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if (document.getElementById("ddlUse").value == "0") {
                document.getElementById("ddlUse").focus();
                toastr.error("Select Use ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if (document.getElementById("ddlPay").value == "0") {
                document.getElementById("ddlPay").focus();
                toastr.error("Select Pay WC ด้วยครับ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            if (document.getElementById("DDLJ3UP").value == "0") {
                document.getElementById("DDLJ3UP").focus();
                toastr.error("Select Sending to J3UP ด้วยครับ", "ข้อความแจ้งเตือนจากระบบ", {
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
            if (document.getElementById("txtComment").value == "") {
                document.getElementById("txtComment").focus();
                toastr.error("กรุณาป้อน Comment ด้วยครับ", "ข้อความแจ้งเตือนจากระบบ", {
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

            if ($("input[name='gender']:checked").val() == "INHOUSE_MODIFY" || $("input[name='gender']:checked").val() == "INHOUSE_REPAIR") {
                if (document.getElementById("txtListPart").value == "") {
                    document.getElementById("txtListPart").focus();
                    toastr.error("Input part  ด้วยครับ", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("input[name='gender']:checked").val() == "INHOUSE_MODIFY") {

                if (listData.length == 0) {
                    toastr.error("Can't revision up because in process.", "ข้อความแจ้งเตือนจากระบบ", {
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
                if (drawingFile == "0") {
                    alert("Please select drawing file !!!");
                    return false;
                }
                if (inspectionFile == "0") {
                    alert("Please select inspection file !!!");
                    return false;
                }
                if (estimateCostFile == "0") {
                    alert("Please select estimatcost file !!!");
                    return false;
                }

            }
            if (document.getElementById("DDLInspection").value == "0") {
                document.getElementById("DDLInspection").focus();
                toastr.error("กรุณาเลือก Inspection ", "ข้อความแจ้งเตือนจากระบบ", {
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
            alert("Please check Currency again");

            if (confirm("Are you sure save ?") == false) {
                return false;
            }
            else {

                return true;
            }
        }
        function detailOrder(OrderID) {
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetDetailOrder",
                data: '{OrderID: "' + OrderID + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    clearOrder();
                    $.each(_data, function (_data, value) {
                        var user = value;
                        if (user.IMAGE != null) {
                            image = "../../content/FilePicture/" + user.IMAGE + "";
                        }
                        else {
                            image = "../../content/FilePicture/no_image.png";
                        }
                        $("#imgDetail").attr("src", image)
                        $("#detailOrderID").append(value.ORDER_ID);
                        $("#detailJigCode").append(value.JIG_CODE);
                        $("#detailJigName").append(value.JIG_NAME);
                        $("#detailRev").append(value.REV);
                        $("#detailModel").append(value.MODEL);
                        $("#detailBudget").append(value.BUDGET);
                        $("#detailPHASE").append(value.PHASE);
                        $("#detailType").append(value.TYPE);
                        $("#detailQty").append(value.QTY);
                        $("#detailClassifier").append(value.CLASSIFIER);
                        $("#detailPrice").append(value.PRICE + " --- [<span  style='background-color: #ebf875'> Actual Price :" + value.ACTUC_PRICE + " </span>]");
                        $("#detailCurrency").append(value.CURRENCY);
                        $("#detailAmount").append(value.AMOUNT);
                        $("#detailDelDate").append(value.DELDATE + "--- [<span  style='background-color: #ebf875'> PROMISED_DATE :" + value.PROMISED_DATE + " </span>]");
                        $("#detailDebugDate").append(value.DEBUGDATE);
                        $("#detailSendingDate").append(value.SENDINGDATE);
                        $("#detailT").append(value.SUP_NAME2);
                        $("#detailT1").append(value.SUP_NAME3);
                        $("#detailT2").append(value.SUP_NAME4);
                        $("#detailSupplier").append(value.SUP_NAME1 + " --- [<span  style='background-color: #ebf875'> Actual :" + value.ACTUC_SUPP_NAME + " </span>]");
                        $("#detailReq").append(value.REQ);
                        $("#detailUse").append(value.USE);
                        $("#detailPay").append(value.PAY);
                        $("#detailSubledger").append(value.SUBLEDGER);
                        $("#detailCountry").append(value.COUNTRY);
                        $("#detailFixAsset").append(value.MODIFYFIX);
                        $("#detailRemark").append(value.REMARK);

                        $("#lbRequest").append(value.FIRST_NAME);
                        $("#lbDate").append(value.DATEORDER);
                        $("#lbChecked").append(value.SENDINGCHECK1);
                        $("#lbDateChecked").append(value.CHECKORDERDATE);

                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
            $("#modalDetailOrder").modal();
        }     
        function setExchaneRate(Currency) {
            var EXCHANGE_RATE;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetExchangeRate",
                data: '{Currency: "' + Currency + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $.each(_data, function (_data, value) {
                        EXCHANGE_RATE = value.EXCHANGE_RATE;
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
            return EXCHANGE_RATE;
        }
        function bindData() {
            $.ajax({
                type: "POST",
                url: "ReturnOrderInhouse.aspx/AjaxGetDataReturnOrderTDM_PDEI",
                data: '{JigCode: "' + "" + '",RequestBy: "' + sessionStorage.Empno + '"}',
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
                    countWaitcheck = _data.length;
                    $("#countListOrder").empty();
                    $("#countListOrder").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");
                    $(function () {
                        $("#jsGrid").jsGrid({
                            width: "100%",

                            inserting: false,
                            sorting: true,
                            paging: true,
                            data: _data,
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
                                    css: "h6", width: 5, align: "center", title: "No", itemTemplate: function (value) {
                                        return CountNo++;
                                    }
                                },

                                { name: "JIG_NAME", type: "text", width: "30%", title: "JigName", css: "h6" },
                                { name: "JIG_CODE", type: "text", width: "20%", title: "JigCode", css: "h6" },
                                { name: "REV", type: "text", width: "5%", title: "Rev.", css: "h6" },
                                { name: "QTY", type: "text", width: "5%", title: "QTy", css: "h6" },
                                { name: "STATUS", type: "text", title: "Status", css: "h6" },
                                {
                                    width: "7%", css: "h6", itemTemplate: function (value, item) {
                                        var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);
                                        var $customButton = $(" <button type='button' id='btnAttachRegister' class='btn btn-primary btn-sm ' data-toggle='modal' ><i class='fa fa-edit'></i>&nbsp;แก้ไข</button>")
                                            .text(item.Name)
                                            .click(function (e) {
                                                setOrderSlip(item.ORDER_ID);
                                                e.stopPropagation();
                                            });

                                        return $result.add($customButton);
                                    }
                                },
                                {

                                    width: "7%", css: "h6", itemTemplate: function (value, item) {
                                        var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                                        var $customButton = $(" <button type='button' id='btnAttachRegister' class='btn btn-danger btn-sm ' data-toggle='modal' ><i class='fa fa-trash'></i>&nbsp;ลบ</button>")
                                            .text(item.Name)
                                            .click(function (e) {
                                                DeleteOrder(item.ORDER_ID);
                                                e.stopPropagation();
                                            });

                                        return $result.add($customButton);
                                    }
                                }

                            ]
                        });
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function bindDataNoRefresh() {
            $.ajax({
                type: "POST",
                url: "ReturnOrderInhouse.aspx/AjaxGetDataReturnOrderTDM_PDEI",
                data: '{JigCode: "' + "" + '",RequestBy: "' + sessionStorage.Empno + '"}',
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
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    countWaitcheck = _data.length;
                    $("#countListOrder").empty();
                    $("#countListOrder").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");
                    $(function () {
                        $("#jsGrid").jsGrid({
                            width: "100%",

                            inserting: false,
                            sorting: true,
                            paging: true,
                            data: _data,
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
                                    css: "h6", width: 5, align: "center", title: "No", itemTemplate: function (value) {
                                        return CountNo++;
                                    }
                                },

                                { name: "JIG_NAME", type: "text", width: "30%", title: "JigName", css: "h6" },
                                { name: "JIG_CODE", type: "text", width: "20%", title: "JigCode", css: "h6" },
                                { name: "REV", type: "text", width: "5%", title: "Rev.", css: "h6" },
                                { name: "QTY", type: "text", width: "5%", title: "QTy", css: "h6" },
                                { name: "STATUS", type: "text", title: "Status", css: "h6" },
                                {
                                    width: "7%", css: "h6", itemTemplate: function (value, item) {
                                        var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);
                                        var $customButton = $(" <button type='button' id='btnAttachRegister' class='btn btn-primary btn-sm ' data-toggle='modal' ><i class='fa fa-edit'></i>&nbsp;แก้ไข</button>")
                                            .text(item.Name)
                                            .click(function (e) {
                                                setOrderSlip(item.ORDER_ID);
                                                e.stopPropagation();
                                            });

                                        return $result.add($customButton);
                                    }
                                },
                                {

                                    width: "7%", css: "h6", itemTemplate: function (value, item) {
                                        var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                                        var $customButton = $(" <button type='button' id='btnAttachRegister' class='btn btn-danger btn-sm ' data-toggle='modal' ><i class='fa fa-trash'></i>&nbsp;ลบ</button>")
                                            .text(item.Name)
                                            .click(function (e) {
                                                DeleteOrder(item.ORDER_ID);
                                                e.stopPropagation();
                                            });

                                        return $result.add($customButton);
                                    }
                                }

                            ]
                        });
                    });

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function getDataHistoryOrderForCheck() {
            var _data;
            $.ajax({
                type: "POST",
                url: "NewOrder.aspx/AjaxGetHistoryOrder",
                data: '{Keyword: "' + $("#txtSearch").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,

                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    //$("#countAttachPicture").empty();
                    //$("#countAttachPicture").append("จำนวนทั้งหมด: " + _data.length + " รายการ");
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

            return _data;
        }
        function getDataCheckOrderRep() {
            var data = [];
            $.ajax({
                type: "POST",
                url: "ReplaceOrder.aspx/AjaxGetDataOrder",
                data: '{JigCode: "' + $("#txtJigCode").text() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,

                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    data = _data;

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
            return data;
        }
        var CountNo = 0;
        var listData = [];
        var table;
        var isNotModifyClicked = false;
        function test(index, id) {
            isNotModifyClicked = true; // ตั้งค่า flag เป็น true
            table = $('#tbChoose').DataTable();
            var remark = $("#" + id).val();
            if (remark == "") {
                alert("Please input remark !!!!");
                return false;
            }
            else {

                remark += " by " + sessionStorage.Welcome;
                $.ajax({
                    type: "POST",
                    url: "ModifyOrder.aspx/AjaxSetNotModify",
                    data: '{StockID: "' + id + '",Remark: "' + remark + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    async: false,
                    success: function (response) {
                        _data = response.d;

                        // ระงับการทำงานของ selectCallback ชั่วคราว
                        table.off('select.dt.dtCheckboxes');

                        table.rows().nodes().each(function (node, index) {
                            const rowData = table.row(node).data();
                            if (rowData && rowData.STOCK_ID === id) {
                                // ไม่ต้องใช้ .deselect() อีกต่อไป
                                table.row(node).remove();
                            }
                        });

                        // วาดตารางใหม่
                        table.draw();

                        // เปิดใช้งาน selectCallback กลับมา
                        table.on('select.dt.dtCheckboxes', function (e, dt, type, indexes) {
                            // โค้ด selectCallback เดิมของคุณ

                            // ดึงข้อมูลแถวจาก indexes
                            var nodes = dt.rows(indexes).nodes();
                            var selected = $(nodes[0]).find('input[type="checkbox"]').prop('checked');

                            // ...โค้ดทั้งหมดใน selectCallback เดิมของคุณ
                        });

                        isNotModifyClicked = false; // ตั้งค่า flag กลับเป็น false




                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });





            }

        }
        var tableFinish;
        function finishProcess(index, id) {

            var tableFinish = $('#tbFinishProcess').DataTable();
            var remark = $("#" + id).val();
            if (remark == "") {
                alert("Please input remark !!!!");
                return false;
            }
            else {

                remark += " by " + sessionStorage.Welcome;
                $.ajax({
                    type: "POST",
                    url: "ModifyOrder.aspx/AjaxSetFinishProcessModify",
                    data: '{StockID: "' + id + '",Remark: "' + "Finish Process By " + sessionStorage.Welcome + "-->" + remark + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    async: false,
                    success: function (response) {
                        _data = response.d;

                        tableFinish.rows().nodes().each(function (a, b) {
                            if ($(a).children().eq(1).text() == id) {
                                tableFinish.rows(a).remove();
                            }
                        });
                        //table.rows().invalidate();
                        tableFinish.draw();
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });





            }

        }
        async function setActualPrice(type, statusRegister, fixed) {

            try {

                actualPrice = await getCurrency($("#DDLCurrency").val(), parseFloat($("#txtPrice").val()));
                setSubledger(type, actualPrice + parseFloat($("#txtDesignCost").val()), statusRegister, fixed);

            } catch (error) {

            }
        }
        async function setEstPrice() {
            try {
                const price = await getCurrency($("#DDLCurrency").val(), parseFloat($("#txtPrice").val()));
                return price;

            } catch (error) {
                return error;
            }
        }
        var actualPrice = 0;
        async function getCurrency(currency, _actualPrice) {
            var URLAPI = '<%=ConfigurationManager.ConnectionStrings["URLAPI"].ConnectionString %>'
            //URLAPI = "http://localhost:5246/";

            try {
                const response = await fetch(URLAPI + 'PR/GetCurrency/' + currency);
                if (!response.ok) {
                    throw new Error(`HTTP error! status: ${response.status}`);
                }

                const dataJson = await response.json();
                const exchange = parseFloat(dataJson.exchangeRate);

                if (dataJson.currency === "THB") {
                    actualPrice = parseFloat(_actualPrice) * exchange * 1000;
                }
                else if (dataJson.currency === "USD") {
                    actualPrice = parseFloat(_actualPrice) * exchange;

                } else if (dataJson.currency === "JPY") {
                    actualPrice = parseFloat(_actualPrice) / exchange;
                }

                return actualPrice;

            } catch (error) {
                console.error("ไม่สามารถเชื่อมต่อ API ได้ : " + error);
                return null;
            }
        }
        $(document).ready(function () {
            $("#txtSubledger").prop('disabled', true);
            $("#txtFixAsset").prop('disabled', true);
            var wc = '<%=ConfigurationManager.ConnectionStrings["CHT"].ToString() %>'
            if (sessionStorage.Depcode != wc) {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }
            calandar();
            bindData();
            $("#urgentReason").prop('disabled', true);
            $("#urgentReason").val("");
            $('body').on('click', '#lbtnOrder', function () {
                if (!ValidFrom()) {
                    return false;
                }
                else {

                    var urgent = "";
                    var urgentDetail = "";
                    if ($("#ddlType").val() == "TDM") {
                        urgent = $("input[name='urgent']:checked").val();
                        urgentDetail = $("#urgentReason").val();
                    }
                    else {
                        urgent = "N";
                        urgentDetail = "";
                    }


                    if ($('#terms').is(':checked')) {
                        var tempData = {};
                        $.extend(tempData, {
                            ORDER_ID: ($("#txtOrderID").html()),
                            CENTER_ID: ($("#centerID").html()),
                            TYPE: ($("#ddlType").val()),
                            QTY: ($("#txtQty").val()),
                            CLASSIFIER: ($("#ddlClassifier").val()),
                            PRICE: ($("#txtPrice").val()),
                            SUBLEDGER: ($("#txtSubledger").val()),
                            AMOUNT: ($("#txtAmount").val()),
                            DELDATE: ($("#txtDelDate").val()),
                            SUPPLIER: ($("#ddlWC").val()),
                            REQ: ($("#ddlReq").val()),
                            USE: ($("#ddlUse").val()),
                            PAY: ($("#ddlPay").val()),
                            COUNTRY: ($("#txtCountry").val()),
                            STATUS: "Wait",
                            REQUESTBY: sessionStorage.Empno,
                            MODEL: ($("#DDLModel").val()),
                            PHASE: ($("#DDLPHASE").val()),
                            DEBUGDATE: ($("#txtDebugDate").val()),
                            SENDINGDATE: ($("#txtSendingDate").val()),
                            S1: ("0"),
                            S2: ("0"),
                            S3: ("0"),
                            ACTUALSUP: ("0"),
                            FREE: (""),
                            REMARK: ($("#txtRemark").val()),
                            SENDINGCHECK: ($("#DDLJ3UP").val()),
                            DATEORDER: (""),
                            MODIFYFIX: $("#txtFixAsset").val(),
                            CURRENCY: ($("#DDLCurrency").val()),
                            BUDGET: ($("#ddlBudget").val()),
                            REV_ORDER: ($("#txtRev").html()),
                            UPBARCODE: rneFile,
                            PARTLIST_MODIFY: ($("#txtListPart").val()),
                            COMMENT: ($("#txtComment").val()),
                            PRNUMBER: ($("#txtRefNumber").val()),
                            TYPE_SUB: ($("input[name='gender']:checked").val()),
                            DESIGN_COST: ($("#txtDesignCost").val()),
                            SUBLEDGER_NEW_DESIGN: ($("#txtSubledgerNewDesign").val()),
                            MODEL_ID: $("#DDLModelName").val(),
                            INSPECTION: $("#DDLInspection").val(),
                            PRIC_OF_SUP: ($("input[name='priceOf']:checked").val()),
                            MODEL_3D: ($("input[name='model3D']:checked").val()),
                            TDM_JOIN_ID: ($("#hiddenTDMJoinID").val()),
                            TDM_TYPE_JIG: ($("#DDLTypeJig").val()),
                            DRAWING_FILE: drawingFile,
                            EST_FILE: estimateCostFile,
                            INSP_FILE: inspectionFile,
                            OTHER_FILE: otherAttachFile,
                            URGENT: urgent,
                            URGENT_RESON: urgentDetail,
                            INCLUDE_CERT: $("input[name='instrument']:checked").val()
                        });
                        $.ajax({
                            type: "POST",
                            url: "ReturnOrder.aspx/AjaxCheckBudget",
                            data: "{NewOrder: " + JSON.stringify(tempData) + "}",
                            contentType: "application/json; charset=utf-8",
                            dataType: "json",
                            async: false,
                            beforeSend: function () {
                                $("#modalReject").modal('toggle');
                                $("#modalMsgLoading").modal({
                                    backdrop: 'static',
                                    keyboard: false
                                });

                            },
                            success: function (response) {
                                var _data = response.d;
                                $("#modalMsgLoading").modal('toggle');
                                if (_data == "OK") {
                                    EditOrder(tempData);

                                }
                                else if (_data == "NG") {

                                    swal.fire({
                                        title: "System notification message",
                                        text: "Budget ในการสั่งซื้อหมดแล้ว กรุณาแจ้งผู้ที่เกี่ยวข้องครับ!!!!!!!!!!!!",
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

                                        }
                                    });

                                }
                                else {
                                    swal.fire({
                                        title: "System notification message",
                                        text: "ยังไม่ได้ตั้ง Budget ในการสั่งซื้อ กรุณาแจ้งผู้ที่เกี่ยวข้องครับ!!!!!!!!!!!!",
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

                                        }
                                    });
                                }
                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception

                            }
                        });

                    }
                    else {

                        $('#terms').focus();
                        $("#terms").removeClass();
                        $("#terms").addClass("huge animated bounce");
                        toastr.error("กรุณากดยอมรับเงือนไข ก่อนสั่งซื้อ!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            $("#DDLModel").change(function () {
                setBG($("#DDLModel").val());
            });
            $("#DDLCurrency_notUse").change(function () {


                var MarkingCost = parseFloat($("#txtPrice").val());
                var DesignCost = parseFloat($("#txtDesignCost").val());
                var CostOrder = MarkingCost + DesignCost;



                $("#DDLOrderBy").attr("disabled", false);


                if ($("input[name='gender']:checked").val() == "INHOUSE_REPAIR") {
                    $("#txtSubledger").val("307800");
                }
                else {
                    if ($("#txtTypeAttach").val() == "1") {
                        if ($("#DDLCurrency").val() == "THB") {
                            $("#DDLOrderBy").attr("disabled", true);
                            $("#txtCountry").val("THAI");

                            if ((CostOrder) >= 20) {
                                $("#txtSubledger").val("001000");
                                $("#ddlPay").val("5100");
                            }
                            else if ((CostOrder) >= 0.001 && (CostOrder) <= 1.999) {
                                $("#txtSubledger").val("103000");
                                $("#ddlPay").val("0");
                            }
                            else if ((CostOrder) >= 2 && (CostOrder) <= 19.999) {
                                $("#txtSubledger").val("104010");
                                $("#ddlPay").val("0");
                            }

                        }
                        else if ($("#DDLCurrency").val() == "USD") {

                            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                            $("#txtCountry").val("USD");
                            if ((parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE)) >= 20000) {
                                $("#txtSubledger").val("001000");
                                $("#ddlPay").val("5100");
                            }
                            else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 19999) {
                                $("#txtSubledger").val("104010");
                                $("#ddlPay").val("0");
                            }
                            else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 1999) {
                                $("#txtSubledger").val("103000");
                                $("#ddlPay").val("0");
                            }

                        }
                        else if ($("#DDLCurrency").val() == "JPY") {

                            $("#txtCountry").val("JPY");
                            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                            if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 20000) {
                                $("#txtSubledger").val("001000");
                                $("#ddlPay").val("5100");
                            }
                            else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 19999) {
                                $("#txtSubledger").val("104010");
                                $("#ddlPay").val("0");
                            }
                            else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 1999) {
                                $("#txtSubledger").val("103000");
                                $("#ddlPay").val("0");
                            }
                        }

                        if ($("#DDLCurrency").val() == "THB") {

                            if ((CostOrder) >= 20) {
                                $("#txtSubledgerNewDesign").val("001000");

                            }
                            else if ((CostOrder) >= 0.001 && (CostOrder) <= 1.999) {
                                $("#txtSubledgerNewDesign").val("103000");

                            }
                            else if ((CostOrder) >= 2 && (CostOrder) <= 19.999) {
                                $("#txtSubledgerNewDesign").val("104010");

                            }

                        }
                        else if ($("#DDLCurrency").val() == "USD") {

                            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                            $("#txtCountry").val("USD");
                            if ((parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE)) >= 20000) {
                                $("#txtSubledgerNewDesign").val("001000");

                            }
                            else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 19999) {
                                $("#txtSubledgerNewDesign").val("104010");

                            }
                            else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 1999) {
                                $("#txtSubledgerNewDesign").val("103000");

                            }

                        }
                        else if ($("#DDLCurrency").val() == "JPY") {

                            $("#txtCountry").val("JPY");
                            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                            if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 20000) {
                                $("#txtSubledgerNewDesign").val("001000");

                            }
                            else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 19999) {
                                $("#txtSubledgerNewDesign").val("104010");

                            }
                            else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 1999) {
                                $("#txtSubledgerNewDesign").val("103000");

                            }
                        }


                    }
                    else {
                        if ($("#DDLCurrency").val() == "THB") {
                            $("#DDLOrderBy").attr("disabled", true);
                            $("#txtCountry").val("THAI");

                            if ((CostOrder) >= 20) {
                                $("#txtSubledger").val("001000");
                                $("#ddlPay").val("5100");
                            }
                            else if ((CostOrder) >= 0.001 && (CostOrder) <= 1.999) {
                                $("#txtSubledger").val("103000");
                                $("#ddlPay").val("0");
                            }
                            else if ((CostOrder) >= 2 && (CostOrder) <= 19.999) {
                                $("#txtSubledger").val("104010");
                                $("#ddlPay").val("0");
                            }

                        }
                        else if ($("#DDLCurrency").val() == "USD") {

                            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                            $("#txtCountry").val("USD");
                            if ((parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE)) >= 20000) {
                                $("#txtSubledger").val("001000");
                                $("#ddlPay").val("5100");
                            }
                            else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 19999) {
                                $("#txtSubledger").val("104010");
                                $("#ddlPay").val("0");
                            }
                            else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 1999) {
                                $("#txtSubledger").val("103000");
                                $("#ddlPay").val("0");
                            }

                        }
                        else if ($("#DDLCurrency").val() == "JPY") {

                            $("#txtCountry").val("JPY");
                            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                            if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 20000) {
                                $("#txtSubledger").val("001000");
                                $("#ddlPay").val("5100");
                            }
                            else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 19999) {
                                $("#txtSubledger").val("104010");
                                $("#ddlPay").val("0");
                            }
                            else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 1999) {
                                $("#txtSubledger").val("103000");
                                $("#ddlPay").val("0");
                            }
                        }
                    }
                }




            });


            $("#DDLCurrency").change(function () {


                var MarkingCost = parseFloat($("#txtPrice").val());
                var DesignCost = parseFloat($("#txtDesignCost").val());
                var CostOrder = MarkingCost + DesignCost;
                // SetDelay();

                $('input[type="radio"][name="instrument"]').prop('checked', false);

                if ($("input[name='gender']:checked").val() == "INHOUSE_REPAIR") {
                    $("#txtSubledger").val("307800");
                }
                else if ($("input[name='gender']:checked").val() == "INHOUSE_MODIFY") {
                    if ($("#txtTypeAttach").val() == "1") {
                        if ($("#DDLCurrency").val() == "THB") {
                            $("#DDLOrderBy").attr("disabled", true);
                            $("#txtCountry").val("THAI");

                            if ((CostOrder) >= 20) {
                                $("#txtSubledger").val("001000");
                                $("#ddlPay").val("5100");
                            }
                            else if ((CostOrder) >= 0.001 && (CostOrder) <= 19.999) {
                                $("#txtSubledger").val("307800");
                                $("#ddlPay").val("0");
                            }


                        }
                        else if ($("#DDLCurrency").val() == "USD") {

                            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                            $("#txtCountry").val("USD");
                            if ((parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE)) >= 20000) {
                                $("#txtSubledger").val("001000");
                                $("#ddlPay").val("5100");
                            }
                            else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 19999) {
                                $("#txtSubledger").val("307800");
                                $("#ddlPay").val("0");
                            }

                        }
                        else if ($("#DDLCurrency").val() == "JPY") {

                            $("#txtCountry").val("JPY");
                            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                            if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 20000) {
                                $("#txtSubledger").val("001000");
                                $("#ddlPay").val("5100");
                            }
                            else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 19999) {
                                $("#txtSubledger").val("307800");
                                $("#ddlPay").val("0");
                            }
                        }

                        if ($("#DDLCurrency").val() == "THB") {

                            if ((CostOrder) >= 20) {
                                $("#txtSubledgerNewDesign").val("001000");

                            }
                            else if ((CostOrder) >= 0.001 && (CostOrder) <= 1.999) {
                                $("#txtSubledgerNewDesign").val("103000");

                            }
                            else if ((CostOrder) >= 2 && (CostOrder) <= 19.999) {
                                $("#txtSubledgerNewDesign").val("104010");

                            }

                        }
                        else if ($("#DDLCurrency").val() == "USD") {

                            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                            $("#txtCountry").val("USD");
                            if ((parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE)) >= 20000) {
                                $("#txtSubledgerNewDesign").val("001000");

                            }
                            else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 19999) {
                                $("#txtSubledgerNewDesign").val("104010");

                            }
                            else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 1999) {
                                $("#txtSubledgerNewDesign").val("103000");

                            }

                        }
                        else if ($("#DDLCurrency").val() == "JPY") {

                            $("#txtCountry").val("JPY");
                            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                            if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 20000) {
                                $("#txtSubledgerNewDesign").val("001000");

                            }
                            else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 19999) {
                                $("#txtSubledgerNewDesign").val("104010");

                            }
                            else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 1999) {
                                $("#txtSubledgerNewDesign").val("103000");

                            }
                        }
                    }
                    else {
                        if ($("#DDLCurrency").val() == "THB") {
                            $("#DDLOrderBy").attr("disabled", true);
                            $("#txtCountry").val("THAI");

                            if ((CostOrder) >= 20) {
                                $("#txtSubledger").val("001000");
                                $("#ddlPay").val("5100");
                            }
                            else if ((CostOrder) >= 0.001 && (CostOrder) <= 19.999) {
                                $("#txtSubledger").val("307800");
                                $("#ddlPay").val("0");
                            }

                        }
                        else if ($("#DDLCurrency").val() == "USD") {

                            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                            $("#txtCountry").val("USD");
                            if ((parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE)) >= 20000) {
                                $("#txtSubledger").val("001000");
                                $("#ddlPay").val("5100");
                            }
                            else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 19999) {
                                $("#txtSubledger").val("307800");
                                $("#ddlPay").val("0");
                            }

                        }
                        else if ($("#DDLCurrency").val() == "JPY") {

                            $("#txtCountry").val("JPY");
                            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                            if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 20000) {
                                $("#txtSubledger").val("001000");
                                $("#ddlPay").val("5100");
                            }
                            else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 19999) {
                                $("#txtSubledger").val("307800");
                                $("#ddlPay").val("0");
                            }
                        }
                    }
                }
                else {
                    $("#DDLOrderBy").attr("disabled", false);



                    if ($("#txtTypeAttach").val() == "1") {
                        if ($("#DDLCurrency").val() == "THB") {
                            $("#DDLOrderBy").attr("disabled", true);
                            $("#txtCountry").val("THAI");

                            if ((CostOrder) >= 20) {
                                $("#txtSubledger").val("001000");
                                $("#ddlPay").val("5100");
                            }
                            else if ((CostOrder) >= 0.001 && (CostOrder) <= 1.999) {
                                $("#txtSubledger").val("103000");
                                $("#ddlPay").val("0");
                            }
                            else if ((CostOrder) >= 2 && (CostOrder) <= 19.999) {
                                $("#txtSubledger").val("104010");
                                $("#ddlPay").val("0");
                            }

                        }
                        else if ($("#DDLCurrency").val() == "USD") {

                            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                            $("#txtCountry").val("USD");
                            if ((parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE)) >= 20000) {
                                $("#txtSubledger").val("001000");
                                $("#ddlPay").val("5100");
                            }
                            else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 19999) {
                                $("#txtSubledger").val("104010");
                                $("#ddlPay").val("0");
                            }
                            else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 1999) {
                                $("#txtSubledger").val("103000");
                                $("#ddlPay").val("0");
                            }

                        }
                        else if ($("#DDLCurrency").val() == "JPY") {

                            $("#txtCountry").val("JPY");
                            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                            if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 20000) {
                                $("#txtSubledger").val("001000");
                                $("#ddlPay").val("5100");
                            }
                            else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 19999) {
                                $("#txtSubledger").val("104010");
                                $("#ddlPay").val("0");
                            }
                            else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 1999) {
                                $("#txtSubledger").val("103000");
                                $("#ddlPay").val("0");
                            }
                        }

                        if ($("#DDLCurrency").val() == "THB") {

                            if ((CostOrder) >= 20) {
                                $("#txtSubledgerNewDesign").val("001000");

                            }
                            else if ((CostOrder) >= 0.001 && (CostOrder) <= 1.999) {
                                $("#txtSubledgerNewDesign").val("103000");

                            }
                            else if ((CostOrder) >= 2 && (CostOrder) <= 19.999) {
                                $("#txtSubledgerNewDesign").val("104010");

                            }

                        }
                        else if ($("#DDLCurrency").val() == "USD") {

                            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                            $("#txtCountry").val("USD");
                            if ((parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE)) >= 20000) {
                                $("#txtSubledgerNewDesign").val("001000");

                            }
                            else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 19999) {
                                $("#txtSubledgerNewDesign").val("104010");

                            }
                            else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 1999) {
                                $("#txtSubledgerNewDesign").val("103000");

                            }

                        }
                        else if ($("#DDLCurrency").val() == "JPY") {

                            $("#txtCountry").val("JPY");
                            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                            if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 20000) {
                                $("#txtSubledgerNewDesign").val("001000");

                            }
                            else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 19999) {
                                $("#txtSubledgerNewDesign").val("104010");

                            }
                            else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 1999) {
                                $("#txtSubledgerNewDesign").val("103000");

                            }
                        }


                    }
                    else {
                        if ($("#DDLCurrency").val() == "THB") {
                            $("#DDLOrderBy").attr("disabled", true);
                            $("#txtCountry").val("THAI");

                            if ((CostOrder) >= 20) {
                                $("#txtSubledger").val("001000");
                                $("#ddlPay").val("5100");
                            }
                            else if ((CostOrder) >= 0.001 && (CostOrder) <= 1.999) {
                                $("#txtSubledger").val("103000");
                                $("#ddlPay").val("0");
                            }
                            else if ((CostOrder) >= 2 && (CostOrder) <= 19.999) {
                                $("#txtSubledger").val("104010");
                                $("#ddlPay").val("0");
                            }

                        }
                        else if ($("#DDLCurrency").val() == "USD") {

                            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                            $("#txtCountry").val("USD");
                            if ((parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE)) >= 20000) {
                                $("#txtSubledger").val("001000");
                                $("#ddlPay").val("5100");
                            }
                            else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 19999) {
                                $("#txtSubledger").val("104010");
                                $("#ddlPay").val("0");
                            }
                            else if (parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) * parseFloat(EXCHANGE_RATE) <= 1999) {
                                $("#txtSubledger").val("103000");
                                $("#ddlPay").val("0");
                            }

                        }
                        else if ($("#DDLCurrency").val() == "JPY") {

                            $("#txtCountry").val("JPY");
                            var EXCHANGE_RATE = setExchaneRate($("#DDLCurrency").val());
                            if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 20000) {
                                $("#txtSubledger").val("001000");
                                $("#ddlPay").val("5100");
                            }
                            else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 2000 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 19999) {
                                $("#txtSubledger").val("104010");
                                $("#ddlPay").val("0");
                            }
                            else if (parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) >= 1 && parseFloat($("#txtPrice").val()) / parseFloat(EXCHANGE_RATE) <= 1999) {
                                $("#txtSubledger").val("103000");
                                $("#ddlPay").val("0");
                            }
                        }
                    }


                }

            });
            $('input[type=radio][name=urgent]').change(function () {

                if ($("input[name='urgent']:checked").val() == "Y") {
                    $("#urgentReason").prop('disabled', false);
                }
                else {


                    $("#urgentReason").prop('disabled', true);
                    $("#urgentReason").val("");
                }

            });
            $('input[type=radio][name=gender]').change(function () {

                //ต้องมีหลาย สกุลเงินด้วย
                if ($("#txtPrice").val() == "") {
                    $("#txtPrice").focus();
                    alert("Please input price.");
                    unselectRadioByName("gender");

                    return false;
                }
                if ($("#DDLCurrency").val() == "0") {
                    alert("Please select currency.");
                    $("#DDLCurrency").focus();
                    unselectRadioByName("gender");
                    return false;
                }


                $('input[type="radio"][name="instrument"]').prop('checked', false);
                currentText = $("#txtRemark").val();
                currentText = currentText.replace("** Include order Certificate of Calibration", "");
                $("#txtRemark").val(currentText);
                $("#txtFixAsset").val("");
                if (this.value == 'INHOUSE_NEW') {

                    $("#divInstrument").show();
                    var result = getDataHistoryOrderForCheck();
                    if (result.length > 0) {
                        alert("There is already an order in the system, so you cannot order New.");
                        $('input[type=radio][name=gender]').each(function () { $(this).prop('checked', false); });
                        return false;
                    }


                    $.ajax({
                        type: "POST",
                        url: "NewOrder.aspx/AjaxGetDataStock",
                        data: '{JigCode: "' + $("#txtJigCode").html() + '"}',
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        async: false,
                        success: function (response) {
                            _data = response.d;
                            _data = $.parseJSON(_data);
                            if (_data.length > 0) {
                                alert("Can 't New Marking Inhouse Please REP Marking Inhouse or Other !!!");
                                $('input[type=radio][name=gender]').each(function () { $(this).prop('checked', false); });
                            }
                            else {
                                $.ajax({
                                    type: "POST",
                                    url: "NewOrder.aspx/AjaxGetDataRegisterSuccess",
                                    data: '{Keyword: "' + $("#txtSearch").val() + '"}',
                                    contentType: "application/json; charset=utf-8",
                                    dataType: "json",
                                    async: false,
                                    success: function (response) {
                                        _data = response.d;
                                        _data = $.parseJSON(_data);
                                        $.each(_data, function (_data, value) {
                                            var DesignCost = 0;
                                            var DesignCostRate = 0;
                                            $("#txtTypeAttach").val(value.TYPE_ATTACH);
                                            if (value.TYPE_REGISTER == "NewDesign") {
                                                if (value.TYPE_ATTACH == "1") {
                                                    $.ajax({
                                                        type: "POST",
                                                        url: "NewOrder.aspx/AjaxGetDesignRate",
                                                        contentType: "application/json; charset=utf-8",
                                                        dataType: "json",
                                                        async: false,
                                                        success: function (response) {
                                                            _data = response.d;
                                                            _data = $.parseJSON(_data);

                                                            DesignCostRate = _data[0]["DESIGN_COST_RATE"];

                                                        },
                                                        error: function (XMLHttpRequest, textStatus, errorThrown) {
                                                            alert(errorThrown);
                                                        }
                                                    });
                                                    //DesignCost = (parseFloat(value.COST3D) + parseFloat(value.COST2D)) * parseFloat(DesignCostRate);

                                                    if (value.COST3D != null) {
                                                        DesignCost = (parseFloat(value.COST3D) + parseFloat(value.COST2D)) * parseFloat(DesignCostRate);
                                                    }
                                                    else {
                                                        DesignCost = (
                                                            parseFloat(value.DESIGN_TIME)
                                                            + parseFloat(value.DT_J3CHECK)
                                                            + parseFloat(value.DT_J4CHECK)
                                                            + parseFloat(value.DT_M1CHECK)) * parseFloat(DesignCostRate);
                                                    }


                                                    $("#txtDesignCost").val(DesignCost);
                                                    setActualPrice("new", "no", "no");
                                                }
                                                else {
                                                    $("#txtDesignCost").val("0");
                                                    setActualPrice("new", "no", "no");
                                                }
                                            }
                                            else {
                                                if (value.TYPE_ATTACH == "1") {
                                                    $.ajax({
                                                        type: "POST",
                                                        url: "NewOrder.aspx/AjaxGetDesignRate",
                                                        contentType: "application/json; charset=utf-8",
                                                        dataType: "json",
                                                        async: false,
                                                        success: function (response) {
                                                            _data = response.d;
                                                            _data = $.parseJSON(_data);

                                                            DesignCostRate = _data[0]["DESIGN_COST_RATE"];

                                                        },
                                                        error: function (XMLHttpRequest, textStatus, errorThrown) {
                                                            alert(errorThrown);
                                                        }
                                                    });
                                                    //DesignCost = (parseFloat(value.COST3D) + parseFloat(value.COST2D)) * parseFloat(DesignCostRate);
                                                    if (value.COST3D != null) {
                                                        DesignCost = (parseFloat(value.COST3D) + parseFloat(value.COST2D)) * parseFloat(DesignCostRate);
                                                    }
                                                    else {
                                                        DesignCost = (
                                                            parseFloat(value.DESIGN_TIME)
                                                            + parseFloat(value.DT_J3CHECK)
                                                            + parseFloat(value.DT_J4CHECK)
                                                            + parseFloat(value.DT_M1CHECK)) * parseFloat(DesignCostRate);
                                                    }

                                                    $("#txtDesignCost").val(DesignCost);
                                                    setActualPrice("new", "no", "no");
                                                }
                                                else {
                                                    $("#txtDesignCost").val("0");
                                                    setActualPrice("new", "no", "no");
                                                }
                                            }

                                        });

                                    },
                                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                                    }
                                });
                                $("#txtQty").prop('disabled', true);
                                $("#txtQty").val("1");

                            }
                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {
                            alert("DataStock  " + errorThrown);
                        }
                    });
                    $("#txtListPart").prop('disabled', true);



                }
                else if (this.value == 'INHOUSE_REP') {
                    $("#divInstrument").hide();
                    var result = getDataCheckOrderRep();
                    if (result.length > 0) {
                        $("#txtListPart").prop('disabled', true);
                        $("#txtQty").prop('disabled', false);
                        $("#txtDesignCost").val("0");
                        $.ajax({
                            type: "POST",
                            url: "InhouseTDM_PDEI.aspx/AjaxGetHistoryOrder",
                            data: '{Keyword: "' + $("#txtSearch").val() + '"}',
                            contentType: "application/json; charset=utf-8",
                            dataType: "json",
                            async: false,

                            success: function (response) {
                                _data = response.d;
                                _data = $.parseJSON(_data);

                                if (_data.length > 0) {
                                    $("#txtRemark").append("Refer PR : " + _data[0]["PRNUMBER"]);
                                    $("#txtPrice").val(_data[0]["ACTUC_PRICE"] / 1000);
                                }
                                else {

                                }

                                setActualPrice("rep", "no", "no");
                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) {

                            }
                        });
                    }
                    else {
                        alert("Can't order repeat. Please order new.");
                        $('input[type=radio][name=gender]').prop("checked", false);;
                        return false;
                    }
                }
                else {
                    $("#divInstrument").hide();
                    $("#txtDesignCost").val("0");
                    $("#txtQty").prop('disabled', false);
                    $("#txtListPart").prop('disabled', false);
                }


                if (this.value == 'INHOUSE_MODIFY') {
                    selectedDept = [];
                    $.ajax({
                        type: "POST",
                        url: "InhouseOrder.aspx/AjaxGetID",
                        data: '{column: "' + "JIG_CODE" + '",jigcode: "' + $("#txtJigCode").html() + '"}',
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        async: false,
                        success: function (response) {
                            _data = response.d;
                            _data = $.parseJSON(_data);
                            for (i = 0; i < _data.length; i++) {
                                var tempData = {};

                                $.extend(tempData, {
                                    STOCK_ID: (_data[i]["STOCK_ID"]),
                                    ORDER_ID: ($("#txtOrderID").html()),

                                });
                                data1.push(tempData);
                            }

                            table = $('#tbChoose').DataTable({
                                responsive: true,
                                orderable: false,
                                destroy: true,
                                autoWidth: false,
                                deferRender: true,
                                pageLength: -1,
                                dom:
                                    "<'row'<'col-sm-4'<'toolbar'>><'col-sm-2'><'col-sm-2'><'col-sm-4'f>>" +
                                    "<'row'<'col-sm-12'tr>>" +
                                    "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                                // "dom": '<"toolbar">rtip',
                                data: _data,
                                'columnDefs': [
                                    {
                                        'targets': 0,
                                        'checkboxes': {
                                            'selectRow': true,
                                            'selectAll': false,
                                            select: { // <--- ตรวจสอบให้แน่ใจว่ามีส่วนนี้
                                                class: 'os', // หรือ 'multi', 'single', 'api'
                                                selector: 'td:first-child' // หาก Checkbox อยู่ใน td แรก หรือ selector อื่นๆ ที่ถูกต้อง
                                            },
                                            'selectCallback': async function (nodes, selected) {
                                                console.log("start")
                                                table = $('#tbChoose').DataTable();

                                                var rows_selected = table.column(0).checkboxes.selected();
                                                const isCheckboxClick = $(nodes[0]).find('input[type="checkbox"]').is(':focus');


                                                if (isNotModifyClicked) {
                                                    console.log("Not Modify button was clicked, selectCallback is skipped.");
                                                    return;
                                                }

                                                const currentRowData = table.row($(nodes[0]).closest('tr')).data(); // ดึงข้อมูลแถวจาก DataTables instance
                                                var currentDept = currentRowData.WC_INSTOCK;
                                                if (currentRowData.WC_INSTOCK == "" || currentRowData.WC_INSTOCK == null) {
                                                    currentDept = currentRowData.USE
                                                }


                                                const currentStockId = currentRowData.STOCK_ID === null ? "" : currentRowData.STOCK_ID;
                                                const currentFixed = currentRowData.FIXASSET_OFFICIAL === null ? "" : currentRowData.FIXASSET_OFFICIAL;;
                                                const currentTemp = currentRowData.FIXASSET_TEMP === null ? "" : currentRowData.FIXASSET_TEMP;;
                                                const currentPR = currentRowData.PRNUMBER === null ? "" : currentRowData.PRNUMBER;
                                                const currentPrice = currentRowData.ACTUC_PRICE === null ? "" : currentRowData.ACTUC_PRICE;
                                                const currentCurrency = currentRowData.CURRENCY_ACTUAL === null ? "" : currentRowData.CURRENCY_ACTUAL;
                                                const currentStatus = currentRowData.STATUS_STOCK === null ? "" : currentRowData.STATUS_STOCK;
                                                var budget = "";


                                                if (currentFixed.length < 4 && currentTemp.length < 4) {
                                                    budget = "Expense"
                                                }
                                                else {
                                                    budget = "Equipment";
                                                }

                                                await setActualPrice('', '', true);
                                                if (selected == true) {
                                                    if (selectedDept.length === 0) {
                                                        if (actualPrice >= 20000) {
                                                            //Equipment
                                                            if (budget == "Equipment") {
                                                                if (currentFixed.length > 4 != "") {
                                                                    //Current is improve Fixed
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentFixed, type: "Fixed", subledger: "001000", modifySheet: "y" });
                                                                }
                                                                else if (currentTemp.length > 4 != "") {
                                                                    //New is improve Temp
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n" });
                                                                }
                                                                else if (currentPR.length > 4 != "") {
                                                                    //New is improve PR
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                            else {//Expense
                                                                if (currentStatus == "InLine") {
                                                                    //Current not improve
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n" });
                                                                }
                                                                else {
                                                                    //New is improve PR
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                        }
                                                        else {
                                                            if (budget == "Equipment") {
                                                                if (currentFixed.length > 4 != "") {
                                                                    //Current is not impprove
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "Fixed", subledger: "307800", modifySheet: "y" });
                                                                }
                                                                else if (currentTemp.length > 4 != "") {
                                                                    //New is improve Temp
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n" });
                                                                }
                                                                else if (currentPR.length > 4 != "") {
                                                                    //New is improve PR
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                            else {//Expense
                                                                if (currentStatus == "InLine") {
                                                                    //Current not improve
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n" });
                                                                }
                                                                else {
                                                                    //New is improve PR
                                                                    if (actualPrice > 0 && actualPrice < 2000) {
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "103000", modifySheet: "n" });
                                                                    }
                                                                    else {
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "104010", modifySheet: "n" });
                                                                    }

                                                                }
                                                            }
                                                        }
                                                    }
                                                    else {// second list
                                                        var firstSelectedDept = selectedDept[0].dept;
                                                        var firstImprove = selectedDept[0].improve;
                                                        var firstType = selectedDept[0].type;
                                                        var firstSubledger = selectedDept[0].subledger;
                                                        if (currentDept !== firstSelectedDept) {
                                                            alert("Please select the same department.!");
                                                            $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                            table.row($(nodes[0]).closest('tr')).deselect();
                                                            return false;
                                                        }
                                                        if (actualPrice >= 20000) {
                                                            //Equipment
                                                            if (budget == "Equipment") {
                                                                if (firstSubledger != "001000") {
                                                                    alert("Can't be modify in the same order.");
                                                                    $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                    table.row($(nodes[0]).closest('tr')).deselect();
                                                                    return false;
                                                                }

                                                                if (currentFixed.length > 4 != "") {
                                                                    //Current is improve Fixed
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentFixed, type: "Fixed", subledger: "001000", modifySheet: "y" });
                                                                }
                                                                else if (currentTemp.length > 4 != "") {
                                                                    //New is improve Temp
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n" });
                                                                }
                                                                else if (currentPR.length > 4 != "") {
                                                                    //New is improve PR
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                            else {//Expense
                                                                if (currentStatus == "InLine") {
                                                                    //Current not improve
                                                                    if (firstSubledger != "307800") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n" });
                                                                }
                                                                else {
                                                                    //New is improve PR
                                                                    if (firstSubledger != "001000") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                        }
                                                        else {
                                                            if (budget == "Equipment") {
                                                                if (currentFixed.length > 4 != "") {
                                                                    //Current is not impprove
                                                                    if (firstSubledger != "307800") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "Fixed", subledger: "307800", modifySheet: "y" });
                                                                }
                                                                else if (currentTemp.length > 4 != "") {
                                                                    //New is improve Temp
                                                                    if (firstSubledger != "001000") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n" });
                                                                }
                                                                else if (currentPR.length > 4 != "") {
                                                                    //New is improve PR
                                                                    if (firstSubledger != "001000") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                            else {//Expense
                                                                if (currentStatus == "InLine") {
                                                                    //Current not improve
                                                                    if (firstSubledger != "307800") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n" });
                                                                }
                                                                else {
                                                                    //New is improve PR
                                                                    if (actualPrice > 0 && actualPrice < 2000) {
                                                                        if (firstSubledger != "103000") {
                                                                            alert("Can't be modify in the same order.");
                                                                            $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                            table.row($(nodes[0]).closest('tr')).deselect();
                                                                            return false;
                                                                        }
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "103000", modifySheet: "n" });
                                                                    }
                                                                    else {

                                                                        if (firstSubledger != "104010") {
                                                                            alert("Can't be modify in the same order.");
                                                                            $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                            table.row($(nodes[0]).closest('tr')).deselect();
                                                                            return false;
                                                                        }
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "104010", modifySheet: "n" });
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                                else {
                                                    selectedDept = selectedDept.filter(item => {
                                                        return !(item.stockId === currentStockId.toString());
                                                    });
                                                }





                                            },


                                        }
                                    }
                                ],


                                columns: [

                                    {
                                        // "targets": 0,
                                        "data": function (row, type, val, meta) {
                                            return row.STOCK_ID;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.STOCK_ID;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.JIG_NAME;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.JIG_CODE;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            if (row.WC_INSTOCK == "" || row.WC_INSTOCK == null) {
                                                return row.USE;
                                            }
                                            else {
                                                return row.WC_INSTOCK;
                                            }
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.FIXASSET_OFFICIAL;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.FIXASSET_TEMP;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.PRNUMBER;
                                        }
                                    },

                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {


                                            return row.ACTUC_PRICE;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {


                                            return row.CURRENCY_ACTUAL;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {


                                            return row.STATUS_STOCK;
                                        }
                                    },

                                    {

                                        "data": function (row, type, val, meta) {
                                            return '<input class="form-control" name = "text"  type="text" id="' + row.STOCK_ID + '"/>';
                                        }
                                    },
                                    {

                                        "data": function (row, type, val, meta) {
                                            return "<button type='button' class='btn btn-primary btn-xs'  onclick='test(" + '"' + meta.row + '"' + "," + '"' + row.STOCK_ID + '"' + ");'><i class='fa fa-check'></i> Not Modify</button>";
                                        }
                                    },

                                ]
                            });


                            //$('#tbChoose').on('click', 'input[type="checkbox"]', function () {
                            //    alert("dd");
                            //}); 
                            $('#modalOrder').modal('toggle');
                            $('#modalChooseID').modal({ show: true })
                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {

                        }
                    });

                    $("#divFileAttach").show();
                }
                else if (this.value == 'INHOUSE_REPAIR') {
                    $("#divFileAttach").show();
                    setSubledger("repair", 0, "", "");
                }
                else {
                    $("#lbIDSelect").empty();
                    //$("#txtQty").prop('disabled', false);
                    //$("#txtQty").val("");

                    $("#divFileAttach").hide();
                }

            });
            var data1 = [];
            var table;
            $('body').on('click', '#btnSelectID', function () {

                var check = true;
                var ic = 0
                $('input[type="checkbox"]').each(function () {

                    if (ic > 1) {
                        if (!this.checked) {

                            check = false;
                        }
                    }
                    ic++;
                });


                if (!check) {
                    alert("Please select all id if not modify all then input remark !!!");
                    return false;
                }

                // var r = confirm("Are you sure !!!!!!!!!!!!!!!!");
                table = $('#tbChoose').DataTable();

                var rows_selected = table.column(0).checkboxes.selected();
                listData = [];
                // Iterate over all selected checkboxes
                $.each(rows_selected, function (index, rowId) {
                    var tempData = {};

                    $.extend(tempData, {
                        STOCK_ID: (rowId),
                        ORDER_ID: ($("#txtOrderID").html()),

                    });
                    listData.push(tempData)
                });

                var improvFixed = "";
                let listImprove = [];
                $.each(selectedDept, function (data, value) {
                    if (value.improve != null)
                        listImprove.push(value.improve);
                });


                const uniqueArray = listImprove.filter((value, index, self) => {
                    // .indexOf(value) จะค้นหา index แรกที่พบค่านั้น
                    // ถ้า index ปัจจุบัน (index) เท่ากับ index แรกที่พบ 
                    // แสดงว่าเป็นรายการที่ไม่ซ้ำ (เก็บไว้)
                    return self.indexOf(value) === index;
                });



                if (uniqueArray.length > 0) {
                    $("#txtFixAsset").val(uniqueArray.join(','));
                }

                if (listData.length > 0) {
                    $("#txtQty").val(listData.length);
                }
                else {
                    alert("Please select id for modify.");
                }


                $("#lbIDSelect").empty();
                for (i = 0; i < listData.length; i++) {
                    $("#lbIDSelect").append(listData[i]["STOCK_ID"] + "</br>");
                }


                $("#modalChooseID").modal('toggle');

                var price = parseFloat($("#txtPrice").val());
                var qty = parseFloat($("#txtQty").val());
                var amount = price * qty;
                $("#txtSubledger").val(selectedDept[0].subledger)
                $("#txtAmount").val(amount);
                $('#modalOrder').modal();

            });

            $('body').on('click', '#tabNormal', function () {
                try {
                    //ต้องมีหลาย สกุลเงินด้วย
                    if ($("#txtPrice").val() == "") {
                        $("#txtPrice").focus();
                        alert("Please input price.");
                        return false;
                    }
                    if ($("#DDLCurrency").val() == "0") {
                        alert("Please select currency.");
                        $("#DDLCurrency").focus();
                        return false;
                    }
                    selectedDept = [];
                    $.ajax({
                        type: "POST",
                        url: "InhouseOrder.aspx/AjaxGetID",
                        data: '{column: "' + "JIG_CODE" + '",jigcode: "' + $("#txtJigCode").html() + '"}',
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        async: false,
                        success: function (response) {
                            _data = response.d;
                            _data = $.parseJSON(_data);
                            for (i = 0; i < _data.length; i++) {
                                var tempData = {};

                                $.extend(tempData, {
                                    STOCK_ID: (_data[i]["STOCK_ID"]),
                                    ORDER_ID: ($("#txtOrderID").html()),

                                });
                                data1.push(tempData);
                            }
                            table = $('#tbChoose').DataTable({
                                responsive: true,
                                orderable: false,
                                destroy: true,
                                autoWidth: false,
                                deferRender: true,
                                pageLength: -1,
                                dom:
                                    "<'row'<'col-sm-4'<'toolbar'>><'col-sm-2'><'col-sm-2'><'col-sm-4'f>>" +
                                    "<'row'<'col-sm-12'tr>>" +
                                    "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                                // "dom": '<"toolbar">rtip',
                                data: _data,
                                'columnDefs': [
                                    {
                                        'targets': 0,
                                        'checkboxes': {
                                            'selectRow': true,
                                            'selectAll': false,
                                            select: { // <--- ตรวจสอบให้แน่ใจว่ามีส่วนนี้
                                                class: 'os', // หรือ 'multi', 'single', 'api'
                                                selector: 'td:first-child' // หาก Checkbox อยู่ใน td แรก หรือ selector อื่นๆ ที่ถูกต้อง
                                            },
                                            'selectCallback': async function (nodes, selected) {
                                                console.log("start")
                                                table = $('#tbChoose').DataTable();

                                                var rows_selected = table.column(0).checkboxes.selected();
                                                const isCheckboxClick = $(nodes[0]).find('input[type="checkbox"]').is(':focus');


                                                if (isNotModifyClicked) {
                                                    console.log("Not Modify button was clicked, selectCallback is skipped.");
                                                    return;
                                                }

                                                const currentRowData = table.row($(nodes[0]).closest('tr')).data(); // ดึงข้อมูลแถวจาก DataTables instance
                                                var currentDept = currentRowData.WC_INSTOCK;
                                                if (currentRowData.WC_INSTOCK == "" || currentRowData.WC_INSTOCK == null) {
                                                    currentDept = currentRowData.USE
                                                }


                                                const currentStockId = currentRowData.STOCK_ID === null ? "" : currentRowData.STOCK_ID;
                                                const currentFixed = currentRowData.FIXASSET_OFFICIAL === null ? "" : currentRowData.FIXASSET_OFFICIAL;;
                                                const currentTemp = currentRowData.FIXASSET_TEMP === null ? "" : currentRowData.FIXASSET_TEMP;;
                                                const currentPR = currentRowData.PRNUMBER === null ? "" : currentRowData.PRNUMBER;
                                                const currentPrice = currentRowData.ACTUC_PRICE === null ? "" : currentRowData.ACTUC_PRICE;
                                                const currentCurrency = currentRowData.CURRENCY_ACTUAL === null ? "" : currentRowData.CURRENCY_ACTUAL;
                                                const currentStatus = currentRowData.STATUS_STOCK === null ? "" : currentRowData.STATUS_STOCK;
                                                var budget = "";


                                                if (currentFixed.length < 4 && currentTemp.length < 4) {
                                                    budget = "Expense"
                                                }
                                                else {
                                                    budget = "Equipment";
                                                }

                                                await setActualPrice('', '', true);
                                                if (selected == true) {
                                                    if (selectedDept.length === 0) {
                                                        if (actualPrice >= 20000) {
                                                            //Equipment
                                                            if (budget == "Equipment") {
                                                                if (currentFixed.length > 4 != "") {
                                                                    //Current is improve Fixed
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentFixed, type: "Fixed", subledger: "001000", modifySheet: "y" });
                                                                }
                                                                else if (currentTemp.length > 4 != "") {
                                                                    //New is improve Temp
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n" });
                                                                }
                                                                else if (currentPR.length > 4 != "") {
                                                                    //New is improve PR
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                            else {//Expense
                                                                if (currentStatus == "InLine") {
                                                                    //Current not improve
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n" });
                                                                }
                                                                else {
                                                                    //New is improve PR
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                        }
                                                        else {
                                                            if (budget == "Equipment") {
                                                                if (currentFixed.length > 4 != "") {
                                                                    //Current is not impprove
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "Fixed", subledger: "307800", modifySheet: "y" });
                                                                }
                                                                else if (currentTemp.length > 4 != "") {
                                                                    //New is improve Temp
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n" });
                                                                }
                                                                else if (currentPR.length > 4 != "") {
                                                                    //New is improve PR
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                            else {//Expense
                                                                if (currentStatus == "InLine") {
                                                                    //Current not improve
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n" });
                                                                }
                                                                else {
                                                                    //New is improve PR
                                                                    if (actualPrice > 0 && actualPrice < 2000) {
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "103000", modifySheet: "n" });
                                                                    }
                                                                    else {
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "104010", modifySheet: "n" });
                                                                    }

                                                                }
                                                            }
                                                        }
                                                    }
                                                    else {// second list
                                                        var firstSelectedDept = selectedDept[0].dept;
                                                        var firstImprove = selectedDept[0].improve;
                                                        var firstType = selectedDept[0].type;
                                                        var firstSubledger = selectedDept[0].subledger;
                                                        if (currentDept !== firstSelectedDept) {
                                                            alert("Please select the same department.!");
                                                            $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                            table.row($(nodes[0]).closest('tr')).deselect();
                                                            return false;
                                                        }
                                                        if (actualPrice >= 20000) {
                                                            //Equipment
                                                            if (budget == "Equipment") {
                                                                if (firstSubledger != "001000") {
                                                                    alert("Can't be modify in the same order.");
                                                                    $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                    table.row($(nodes[0]).closest('tr')).deselect();
                                                                    return false;
                                                                }

                                                                if (currentFixed.length > 4 != "") {
                                                                    //Current is improve Fixed
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentFixed, type: "Fixed", subledger: "001000", modifySheet: "y" });
                                                                }
                                                                else if (currentTemp.length > 4 != "") {
                                                                    //New is improve Temp
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n" });
                                                                }
                                                                else if (currentPR.length > 4 != "") {
                                                                    //New is improve PR
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                            else {//Expense
                                                                if (currentStatus == "InLine") {
                                                                    //Current not improve
                                                                    if (firstSubledger != "307800") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n" });
                                                                }
                                                                else {
                                                                    //New is improve PR
                                                                    if (firstSubledger != "001000") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                        }
                                                        else {
                                                            if (budget == "Equipment") {
                                                                if (currentFixed.length > 4 != "") {
                                                                    //Current is not impprove
                                                                    if (firstSubledger != "307800") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "Fixed", subledger: "307800", modifySheet: "y" });
                                                                }
                                                                else if (currentTemp.length > 4 != "") {
                                                                    //New is improve Temp
                                                                    if (firstSubledger != "001000") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentTemp, type: "Temp", subledger: "001000", modifySheet: "n" });
                                                                }
                                                                else if (currentPR.length > 4 != "") {
                                                                    //New is improve PR
                                                                    if (firstSubledger != "001000") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: currentPR, type: "PR", subledger: "001000", modifySheet: "n" });
                                                                }
                                                            }
                                                            else {//Expense
                                                                if (currentStatus == "InLine") {
                                                                    //Current not improve
                                                                    if (firstSubledger != "307800") {
                                                                        alert("Can't be modify in the same order.");
                                                                        $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                        table.row($(nodes[0]).closest('tr')).deselect();
                                                                        return false;
                                                                    }
                                                                    selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "307800", modifySheet: "n" });
                                                                }
                                                                else {
                                                                    //New is improve PR
                                                                    if (actualPrice > 0 && actualPrice < 2000) {
                                                                        if (firstSubledger != "103000") {
                                                                            alert("Can't be modify in the same order.");
                                                                            $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                            table.row($(nodes[0]).closest('tr')).deselect();
                                                                            return false;
                                                                        }
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "103000", modifySheet: "n" });
                                                                    }
                                                                    else {

                                                                        if (firstSubledger != "104010") {
                                                                            alert("Can't be modify in the same order.");
                                                                            $(nodes[0]).find('input[type="checkbox"]').prop('checked', false);
                                                                            table.row($(nodes[0]).closest('tr')).deselect();
                                                                            return false;
                                                                        }
                                                                        selectedDept.push({ dept: currentDept, stockId: currentStockId, improve: null, type: "PR", subledger: "104010", modifySheet: "n" });
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                                else {
                                                    selectedDept = selectedDept.filter(item => {
                                                        return !(item.stockId === currentStockId.toString());
                                                    });
                                                }

                                            },


                                        }
                                    }
                                ],


                                columns: [

                                    {
                                        // "targets": 0,
                                        "data": function (row, type, val, meta) {
                                            return row.STOCK_ID;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.STOCK_ID;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.JIG_NAME;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.JIG_CODE;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            if (row.WC_INSTOCK == "" || row.WC_INSTOCK == null) {
                                                return row.USE;
                                            }
                                            else {
                                                return row.WC_INSTOCK;
                                            }
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.FIXASSET_OFFICIAL;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.FIXASSET_TEMP;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {
                                            return row.PRNUMBER;
                                        }
                                    },

                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {


                                            return row.ACTUC_PRICE;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {


                                            return row.CURRENCY_ACTUAL;
                                        }
                                    },
                                    {
                                        /*"targets": 0,*/
                                        "data": function (row, type, val, meta) {


                                            return row.STATUS_STOCK;
                                        }
                                    },

                                    {

                                        "data": function (row, type, val, meta) {
                                            return '<input class="form-control" name = "text"  type="text" id="' + row.STOCK_ID + '"/>';
                                        }
                                    },
                                    {

                                        "data": function (row, type, val, meta) {
                                            return "<button type='button' class='btn btn-primary btn-xs'  onclick='test(" + '"' + meta.row + '"' + "," + '"' + row.STOCK_ID + '"' + ");'><i class='fa fa-check'></i> Not Modify</button>";
                                        }
                                    },

                                ]
                            });


                            //$('#tbChoose').on('click', 'input[type="checkbox"]', function () {
                            //    alert("dd");
                            //}); 
                            // $('#modalOrder').modal('toggle');
                            // $('#modalChooseID').modal({ show: true })
                        },
                        error: function (XMLHttpRequest, textStatus, errorThrown) {

                        }
                    });
                    // โค้ดที่ต้องทำงานต่อ

                } catch (error) {
                    console.error("เกิดข้อผิดพลาดในการทำงานของปุ่มเลือก:", error);
                }
            });

            $('body').on('click', '#tabFinishProcess', function () {
                // countData();
                $.ajax({
                    type: "POST",
                    url: "ModifyOrder.aspx/AjaxGetIDFinishProcess",
                    data: '{column: "' + "JIG_CODE" + '",jigcode: "' + $("#txtJigCode").html() + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    async: false,
                    success: function (response) {
                        _data = response.d;
                        _data = $.parseJSON(_data);
                        for (i = 0; i < _data.length; i++) {
                            var tempData = {};

                            $.extend(tempData, {
                                STOCK_ID: (_data[i]["STOCK_ID"]),
                                ORDER_ID: ($("#txtOrderID").html()),

                            });
                            data1.push(tempData);
                        }

                        table = $('#tbFinishProcess').DataTable({
                            responsive: true,
                            orderable: false,
                            destroy: true,
                            autoWidth: false,
                            deferRender: true,
                            pageLength: -1,
                            dom:
                                "<'row'<'col-sm-4'<'toolbar'>><'col-sm-2'><'col-sm-2'><'col-sm-4'f>>" +
                                "<'row'<'col-sm-12'tr>>" +
                                "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                            // "dom": '<"toolbar">rtip',
                            //'columnDefs': [
                            //    {
                            //        'targets': 0,
                            //        'checkboxes': {

                            //            'selectRow': true,
                            //            'selectCallback': function (nodes, selected) {
                            //                table = $('#tbChoose').DataTable();
                            //                var rows_selected = table.column(0).checkboxes.selected();

                            //                if (selected == true) {
                            //                    $.each(rows_selected, function (index, rowId) {
                            //                        $("#" + rowId).val("");
                            //                        $("#" + rowId).prop('disabled', true);
                            //                    });
                            //                }
                            //                else {
                            //                    $('input[name="text"]').prop('disabled', false);
                            //                    $.each(rows_selected, function (index, rowId) {
                            //                        $("#" + rowId).val("");
                            //                        $("#" + rowId).prop('disabled', true);
                            //                    });
                            //                }
                            //            },
                            //            'selectAllCallback': function (nodes, selected, indeterminate) {

                            //            }

                            //        }
                            //    }
                            //],
                            //order: [[1, 'asc']],
                            //'select': {
                            //    'style': 'multi'
                            //},
                            "pageLength": 10,
                            data: _data,

                            columns: [
                                //{
                                //    "data": "id",
                                //    render: function (data, type, row, meta) {
                                //        return meta.row + meta.settings._iDisplayStart + 1;
                                //    }
                                //},

                                {
                                    "data": "id",
                                    render: function (data, type, row, meta) {
                                        return meta.row + meta.settings._iDisplayStart + 1;
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.STOCK_ID;
                                    }
                                },
                                {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.JIG_NAME;
                                    }
                                }, {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.JIG_CODE;
                                    }
                                }, {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        if (row.DEP_INSTOCK == "" || row.DEP_INSTOCK == null) {
                                            return row.USE;
                                        }
                                        else {
                                            return row.WC_INSTOCK;
                                        }
                                    }
                                }, {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.FIXASSET_OFFICIAL;
                                    }
                                }, {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.FIXASSET_TEMP;
                                    }
                                }, {
                                    /*"targets": 0,*/
                                    "data": function (row, type, val, meta) {
                                        return row.PRNUMBER;
                                    }
                                },


                                //{ "data": "STOCK_ID" },
                                //{ "data": "" },
                                //{ "data": "" },
                                //{ "data": "" },
                                //{ "data": "" },
                                //{ "data": "" },
                                //{ "data": "" },
                                //{ "data": "" },

                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return '<input class="form-control" name = "text"  type="text" id="' + row.STOCK_ID + '"/>';
                                    }
                                },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='finishProcess(" + '"' + meta.row + '"' + "," + '"' + row.STOCK_ID + '"' + ");'><i class='fa fa-check'></i> Finish Process</button>";
                                    }
                                },

                            ]

                        });


                        //$('#tbChoose').on('click', 'input[type="checkbox"]', function () {
                        //    alert("dd");
                        //}); 
                        //$('#modalOrder').modal('toggle');
                        //$('#modalChooseID').modal({ show: true })
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });

            });
            $('body').on('click', '#btnEditSubledger', function () {
                $("#modalEditSubledger").modal();
                $("#modalOrder").modal('toggle');
                return false;
            });
            $('body').on('click', '#btnCheckJ4', function () {

                $.ajax({
                    type: "POST",
                    url: "SparePartOrder.aspx/AjaxCheckLogin",
                    data: '{Empno: "' + $("#txtUser").val() + '",Password: "' + $("#txtPass").val() + '"}',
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
                        var login = response.d;

                        if (login == "OK") {

                            $("#modalEditSubledger").modal('toggle');
                            $("#modalOrder").modal();

                            $("#txtSubledger").prop('disabled', false);

                        }
                        else {
                            toastr.error("คุณไม่ได้รับอนุญาติให้เข้าใช้งาน!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                            $("#modalDetailOrder").modal();
                        }
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                        alert(errorThrown + "----" + textStatus + "-----" + XMLHttpRequest);
                    }

                });
            });
            $('body').on('click', '#btnChoose', function () {
                $.ajax({
                    type: "POST",
                    url: "InhouseOrder.aspx/AjaxGetID",
                    data: '{column: "' + "JIG_CODE" + '",jigcode: "' + $("#txtJigCode").html() + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    async: false,
                    success: function (response) {
                        _data = response.d;
                        _data = $.parseJSON(_data);
                        var table = $('#tbChoose').DataTable({
                            destroy: true,
                            deferRender: true,
                            dom:
                                "<'row'<'col-sm-4'<'toolbar'>><'col-sm-2'><'col-sm-2'><'col-sm-4'f>>" +
                                "<'row'<'col-sm-12'tr>>" +
                                "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                            // "dom": '<"toolbar">rtip',
                            dom: "<'row'<'col-sm-6'l><'col-sm-6'f>>" + "<'row'<'col-sm-12'tr>>" + "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                            "lengthMenu": [[-1, 10, 25, 50], ["All", 10, 25, 50]],
                            'columnDefs': [
                                {
                                    'targets': 0,
                                    'checkboxes': {

                                        'selectRow': true,
                                        'selectCallback': function (nodes, selected) {
                                            table = $('#tbChoose').DataTable();
                                            var rows_selected = table.column(0).checkboxes.selected();

                                            if (selected == true) {
                                                $.each(rows_selected, function (index, rowId) {
                                                    $("#" + rowId).val("");
                                                    $("#" + rowId).prop('disabled', true);
                                                });
                                            }
                                            else {
                                                $('input[name="text"]').prop('disabled', false);
                                                $.each(rows_selected, function (index, rowId) {
                                                    $("#" + rowId).val("");
                                                    $("#" + rowId).prop('disabled', true);
                                                });
                                            }
                                        },
                                        'selectAllCallback': function (nodes, selected, indeterminate) {

                                        }

                                    }
                                }
                            ],
                            order: [[1, 'asc']],
                            'select': {
                                'style': 'multi'
                            },
                            "pageLength": -1,
                            data: _data,
                            columns: [
                                //{
                                //    "data": "id",
                                //    render: function (data, type, row, meta) {
                                //        return meta.row + meta.settings._iDisplayStart + 1;
                                //    }
                                //},
                                { "data": "STOCK_ID" },
                                { "data": "STOCK_ID" },
                                { "data": "JIG_NAME" },
                                { "data": "JIG_CODE" },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return '<input class="form-control" name = "text"  type="text" id="' + row.STOCK_ID + '"/>';
                                    }
                                },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='test(" + '"' + meta.row + '"' + "," + '"' + row.STOCK_ID + '"' + ");'><i class='fa fa-check'></i> Not Modify</button>";
                                    }
                                },


                            ]
                        });
                        $('#modalChooseID').modal({
                            backdrop: 'static',
                            keyboard: false
                        });

                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });
            });



            $("#ddlCategoryProduct").change(function () {
                setTDMDetail($("#ddlCategoryProduct").val());
            });

            $("#ddlDetailProduct").change(function () {
                setTDMFunction($("#ddlDetailProduct").val());
            });

            $("#ddlFuntionProduct").change(function () {
                setTDMStep($("#ddlFuntionProduct").val());
            });

            $("#ddlStepProduct").change(function () {

                $.ajax({
                    type: "POST",
                    url: "InhouseTDM_PDEI.aspx/AjaxGetTDMJoin",
                    data: '{cateID: "' + $("#ddlCategoryProduct").val() + '",detailID: "' + $("#ddlDetailProduct").val() + '",functionID: "' + $("#ddlFuntionProduct").val() + '",stepID: "' + $("#ddlStepProduct").val() + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    async: false,
                    success: function (response) {
                        _data = response.d;
                        // _data = $.parseJSON(_data);
                        // alert(_data);

                        $("#hiddenTDMJoinID").val(_data);
                        // alert($("#hiddenTDMJoinID").val());
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });


            });

            $('input[type=radio][name=instrument]').change(function () {
                if ($("#DDLCurrency").val() == "0") {
                    $("#DDLCurrency").focus();
                    alert("Please select current");
                    $('input[type="radio"][name="instrument"]').prop('checked', false);
                    return false;
                }
                var currentText = $("#txtRemark").val();
                var newText = "** Include order Certificate of Calibration";

                if ($("#DDLCurrency").val() == "THB") {


                    if ($("input[name='instrument']:checked").val() == "Y") {
                        var newContent = newText + currentText;
                        $("#txtRemark").val(newContent);


                        $("#divRNE").show();
                    }
                    else {
                        currentText = $("#txtRemark").val();
                        currentText = currentText.replace("** Include order Certificate of Calibration", "");
                        $("#txtRemark").val(currentText);
                        $("#divRNE").hide();
                    }
                }
                else {
                    currentText = $("#txtRemark").val();
                    currentText = currentText.replace("** Include order Certificate of Calibration", "");
                    $("#txtRemark").val(currentText);
                }
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System : Edit Data Inhouse Ordet TDM/PDEI <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />

    <div id="jsGrid"></div>


    <div id="modalOrder" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <span id="spnComment"></span>
                    <input type="hidden" id="hdnStatusRegister" />
                    <input type="hidden" id="hdnStstusFixed" />
                    <input type="hidden" id="hdnStatusModify" />
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>
                <div class="modal-body">
                    <!-- Success message -->

                    <div class="row">
                        <div class="col-md-4">
                            <div style="border: 2px solid #000000; height: 225px;">

                                <img alt="" src="#" id="Image1" style="width: 100%" height="220" data-zoom-image="images/large/image1.jpg" class="w3-border w3-round-medium" />

                            </div>

                            <br />

                            <div class="DivOrder">
                                <b>Sending Check : </b>

                                <select id="DDLJ3UP">
                                    <option></option>
                                </select>
                            </div>


                            <div style="font-size: 30px; vertical-align: text-bottom;">
                                <a href="#" id="lbtnOrder" class="btn btn-danger" style="font-weight: bold"><span class="fa fa-check-circle"></span><span style="font-weight: bold;">สั่งซื้อ/Order </span></a>
                                <asp:LinkButton ID="LinkButton1" runat="server" CssClass="btn btn-default" Font-Bold="true"><span class="fa fa-stop-circle" ></span><span  style="  font-weight: bold;  ">ยกเลิก </span></asp:LinkButton>
                            </div>
                            <div class="DivOrder">
                                <div>Modify Part : </div>
                                <textarea id="txtListPart" rows="6" style="width: 100%"></textarea>

                            </div>
                            <%--   <div class="DivOrder">
                                <b>Subledger : </b>

                                <input id="txtSubledger" type="text" />
                                <input id="txtSubledgerNewDesign" type="text" style="width: 150px; display: none" />
                                <input id="txtTypeAttach" type="text" style="width: 150px; display: none" />
                            </div>--%>
                            <div class="DivOrder">
                                <b style="font-size: 14px">Subledger : </b>

                                <input id="txtSubledger" type="text" style="width: 100px" />
                                <button id="btnEditSubledger" type="submit" class="btn btn-default btn-sm"><i class="fa fa-edit"></i>Edit</button>
                            </div>
                            <div class="DivOrder">
                                <b>Improve to Fixed/Temp/PR Asset : </b>
                                <textarea id="txtFixAsset" type="text" style="width: 100%" placeholder="ตัวอย่าง AGY00047791" readonly ></textarea>

                            </div>
                            <div class="DivOrder">
                                <div>Remark : </div>
                                <textarea id="txtRemark" rows="6" style="width: 100%"></textarea>

                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Request : </b>
                                <select id="ddlReq">
                                </select>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Use : </b>
                                <select id="ddlUse">
                                </select>


                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Pay : </b>
                                <select id="ddlPay">
                                </select>

                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px">Inspection: </b>
                                <select id="DDLInspection" style="width: 150px">
                                    <option value="0">Please select</option>
                                    <option value="Y">YES</option>
                                    <option value="N">NO</option>

                                </select>
                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px">Type: </b>
                                <select id="DDLTypeJig" style="width: 150px">
                                    <option value="0">Please select</option>
                                    <option value="1">INSPEC.JIG</option>
                                    <option value="2">REVET JIG</option>
                                    <option value="3">WELDING JIG</option>
                                    <option value="4">CHECKER(E)</option>
                                    <option value="5">SPARE PART/SINGLE PART</option>
                                    <option value="6">DIP PALLET</option>
                                    <option value="7">AUTOMATION</option>
                                    <option value="8">CHIE-TECH</option>
                                </select>
                            </div>
                            <div id="divFileAttach" style="display: none">
                                <div class="DivOrder">
                                    <b style="font-size: 14px">Drawing: </b>
                                    <div class="input-group mb-3">

                                        <div class="custom-file">
                                            <input type="file" class="custom-file-input" id="inputDrawing" accept=".pdf" onchange="PDFLoad(this,'img');">
                                        </div>
                                    </div>
                                </div>
                                <div class="DivOrder">
                                    <b style="font-size: 14px">Inspection: </b>
                                    <div class="custom-file">
                                        <input type="file" class="custom-file-input" id="inputInspection" accept=".pdf" onchange="PDFLoad2(this,'img');">
                                    </div>
                                </div>
                                <div class="DivOrder">
                                    <b style="font-size: 14px">Estimate cost: </b>
                                    <div class="custom-file">
                                        <input type="file" class="custom-file-input" id="inputEstimateCost" accept=".pdf" onchange="PDFLoad3(this,'img');">
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-8">
                            <h4 style="color: #d9534f">ข้อตกลงและเงื่อนไข</h4>
                            <div class="input-group">
                                <input type="checkbox" id="terms" />
                                <label for="terms">ฉันยอมรับข้อกำหนดของระบบ และยืนยันข้อมูลการสั่งซื้อ(Order) Jig/Tool</label>
                            </div>

                            <div class="alert alert-success" role="alert" id="success_message">Edit Order inhouse <i class="fa fa-bell"></i><b>กรุณากรอกข้อมูลให้ครบถ้วนก่อนนะครับ</b></div>
                            <div class="DivOrder">
                                <b style="color: #ff0000">Urgent : </b>
                                <input type="radio" name="urgent" value="N" checked>
                                No &nbsp;&nbsp;
    <input type="radio" name="urgent" value="Y">
                                Yes
             
  <textarea id="urgentReason" placeholder="Urgent reason" style="width: 500px" class="form-control"></textarea>

                            </div>

                            <div class="DivOrder">
                                <b>More attach :</b>
                                <input type="file" class="custom-file-input" id="inputMoreAttach" accept=".pdf" onchange="PDFLoad4(this,'img');" />

                            </div>
                            <div class="DivOrder">
                                <b>OrderID/รหัสสั่งซื้อ :</b>
                                <span id="txtOrderID"></span>
                            </div>
                            <div class="DivOrder">
                                <b>Jig Code :</b>
                                <span id="txtJigCode"></span>----------><span id="centerID"></span>

                            </div>
                            <div class="DivOrder">
                                <b>Jig Name :</b>
                                <span id="txtJigName"></span>

                            </div>
                            <div class="DivOrder">
                                <b>Rev. : </b>
                                <span id="txtRev"></span>
                            </div>
                            <div class="DivOrder">

                                <b style="font-size: 14px; float: left"><span style="color: #ff0000">*</span> Model :  </b>

                                <select id="DDLModelName">
                                    <option></option>
                                </select>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Budget Name : </b>

                                <select id="DDLModel">
                                    <option></option>
                                </select>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Budget : </b>
                                <select id="ddlBudget">
                                    <option></option>
                                </select>

                                <asp:TextBox ID="txtBg" runat="server" Visible="false"></asp:TextBox>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Phase : </b>
                                <select id="DDLPHASE">
                                    <option value="0">กรุณาเลือก</option>
                                    <option>MT1</option>
                                    <option>MT2</option>
                                    <option>MP</option>
                                </select>

                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Price : </b>

                                <input id="txtPrice" type="number" onkeyup="keyupTxtPrice(event);" />
                                &nbsp; กรุณากรอกตัวเลขเท่านั้น
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Currency : </b>
                                <select id="DDLCurrency">
                                </select>


                                <span class="glyphicon glyphicon-hand-left w3-animate-fading" style="color: #ff0000"></span><span style="color: #ff0000" class="w3-animate-fading">กรุณาเลือกสกุลเงิน สำหรับการสั่งซื้อ</span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Making By : </b>
                                <select id="ddlType" style="width: 100px">
                                    <option>TDM</option>
                                </select><br />
                                <input type="radio" name="gender" value="INHOUSE_NEW">
                                New Making Full Set
                                          <input type="radio" name="gender" value="INHOUSE_REP">
                                REP Making Full Set
                                         <%--<input type="radio" name="gender" value="INHOUSE_PART"  >
                                        New Part <br />--%><br />
                                <input type="radio" name="gender" value="INHOUSE_MODIFY">
                                New Part for Modify
                                         <input type="radio" name="gender" value="INHOUSE_REPAIR">
                                New Part for Repair
                                         <br />
                                <span style="font-size: 10px" id="lbIDSelect"></span>
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Qty : </b>
                                <input id="txtQty" onkeypress="return isNumberKey(event)" maxlength="4" type="text" />&nbsp; กรุณากรอกตัวเลขเท่านั้น
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Classifier : </b>
                                <select id="ddlClassifier">
                                    <option value="0">กรุณาเลือก</option>
                                    <option value="SET">SET</option>
                                    <option value="PCS">PCS</option>

                                </select>
                            </div>
                            <div class="DivOrder">
                                <b style="font-size: 14px"><span style="color: #ff0000">*</span> DesignCost : </b>
                                <input id="txtDesignCost" readonly type="text" style="width: 150px">
                            </div>


                            <div class="DivOrder" id="divInstrument" style="display: none">
                                <b style="font-size: 14px"><span style="color: #ff0000">*</span> Measuring Instrument : </b>
                                <input type="radio" name="instrument" value="Y">
                                Include &nbsp;&nbsp;
                                <input type="radio" name="instrument" value="N">
                                Exclude
                            </div>
                            <div class="DivOrder" id="divRNE">
                                <b style="font-size: 14px">RNE Attach :</b>
                                <input type="file" id="fileRNE" accept=".pdf" onchange="PDFLoad5(this,'img');" />
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Amount : </b>
                                <input id="txtAmount" type="text" readonly="readonly" />
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Delivery Date : </b>

                                <input id="txtDelDate" type="text" style="width: 150px" />
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Debug Date : </b>

                                <input id="txtDebugDate" type="text" style="width: 150px" />
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Sending Date : </b>

                                <input id="txtSendingDate" type="text" style="width: 150px" />
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> Price of : </b>
                                <input type="radio" name="priceOf" value="true">
                                Supplier
                                          <input type="radio" name="priceOf" value="false">
                                Estimate
                              
                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> 3D Model : </b>
                                <input type="radio" name="model3D" value="true">
                                Have
                                          <input type="radio" name="model3D" value="false">
                                Not have
                                
                            </div>
                            <%  if (HttpContext.Current.Session["WC"].ToString().Contains('N'))
                                { %>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> ประเภทสินค้า: </b>
                                <select id="ddlCategoryProduct">
                                    <option value="0">กรุณาเลือก</option>
                                </select>

                            </div>

                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> รายละเอียดสินค้า : </b>
                                <select id="ddlDetailProduct">
                                    <option value="0">กรุณาเลือก</option>
                                </select>

                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> หน้าที่ของสินค้า : </b>
                                <select id="ddlFuntionProduct">
                                    <option value="0">กรุณาเลือก</option>
                                </select>

                            </div>
                            <div class="DivOrder">
                                <b><span style="color: #ff0000">*</span> ขั้นตอนการใช้งาน : </b>
                                <select id="ddlStepProduct">
                                    <option value="0">กรุณาเลือก</option>
                                </select>

                                <input type="hidden" id="hiddenTDMJoinID" />
                            </div>
                            <%} %>
                        </div>
                        <div class="col-md-12"></div>
                    </div>
                    <table style="width: 100%">
                        <tr>
                            <td style="width: 30%;">
                                <div style="text-align: center; vertical-align: text-top">
                                </div>


                                <div class="DivOrder">
                                </div>
                            </td>
                            <td>

                                <div style="margin-left: 40px">
                                </div>


                            </td>
                        </tr>
                        <tr>

                            <td colspan="2">
                                <br />
                                <textarea class="form-control" rows="5" id="txtComment" placeholder="Comment English Only for japan member"></textarea>
                            </td>
                        </tr>
                    </table>

                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>
    <div id="modalEditSubledger" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-content">
                    <br />
                    <div style="width: 80%">
                        <div class="form-group">
                            <label class="sr-only" for="exampleInputEmail3">Email address</label>
                            <input class="form-control" id="txtUser" placeholder="User">
                        </div>
                        <div class="form-group">
                            <label class="sr-only" for="exampleInputPassword3">Password</label>
                            <input type="password" class="form-control" id="txtPass" placeholder="Password">
                        </div>

                        <a href="#" type="submit" id="btnCheckJ4" class="btn btn-default">Confirm</a>
                    </div>
                </div>
            </div>

        </div>
    </div>
    <div id="modalChooseID" class="modal" data-backdrop="static">
        <div class="modal-dialog modal-lg" style="width: 85%">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>

                <div class="modal-body">
                    <div class="row">
                        <ul class="nav nav-tabs" role="tablist">
                            <li id="tabNormal" role="presentation" class="active"><a href="#normal" aria-controls="home" id="menuNormal" role="tab" data-toggle="tab">Modify</a></li>
                            <li id="tabFinishProcess" role="presentation"><a href="#finishProcess" aria-controls="profile" role="tab" id="menuFinishProcess" data-toggle="tab">Finish Process </a></li>


                        </ul>
                        <div class="tab-content">


                            <div role="tabpanel" class="tab-pane active" style="margin: 10px 10px 10px 10px" id="normal">
                                <div class="row" style="display: none">
                                    <br />
                                    <div class="col-md-12 mt-30">
                                        <label style="font-size: 14px">Detail of main Jig/Tool </label>
                                        :
                                    <label id="lbStatus"></label>
                                    </div>


                                    <div class="col-md-12">


                                        <table id="tbMainJig" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
                                            <thead>
                                                <tr>
                                                    <th style="width: 10%">ID</th>
                                                    <th style="width: 15%">JigName</th>
                                                    <th style="width: 10%">JigCode</th>
                                                    <th>Use</th>
                                                    <th>Fixed</th>
                                                    <th>Temp</th>
                                                    <th>PR</th>
                                                    <th>Actual Price</th>
                                                    <th>Currency</th>
                                                </tr>
                                            </thead>
                                        </table>
                                    </div>
                                </div>
                                <br />
                                <table id="tbChoose" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
                                    <thead>
                                        <tr>
                                            <th colspan="5"></th>
                                            <th colspan="2">Fixed asset</th>
                                            <th colspan="3">PR Number</th>
                                            <th colspan="3"></th>
                                        </tr>
                                        <tr>
                                            <th style="width: 3%">#</th>
                                            <th style="width: 10%">ID</th>
                                            <th style="width: 15%">JigName</th>
                                            <th style="width: 10%">JigCode</th>
                                            <th>Use</th>
                                            <th>Fixed</th>
                                            <th>Temp</th>
                                            <th>PR</th>
                                            <th style="width: 5%">Actual Price</th>
                                            <th style="width: 5%">Actual Currency</th>
                                            <th style="width: 5%">Status</th>
                                            <th style="width: 15%"></th>
                                            <th style="width: 7%"></th>
                                        </tr>
                                        <%--  <tr id="tbl_header1">
       <th>#</th>
       <th>ID</th>
       <th>JigName</th>
       <th>JigCode</th>
       <th>Dept</th>
       <th>Fixed</th>
       <th>Temp</th>
        <th>PR</th>
       <th></th>
       <th></th>

   </tr>--%>
                                    </thead>
                                </table>
                            </div>
                            <div role="tabpanel" class="tab-pane" id="finishProcess">
                                <table id="tbFinishProcess" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
                                    <thead>
                                        <tr>
                                            <th colspan="5"></th>
                                            <th colspan="2">Fixed asset</th>
                                            <th colspan="1">PR Number</th>
                                            <th colspan="2"></th>
                                        </tr>
                                        <tr>
                                            <th style="width: 3%">#</th>
                                            <th style="width: 10%">ID</th>
                                            <th style="width: 15%">JigName</th>
                                            <th style="width: 10%">JigCode</th>
                                            <th>Use</th>
                                            <th>Fixed</th>
                                            <th>Temp</th>
                                            <th>PR</th>
                                            <th style="width: 20%"></th>
                                            <th style="width: 10%"></th>
                                        </tr>
                                    </thead>
                                </table>
                            </div>
                        </div>

                        <div class="col-md-12">
                        </div>

                    </div>

                </div>
                <div class="modal-footer">
                    <button id="btnSelectID" type="button" class="btn btn-primary">Save </button>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
