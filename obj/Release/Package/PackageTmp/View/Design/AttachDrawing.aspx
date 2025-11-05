<%@ Page Title="รายการลงทะเบียน รอแนบ Drawing" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="AttachDrawing.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Design.AttachDrawing" %>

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
    <script src="../../Scripts/sweetalert.js"></script>
    <link href="../../css/sweetalert.css" rel="stylesheet" />
    <script type="text/javascript" charset="utf-8">
        var Search = [];
        var infoPage;
        var pageLength;
        function bindData() {
            $.ajax({
                type: "POST",
                url: "AttachDrawing.aspx/AjaxSearchDatWaitAttachDrawingRegister",
                data: '{Dep: "' + sessionStorage.Depcode + '",WC: "' + sessionStorage.WC + '",JigCode: "' + $("#txtSearch").val() + '"}',
                contentType: "application/json; charset=utf-8",
                sync: false,
                dataType: "json",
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
                    $("#countAttachPicture").empty();
                    $("#countAttachPicture").append(+ _data.length + "   รายการ");


                    var table = $('#example').DataTable({
                        destroy: true,
                        responsive: true,
                        "orderable": false,

                        dom:
                            "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'List_HDD_PC',
                            exportOptions: {
                                columns: ':not(.notexport)'
                            }
                        }],
                        data: _data,
                        "columnDefs": [{
                            "targets": 'no-sort',
                            "order": []
                        }],
                        columns: [
                            {
                                "data": "id",
                                render: function (data, type, row, meta) {
                                    return meta.row + meta.settings._iDisplayStart + 1;
                                }
                            },
                            { "data": "JIG_NAME" },
                            { "data": "JIG_CODE" },
                            {
                                
                                "data": function (row, type, val, meta) {
                                    if (row.TYPE_ATTACH == "1") {
                                        return "Drawing By CHT"
                                    }
                                    else if (row.TYPE_ATTACH == "2") {
                                        return "Drawing By Oversea"
                                    }
                                    else if (row.TYPE_ATTACH == "3") {
                                        return "Drawing By Supplier"
                                    }
                                    else {
                                        return "-"
                                    }
                                   
                                }
                            },
                            { "data": "MODEL" },
                            { "data": "REV" },
                            { "data": "JIGRANK" },
                            { "data": "PREPARED" },
                            { "data": "DATEPREPARED" },

                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' class='btn btn-primary btn-xs'  onclick='AttachDrawing(" + '"' + row.JIG_CODE + '"' + ");'   >Attach file</button>";
                                }
                            },
                        ]
                    });
                    $('#example thead tr:eq(0) th').each(function (i) {
                        var title = $(this).text();
                        $(this).html('<div><input type="text" placeholder="' + title + '" style="width:100%;font-size:13px" class="form-control input-sm" /></div>');

                        $('input', this).on('keyup change', function () {
                            if (table.column(i).search() !== this.value) {
                                table
                                    .column(i)
                                    .search(this.value)
                                    .draw();
                                Search[i] = this.value;
                            }
                        });
                    });

                    $("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function bindDataReload() {
            $.ajax({
                type: "POST",
                url: "AttachDrawing.aspx/AjaxSearchDatWaitAttachDrawingRegister",
                data: '{Dep: "' + sessionStorage.Depcode + '",WC: "' + sessionStorage.WC + '",JigCode: "' + $("#txtSearch").val() + '"}',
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
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#countAttachPicture").empty();
                    $("#countAttachPicture").append(+_data.length + "   รายการ");

                    var table = $('#example').DataTable();
                    var info = table.page.info();
                    var table = $('#example').DataTable({
                        destroy: true,
                        deferRender: true,
                        dom:
                            "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                            "<'row'<'col-sm-12'tr>>" +
                            "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                        buttons: [{
                            extend: 'excelHtml5',
                            title: 'List_HDD_PC',
                            exportOptions: {
                                columns: ':not(.notexport)'
                            }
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
                            {

                                "data": function (row, type, val, meta) {
                                    if (row.TYPE_ATTACH == "1") {
                                        return "Drawing By CHT"
                                    }
                                    else if (row.TYPE_ATTACH == "2") {
                                        return "Drawing By Oversea"
                                    }
                                    else if (row.TYPE_ATTACH == "3") {
                                        return "Drawing By Supplier"
                                    }
                                    else {
                                        return "-"
                                    }

                                }
                            },
                            { "data": "MODEL" },
                            { "data": "REV" },
                            { "data": "JIGRANK" },
                            { "data": "PREPARED" },
                            { "data": "DATEPREPARED" },

                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' class='btn btn-primary btn-xs'  onclick='AttachDrawing(" + '"' + row.JIG_CODE + '"' + ");'   >Attach file</button>";
                                }
                            },
                        ]
                    });
                    infoPage = table.page.info();
                    $('#example thead tr:eq(0) th').each(function (i) {
                        var title = $(this).text();
                        if (Search[i] == undefined) {
                            Search[i] = "";
                        }
                        $(this).html('<div><input type="text" placeholder="' + title + '" value = "' + Search[i] + '"  style="width:100%;font-size:13px" class="form-control input-sm" /></div>');

                        $('input', this).on('keyup change', function () {
                            if (table.column(i).search() !== this.value) {
                                table
                                    .column(i)
                                    .search(this.value)
                                    .draw();
                                Search[i] = this.value;
                            }
                        });

                        if (i > Search.length - 1) {
                            //$(this).html('<div><input type="text" id="' + title + '" placeholder="' + title + '" value="' + " " + '"  style="width:100%" class="form-control input-sm" /></div>');
                        }
                        else {
                            // $(this).html('<div><input type="text" id="' + title + '" placeholder="' + title + '" value="' + Search[i] + '"  style="width:100%" class="form-control input-sm" /></div>');

                            if (table.column(i).search() !== this.value) {
                                table
                                    .column(i)
                                    .search(Search[i])
                                    .draw();


                            }
                        }

                        table.page(info.page).draw('page');

                    });

                    $("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }



        function bindDataNew() {
            $.ajax({
                type: "POST",
                url: "AttachDrawing.aspx/AjaxGetDataModifyOrNew",
                data: '{Dep: "' + sessionStorage.Depcode + '",WC: "' + sessionStorage.WC + '",JigCode: "' + $("#txtSearch").val() + '",Status: "' + "false" + '"}',
                contentType: "application/json; charset=utf-8",
                sync: false,
                dataType: "json",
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
                    $("#countAttachPicture").empty();
                    $("#countAttachPicture").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "   รายการ");
                    $(function () {

                        var table = $('#example').DataTable({
                            destroy: true,
                            deferRender: true,
                            dom:
                                "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                                "<'row'<'col-sm-12'tr>>" +
                                "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                            buttons: [{
                                extend: 'excelHtml5',
                                title: 'List_HDD_PC',
                                exportOptions: {
                                    columns: ':not(.notexport)'
                                }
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
                                { "data": "REV" },
                                { "data": "JIGRANK" },
                                { "data": "PREPARED" },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='AttachDrawing(" + '"' + row.JIG_CODE + '"' + ");'   >Attach file</button>";
                                    }
                                },
                            ]
                        });
                    });
                    $("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function bindDataMod() {
            $.ajax({
                type: "POST",
                url: "AttachDrawing.aspx/AjaxGetDataModifyOrNew",
                data: '{Dep: "' + sessionStorage.Depcode + '",WC: "' + sessionStorage.WC + '",JigCode: "' + $("#txtSearch").val() + '",Status: "' + "true" + '"}',
                contentType: "application/json; charset=utf-8",
                sync: false,
                dataType: "json",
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
                    $("#countAttachPicture").empty();
                    $("#countAttachPicture").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "   รายการ");
                    $(function () {

                        var table = $('#example').DataTable({
                            destroy: true,
                            deferRender: true,
                            dom:
                                "<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'Bf>>" +
                                "<'row'<'col-sm-12'tr>>" +
                                "<'row'<'col-sm-6'i><'col-sm-6'p>>",
                            buttons: [{
                                extend: 'excelHtml5',
                                title: 'List_HDD_PC',
                                exportOptions: {
                                    columns: ':not(.notexport)'
                                }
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
                                { "data": "REV" },
                                { "data": "JIGRANK" },
                                { "data": "PREPARED" },
                                {
                                    "targets": 0,
                                    "data": function (row, type, val, meta) {
                                        return "<button type='button' class='btn btn-primary btn-xs'  onclick='AttachDrawing(" + '"' + row.JIG_CODE + '"' + ");'   >Attach file</button>";
                                    }
                                },
                            ]
                        });
                    });
                    $("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function getdataModify(Status) {
            $.ajax({
                type: "POST",
                url: "AttachDrawing.aspx/AjaxGetDataModifyOrNew",
                data: '{Dep: "' + sessionStorage.Depcode + '",WC: "' + sessionStorage.WC + '",JigCode: "' + $("#txtSearch").val() + '",Status: "' + Status + '"}',
                contentType: "application/json; charset=utf-8",
                async: false,
                dataType: "json",
                beforeSend: function () {
                    //$("#modalMsgLoading").modal({
                    //    backdrop: 'static',
                    //    keyboard: false
                    //});
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    //$("#btnMod").empty();
                    //$("#btnMod").append( _data.lengt);
                    //$("#modalMsgLoading").modal('toggle');

                    $("#btnMod").empty();
                    $("#btnMod").append(" Modify :" + _data.length);
                    //$("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function getdataNew(Status) {
            $.ajax({
                type: "POST",
                url: "AttachDrawing.aspx/AjaxGetDataModifyOrNew",
                data: '{Dep: "' + sessionStorage.Depcode + '",WC: "' + sessionStorage.WC + '",JigCode: "' + $("#txtSearch").val() + '",Status: "' + Status + '"}',
                contentType: "application/json; charset=utf-8",
                sync: false,
                dataType: "json",
                beforeSend: function () {
                    //$("#modalMsgLoading").modal({
                    //    backdrop: 'static',
                    //    keyboard: false
                    //});
                    //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#btnNew").empty();
                    $("#btnNew").append("New :" + _data.length);
                    //$("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function getFileExtension2(filename) {
            return filename.split('.').pop();
        }
        function AttachDrawing(JigCode) {

            var _data;
            $.ajax({
                type: "POST",
                url: "PrepareJig.aspx/AjaxGetDataRegisterSuccess",
                data: '{JigCode: "' + JigCode + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,

                success: function (response) {

                    _data = response.d;
                    _data = $.parseJSON(_data);
                    if (_data.length > 0) {

                        $("#txtJigCode").val(_data[0]["JIG_CODE"]);
                        $("#txtJigName").val(_data[0]["JIG_NAME"]);
                        $("#txtRank").val(_data[0]["JIGRANK"]);
                        $("#txtRevision").val(_data[0]["REV"]);

                    }
                    else {
                        $('#terms').focus();

                        $("#detail_jig").css("display", "none");
                    }

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
            $("#modalReject").modal();


        }
        $(document).ready(function () {
           // getdataModify("true");
           // getdataNew("false");
            bindData();

            $('body').on('click', '#btnReset', function () {
                //$("#btnMod").removeClass("active");
               // $("#btnNew").removeClass("active");
               // getdataModify("true");
               // getdataNew("false");
                //bindData();

            });
            $('body').on('click', '#btnNew', function () {
                $("#btnNew").addClass("active");
                $("#btnMod").removeClass("active");
                $("#btnMod").empty();
                $("#btnMod").append("Modify : 0");
                getdataNew("false");
                bindDataNew();
            });
            $('body').on('click', '#btnMod', function () {
                $("#btnMod").addClass("active");
                $("#btnNew").removeClass("active");
                $("#btnNew").empty();
                $("#btnNew").append("New : 0");
                getdataModify("true");
                bindDataMod();
            });
            $("#txtSearch").on('keydown', function postinput() {
                var key = event.keyCode;
                if (key == 13) {
                    $("#btnMod").removeClass("active");
                    $("#btnNew").removeClass("active");
                   // getdataModify("true");
                   // getdataNew("false");
                    bindData();
                }
            });
            $('body').on('click', '#btnUpDrawing', function () {

                var filetype = getFileExtension2($("#fileDrawing").val());
                if (filetype.toLocaleLowerCase() != "pdf") {
                    toastr.error("ชนิดไฟล์ไม่ถูกต้อง กรุณาเลือกไฟล์นาสกุล .pdf เท่านั้น !!!", "ข้อความแจ้งเตือนจากระบบ", {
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

                var tempData = {};
                $.extend(tempData, {
                    JIG_CODE: ($("#txtJigCode").val()),
                    DRAWING: (tempPDF),
                    STATUS: ("Approved"),
                    REV: ($("#txtRevision").val()),
                    FILETYPE: filetype.toLocaleLowerCase()
                });
                $.ajax({
                    type: "POST",
                    url: "AttachDrawing.aspx/AjaxAttachDrawingRegister",
                    data: "{_AttachDrawing: " + JSON.stringify(tempData) + "}",
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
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
                        _data = $.parseJSON(_data);
                        $("#modalMsgLoading").modal('toggle');
                        if (_data == true) {
                            swal.fire({
                                title: "System notification message",
                                text: "Drawing attached successfully",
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
                                    bindData();
                                }
                            });
                        }
                        else {
                            $("#modalReject").modal();
                            toastr.error(_data+"ไม่สามารถแนบไฟล์ได้ กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            });
        });
        // Drawing Base64 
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
            $("#modalReject").modal('toggle');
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
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System :Attach Drawing Jig/Tool<i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>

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
    <div id="modalReject" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>

                <div class="modal-body">
                    <div class="form-horizontal ">
                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">JigCode :</label>
                            <div class="col-sm-10">
                                <input id="txtJigName" type="text" class="form-control" readonly="readonly" />
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">JigName :</label>
                            <div class="col-sm-10">

                                <input id="txtJigCode" type="text" class="form-control" readonly="readonly" />
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">Revision :</label>
                            <div class="col-sm-10">
                                <input id="txtRevision" type="text" class="form-control" readonly="readonly" />
                            </div>
                        </div>
                        <div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">Rank :</label>
                                <div class="col-sm-10">
                                    <input id="txtRank" type="text" class="form-control" readonly="readonly" />

                                </div>
                            </div>

                        </div>
                        <div>
                            <div class="form-group">
                                <label for="inputEmail3" class="col-sm-2 control-label">แนบไฟล์ :</label>
                                <div class="col-sm-10">
                                    <input id="fileDrawing" type="file" class="form-control" accept=".pdf" onchange="PDFLoad(this,'img');" />
                                </div>
                            </div>

                        </div>
                    </div>

                </div>
                <div class="modal-footer">

                    <button type="button" class="btn btn-default" data-dismiss="modal">Cancle</button>
                    <button type="button" id="btnUpDrawing" class="btn btn-primary">Save</button>

                </div>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">

                <input type="text" class="form-control" id="txtSearch" placeholder="Search by jigcode ......" style="width: 300px">
                <span class="input-group-btn"></span>


            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>


    <%--<button class="btn btn-default btn-sm" id="btnNew" type="button">
        New  
    </button> 
    +
    <button class="btn btn-default btn-sm" id="btnMod" type="button">
        Modify  
    </button>
    =
    <button class="btn btn-default btn-sm" type="button" id="countAttachPicture">
        ทั้งหมด  
    </button>
      <button class="btn btn-primary btn-sm" type="button" id="btnReset">
         รีเซ็ต ข้อมูล
    </button>--%>

    <%--<div id="jsGrid"></div>--%>

    <table id="example" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
        <thead>
            <tr>
                <th style="width: 3%">#</th>
                <th>Jig Name<i class="fa fa-sort"></i></th>
                <th>Jig Code</th>
                <th>Design By</th>
                <th>Model</th>
                <th>Rev</th>
                <th>Rank</th>
                <th>Register By</th>
                <th>Issue Date</th>
                <th></th>
            </tr>
            <tr id="tbl_header1">
                <th style="width: 3%">#</th>
                <th>Jig Name<i class="fa fa-sort"></i></th>
                <th>Jig Code</th>
                <th>Design By</th>
                <th>Model</th>
                <th>Rev</th>
                <th>Rank</th>
                <th>Register By</th>
                <th>Issue Date</th>
                <th></th>
            </tr>
        </thead>
    </table>
</asp:Content>
