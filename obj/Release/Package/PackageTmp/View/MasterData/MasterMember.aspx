<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MasterMember.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.MasterData.MasterMember" %>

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
    <link href="../../css/Popup.css" rel="stylesheet" />
    <style>
        body {
            padding: 10px;
            font: 14px/18px Calibri;
        }

        .bold {
            font-weight: bold;
        }

        td {
            padding: 5px;
            border: 1px solid #999;
        }

        p, output {
            margin: 10px 0 0 0;
        }

        #drop_zone {
            margin: 10px 0;
            width: 40%;
            min-height: 150px;
            text-align: center;
            text-transform: uppercase;
            font-weight: bold;
            border: 8px dashed #898;
            height: 160px;
        }
    </style>
    <script type="text/javascript" charset="utf-8">
        var files;
        var Search = [];
        var infoPage;
        var pageLength;




        function setDataPopup(EMPNO) {
            setWC();
            setBrand();
            $.ajax({
                type: "POST",
                url: "MasterMember.aspx/AjaxGetDataMember",
                data: '{Column: "' + "EMPNO" + '",Keyword: "' + EMPNO + '"}',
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
                    $("#lbEmp").empty();
                    $("#lbEmp").append(_data[0]["EMPNO"]);
                    $("#txtFName").val(_data[0]["FIRST_NAME"]);
                    $("#txtLName").val(_data[0]["LAST_NAME"]);
                    $("#txtEmail").val(_data[0]["EMAIL"]);
                    $("#txtPass").val(_data[0]["PASSWORD"]);
                    $("#txtPhon").val(_data[0]["PHONNUMBER"]);
                    $("#lbStatus").empty();
                    $("#lbStatus").append(_data[0]["STATUS"]);
                    if (_data[0]["PICTURE"] != null) {
                        image = "../../images/Member/" + _data[0]["PICTURE"] + "";
                    }
                    else {
                        image = "../../images/Member/no_image.png";
                    }
                    $("#Image1").attr("src", image)
                    $("#ddlWC").val(_data[0]["WC"]);
                    setDep($("#ddlWC").val());
                    $("#ddlBrand").val(_data[0]["POSITION_ID"]);
                    setPosition();
                    $("#modalMsgLoading").modal('toggle');
                    $("#modalEditMember").modal({
                        backdrop: 'static',
                        keyboard: false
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
                url: "MasterMember.aspx/AjaxGetWC",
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

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }

        function setDep(WC) {
            $("#ddlDep").empty();
            $.ajax({
                type: "POST",
                url: "MasterMember.aspx/AjaxGetDepartment",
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

        function setBrand() {
            $("#ddlBrand").empty();
            $.ajax({
                type: "POST",
                url: "MasterMember.aspx/AjaxGetBrand",
                data: '{BrandID: "' + "0" + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    $("#ddlBrand").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlBrand").append('<option value=' + value.ID + '>' + value.ID + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }

        function setPosition() {
            $("#ddlPosition").empty();
            $.ajax({
                type: "POST",
                url: "MasterMember.aspx/AjaxGetBrand",
                data: '{BrandID: "' + $("#ddlBrand").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $.each(_data, function (_data, value) {
                        $("#ddlPosition").append('<option value=' + value.POSITION + '>' + value.POSITION + '</option>');

                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }

        function bindData() {

            $.ajax({
                type: "POST",
                url: "MasterMember.aspx/AjaxGetDataMember",
                data: '{Column: "' + "0" + '",Keyword: "' + "" + '"}',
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
                    countWaitcheck = _data.length;
                    $("#modalMsgLoading").modal('toggle'); 
                    var table = $('#example').DataTable({

                        deferRender: true,
                        dom:
"<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'f>>" +
"<'row'<'col-sm-12'tr>>" +
"<'row'<'col-sm-6'i><'col-sm-6'p>>",

                        data: _data,
                        columns: [
                             {
                                 "data": "id",
                                 render: function (data, type, row, meta) {
                                     return meta.row + meta.settings._iDisplayStart + 1;
                                 }
                             },
                             { "data": "EMPNO" },
                             { "data": "FIRST_NAME" },
                             { "data": "LAST_NAME" },
                             { "data": "STATUS" },
                             { "data": "WC_CODE" },
                             { "data": "DEPT_ABB_NAME" },
                             { "data": "DIV_ABB_NAME" },
                              
                            
                             {
                                 "targets": 0,
                                 "data": function (row, type, val, meta) {
                                     return "<button type='button' class='btn btn-primary btn-xs'  onclick='setDataPopup(" + '"' + row.EMPNO + '"' + ");'   ><i class='fa fa-edit'></i> แก้ไข</button>";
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


                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function bindDataReload() { 
            $.ajax({
                type: "POST",
                url: "MasterMember.aspx/AjaxGetDataMember",
                data: '{Column: "' + "0" + '",Keyword: "' + "" + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json", 
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                 
                },
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    countWaitcheck = _data.length;
                    $("#modalMsgLoading").modal('toggle');




                  
                    var table = $('#example').DataTable();
                    var info = table.page.info();
                    var table = $('#example').DataTable({
                        destroy: true,
                        deferRender: true, 
                        dom:
"<'row'<'col-sm-4'l><'col-sm-2'><'col-sm-2'><'col-sm-4'f>>" +
"<'row'<'col-sm-12'tr>>" +
"<'row'<'col-sm-6'i><'col-sm-6'p>>",

                        data: _data,
                        columns: [
                             {
                                 "data": "id",
                                 render: function (data, type, row, meta) {
                                     return meta.row + meta.settings._iDisplayStart + 1;
                                 }
                             },
                             { "data": "EMPNO" },
                             { "data": "FIRST_NAME" },
                             { "data": "LAST_NAME" },
                             { "data": "STATUS" },
                             { "data": "WC_CODE" },
                             { "data": "DEPT_ABB_NAME" },
                             { "data": "DIV_ABB_NAME" },


                             {
                                 "targets": 0,
                                 "data": function (row, type, val, meta) {
                                     return "<button type='button' class='btn btn-primary btn-xs'  onclick='setDataPopup(" + '"' + row.EMPNO + '"' + ");'   ><i class='fa fa-edit'></i> แก้ไข</button>";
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


                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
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
                    $.ajax({
                        type: "POST",
                        url: "MasterMember.aspx/AjaxGetDataMember",
                        data: '{Column: "' + $("#ddlColumn").val() + '",Keyword: "' + $("#txtSearch").val() + '"}',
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
                            countWaitcheck = _data.length;
                            $("#modalMsgLoading").modal('toggle');
                            $("#rowsnum").empty();
                            $("#rowsnum").append(" จำนวนข้อมูลทั้งหมด :" + _data.length + "รายการ");
                            $(function () {
                                $("#jsGrid").jsGrid({
                                    width: "100%",
                                    inserting: false,
                                    sorting: false,
                                    paging: true,
                                    data: _data,
                                    paging: true,
                                    pageIndex: 1,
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
                                             { name: "EMPNO", type: "text", title: "EMPNO" },
                                          { name: "FIRST_NAME", type: "text", title: "F_NAME" },
                                            { name: "LAST_NAME", type: "text", title: "L_NAME" },
                                             { name: "STATUS", type: "text", title: "STATUS" },
                                               { name: "WC_CODE", type: "text", title: "WC" },
                                                 { name: "DEPT_ABB_NAME", type: "text", title: "Dept" },
                                                  { name: "DIV_ABB_NAME", type: "text", title: "Menu" },
                                     {

                                         width: "6%", itemTemplate: function (value, item) {
                                             var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                                             var $customButton = $(" <button type='button' id='btnCheckRegister' class='btn btn-danger btn-sm ' data-toggle='modal' ><i class='fa fa-edit'></i>&nbsp;แก้ไข</button>")
                                                 .text(item.Name)
                                                 .click(function (e) {

                                                     setDataPopup(item.EMPNO);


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
            });

            $('body').on('click', '#btnSave', function () {

                if (!confirm("Are you sure!!!")) {
                    return false;
                }
                var tempData = {};
                $.extend(tempData, {
                    EMPNO: ($("#lbEmp").html()),
                    WC: ($("#ddlWC").val()),
                    DEP: ($("#ddlDep").val()),
                    POSITION_ID: ($("#ddlBrand").val()),
                    EMAIL: ($("#txtEmail").val()),
                    FIRST_NAME: ($("#txtFName").val()),
                    LAST_NAME: ($("#txtLName").val()),
                    PASSWORD: ($("#txtPass").val()),
                    PICTURE: (""),
                    PHONNUMBER: ($("#txtPhon").val()),
                });
                $.ajax({
                    type: "POST",
                    url: "MasterMember.aspx/AjaxUpdateDataMember",
                    data: "{Member: " + JSON.stringify(tempData) + "}",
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
                        $("#modalEditMember").modal('toggle');
                        if (_data == "true") {
                            $("#modalMsgLoading").modal('toggle');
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



            });

            $('body').on('change', '#ddlBrand', function () {
                setPosition();
            });
            $('body').on('change', '#ddlWC', function () {
                setDep($("#ddlWC").val());
            });

        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
       <div style="width: 100%; font-weight: bold; font-size: 20px; vertical-align: middle; vertical-align: central">
        <i class="glyphicon glyphicon-send"></i>System : Admin Member<i class="glyphicon glyphicon-send"></i>
    </div>

    <div style="width: 100%; height: 5px; background-color: #337ab7"></div>
    <div id="modalEditMember" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                    <button type="button" class="btn btn-default" data-dismiss="modal">ยกเลิก</button>
                    <button type="button" id="btnSave" class="btn btn-primary">บันทึกการเปลี่ยนแปลง</button>
                </div>

                <div class="modal-body">
                    <div style="text-align: center">

                        <div class="w3-container">


                            <table style="width: 100%">
                                <tr>
                                    <td style="width: 50%;">
                                        <input id="txtFName" type="text" class="form-control" /></td>
                                    <td>
                                        <input id="txtLName" type="text" class="form-control" />
                                    </td>
                                </tr>
                            </table>


                            <table style="width: 100%" class="table table-bordered">
                                <tr>
                                    <td colspan="2" style="text-align: center">
                                        <img alt="" src="#" id="Image1" width="250" height="220" data-zoom-image="images/large/image1.jpg" class="w3-border w3-round-medium" />
                                </tr>
                                <tr>
                                    <td style="width: 30%; text-align: right">รหัสพนักงาน : </td>
                                    <td>
                                        <span id="lbEmp"></span>
                                        Status :
                                                <span id="lbStatus"></span></td>
                                </tr>
                                <tr>
                                    <td style="width: 30%; text-align: right">WC :</td>
                                    <td>
                                        <select id="ddlWC" class="form-control btn btn-default" style="width: 70%">
                                        </select>

                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: right">Department :</td>
                                    <td>
                                        <select id="ddlDep" class="form-control btn btn-default" style="width: 70%">
                                        </select>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: right">Brand :</td>
                                    <td>
                                        <select id="ddlBrand" class="form-control btn btn-default" style="width: 70%">
                                        </select>

                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: right">Position :</td>
                                    <td>
                                        <select id="ddlPosition" class="form-control btn btn-default" style="width: 70%">
                                        </select>

                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: right">Email :</td>
                                    <td>
                                        <input id="txtEmail" type="text" class="form-control" style="width: 70%" />

                                    </td>
                                </tr>
                                <tr style="display:none">
                                    <td style="text-align: right">Password :</td>
                                    <td>
                                        <input id="txtPass" type="text" class="form-control" style="width: 70%" />

                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: right">Phon Number :</td>
                                    <td>
                                        <input id="txtPhon" type="text" class="form-control" style="width: 70%" />

                                    </td>
                                </tr>
                            </table>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>

    <div id="modalMsgLoading" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">

                <div class="modal-content" style="text-align: center;">
                    <br />
                    <img alt="" src="../../images/loading/Preloader_1.gif" width="50" height="50" />
                    <br />
                    <p style="font-weight: bold; color: #8b0707">กรุณารอ...</p>

                </div>
            </div>

        </div>
    </div>
    <br />
    

    <div style="color: #8b0707" id="rowsnum"></div>
  

      <table id="example" class="table table-striped table-bordered" style="font-size: 12px; width: 100%">
            <thead>
                <tr>
                    <th style="width: 3%">#</th>
                    <th style="width: 10%">EmpNo<i class="fa fa-sort"></i></th>
                    <th >F_NAME</th>
                    <th >L_NAME</th>
                    <th  style="width: 10%">Status</th>
                    <th  style="width: 10%">WC</th>
                    <th style="width: 10%">Dept.</th>
                    <th style="width: 10%">Menu</th> 
                    <th style="width: 10%"></th>
                </tr>
                <tr id="tbl_header1">
                    <th style="width: 3%">#</th>
                    <th style="width: 10%">EmpNo<i class="fa fa-sort"></i></th>
                    <th >F_NAME</th>
                    <th >L_NAME</th>
                    <th  style="width: 10%">Status</th>
                    <th  style="width: 10%">WC</th>
                    <th style="width: 10%">Dept.</th>
                    <th style="width: 10%">Menu</th> 
                    <th style="width: 5%"></th>
                </tr>
            </thead>
        </table>
</asp:Content>
