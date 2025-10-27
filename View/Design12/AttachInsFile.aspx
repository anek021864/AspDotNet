<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="AttachInsFile.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Design.AttachInsFile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../../vendor/animate/animate.css" rel="stylesheet" />
    <link href="../../content/toastr.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/jsgrid.css" rel="stylesheet" />
    <link href="../../jsgrid-1.5.3/jsgrid-1.5.3/css/theme.css" rel="stylesheet" />
    <link href="../../css/sweetalert.css" rel="stylesheet" />
    <script src="../../Scripts/jquery-3.3.1.min.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/external/qunit/qunit-1.10.0.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.js"></script>
    <script src="../../jsgrid-1.5.3/jsgrid-1.5.3/dist/jsgrid.min.js"></script>
    <script src="../../Scripts/toastr.min.js"></script>
    <script src="../../Scripts/toastr.js"></script>
    <script src="../../Scripts/numeral.min.js"></script>
    <script src="../../Scripts/sweetalert.js"></script>

    <script type="text/javascript" charset="utf-8">
        var Search = [];
        var infoPage;
        var pageLength;
        function handleDragOver(event) {
            event.stopPropagation();
            event.preventDefault();
            var dropZone = document.getElementById('drop_zone');
            dropZone.innerHTML = "Drop now";
        }

        function handleDnDFileSelect(event) {
            event.stopPropagation();
            event.preventDefault();

            /* Read the list of all the selected files. */
            files = event.dataTransfer.files;

            /* Consolidate the output element. */
            var form = document.getElementById('form1');
            var data = new FormData(form);

            for (var i = 0; i < files.length; i++) {
                data.append(files[i].name, files[i]);
            }
            var xhr = new XMLHttpRequest();
            xhr.onreadystatechange = function () {
                if (xhr.readyState == 4 && xhr.status == 200 && xhr.responseText) {
                    alert("upload done!");
                } else {
                    alert("upload failed!");
                }
            };
            xhr.open('POST', "MasterMember.aspx");
            // xhr.setRequestHeader("Content-type", "multipart/form-data");
            xhr.send(data);

        }

        function getFileExtension2(filename) {
            return filename.split('.').pop();
        }

        function AttachPicture(JigCode) {
            var index = 0;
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

        function BindData() {

            $.ajax({
                type: "POST",
                url: "AttachInsFile.aspx/AjaxGetDatWaitAttachInspectionFile",
                data: '{Dep: "' + sessionStorage.Depcode + '",WC: "' + sessionStorage.WC + '",JigCode: "' + $("#txtSearch").val() + '"}',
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
                    $("#countAttachPicture").empty();
                    $("#countAttachPicture").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "   รายการ");
                    ////$(function () {
                    //    $("#jsGrid").jsGrid({
                    //        width: "100%",

                    //        inserting: false,
                    //        sorting: true,
                    //        paging: true,
                    //        data: _data,
                    //        paging: true,
                    //        pageSize: 15,
                    //        pageButtonCount: 5,
                    //        pagerContainer: null,
                    //        pagerFormat: "หน้าปัจุบัน: {pageIndex} &nbsp;&nbsp; {first} {prev} {pages} {next} {last} &nbsp;&nbsp; จำนวนหน้าทั้งหมด: {pageCount}",
                    //        pagePrevText: "ก่อนหน้า",
                    //        pageNextText: "ถัดไป",
                    //        pageFirstText: "หน้าแรก",
                    //        pageLastText: "หน้าสุดท้าย",
                    //        pageNavigatorNextText: "&#8230;",
                    //        pageNavigatorPrevText: "&#8230;",

                    //        onRefreshing: function (args) {

                    //            CountNo = (args.grid.pageSize * (args.grid.pageIndex - 1)) + 1
                    //        },

                    //        fields: [
                    //             {
                    //                 width: 40, align: "center", css: "h6", title: "No", itemTemplate: function (value) {
                    //                     return CountNo++;
                    //                 }
                    //             },
                    //             { name: "JIG_NAME", type: "text", validate: "required", width: "30%", title: "Jig Name", css: "h6" },
                    //             { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code", css: "h6" },
                    //           { name: "REV", type: "text", width: "5%", title: "Rev.", css: "h6" },
                    //           { name: "JIGRANK", type: "text", width: "5%", css: "h6" },
                    //           { name: "PREPARED", type: "text", title: "Prepared", width: "auto", css: "h6" },

                    //              {

                    //                  itemTemplate: function (value, item) {
                    //                      var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                    //                      var $customButton = $(" <button type='button' id='btnAttachRegister' class='btn btn-success btn-sm ' data-toggle='modal' ><i class='fa fa-upload'></i>&nbsp;แนบไฟล์</button>")
                    //                          .text(item.Name)
                    //                          .click(function (e) {
                    //                              AttachPicture(item.JIG_CODE);
                    //                              e.stopPropagation();
                    //                          });

                    //                      return $result.add($customButton);
                    //                  }
                    //              }

                    //        ]
                    //    });
                    //});


                    var table = $('#example').DataTable({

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
                            //{ "data": "MODEL" },
                            { "data": "REV" },
                            { "data": "JIGRANK" },
                            { "data": "PREPARED" },
                            { "data": "DATEPREPARED" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' class='btn btn-primary btn-xs'  onclick='AttachPicture(" + '"' + row.JIG_CODE + '"' + ");'   >แนบไฟล์</button>";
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
        function BindDataReload() {

            $.ajax({
                type: "POST",
                url: "AttachInsFile.aspx/AjaxGetDatWaitAttachInspectionFile",
                data: '{Dep: "' + sessionStorage.Depcode + '",WC: "' + sessionStorage.WC + '",JigCode: "' + $("#txtSearch").val() + '"}',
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
                    $("#countAttachPicture").empty();
                    $("#countAttachPicture").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "   รายการ");
                    var table = $('#example').DataTable();
                    var info = table.page.info();
                    var table = $('#example').DataTable({
                        responsive: true,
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
                            //{ "data": "MODEL" },
                            { "data": "REV" },
                            { "data": "JIGRANK" },
                            { "data": "PREPARED" },
                            { "data": "DATEPREPARED" },
                            {
                                "targets": 0,
                                "data": function (row, type, val, meta) {
                                    return "<button type='button' class='btn btn-primary btn-xs'  onclick='AttachPicture(" + '"' + row.JIG_CODE + '"' + ");'   >แนบไฟล์</button>";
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

        $(document).ready(function () {
            $('body').on('click', '#btnSearch', function () {
                $.ajax({
                    type: "POST",
                    url: "AttachPicture.aspx/AjaxSearchDatWaitAttachPictureRegister",
                    data: '{Dep: "' + sessionStorage.Depcode + '",WC: "' + sessionStorage.WC + '",Column: "' + $("#ddlColumn").val() + '",Keyword: "' + $("#txtSearch").val() + '"}',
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
                        _data = response.d;
                        _data = $.parseJSON(_data);
                        $("#countAttachPicture").empty();
                        $("#countAttachPicture").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "   รายการ");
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
                                        width: 40, align: "center", title: "No", itemTemplate: function (value) {
                                            return CountNo++;
                                        }
                                    },
                                    { name: "JIG_NAME", type: "text", validate: "required", width: "30%", title: "Jig Name", css: "h6" },
                                    { name: "JIG_CODE", type: "text", width: "auto", title: "Jig Code", css: "h6" },
                                    { name: "REV", type: "text", width: "5%", title: "Rev.", css: "h6" },
                                    { name: "JIGRANK", type: "text", width: "5%", css: "h6" },
                                    { name: "PREPARED", type: "text", title: "Prepared", width: "auto", css: "h6" },

                                    {

                                        itemTemplate: function (value, item) {
                                            var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                                            var $customButton = $(" <button type='button' id='btnAttachRegister' class='btn btn-success btn-sm ' data-toggle='modal' ><i class='fa fa-upload'></i>&nbsp;แนบไฟล์</button>")
                                                .text(item.Name)
                                                .click(function (e) {
                                                    AttachPicture(item.JIG_CODE);
                                                    e.stopPropagation();
                                                });

                                            return $result.add($customButton);
                                        }
                                    }

                                ]
                            });
                        });

                        $("#modalMsgLoading").modal('toggle');
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });

            });

            $('body').on('click', '#btnUpPicture', function () {
                if (tempPic == "0") {

                    alert("Please select Inspecton file !!!");
                }
                else {
                    if (confirm("Are you sure !!!")) {
                        var data = new FormData();
                        var filetype = getFileExtension2($("#filePicture").val());
                        var files = $("#filePicture").val();
                        var jigCode = $("#txtJigCode").val();
                        var Rev = $("#txtRevision").val();
                        // Add the uploaded image content to the form data collection
                        if (files.length > 0) {
                            data.append("UploadedImage", files[0]);
                            // data.append("JigCode", JjigCode);
                        }

                        var myimg = files;
                        var mysrc = myimg.src;

                        $.ajax({
                            type: "POST",
                            url: "AttachInsFile.aspx/UploadInspectionFile",
                            data: '{Base64: "' + tempPic + '",JigCode: "' + jigCode + '",Type: "' + filetype + '",Rev: "' + Rev + '"}',
                            contentType: "application/json; charset=utf-8",
                            sync: true,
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
                                $("#modalMsgLoading").modal('toggle');
                                $("#modalReject").modal('toggle');
                                var _data = response.d;
                                if (_data == "true") {

                                    swal.fire({
                                        title: "System notification message",
                                        text: "Inspection attached successfully",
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
                                            BindDataReload();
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
                            error: function (XMLHttpRequest, textStatus, errorThrown) {

                            }
                        });
                    }
                }

              





            });

            $('body').on('click', '#btnUpPicture1', function () {
                var filetype = getFileExtension2($("#filePicture").val());
                if (filetype != "pdf") {
                    toastr.error("ชนิดไฟล์ไม่ถูกต้อง กรุณาเลือกไฟล์นาสกุล pdf เท่านั้น !!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                    CPQ: (pathFile),
                    REV: ($("#txtRevision").val()),
                    FILETYPE: filetype.toLocaleLowerCase()
                });
                var files = $("#filePicture").get(0).files;
                var Filedata = new FormData();
                Filedata.append('data', files[0]);
                $.ajax({
                    type: "POST",
                    url: "AttachPicture.aspx/AjaxAttachPictureRegister",
                    //data: "{_AttachPicture: " + JSON.stringify(tempData) + ",file:" + files + "}",
                    data: JSON.stringify({ fileData: files }),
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

                        $("#modalMsgLoading").modal('toggle');
                        alert(_data);



                        /*if (_data == true) {

                            swal({
                                title: "ข้อความแจ้งเตือนจากระบบ",
                                text: " แนบรูป เรียบร้อยแล้ว",
                                type: "success",
                                dangerMode: true,
                                confirmButtonClass: "btn-success",
                                confirmButtonText: "OK"
                            },

                                       function () {

                                           window.location = "../../View/Design/AttachPicture.aspx";
                                       });
                          
                        }
                        else {
                            $("#modalReject").modal();
                            toastr.error("ไม่สามารถแนบไฟล์ได้ กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
                        */
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception


                        alert(errorThrown);


                    }

                });
            });
            BindData();

        });
        var pathFile;
        function show(e) {
            pathFile = e.value;
            alert(pathFile);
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
                        img.src = reader.result;
                        tempPic = reader.result;
                    }
                    reader.onerror = function () { Defer.resolve(null); };
                    reader.readAsDataURL(element.files[0]);
                    return Defer.promise();
                } else {
                    alert('เลือกได้เฉพาะ PDF');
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
            $.when(ImageProcess.encodeImageFileAsURL(myFileImage)).then(
                function (Data) {
                    var newDataUri = ImageProcess.imageToDataUri(Data, ImageProcess.reduceResolution(Data.width), ImageProcess.reduceResolution(Data.height));
                    //Display('imgQuiz', newDataUri);
                    //  tempPic = newDataUri;
                });
        }

        var tempPic = "0";




    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System :Attach Picture Jig/Tool<i class="glyphicon glyphicon-send"></i></div>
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
                            <label for="inputEmail3" class="col-sm-2 control-label">JigName :</label>
                            <div class="col-sm-10">
                                <input id="txtJigName" type="text" class="form-control" readonly="readonly" />
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">JigCode :</label>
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

                                    <input id="filePicture" type="file" class="form-control" accept=".pdf" onchange="ImageLoad(this,'img');" />

                                </div>
                            </div>

                        </div>
                    </div>

                </div>
                <div class="modal-footer">

                    <button type="button" class="btn btn-default" data-dismiss="modal">ยกเลิก</button>
                    <button type="button" id="btnUpPicture" class="btn btn-primary">ยืนยัน</button>

                </div>
            </div>
        </div>
    </div>
    <%-- <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">
                <select id="ddlColumn" class="btn btn-default">
                    <option value="0">กรุณาเลือก</option>
                    <option value="JIG_CODE">JigCode</option>
                    <option value="JIG_NAME">JigName</option>


                </select>
                <div class="input-group custom-search-form">
                    <input type="text" class="form-control" id="txtSearch" placeholder="Search......" style="width: 300px">
                    <span class="input-group-btn">
                        <button class="btn btn-default" type="button" id="btnSearch">
                            <i class="fa fa-search"></i>Click
                        </button>

                    </span>
                </div>
            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>--%>
    <div style="color: #8b0707" id="countAttachPicture"></div>
    <%--<div id="jsGrid"></div>--%>

    <table id="example" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
        <thead>
            <tr>
                <th style="width: 3%">#</th>
                <th>Jig Name<i class="fa fa-sort"></i></th>
                <th>Jig Code</th>
                <%--<th>Model</th>--%>
                <th>Rev</th>
                <th>Rank</th>
                <th>Regis By</th>
                <th>Date</th>
                <th></th>
            </tr>
            <tr id="tbl_header1">
                <th style="width: 3%">#</th>
                <th>Jig Name<i class="fa fa-sort"></i></th>
                <th>Jig Code</th>
                <%--<th>Model</th>--%>
                <th>Rev</th>
                <th>Rank</th>
                <th>Regis By</th>
                <th>Date</th>
                <th></th>
            </tr>
        </thead>
    </table>
</asp:Content>
