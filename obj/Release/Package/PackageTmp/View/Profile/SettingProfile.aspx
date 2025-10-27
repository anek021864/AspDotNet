<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="SettingProfile.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.Profile.SettingProfile" %>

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

        function ValidFromChangePassword() {
            if ($("#txtCurrentPass").val() != $("#txtPass").val()) {
                $("#txtCurrentPass").focus();
                toastr.error("รหัสผ่านเดิมไม่ถูกต้อง!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtNewPass").val() != $("#txtConfirmPass").val()) {
                $("#txtConfirmPass").focus();
                toastr.error("รหัสผ่านใหม่ไม่ตรงกัน กรุณาป้อนใหม่อีกครั้ง!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

        function checkUser(EMPNO) {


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
                url: "SettingProfile.aspx/AjaxGetDataMember",
                data: '{Column: "' + "EMPNO" + '",Keyword: "' + sessionStorage.Empno + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                sync: false,
                beforeSend: function () {
                    $("#modalMsgLoading").modal({
                        backdrop: 'static',
                        keyboard: false
                    });
                },
                success: function (response) {
                    $("#modalMsgLoading").modal('toggle');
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
        $(document).ready(function () {

            
            bindData();
            $("#txtSearch").on('keydown', function postinput() {
                var key = event.keyCode;
                if (key == 13) {
                    bindData();
                }
            });
            $('body').on('click', '#btnChangePassword', function () {

                if (ValidFromChangePassword()) {
                    $("#txtPass").val($("#txtNewPass").val());
                    $("#modalEditPassword").modal('toggle');
                }

            });

            $('body').on('click', '#btnChange', function () {

                $("#modalEditPassword").modal();
                return false;
            });
            $('body').on('click', '#btnUpdateProfile', function () {
                var filetypeImg = getFileExtension2($("#filePicture").val());
                var tempData = {};
                $.extend(tempData, {
                    EMPNO: ($("#lbEmp").html()),
                    WC: ($("#ddlWC").val()),
                    DEP: (tempPic),
                    POSITION_ID: ($("#ddlBrand").val()),
                    EMAIL: ($("#txtEmail").val()),
                    FIRST_NAME: ($("#txtFName").val()),
                    LAST_NAME: ($("#txtLName").val()),
                    PASSWORD: ($("#txtPass").val()),
                    PICTURE: (filetypeImg),
                    PHONNUMBER: ($("#txtPhon").val()),
                });

                $.ajax({
                    type: "POST",
                    url: "SettingProfile.aspx/AjaxUpdateProfileMember",
                    data: "{Member: " + JSON.stringify(tempData) + "}",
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
                                    window.location("../../View/Profile/SettingProfile.aspx");
                                }
                            });
                       

                        }
                        else {
                            $("#modalEditRegister").modal();
                            toastr.error("ไม่สมารถแก้ไขข้อมูลได้ กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!! errorCode :" + _data, "ข้อความแจ้งเตือนจากระบบ", {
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
                        $("#modalMsgLoading").modal('toggle');
                    }
                });
            });
        });
        var tempPic = "0";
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
                        $("#modalMsgLoading").modal('toggle');
                        $("#modalEditRegister").modal();
                    }
                    reader.onerror = function () { Defer.resolve(null); };
                    reader.readAsDataURL(element.files[0]);
                    return Defer.promise();
                } else {
                    alert('เลือกได้เฉพาะ .jpg, .jpeg');
                    $("#modalMsgLoading").modal('toggle');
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
            $("#modalEditRegister").modal('toggle');
            $("#modalMsgLoading").modal({
                backdrop: 'static',
                keyboard: false
            });
            $.when(ImageProcess.encodeImageFileAsURL(myFileImage)).then(
                function (Data) {
                    var newDataUri = ImageProcess.imageToDataUri(Data, ImageProcess.reduceResolution(Data.width), ImageProcess.reduceResolution(Data.height));
                    //Display('imgQuiz', newDataUri);
                    //  tempPic = newDataUri;
                });
        }

        // Drawing Base64
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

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
    <div style="text-align: center">
        <div class="w3-container" style="width: 60%">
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
                        <img alt="" src="#" id="Image1" width="200" height="200" data-zoom-image="images/large/image1.jpg" class="img-thumbnail" />
                             <input id="filePicture" type="file" class="form-control"  accept=".jpg, .jpeg" onchange="ImageLoad(this,'img');"  />   
                        </td>
                </tr>
                 <tr>
                    <td colspan="2" style="text-align: center">
                        
                     

                    </td>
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
                        <input id="txtDep" type="text" class="form-control" readonly="readonly" />

                    </td>
                </tr>
                <tr>
                    <td style="text-align: right">Brand :</td>
                    <td>
                        <input id="txtBrand" type="text" class="form-control" readonly="readonly" />


                    </td>
                </tr>
                <tr>
                    <td style="text-align: right">Position :</td>
                    <td>
                        <input id="txtPosition" type="text" class="form-control" readonly="readonly" />

                    </td>
                </tr>
                <tr>
                    <td style="text-align: right">Email :</td>
                    <td>


                        <input id="txtEmail" type="text" class="form-control" style="width: 100%" />


                    </td>
                </tr>
                <tr>
                    <td style="text-align: right">Password :</td>
                    <td>

                        <div class="row">
                            <div class="col-xs-6">
                                <input id="txtPass" type="password" class="form-control" style="width: 100%" readonly="readonly" />
                            </div>
                            <div class="col-xs-6">
                                <button id="btnChange" class="btn btn-default">Change</button>
                            </div>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td style="text-align: right">Phon Number :</td>
                    <td>
                        <input id="txtPhon" type="text" class="form-control" style="width: 70%" />

                    </td>
                </tr>
                 <tr>
                    <td style="text-align: right"></td>
                    <td>
                        <input id="btnUpdateProfile" type="button" class="btn btn-primary" value="Save" />   <input id="btnCancel" class="btn btn-default" type="button" value="Cancel" />

                    </td>
                </tr>
            </table>
        </div>
    </div>
    <div id="modalEditPassword" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                    <button type="button" id="btnChangePassword" class="btn btn-primary">Change Password</button>
                </div>

                <div class="modal-body">
                    <div style="text-align: center">

                        <div class="w3-container">
                            <table style="width: 100%" class="table table-bordered">
                                <tr>
                                    <td>Current Password</td>
                                    <td>
                                        <input id="txtCurrentPass" type="password" class="form-control" style="width: 100%" /></td>
                                </tr>
                                <tr>
                                    <td>New Password</td>
                                    <td>
                                        <input id="txtNewPass" type="password" class="form-control" style="width: 100%" /></td>
                                </tr>
                                <tr>
                                    <td>Confirm Password</td>
                                    <td>
                                        <input id="txtConfirmPass" type="password" class="form-control" style="width: 100%" /></td>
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

</asp:Content>
