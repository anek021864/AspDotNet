<%@ Page Title="" Language="C#" MasterPageFile="~/View/Site1.Master" AutoEventWireup="true" CodeBehind="MasterRegister.aspx.cs" Inherits="JIGCTRLONLINE_PHASE2_NEW.View.MasterData.MasterRegister" %>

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
        var tempPic = "0";
        var tempPDF = "0";
        function setRevision() {
            $("#ddlRev").empty();
            $("#ddlRev").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
            for (var i = 0; i < 100; i++) {
                $("#ddlRev").append('<option value=' + numeral(i).format('00') + '>' + numeral(i).format('00') + '</option>');
            }

        }
        function setDesigner() {
            var dep = sessionStorage.WC;
            var _data;
            $("#ddlDesigner").empty();
            $.ajax({
                type: "POST",
                url: "MasterRegister.aspx/AjaxGetDesigner",
                data: '{Department: "' + dep + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlDesigner").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlDesigner").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');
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
                url: "MasterRegister.aspx/AjaxGetWC",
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

            $.ajax({
                type: "POST",
                url: "MasterRegister.aspx/AjaxGetDepartment",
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
        function setSendingCheck() {

            var dep = "N560";
            var _data;
            $("#ddlSendingCheck").empty();
            $.ajax({
                type: "POST",
                url: "MasterRegister.aspx/AjaxGetCheckRegister",
                data: '{Department: "' + sessionStorage.Depcode + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);
                    $("#ddlSendingCheck").append('<option value=' + "0" + '>' + "กรุณาเลือก" + '</option>');
                    $.each(_data, function (_data, value) {
                        $("#ddlSendingCheck").append('<option value=' + value.EMPNO + '>' + value.FIRST_NAME + '</option>');
                    });
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function CheckInput() {

            if ($("#txtJigCode").val() == "") {
                $("#txtJigCode").focus();
                toastr.error("กรุณาป้อน JigCode!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#txtJigName").val() == "") {
                $("#txtJigName").focus();
                toastr.error("กรุณาป้อน JigName!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlRev").val() == "0") {
                $("#ddlRev").focus();
                toastr.error("กรุณาป้อน Revision!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlDesigner").val() == "0") {
                $("#ddlDesigner").focus();
                toastr.error("กรุณาป้อน Designer!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlRank").val() == "0") {
                $("#ddlRank").focus();
                toastr.error("กรุณาป้อน Rank!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlWC").val() == "0") {
                $("#ddlWC").focus();
                toastr.error("กรุณาป้อน Work Center!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlDep").val() == "0") {
                $("#ddlDep").focus();
                toastr.error("กรุณาป้อน Depratment!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlJigType").val() == "0") {
                $("#ddlJigType").focus();
                toastr.error("กรุณาป้อน Jig Type!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            if ($("#ddlMain").val() == "0") {
                $("#ddlMain").focus();
                toastr.error("กรุณาป้อน Main/Sub!!!", "ข้อความแจ้งเตือนจากระบบ", {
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

            if ($("#ddlSendingCheck").val() == "0") {
                $("#ddlSendingCheck").focus();
                toastr.error("กรุณาป้อน Sending Check!!!", "ข้อความแจ้งเตือนจากระบบ", {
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
        function CheckRegisterReplete() {
            var cc = true;;
            $.ajax({
                type: "POST",
                url: "Register.aspx/AjaxGetCheckRepleteRegister",
                data: '{JIG_CODE: "' + $("#txtJigCode").val() + '"}',
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                async: false,
                success: function (response) {
                    _data = response.d;
                    _data = $.parseJSON(_data);

                    if (_data.length > 0) {
                        cc = false;
                        $("#txtJigCode").focus();
                        toastr.error("Jig ตัวนี้ถูกลงทะเบียนแล้ว !!!", "ข้อความแจ้งเตือนจากระบบ", {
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
            return cc;

        }

        function editRegisterJig(CENTER_ID) {

            $.ajax({
                type: "POST",
                url: "MasterRegister.aspx/AjaxGetDataRegister",
                data: '{Column: "' + "CENTER_ID" + '",Keyword: "' + CENTER_ID + '"}',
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
                    setRevision();
                    $("#txtCenterID").val(_data[0]["CENTER_ID"]);
                    $("#txtJigCode").val(_data[0]["JIG_CODE"]);
                    $("#txtJigName").val(_data[0]["JIG_NAME"]);
                    $("#txtJigCode").val(_data[0]["JIG_CODE"]);
                    $("#txtRev").val(_data[0]["REV"]);
                    setDesigner();
                    $("#ddlDesigner").val(_data[0]["DESCODE"]);
                    setWC();
                    $("#ddlRank").val(_data[0]["JIGRANK"]);
                    $("#ddlWC").val(_data[0]["WCCODE"]);
                    setDep($("#ddlWC").val());
                    setSendingCheck();
                    $("#ddlSendingCheck").val(_data[0]["CHECKBY"]);
                  //  $("#fileDrawing").html("");  
                    $("#fileDrawing").replaceWith($("#fileDrawing").val('').clone(true));
                    $("#filePicture").replaceWith($("#filePicture").val('').clone(true));
                    tempPDF = "0";
                    tempPic = "0";
                    $("#modalEditRegister").modal();

                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });

        }
        function deleteJig(CENTER_ID) {
            $.ajax({
                type: "POST",
                url: "MasterRegister.aspx/EOLJig",
                data: '{Column: "' + "CENTER_ID" + '",Keyword: "' + CENTER_ID + '"}',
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
                },
                error: function (XMLHttpRequest, textStatus, errorThrown) {

                }
            });
        }
        function bindData() {
            $.ajax({
                type: "POST",
                url: "MasterRegister.aspx/AjaxGetDataRegister",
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
                    $("#modalMsgLoading").modal('toggle');
                    _data = response.d;
                    _data = $.parseJSON(_data);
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
                            index: 1,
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
                               { name: "JIGRANK", type: "text", width: "5%", title: "Rank", css: "h6" },
                               { name: "STATUS", type: "text", title: "Status", css: "h6" },

                                {
                                    width: "7%", css: "h6", itemTemplate: function (value, item) {
                                        var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);
                                        var $customButton = $(" <button type='button'   class='btn btn-primary btn-sm ' data-toggle='modal' ><i class='fa fa-edit'></i>&nbsp;แก้ไข</button>")
                                            .text(item.Name)
                                            .click(function (e) {
                                                editRegisterJig(item.CENTER_ID);
                                                e.stopPropagation();
                                            });

                                        return $result.add($customButton);
                                    }
                                },
                               {
                                   width: "7%", css: "h6", itemTemplate: function (value, item) {
                                       var $result = jsGrid.fields.control.prototype.itemTemplate.apply(this, arguments);
                                       var $customButton = $(" <button type='button'   class='btn btn-danger btn-sm ' data-toggle='modal' ><i class='fa fa-archive'></i>&nbsp;Jig EOL</button>")
                                           .text(item.Name)
                                           .click(function (e) {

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
                                                   text: "Are you sure delete ?",
                                                   icon: "warning",
                                                   showCancelButton: true,
                                                   confirmButtonText: "Yes, Delete",
                                                   cancelButtonText: "No, Cancel delete",

                                                   reverseButtons: false
                                               }).then((result) => {
                                                   if (result.isConfirmed) {
                                                       deleteJig(item.CENTER_ID);

                                                   } else if (
                                                       /* Read more about handling dismissals below */
                                                       result.dismiss === Swal.DismissReason.cancel) {
                                                       //swalWithBootstrapButtons.fire({
                                                       //    title: "Cancelled",
                                                       //    text: "Your imaginary file is safe :)",
                                                       //    icon: "error"
                                                       //});
                                                   }
                                               }); 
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
        var CountNo = 0;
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

            $('body').on('click', '#btnSave', function () {
                var filetypeImg = getFileExtension2($("#filePicture").val());
                var filetypePdf = getFileExtension2($("#fileDrawing").val());
                var tempData = {};
                $.extend(tempData, {
                    CENTER_ID: ($("#txtCenterID").val()),
                    JIG_NAME: ($("#txtJigName").val()),
                    JIG_CODE: ($("#txtJigCode").val()),
                    REV: ($("#txtRev").val()),
                    JIGRANK: ($("#ddlRank").val()),
                    DEPCODE: ($("#ddlDep").val()),
                    DESIGNER: ($("#ddlDesigner").val()),
                    CHECKED: ($("#ddlSendingCheck").val()),
                    WCCODE: ($("#ddlWC").val()),
                    IMGFILE: (tempPic),
                    PDFFILE:(tempPDF),
                    TYPEIMG: (filetypeImg),
                    TYPEPDF: (filetypePdf)
                });

                alert(tempPDF.length);
                var str = JSON.stringify(tempData);
                $.ajax({
                    type: "POST",
                    url: "MasterRegister.aspx/EditRegister",
                    data: "{Register: " + str + "}", 
                    contentType: "application/json; charset=utf-8",
                    sync: true,
                    dataType: "json",
                    pageSize: 10,
                    beforeSend: function () {
                        $("#modalEditRegister").modal('toggle');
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
                                    bindData();
                                }
                            }); 
                        }
                        else {
                            $("#modalEditRegister").modal();
                            toastr.error("ไม่สามารถแนบไฟล์ได้ กรุณาลองใหม่อีกครั้ง หรือติดต่อ Admin!!! errorCode :" + _data, "ข้อความแจ้งเตือนจากระบบ", {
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

            $('body').on('change', '#ddlWC', function () {
                $("#ddlDep").empty();
                setDep($("#ddlWC").val());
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
                        $("#modalMsgLoading").modal('toggle');
                        $("#modalEditRegister").modal();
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
                       // tempPDF = reader.result;
                        $("#modalMsgLoading").modal('toggle');
                        $("#modalEditRegister").modal();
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
            $("#modalEditRegister").modal('toggle');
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
    <div class="row">
        <div class="navbar-form navbar-left" role="search">
            <div class="form-group">
                <select id="ddlColumn" class="btn btn-default" style="width: 150px">
                    <option value="0">กรุณาเลือก</option>

                    <option value="JIG_NAME">Jig Name</option>
                    <option value="JIG_CODE">Jig Code</option>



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
    <div style="color: #8b0707" id="countListOrder"></div>
    <div id="jsGrid"></div>

    <div id="modalEditRegister" class="modal" tabindex="-1" role="dialog" aria-labelledby="myLargeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" id="btnclose" class="btn btn-secondary" data-dismiss="modal">ยกเลิก</button>
                    <button type="button" id="btnSave" class="btn btn-primary"><i class='fa fa-edit'></i>&nbsp;แก้ไข</button>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                </div>
                <div class="modal-body">

                    <div class="form-horizontal ">
                         <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">CenterID :</label>
                            <div class="col-sm-10">
                                <input id="txtCenterID" type="text" class="form-control"  readonly="readonly" />

                            </div>
                        </div>
                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">JigCode :</label>
                            <div class="col-sm-10">
                                <input id="txtJigCode" type="text" class="form-control" placeholder="กรอก JigCode" readonly="readonly" />

                            </div>
                        </div>

                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">JigName :</label>
                            <div class="col-sm-10">
                                <input id="txtJigName" type="text" class="form-control" placeholder="กรอก JigName" />

                            </div>
                        </div>

                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">Revision :</label>
                            <div class="col-sm-10">
                              <%--  <select id="ddlRev" class="form-control btn btn-default" style="width: 20%">
                                </select>--%>
                                   <input id="txtRev" type="text" class="form-control" />
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">Designer :</label>
                            <div class="col-sm-10">
                                <select id="ddlDesigner" class="form-control btn btn-default" style="width: 30%">
                                </select>

                            </div>
                        </div>
                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">Rank :</label>
                            <div class="col-sm-10">
                                <select id="ddlRank" class="form-control btn btn-default" style="width: 20%">
                                    <option value="0">กรุณาเลือก</option>
                                    <option value="A">A</option>
                                    <option value="B1">B1</option>
                                    <option value="B2">B2</option>
                                    <option value="C">C</option>
                                </select>
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">WC :</label>
                            <div class="col-sm-10">
                                <select id="ddlWC" class="form-control btn btn-default" style="width: 30%">
                                </select>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">Dep :</label>
                            <div class="col-sm-10">
                                <select id="ddlDep" class="form-control btn btn-default" style="width: 30%">
                                </select>

                            </div>
                        </div>

                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">Sending :</label>
                            <div class="col-sm-10">
                                <select id="ddlSendingCheck" class="form-control btn btn-default" style="width: 40%">
                                </select>

                            </div>
                        </div>

                         <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">Drawing :</label>
                            <div class="col-sm-10">

                                <input id="fileDrawing" type="file" class="form-control" accept=".pdf" onchange="PDFLoad(this,'img');" style="width: 50%" />
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="inputEmail3" class="col-sm-2 control-label">รูป Jig :</label>
                            <div class="col-sm-10">
                                <input id="filePicture" type="file" class="form-control" accept=".jpg, .jpeg" onchange="ImageLoad(this,'img');" style="width: 50%" />
                            </div>
                        </div>
                    </div>


                </div>
                <div class="modal-footer">
                </div>
            </div>
        </div>
    </div>

</asp:Content>
