<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="CRNSAttachJig.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.PRIssue.CRNSAttachJig" %>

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
    <link href="../../css/sweetalert.css" rel="stylesheet" />
    <link href="../../vendor/loading-bar/loading-bar.css" rel="stylesheet" />
    <script src="../../vendor/loading-bar/loading-bar.js"></script>
    <script>

        function getDataSendCheck() {
            var dep = sessionStorage.Depcode;
            var _data;
            $("#slSendCheck").empty();
            $("#slSendCheckNewInstrument").empty();
            $.ajax({
                type: "POST",
                url: "CRNSAttachJig.aspx/AjaxGetSendToCheck",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#slSendCheck").append('<option value=' + "0" + '>' + "Please select" + '</option>');
                    $("#slSendCheckNewInstrument").append('<option value=' + "0" + '>' + "Please select" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#slSendCheck").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + " " + value.LAST_NAME + '</option>');
                        $("#slSendCheckNewInstrument").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + " " + value.LAST_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }

        function popUp(OrderId, PrNumber) {
            $("#txtOrderId").val(OrderId);
            $("#txtPR").val(PrNumber);
            $("#modelAttach").modal();
            getDataSendCheck();

        }

        function popUpNewInstrument(OrderId, PrNumber) {
            $("#txtOrderIdNewInstrument").val(OrderId);
            $("#txtPRNewInstrument").val(PrNumber);
            $("#modelAttachNewInstrument").modal();
            getDataSendCheck();
        }
        function bindData() {
            $.ajax({
                type: "POST",
                url: "CRNSAttachJig.aspx/GetDataWaitAttachCRNSJig",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $("#lbCountNew").text(_data.length);

                    var table = $('#tbCRNS').DataTable({
                        responsive: true,
                        destroy: true,
                        dom:
                            "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'CRNS',

                        }],
                        data: _data,

                        columns: [
                            {
                                "data": "id",
                                render: function (data, type, row, meta) {
                                    return meta.row + meta.settings._iDisplayStart + 1;
                                }
                            },
                            { "data": "JIG_NAME" },
                            { "data": "JIG_CODE" },
                            { "data": "QTY" },
                            { "data": "MODEL" },
                            { "data": "TYPE" },
                            { "data": "DATEORDER" },
                            { "data": "FIRST_NAME" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' class='btn btn-primary btn-xs'  onclick='popUp(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-check'></i> Click</button>";
                                }
                            },
                        ],
                        //order: [[6, "asc"]],

                    });
                    $('#tbCRNS thead tr:eq(0) th').each(function (i) {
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
                    //$("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                    $(':loading').loading('stop');
                }
            });
        }
        function bindDataInstrument() {
            $.ajax({
                type: "POST",
                url: "CRNSAttachJig.aspx/GetDataWaitAttachCRNSSparePart",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $("#lbCountSpare").text(_data.length);
                    var table = $('#tbCRNSNewInstrument').DataTable({
                        responsive: true,
                        destroy: true,
                        dom:
                            "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-5'i><'col-sm-7'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'CRNS',

                        }],
                        data: _data,

                        columns: [
                            {
                                "data": "id",
                                render: function (data, type, row, meta) {
                                    return meta.row + meta.settings._iDisplayStart + 1;
                                }
                            },
                            { "data": "JIGNAME" },
                            { "data": "JIGCODE" },
                            { "data": "QTY" },
                            { "data": "MODEL" },
                            { "data": "TYPE" },
                            { "data": "DATEORDER" },
                            { "data": "FIRST_NAME" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' class='btn btn-primary btn-xs'  onclick='popUpNewInstrument(" + '"' + row.ORDER_ID + '"' + "," + '"' + row.PRNUMBER + '"' + ");'><i class='fa fa-check'></i> Click</button>";
                                }
                            },
                        ],
                        //order: [[6, "asc"]],

                    });
                    $('#tbCRNSNewInstrument thead tr:eq(0) th').each(function (i) {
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
                    //$("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                    $(':loading').loading('stop');
                }
            });
        }
        $(document).ready(function () {
            bindData();
            bindDataInstrument();
            $('body').on('click', '#btnSaveFile', function () {

                if (tempPDF1 == "0") {
                    toastr.error("Please attach CRNS file", "ข้อความแจ้งเตือนจากระบบ", {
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


                const swalWithBootstrapButtons = Swal.mixin({
                    customClass: {
                        confirmButton: "btn btn-success btn-lg",
                        cancelButton: "btn btn-danger btn-lg",
                        popup: 'my-custom-popup-class',
                        title: 'my-custom-title-class',
                        htmlContainer: 'my-custom-content-class'

                    },
                    buttonsStyling: false
                });
                swalWithBootstrapButtons.fire({
                    title: "Are you sure?",
                    text: "You won't be able to revert this!",
                    icon: "warning",
                    showCancelButton: true,
                    confirmButtonText: "Yes, Confirm!",
                    cancelButtonText: "No, Cancel !",
                    reverseButtons: false
                }).then((result) => {
                    if (result.isConfirmed) {
                        var tempData = {};
                        $.extend(tempData, {
                            //ORDER_ID: ($("#txtOrderId").val()),
                            //PRNUMBER: ($("#txtPR").val()),



                            ORDER_ID: ($("#txtOrderId").val()),
                            CENTER_ID: "",
                            TYPE: "",
                            QTY: "",
                            CLASSIFIER: "",
                            PRICE: "",
                            SUBLEDGER: "",
                            AMOUNT: "",
                            DELDATE: "",
                            SUPPLIER: "",
                            REQ: "",
                            USE: "",
                            PAY: "",
                            COUNTRY: "",
                            STATUS: "",
                            REQUESTBY: "",
                            MODEL: "",
                            PHASE: "",
                            DEBUGDATE: "",
                            SENDINGDATE: "",
                            S1: "",
                            S2: "",
                            S3: "",
                            ACTUALSUP: "",
                            FREE: "",
                            REMARK: "",
                            SENDINGCHECK: "",
                            DATEORDER: "",
                            MODIFYFIX: "",
                            CURRENCY: "",
                            BUDGET: "",
                            REV_ORDER: "",
                            UPBARCODE: (""),
                            SUB_QTY: "",
                            COMMENT: "",
                            TRANSPORT: "",
                            DESIGN_COST: "",
                            SUBLEDGER_NEW_DESIGN: "",
                            MODEL_ID: "",
                            REASON_ORDER_OUTSIDE: "",
                            INSPECTION: "",
                            INCLUDE_CERT: "",
                            CRNS_FILE: (tempPDF1),
                            CRNS_ISSUE: (sessionStorage.Empno),
                            CRNS_CHECK: $("#slSendCheck").val(),
                            CRNS_STATUS: "Issue"


                        });
                        $.ajax({
                            type: "POST",
                            url: "CRNSAttachJig.aspx/AttachFileCRNS",
                            data: "{NewOrder: " + JSON.stringify(tempData) + "}",
                            contentType: "application/json; charset=utf-8",
                            dataType: "json",
                            success: function (response) {
                                _data = response.d;
                                if (_data == "ok") {
                                    swal.fire({
                                        title: "System notification message",
                                        text: "Order returned successfully",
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
                                            $("#modelAttach").modal('toggle');
                                            bindData();
                                        }
                                    });
                                }
                                else {
                                    alert(_data);
                                }
                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) {

                            }
                        });

                    }
                    else if (result.dismiss === Swal.DismissReason.cancel) {

                    }
                });



            });

            $('body').on('click', '#btnSaveFileNewInstrument', function () {

                if (tempPDF2 == "0") {
                    toastr.error("Please attach CRNS file", "ข้อความแจ้งเตือนจากระบบ", {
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
                if ($("#slSendCheckNewInstrument").val() == "0") {
                    $("#slSendCheckNewInstrument").focus()
                    toastr.error("Please select send to check", "ข้อความแจ้งเตือนจากระบบ", {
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

                const swalWithBootstrapButtons = Swal.mixin({
                    customClass: {
                        confirmButton: "btn btn-success btn-lg",
                        cancelButton: "btn btn-danger btn-lg",
                        popup: 'my-custom-popup-class',
                        title: 'my-custom-title-class',
                        htmlContainer: 'my-custom-content-class'

                    },
                    buttonsStyling: false
                });
                swalWithBootstrapButtons.fire({
                    title: "Are you sure?",
                    text: "You won't be able to revert this!",
                    icon: "warning",
                    showCancelButton: true,
                    confirmButtonText: "Yes, Confirm!",
                    cancelButtonText: "No, Cancel !",
                    reverseButtons: false
                }).then((result) => {
                    if (result.isConfirmed) {
                        var tempData = {};
                        $.extend(tempData, {
                            ORDER_ID: ($("#txtOrderIdNewInstrument").val()),
                            JIGCODE: "",
                            JIGNAME: "",
                            TYPE: "",
                            QTY: "",
                            CLASSIFIER: "",
                            PRICE: "",
                            SUBLEDGER: "",
                            AMOUNT: "",
                            DELDATE: "",
                            SUPPLIER: "",
                            REQ: "",
                            USE: "",
                            PAY: "",
                            COUNTRY: "",
                            STATUS: "",
                            REQUESTBY: "",
                            MODEL: "",
                            PHASE: "",
                            DEBUGDATE: "",
                            SENDINGDATE: "",
                            S1: "",
                            S2: "",
                            S3: "",
                            ACTUALSUP: "",
                            FREE: "",
                            REMARK: "",
                            SENDINGCHECK: "",
                            DATEORDER: "",
                            MODIFYFIX: "",
                            CURRENCY: "",
                            BUDGET: "",
                            REV_ORDER: "",
                            UPBARCODE: "",
                            PARTLIST_MODIFY: "",
                            COMMENT: "",
                            TYPE_SUB: "",
                            SUB_QTY: "",
                            TRANSPORT: "",
                            MODEL_ID: "",
                            USE_FOR: "",
                            CRNS_FILE: tempPDF2,
                            CRNS_ISSUE: sessionStorage.Empno,
                            CRNS_CHECK: $("#slSendCheckNewInstrument").val(),
                            CRNS_STATUS: "Issue"
                        });
                        $.ajax({
                            type: "POST",
                            url: "CRNSAttachJig.aspx/AttachFileCRNSNewInstrument",
                            data: "{OrderSparePart: " + JSON.stringify(tempData) + "}",
                            contentType: "application/json; charset=utf-8",
                            dataType: "json",
                            success: function (response) {
                                _data = response.d;
                                if (_data == "ok") {
                                    swal.fire({
                                        title: "System notification message",
                                        text: "Order returned successfully",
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
                                            $("#modelAttachNewInstrument").modal('toggle');
                                            bindDataInstrument();
                                        }
                                    });
                                }
                                else {
                                    alert(_data);
                                }
                            },
                            error: function (XMLHttpRequest, textStatus, errorThrown) {

                            }
                        });

                    }
                    else if (result.dismiss === Swal.DismissReason.cancel) {

                    }
                });
            });
        });


        var tempPDF1 = "0";
        var PDFProcess1 = {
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
                        tempPDF1 = reader.result;

                        $(':loading').loading('stop');
                        //  $("#modalMsgLoading").modal('toggle');
                        //  $("#modalReject").modal();
                    }
                    reader.onerror = function () { Defer.resolve(null); };
                    reader.readAsDataURL(element.files[0]);
                    return Defer.promise();
                } else {
                    alert('เลือกได้เฉพาะ .PDF');
                    $(':loading').loading('stop');
                    // $("#modalMsgLoading").modal('toggle');
                    //$("#modalReject").modal();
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
        function PDFLoad1(myFileImage, imgObjId) {
            $('#modelAttach').loading({
                theme: 'dark',
                message: 'Loading Loading Loading',
                start: true
            });
            $.when(PDFProcess1.encodeImageFileAsURL(myFileImage)).then(
                function (Data) {
                    var newDataUri = PDFProcess1.imageToDataUri(Data, PDFProcess1.reduceResolution(Data.width), PDFProcess1.reduceResolution(Data.height));
                    //Display('imgQuiz', newDataUri);
                    //  tempPic = newDataUri;
                });
        }

        var tempPDF2 = "0";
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
                    reader.onloadend = function () {
                        var img = new Image;
                        img.onload = function () {
                            Defer.resolve(this);
                        };
                        // img.src = reader.result;
                        tempPDF2 = reader.result;
                        $(':loading').loading('stop');
                    }
                    reader.onerror = function () { Defer.resolve(null); };
                    reader.readAsDataURL(element.files[0]);
                    return Defer.promise();
                } else {
                    alert('เลือกได้เฉพาะ .PDF');
                    $(':loading').loading('stop');
                    // $("#modalMsgLoading").modal('toggle');
                    //$("#modalReject").modal();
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
            $('#modelAttachNewInstrument').loading({
                theme: 'dark',
                message: 'Loading Loading Loading',
                start: true
            });
            $.when(PDFProcess2.encodeImageFileAsURL(myFileImage)).then(
                function (Data) {
                    var newDataUri = PDFProcess2.imageToDataUri(Data, PDFProcess2.reduceResolution(Data.width), PDFProcess2.reduceResolution(Data.height));
                    //Display('imgQuiz', newDataUri);
                    //  tempPic = newDataUri;
                });
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>Wait attach CRNS list <i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />
    <ul class="nav nav-tabs" role="tablist">
        <li role="presentation" class="active"><a href="#jig" aria-controls="jig" id="menuJig" role="tab" data-toggle="tab">Jig Include
            <label id="lbCountNew" class="badge" style="background-color: #930606; color: #ffffff">0</label></a></li>
        <li role="presentation"><a href="#spare-part" aria-controls="spare-part" role="tab" id="menuSparePart" data-toggle="tab">Measuring Instrument 
            <label id="lbCountSpare" class="badge" style="background-color: #930606; color: #ffffff">0</label></a></li>



    </ul>
    <div class="tab-content">
        <div role="tabpanel" class="tab-pane active" id="jig">
            <table id="tbCRNS" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px">
                <thead>
                    <tr>
                        <th style="width: 3%"></th>
                        <th>Jig Name<i class="fa fa-sort"></i></th>
                        <th>Jig Code</th>
                        <th style="width: 5%">Qty</th>
                        <th style="width: 10%">Model</th>
                        <th style="width: 10%">Type</th>
                        <th style="width: 12%">Date Order</th>
                        <th style="width: 12%">Order By</th>
                        <th style="width: 8%"></th>
                    </tr>
                    <tr id="tbl_headerSpare1">
                        <th></th>
                        <th class="no-sort">Jig Name  </th>
                        <th class="no-sort">Jig Code </th>
                        <th class="no-sort">Qty  </th>
                        <th class="no-sort">Model  </th>
                        <th class="no-sort">Type  </th>
                        <th style="width: 12%">Date Order</th>
                        <th class="no-sort">Order By  </th>
                        <th class="no-sort"></th>
                    </tr>

                </thead>


            </table>
            <div id="modelAttach" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                        </div>
                        <div class="modal-body">
                            <div class="form-horizontal ">
                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-3 control-label">Order ID :</label>
                                    <div class="col-sm-9">
                                        <input id="txtOrderId" type="text" class="form-control" readonly="readonly" />
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-3 control-label">PR Number :</label>
                                    <div class="col-sm-9">
                                        <input id="txtPR" type="text" class="form-control" readonly="readonly" />
                                    </div>
                                </div>
                                <div>
                                    <div class="form-group">
                                        <label for="inputEmail3" class="col-sm-3 control-label">CRNS Attach :</label>
                                        <div class="col-sm-9">
                                            <input id="fileCRNS" type="file" class="form-control" accept=".pdf" onchange="PDFLoad1(this,'img');" />
                                        </div>
                                    </div>
                                </div>
                                <div>
                                    <div class="form-group">
                                        <label for="inputEmail3" class="col-sm-3 control-label">Send to check :</label>
                                        <div class="col-sm-9">
                                            <select id="slSendCheck" class="form-control">
                                                <option></option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" id="btnSaveFile" class="btn btn-primary">Save</button>
                            <%--<button type="button" class="btn btn-default" data-dismiss="modal">Cancel</button>--%>
                        </div>
                    </div>
                </div>
            </div>

        </div>
        <div role="tabpanel" class="tab-pane" id="spare-part">
            <table id="tbCRNSNewInstrument" class="table table-striped table-bordered table-hover" style="width: 100%; font-size: 12px">
                <thead>
                    <tr>
                        <th style="width: 3%"></th>
                        <th>Jig Name<i class="fa fa-sort"></i></th>
                        <th>Jig Code</th>
                        <th style="width: 5%">Qty</th>
                        <th style="width: 10%">Model</th>
                        <th style="width: 10%">Type</th>
                        <th style="width: 12%">Date Order</th>
                        <th style="width: 12%">Order By</th>
                        <th style="width: 8%"></th>


                    </tr>
                    <tr>
                        <th></th>
                        <th class="no-sort">Jig Name  </th>
                        <th class="no-sort">Jig Code </th>
                        <th class="no-sort">Qty  </th>
                        <th class="no-sort">Model  </th>
                        <th class="no-sort">Type  </th>
                        <th style="width: 12%">Date Order</th>
                        <th class="no-sort">Order By  </th>
                        <th class="no-sort"></th>
                    </tr>

                </thead>


            </table>
            <div id="modelAttachNewInstrument" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
                <div class="modal-dialog">
                    <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                        </div>
                        <div class="modal-body">
                            <div class="form-horizontal ">
                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-3 control-label">Order ID :</label>
                                    <div class="col-sm-9">
                                        <input id="txtOrderIdNewInstrument" type="text" class="form-control" readonly="readonly" />
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label for="inputEmail3" class="col-sm-3 control-label">PR Number :</label>
                                    <div class="col-sm-9">
                                        <input id="txtPRNewInstrument" type="text" class="form-control" readonly="readonly" />
                                    </div>
                                </div>
                                <div>
                                    <div class="form-group">
                                        <label for="inputEmail3" class="col-sm-3 control-label">CRNS Attach :</label>
                                        <div class="col-sm-9">
                                            <input id="fileCRNSNewInstrument" type="file" class="form-control" accept=".pdf" onchange="PDFLoad2(this,'img');" />
                                        </div>
                                    </div>
                                </div>
                                <div>
                                    <div class="form-group">
                                        <label for="inputEmail3" class="col-sm-3 control-label">Send to check :</label>
                                        <div class="col-sm-9">
                                            <select id="slSendCheckNewInstrument" class="form-control">
                                                <option></option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" id="btnSaveFileNewInstrument" class="btn btn-primary">Save</button>
                            <%--<button type="button" class="btn btn-default" data-dismiss="modal">Cancel</button>--%>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>


</asp:Content>
