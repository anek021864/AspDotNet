<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MasterPicture.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.MasterData.MasterPicture" %>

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
        var Search = [];
        var infoPage;
        var pageLength;
        function getFileExtension2(filename) {
            return filename.split('.').pop();
        }
        function bindData() {
            $.ajax({
                type: "POST",
                url: "MasterPicture.aspx/AjaxGetDataPictureRegister",
                data: '{Column: "' + "0" + '",Keyword: "' + "" + '"}',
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
                             { "data": "JIG_CODE" },
                             { "data": "JIG_NAME" },
                             { "data": "REV" },
                             { "data": "JIGRANK" },

                             {
                                 "targets": 0,
                                 "data": function (row, type, val, meta) {
                                     return "<button type='button' class='btn btn-primary btn-xs'  onclick='AttachPicture(" + '"' + row.JIG_CODE + '"' + "," + '"' + row.PAY_NAME + '"' + ");'   ><i class='fa fa-edit'></i> แนบไฟล์</button>";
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
                url: "MasterPicture.aspx/AjaxGetDataPictureRegister",
                data: '{Column: "' + $("#ddlColumn").val() + '",Keyword: "' + $("#txtSearch").val() + '"}',
                contentType: "application/json; charset=utf-8",

                dataType: "json",
                pageSize: 10,
                beforeSend: function () {
                    //$("#modalMsgLoading").modal({
                    //    backdrop: 'static',
                    //    keyboard: false
                    //});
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
                             { "data": "JIG_CODE" },
                             { "data": "JIG_NAME" },
                             { "data": "REV" },
                             { "data": "JIGRANK" },

                             {
                                 "targets": 0,
                                 "data": function (row, type, val, meta) {
                                     return "<button type='button' class='btn btn-primary btn-xs'  onclick='AttachPicture(" + '"' + row.JIG_CODE + '"' + "," + '"' + row.PAY_NAME + '"' + ");'   ><i class='fa fa-edit'></i> แนบไฟล์</button>";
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
                //    $("#modalMsgLoading").modal('toggle');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function AttachPicture(JigCode) {
            var index = 0;
            var _data;
            $.ajax({
                type: "POST",
                url: "MasterPicture.aspx/AjaxGetDataPictureRegister",
                data: '{Column: "' + "JIG_CODE" + '",Keyword: "' + JigCode + '"}',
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
            if (sessionStorage.Brand != "Admin") {
                $('#modalAccess').modal({
                    backdrop: 'static',
                    keyboard: false
                });
            }
            bindData();
            $("#txtSearch").on('keydown', function postinput() {
                var key = event.keyCode;
                if (key == 13) {
                    bindData();
                }
            });

            $('body').on('click', '#btnUpPicture', function () {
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
                    url: "MasterPicture.aspx/UploadImage",
                    data: '{Base64: "' + tempPic + '",JigCode: "' + jigCode + '",Type: "' + filetype + '",Rev: "' + Rev + '"}',
                    contentType: "application/json; charset=utf-8",
                    sync: true,
                    dataType: "json",
                    pageSize: 10,
                    beforeSend: function () {
                        //$("#modalMsgLoading").modal({
                        //    backdrop: 'static',
                        //    keyboard: false
                        //});

                        //  obj.innerHTML = " <div  style='width:100%;text-align:center;height:500px; color:#8b0707;font-weight:bold'><img src='../../images/loading/Preloader_1.gif'  /><br>Loading</div> ";
                    },
                    success: function (response) {
                        //$("#modalMsgLoading").modal('toggle');
                        $("#modalReject").modal('toggle');
                        var _data = response.d;
                        if (_data == "true") {
                            swal.fire({
                                title: "System notification message",
                                text: "Successfully",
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
                                    bindDataReload();
                                }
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
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) {

                    }
                });





            });
        });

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
                    alert('เลือกได้เฉพาะ .png, .jpg, .jpeg');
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
        var tempPic = "test";
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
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

                                    <input id="filePicture" type="file" class="form-control" accept=".jpg, .jpeg" onchange="ImageLoad(this,'img');" />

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
 
    <div style="color: #8b0707" id="countAttachPicture"></div>
 

    <table id="example" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
        <thead>
            <tr>
                <th style="width: 3%">#</th>
                <th style="width: 20%">JigCode<i class="fa fa-sort"></i></th>
                <th>JigName</th>
                <th>Rev.</th>
                <th>JigRank</th>
                <th style="width: 5%"></th>

            </tr>
            <tr id="tbl_header1">
                <th style="width: 3%">#</th>
                <th style="width: 20%">JigCode<i class="fa fa-sort"></i></th>
                <th>JigName</th>
                <th>Rev.</th>
                <th>JigRank</th>
                <th style="width: 5%"></th>

            </tr>
        </thead>
    </table>
</asp:Content>
