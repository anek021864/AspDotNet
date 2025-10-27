<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MasterAlertApproveMember.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.MasterData.MasterAlertApproveMember" %>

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
        function checkUser(EMPNO)
        {

          
            $.ajax({
                type: "POST",
                url: "MasterAlertApproveMember.aspx/AjaxGetDataMemberWaitApprove",
                data: '{Column: "' + "EMPNO" + '",Keyword: "' + EMPNO + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {
                   
                },
                success: function (response) {
                    
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#lbEmp").empty();
                    $("#lbEmp").append(_data[0]["EMPNO"]);
                    $("#txtFName").val(_data[0]["FIRST_NAME"]);

                    $("#txtWC").val(_data[0]["WC"]);
                    $("#txtDep").val(_data[0]["DEPT_ABB_NAME"]);
                    $("#txtBrand").val(_data[0]["BRAND"]);
                    $("#txtPosition").val(_data[0]["POSITION"]);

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
                        image = "../../images/Member/member.png";
                    }
                    $("#Image1").attr("src", image)
                     


                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

        }

        function bindData() {

            $.ajax({
                type: "POST",
                url: "MasterAlertApproveMember.aspx/AjaxGetDataMemberWaitApprove",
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
                            pageLoading: false,
                            
                            fields: [

                                  { name: "EMPNO", type: "text", title: "EMPNO" },
                                  { name: "FIRST_NAME", type: "text", title: "F_Name" },
                                  { name: "LAST_NAME", type: "text", title: "L_Name" },
                                  { name: "WC_CODE", type: "text", title: "WC" },
                                  { name: "DEPT_ABB_NAME", type: "text", title: "Dept" }, 
                                  { 
                                         itemTemplate: function (value, item) {
                                        var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);

                                        var $customButton = $(" <button type='button' id='btnCheckRegister' class='btn btn-primary btn-sm ' data-toggle='modal' ><i class='fa fa-check'></i>&nbsp;ตรวจสอบ</button>")
                                        .text(item.Name)
                                        .click(function (e) {
                                            checkUser(item.EMPNO);

                                            $("#modalEditMember").modal({
                                                backdrop: 'static',
                                                keyboard: false
                                            });

                                             e.stopPropagation();
                                         });

                                     return $result.add($customButton);
                                         }

                                  },

                            ]
                        });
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
                    bindData();
                }
            }); 
            $('body').on('click', '#btnCancel', function () {

                var tempData = {};
                $.extend(tempData, {
                    EMPNO: ($("#lbEmp").html()),
                    WC: (""),
                    DEP: (""),
                    POSITION_ID: (""),
                    EMAIL: (""),
                    FIRST_NAME: (""),
                    LAST_NAME: (""),
                    PASSWORD: (""),
                    PICTURE: (""),
                    PHONNUMBER: (""),
                });
                $.ajax({
                    type: "POST",
                    url: "MasterAlertApproveMember.aspx/CancelUser",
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
                                    bindData();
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
            $('body').on('click', '#btnSave', function () {
                var tempData = {};
                $.extend(tempData, {
                    EMPNO: ($("#lbEmp").html()),
                    WC: (""),
                    DEP: (""),
                    POSITION_ID: (""),
                    EMAIL: (""),
                    FIRST_NAME: (""),
                    LAST_NAME: (""),
                    PASSWORD: (""),
                    PICTURE: (""),
                    PHONNUMBER: (""),
                });
                $.ajax({
                    type: "POST",
                    url: "MasterAlertApproveMember.aspx/ApproveUser",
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
                                    bindData();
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
                    }
                });
             
               
            });
        });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div id="modalEditMember" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>

                    <button type="button" id="btnCancel" class="btn btn-danger" >ยกเลิก การใช้งาน</button>
                    <button type="button" id="btnSave" class="btn btn-primary">อนุมัติการเข้าใช้งานระบบ</button>
                </div>

                <div class="modal-body">
                    <div style="text-align: center">

                        <div class="w3-container">


                            <table style="width: 100%">
                                <tr>
                                    <td style="width: 50%;">
                                        <input id="txtFName" type="text" class="form-control"  readonly="readonly"/></td>
                                    <td>
                                        <input id="txtLName" type="text" class="form-control" readonly="readonly"/>
                                    </td>
                                </tr>
                            </table>


                            <table style="width: 100%" class="table table-bordered">
                                <tr>
                                    <td colspan="2" style="text-align: center">
                                        <img alt="" src="#" id="Image1" width="150" height="150" data-zoom-image="images/large/image1.jpg" class="img-thumbnail" />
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
                                        <input id="txtWC" type="text" class="form-control" readonly="readonly" />

                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: right">Department :</td>
                                    <td>
                                        <input id="txtDep" type="text" class="form-control" readonly="readonly"/>
                                        
                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: right">Brand :</td>
                                    <td>
                                            <input id="txtBrand" type="text" class="form-control" readonly="readonly"/> 
                                        

                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: right">Position :</td>
                                    <td>
                                          <input id="txtPosition" type="text" class="form-control" readonly="readonly"/>  

                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: right">Email :</td>
                                    <td>
                                        <input id="txtEmail" type="text" class="form-control" style="width: 70%" readonly="readonly"/>

                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: right">Password :</td>
                                    <td>
                                        <input id="txtPass" type="text" class="form-control" style="width: 70%" readonly="readonly"/>

                                    </td>
                                </tr>
                                <tr>
                                    <td style="text-align: right">Phon Number :</td>
                                    <td>
                                        <input id="txtPhon" type="text" class="form-control" style="width: 70%" readonly="readonly"/>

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
    <a href="../../View/MasterData/MasterData.aspx"><i class="btn btn-default fa fa-home fa-2x" style="width: 100%; text-align: left">Main Master Data |</i></a>

    <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">
                <select id="ddlColumn" class="btn btn-default">
                    <option value="0">กรุณาเลือก</option>
                    <option value="FIRST_NAME">ชื่อ</option>
                    <option value="EMPNO">รหัสพนักงาน</option>
                    <option value="DEPT_ABB_NAME">แผนก</option>
                    <option value="WC_CODE">WC</option>



                </select>
                <div class="input-group custom-search-form">
                    <input type="text" class="form-control" id="txtSearch" placeholder="enter key......" style="width: 300px">
                    <span class="input-group-btn">

                        <button class="btn btn-success" type="button" id="btnExport">
                            <i class="fa fa-file"></i>&nbsp;&nbsp;Excel
                        </button>
                    </span>
                </div>
            </div>

        </div>

        <!-- /.col-lg-12 -->
    </div>


    <div style="color: #8b0707" id="rowsnum"></div>
    <div id="jsGrid"></div>
</asp:Content>
