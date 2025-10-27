<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="AttachCPQ.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Design.AttachCPQ" %>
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

    <script>
        var Search = [];
        var infoPage;
        var pageLength;
        function AttachCPQ(JigCode) {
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
                   

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

            $("#modalAddCPQ").modal();
        }
        function bindData(){
            $.ajax({
                type: "POST",
                url: "AttachCPQ.aspx/AjaxGetDatWaitAttachCPQ",
               // data: '{Dep: "' + sessionStorage.Depcode + '",WC: "' + sessionStorage.WC + '",JigCode: "' + $("#txtSearch").val() + '"}',
                contentType: "application/json; charset=utf-8",
                sync: false,
                dataType: "json",
              
                beforeSend: function () {
                    $('body ').loading({
                        theme: 'dark',
                        message: 'Please wait...',
                        start: true
                    });
                },
                success: function (response) {
                    var CountNo = 1;
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    //$("#countAttachPicture").empty();
                    //$("#countAttachPicture").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "   รายการ"); 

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
                             { "data": "REV" },
                             { "data": "JIGRANK" },
                             { "data": "PREPARED" },
                             {
                                 "targets": 0,
                                 "data": function (row, type, val, meta) {
                                     return "<button type='button' class='btn btn-primary btn-xs'  onclick='AttachCPQ(" + '"' + row.JIG_CODE + '"' + ");'   >แนบไฟล์</button>";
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

                    $(':loading').loading('stop');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    alert(errorThrown);
                    $(':loading').loading('stop');
                }
            });
        }
        function BindDataReload() {
            $.ajax({
                type: "POST",
                url: "AttachCPQ.aspx/AjaxGetDatWaitAttachCPQ",
               // data: '{Barcode: "' + "" + '",Number: "' + "" + '",Dept: "' + sessionStorage.Dept + '"}',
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
                             { "data": "REV" },
                             { "data": "JIGRANK" },
                             { "data": "PREPARED" },
                             {
                                 "targets": 0,
                                 "data": function (row, type, val, meta) {
                                     return "<button type='button' class='btn btn-primary btn-xs'  onclick='AttachCPQ(" + '"' + row.JIG_CODE + '"' + ");'   >แนบไฟล์</button>";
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
                    $(':loading').loading('stop');
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {
                    $(':loading').loading('stop');
                    alert(errorThrown);

                }
            });
        }
        $(document).ready(function () {
            bindData();
            $('body').on('click', '#btnAddCPQ', function () {
              //  BindDataReload();
                $("#modalAddCPQ").modal('toggle');
                var filetype = getFileExtension2($("#fileCPQ").val());
                var tempData = {};
                $.extend(tempData, {
                    JIG_CODE: ($("#txtJigCode").val()),
                    CPQFILE: (tempPic),
                    FILETYPE: filetype.toLocaleLowerCase()
                });

                $.ajax({
                    type: "POST",
                    url: "AttachCPQ.aspx/AjaxSetDataAttachCPQ",
                    data: "{CPQ: " + JSON.stringify(tempData) + "}",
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

                            alert("Success !!!!!!!!");
                            BindDataReload();
                        }
                        else {
                            //$("#modalReject").modal();
                            //toastr.error("ไม่สามารถแนบไฟล์ได้ กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!!", "ข้อความแจ้งเตือนจากระบบ", {
                            //    "closeButton": false,
                            //    "debug": false,
                            //    "newestOnTop": false,
                            //    "progressBar": true,
                            //    "positionClass": "toast-top-left",
                            //    "preventDuplicates": false,
                            //    "onclick": null,
                            //    "showDuration": "300",
                            //    "hideDuration": "1000",
                            //    "timeOut": "3000",
                            //    "extendedTimeOut": "1000",
                            //    "showEasing": "swing",
                            //    "hideEasing": "linear",
                            //    "showMethod": "fadeIn",
                            //    "hideMethod": "fadeOut"

                            //});
                        }
                    },
                    error: function (XMLHttpRequest, textStatus, errorThrown) { // throw exception
                        alert(errorThrown);
                    }

                });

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
                        img.src = reader.result;
                        tempPic = reader.result;
                    }
                    reader.onerror = function () { Defer.resolve(null); };
                    reader.readAsDataURL(element.files[0]);
                    return Defer.promise();
                } else {
                    alert('เลือกได้เฉพาะ .pdf');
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
    <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central"><i class="glyphicon glyphicon-send"></i>System :Attach CPQ Jig/Tool<i class="glyphicon glyphicon-send"></i></div>
    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <br />
     <table id="example" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
        <thead>
            <tr>
                <th style="width: 3%">#</th>
                <th style="width: 25%">Jig Name<i class="fa fa-sort"></i></th>
                <th style="width: 15%">Jig Code</th>
                <th>Rev</th>
                <th>Rank</th>
                <th>Regis By</th>
                <th style="width:5%"></th>
            </tr>
        </thead>
    </table>

    <div id="modalAddCPQ" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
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

                                    <input id="fileCPQ" type="file" class="form-control" accept=".pdf" onchange="ImageLoad(this,'img');" />

                                </div>
                            </div>

                        </div>
                    </div>

                </div>
                <div class="modal-footer">

                    <button type="button" class="btn btn-default" data-dismiss="modal">ยกเลิก</button>
                    <button type="button" id="btnAddCPQ" class="btn btn-primary">ยืนยัน</button>

                </div>
            </div>
        </div>
    </div>
</asp:Content>
